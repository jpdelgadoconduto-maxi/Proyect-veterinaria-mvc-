package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import interfaces.ClienteInterface;
import modelo.Cliente;
import util.MySQLConexion;

public class ClienteDAO implements ClienteInterface {

	@Override
	public List<Cliente> listar() {
		
		 List<Cliente> lista = new ArrayList<>();
	        String sql = "SELECT * FROM cliente ORDER BY id_cliente DESC";
	        try (Connection con = MySQLConexion.getConexion();
	             PreparedStatement pst = con.prepareStatement(sql);
	             ResultSet rs = pst.executeQuery()) {
	            while (rs.next()) {
	                Cliente c = new Cliente();
	                c.setIdCliente(rs.getInt("id_cliente"));
	                c.setDni(rs.getString("dni"));
	                c.setNombres(rs.getString("nombres"));
	                c.setApellidos(rs.getString("apellidos"));
	                c.setTelefono(rs.getString("telefono"));
	                c.setEmail(rs.getString("email"));
	                c.setDireccion(rs.getString("direccion"));
	                lista.add(c);
	            }
	        } catch (Exception e) {
	            System.out.println("Error listar Cliente: " + e.getMessage());
	        }
	        return lista;
	}

	@Override
	public int registrar(Cliente c) {
		
		int res = 0;
        String sql = "INSERT INTO cliente (dni, nombres, apellidos, telefono, email, direccion) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, c.getDni());
            pst.setString(2, c.getNombres());
            pst.setString(3, c.getApellidos());
            pst.setString(4, c.getTelefono());
            pst.setString(5, c.getEmail());
            pst.setString(6, c.getDireccion());
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error registrar Cliente: " + e.getMessage());
        }
        return res;
	}

	@Override
	public Cliente obtenerPorId(int id) {
		
		Cliente c = null;
        String sql = "SELECT * FROM cliente WHERE id_cliente = ?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, id);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    c = new Cliente();
                    c.setIdCliente(rs.getInt("id_cliente"));
                    c.setDni(rs.getString("dni"));
                    c.setNombres(rs.getString("nombres"));
                    c.setApellidos(rs.getString("apellidos"));
                    c.setTelefono(rs.getString("telefono"));
                    c.setEmail(rs.getString("email"));
                    c.setDireccion(rs.getString("direccion"));
                }
            }
        } catch (Exception e) {
            System.out.println("Error obtener Cliente: " + e.getMessage());
        }
        return c;
	}

	@Override
	public int actualizar(Cliente c) {
		
		int res = 0;
        String sql = "UPDATE cliente SET dni=?, nombres=?, apellidos=?, telefono=?, email=?, direccion=? WHERE id_cliente=?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, c.getDni());
            pst.setString(2, c.getNombres());
            pst.setString(3, c.getApellidos());
            pst.setString(4, c.getTelefono());
            pst.setString(5, c.getEmail());
            pst.setString(6, c.getDireccion());
            pst.setInt(7, c.getIdCliente());
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error actualizar Cliente: " + e.getMessage());
        }
        return res;
	}

	@Override
	public int eliminar(int id) {
		int res = 0;
        String sql = "DELETE FROM cliente WHERE id_cliente = ?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, id);
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error eliminar Cliente: " + e.getMessage());
        }
        return res;
	}

}
