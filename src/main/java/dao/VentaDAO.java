package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import interfaces.VentaInterface;
import modelo.ServicioProducto;
import modelo.Venta;
import util.MySQLConexion;

public class VentaDAO implements VentaInterface {

    @Override
    public List<ServicioProducto> listarServiciosProductos() {
        List<ServicioProducto> lista = new ArrayList<>();
        String sql = "SELECT * FROM servicio_producto ORDER BY tipo, especie, categoria, nombre";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                ServicioProducto sp = new ServicioProducto();
                sp.setIdServProd(rs.getInt("id_serv_prod"));
                sp.setNombre(rs.getString("nombre"));
                sp.setTipo(rs.getString("tipo"));
                sp.setEspecie(rs.getString("especie"));
                sp.setCategoria(rs.getString("categoria"));
                sp.setPrecio(rs.getDouble("precio"));
                sp.setStock(rs.getInt("stock"));
                lista.add(sp);
            }
        } catch (Exception e) {
            System.out.println("Error listarServiciosProductos: " + e.getMessage());
        }
        return lista;
    }

    @Override
    public List<Venta> listarVentas() {
        List<Venta> lista = new ArrayList<>();
        String sql = "SELECT v.id_venta, v.fecha, v.total, CONCAT(c.nombres, ' ', c.apellidos) AS cliente, " +
                     "sp.nombre AS item, dv.cantidad, dv.precio_unitario " +
                     "FROM venta v " +
                     "INNER JOIN cliente c ON v.id_cliente = c.id_cliente " +
                     "INNER JOIN detalle_venta dv ON v.id_venta = dv.id_venta " +
                     "INNER JOIN servicio_producto sp ON dv.id_serv_prod = sp.id_serv_prod " +
                     "ORDER BY v.id_venta DESC";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                Venta v = new Venta();
                v.setIdVenta(rs.getInt("id_venta"));
                v.setFecha(rs.getString("fecha"));
                v.setTotal(rs.getDouble("total"));
                v.setNombreCliente(rs.getString("cliente"));
                v.setNombreServicio(rs.getString("item"));
                v.setCantidad(rs.getInt("cantidad"));
                v.setPrecioUnitario(rs.getDouble("precio_unitario"));
                lista.add(v);
            }
        } catch (Exception e) {
            System.out.println("Error listarVentas: " + e.getMessage());
        }
        return lista;
    }

    @Override
    public int registrarVentaMultiple(int idCliente, String dniNuevo, String nomNuevo, String apeNuevo,
                                      String mascotaInfo, String detalleIndicaciones, int idUsuario,
                                      String[] idsItems, String[] cantidades) {
        int res = 0;
        Connection con = null;
        try {
            con = MySQLConexion.getConexion();
            con.setAutoCommit(false);

            // 1. Si es cliente nuevo (idCliente == 0), lo registramos primero
            if (idCliente == 0 && nomNuevo != null && !nomNuevo.trim().isEmpty()) {
                String sqlCli = "INSERT INTO cliente (dni, nombres, apellidos) VALUES (?, ?, ?)";
                try (PreparedStatement pstCli = con.prepareStatement(sqlCli, Statement.RETURN_GENERATED_KEYS)) {
                    pstCli.setString(1, dniNuevo);
                    pstCli.setString(2, nomNuevo);
                    pstCli.setString(3, apeNuevo);
                    pstCli.executeUpdate();
                    try (ResultSet rsCli = pstCli.getGeneratedKeys()) {
                        if (rsCli.next()) {
                            idCliente = rsCli.getInt(1);
                        }
                    }
                }
            }

            // 2. Calcular total general recorriendo los ítems seleccionados
            double totalGeneral = 0;
            for (int i = 0; i < idsItems.length; i++) {
                int idProd = Integer.parseInt(idsItems[i]);
                int cant = Integer.parseInt(cantidades[i]);
                String sqlP = "SELECT precio FROM servicio_producto WHERE id_serv_prod = ?";
                try (PreparedStatement pstP = con.prepareStatement(sqlP)) {
                    pstP.setInt(1, idProd);
                    try (ResultSet rsP = pstP.executeQuery()) {
                        if (rsP.next()) {
                            totalGeneral += rsP.getDouble("precio") * cant;
                        }
                    }
                }
            }

            // 3. Insertar cabecera de venta
            int idVentaGenerada = 0;
            String sqlVenta = "INSERT INTO venta (total, id_cliente, id_usuario) VALUES (?, ?, ?)";
            try (PreparedStatement pstVenta = con.prepareStatement(sqlVenta, Statement.RETURN_GENERATED_KEYS)) {
                pstVenta.setDouble(1, totalGeneral);
                pstVenta.setInt(2, idCliente);
                pstVenta.setInt(3, idUsuario);
                pstVenta.executeUpdate();
                try (ResultSet rsKeys = pstVenta.getGeneratedKeys()) {
                    if (rsKeys.next()) {
                        idVentaGenerada = rsKeys.getInt(1);
                    }
                }
            }

            // 4. Insertar cada detalle_venta y descontar stock con bucle for
            for (int i = 0; i < idsItems.length; i++) {
                int idProd = Integer.parseInt(idsItems[i]);
                int cant = Integer.parseInt(cantidades[i]);
                double precio = 0;
                String tipo = "";

                String sqlInfo = "SELECT precio, tipo FROM servicio_producto WHERE id_serv_prod = ?";
                try (PreparedStatement pstInfo = con.prepareStatement(sqlInfo)) {
                    pstInfo.setInt(1, idProd);
                    try (ResultSet rsInfo = pstInfo.executeQuery()) {
                        if (rsInfo.next()) {
                            precio = rsInfo.getDouble("precio");
                            tipo = rsInfo.getString("tipo");
                        }
                    }
                }

                double subtotal = precio * cant;
                String sqlDet = "INSERT INTO detalle_venta (id_venta, id_serv_prod, cantidad, precio_unitario, subtotal) VALUES (?, ?, ?, ?, ?)";
                try (PreparedStatement pstDet = con.prepareStatement(sqlDet)) {
                    pstDet.setInt(1, idVentaGenerada);
                    pstDet.setInt(2, idProd);
                    pstDet.setInt(3, cant);
                    pstDet.setDouble(4, precio);
                    pstDet.setDouble(5, subtotal);
                    res = pstDet.executeUpdate();
                }

                if ("PRODUCTO".equals(tipo)) {
                    String sqlStock = "UPDATE servicio_producto SET stock = stock - ? WHERE id_serv_prod = ?";
                    try (PreparedStatement pstStock = con.prepareStatement(sqlStock)) {
                        pstStock.setInt(1, cant);
                        pstStock.setInt(2, idProd);
                        pstStock.executeUpdate();
                    }
                }
            }

            con.commit();
        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) {}
            System.out.println("Error registrarVentaMultiple: " + e.getMessage());
        } finally {
            try { if (con != null) con.close(); } catch (Exception e2) {}
        }
        return res;
    }
        @Override
        public int registrarItem(ServicioProducto sp) {
            int res = 0;
            String sql = "INSERT INTO servicio_producto (nombre, tipo, especie, categoria, precio, stock) VALUES (?, ?, ?, ?, ?, ?)";
            try (Connection con = MySQLConexion.getConexion();
                 PreparedStatement pst = con.prepareStatement(sql)) {
                pst.setString(1, sp.getNombre());
                pst.setString(2, sp.getTipo());
                pst.setString(3, sp.getEspecie());
                pst.setString(4, sp.getCategoria());
                pst.setDouble(5, sp.getPrecio());
                pst.setInt(6, sp.getStock());
                res = pst.executeUpdate();
            } catch (Exception e) {
                System.out.println("Error registrarItem: " + e.getMessage());
            }
            return res;
        }

        @Override
        public int actualizarItem(ServicioProducto sp) {
            int res = 0;
            String sql = "UPDATE servicio_producto SET nombre=?, tipo=?, especie=?, categoria=?, precio=?, stock=? WHERE id_serv_prod=?";
            try (Connection con = MySQLConexion.getConexion();
                 PreparedStatement pst = con.prepareStatement(sql)) {
                pst.setString(1, sp.getNombre());
                pst.setString(2, sp.getTipo());
                pst.setString(3, sp.getEspecie());
                pst.setString(4, sp.getCategoria());
                pst.setDouble(5, sp.getPrecio());
                pst.setInt(6, sp.getStock());
                pst.setInt(7, sp.getIdServProd());
                res = pst.executeUpdate();
            } catch (Exception e) {
                System.out.println("Error actualizarItem: " + e.getMessage());
            }
            return res;
        }

        @Override
        public int eliminarItem(int idServProd) {
            int res = 0;
            String sql = "DELETE FROM servicio_producto WHERE id_serv_prod=?";
            try (Connection con = MySQLConexion.getConexion();
                 PreparedStatement pst = con.prepareStatement(sql)) {
                pst.setInt(1, idServProd);
                res = pst.executeUpdate();
            } catch (Exception e) {
                System.out.println("Error eliminarItem: " + e.getMessage());
            }
            return res;
        

    }
}
