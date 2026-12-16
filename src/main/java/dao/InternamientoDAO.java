package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import modelo.Internamiento;
import util.MySQLConexion;

public class InternamientoDAO {

    public List<Internamiento> listar() {
        List<Internamiento> lista = new ArrayList<>();
        String sql = "SELECT * FROM internamiento ORDER BY FIELD(estado, 'INTERNADO', 'ALTA'), cubiculo ASC";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                Internamiento in = new Internamiento();
                in.setIdInternamiento(rs.getInt("id_internamiento"));
                in.setCubiculo(rs.getString("cubiculo"));
                in.setNombreMascota(rs.getString("nombre_mascota"));
                in.setTipoMascota(rs.getString("tipo_mascota"));
                in.setMotivoEstadia(rs.getString("motivo_estadia"));
                in.setDuenoNombre(rs.getString("dueno_nombre"));
                in.setDuenoTelefono(rs.getString("dueno_telefono"));
                in.setFechaIngreso(rs.getString("fecha_ingreso"));
                in.setObservaciones(rs.getString("observaciones"));
                in.setEstado(rs.getString("estado"));
                lista.add(in);
            }
        } catch (Exception e) {
            System.out.println("Error listar Internamiento: " + e.getMessage());
        }
        return lista;
    }

    public int registrar(Internamiento in) {
        int res = 0;
        String sql = "INSERT INTO internamiento (cubiculo, nombre_mascota, tipo_mascota, motivo_estadia, dueno_nombre, dueno_telefono, fecha_ingreso, observaciones, estado) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'INTERNADO')";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, in.getCubiculo());
            pst.setString(2, in.getNombreMascota());
            pst.setString(3, in.getTipoMascota());
            pst.setString(4, in.getMotivoEstadia());
            pst.setString(5, in.getDuenoNombre());
            pst.setString(6, in.getDuenoTelefono());
            pst.setString(7, in.getFechaIngreso());
            pst.setString(8, in.getObservaciones());
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error registrar Internamiento: " + e.getMessage());
        }
        return res;
    }

    public int actualizar(Internamiento in) {
        int res = 0;
        String sql = "UPDATE internamiento SET cubiculo = ?, nombre_mascota = ?, tipo_mascota = ?, motivo_estadia = ?, dueno_nombre = ?, dueno_telefono = ?, fecha_ingreso = ?, observaciones = ? WHERE id_internamiento = ?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, in.getCubiculo());
            pst.setString(2, in.getNombreMascota());
            pst.setString(3, in.getTipoMascota());
            pst.setString(4, in.getMotivoEstadia());
            pst.setString(5, in.getDuenoNombre());
            pst.setString(6, in.getDuenoTelefono());
            pst.setString(7, in.getFechaIngreso());
            pst.setString(8, in.getObservaciones());
            pst.setInt(9, in.getIdInternamiento());
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error actualizar Internamiento: " + e.getMessage());
        }
        return res;
    }

    public int darAlta(int id) {
        int res = 0;
        String sql = "UPDATE internamiento SET estado = 'ALTA' WHERE id_internamiento = ?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, id);
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error darAlta Internamiento: " + e.getMessage());
        }
        return res;
    }
}
