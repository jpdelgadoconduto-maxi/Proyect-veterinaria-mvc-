package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import interfaces.MascotaInterface;
import modelo.Mascota;
import util.MySQLConexion;

public class MascotaDAO implements MascotaInterface {

    @Override
    public List<Mascota> listar() {
        List<Mascota> lista = new ArrayList<>();
        String sql = "SELECT m.*, CONCAT(c.nombres, ' ', c.apellidos) AS dueno, r.nombre AS raza " +
                     "FROM mascota m " +
                     "INNER JOIN cliente c ON m.id_cliente = c.id_cliente " +
                     "LEFT JOIN raza r ON m.id_raza = r.id_raza " +
                     "ORDER BY m.id_mascota DESC";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                Mascota m = new Mascota();
                m.setIdMascota(rs.getInt("id_mascota"));
                m.setNombre(rs.getString("nombre"));
                m.setTipo(rs.getString("tipo"));
                m.setEdad(rs.getString("edad"));
                m.setColor(rs.getString("color"));
                m.setObservacion(rs.getString("observacion"));
                m.setFechaNacimiento(rs.getString("fecha_nacimiento"));
                m.setSexo(rs.getString("sexo"));
                m.setPeso(rs.getDouble("peso"));
                m.setIdCliente(rs.getInt("id_cliente"));
                m.setIdRaza(rs.getInt("id_raza"));
                m.setNombreCliente(rs.getString("dueno"));
                m.setNombreRaza(rs.getString("raza"));
                m.setFechaRegistro(rs.getString("fecha_registro"));

                lista.add(m);
            }
        } catch (Exception e) {
            System.out.println("Error listar Mascota: " + e.getMessage());
        }
        return lista;
    }

    @Override
    public int registrar(Mascota m) {
        int res = 0;
        String sql = "INSERT INTO mascota (nombre, tipo, edad, sexo, peso, color, observacion, id_cliente) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, m.getNombre());
            pst.setString(2, m.getTipo());
            pst.setString(3, m.getEdad());
            pst.setString(4, m.getSexo() != null ? m.getSexo() : "M");
            pst.setDouble(5, m.getPeso());
            pst.setString(6, m.getColor());
            pst.setString(7, m.getObservacion());
            pst.setInt(8, m.getIdCliente());
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error registrar Mascota: " + e.getMessage());
        }
        return res;
    }

    @Override
    public Mascota obtenerPorId(int id) {
        Mascota m = null;
        String sql = "SELECT * FROM mascota WHERE id_mascota = ?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, id);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    m = new Mascota();
                    m.setIdMascota(rs.getInt("id_mascota"));
                    m.setNombre(rs.getString("nombre"));
                    m.setTipo(rs.getString("tipo"));
                    m.setEdad(rs.getString("edad"));
                    m.setColor(rs.getString("color"));
                    m.setObservacion(rs.getString("observacion"));
                    m.setFechaNacimiento(rs.getString("fecha_nacimiento"));
                    m.setSexo(rs.getString("sexo"));
                    m.setPeso(rs.getDouble("peso"));
                    m.setIdCliente(rs.getInt("id_cliente"));
                    m.setIdRaza(rs.getInt("id_raza"));
                }
            }
        } catch (Exception e) {
            System.out.println("Error obtener Mascota: " + e.getMessage());
        }
        return m;
    }

    @Override
    public int actualizar(Mascota m) {
        int res = 0;
        String sql = "UPDATE mascota SET nombre=?, tipo=?, edad=?, sexo=?, peso=?, color=?, observacion=?, id_cliente=? WHERE id_mascota=?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, m.getNombre());
            pst.setString(2, m.getTipo());
            pst.setString(3, m.getEdad());
            pst.setString(4, m.getSexo() != null ? m.getSexo() : "M");
            pst.setDouble(5, m.getPeso());
            pst.setString(6, m.getColor());
            pst.setString(7, m.getObservacion());
            pst.setInt(8, m.getIdCliente());
            pst.setInt(9, m.getIdMascota());
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error actualizar Mascota: " + e.getMessage());
        }
        return res;
    }

    @Override
    public int eliminar(int id) {
        int res = 0;
        String sql = "DELETE FROM mascota WHERE id_mascota = ?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, id);
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error eliminar Mascota: " + e.getMessage());
        }
        return res;
    }

    public List<modelo.Raza> listarRazas() {
        List<modelo.Raza> lista = new ArrayList<>();
        String sql = "SELECT r.id_raza, r.nombre, e.nombre AS especie " +
                     "FROM raza r INNER JOIN especie e ON r.id_especie = e.id_especie " +
                     "ORDER BY e.nombre, r.nombre";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                modelo.Raza r = new modelo.Raza();
                r.setIdRaza(rs.getInt("id_raza"));
                r.setNombre(rs.getString("nombre"));
                r.setNombreEspecie(rs.getString("especie"));
                lista.add(r);
            }
        } catch (Exception e) {
            System.out.println("Error listarRazas: " + e.getMessage());
        }
        return lista;
    }
}
