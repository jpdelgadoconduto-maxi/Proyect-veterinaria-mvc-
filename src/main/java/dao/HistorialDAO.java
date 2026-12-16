package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import modelo.Historial;
import util.MySQLConexion;

public class HistorialDAO {

    public List<Historial> listar() {
        List<Historial> lista = new ArrayList<>();
        String sql = "SELECT * FROM historial_medico ORDER BY fecha DESC, id_historial DESC";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                Historial h = new Historial();
                h.setIdHistorial(rs.getInt("id_historial"));
                h.setIdMascota(rs.getInt("id_mascota"));
                h.setIdInternamiento(rs.getInt("id_internamiento"));
                h.setFecha(rs.getString("fecha"));
                h.setMotivo(rs.getString("motivo"));
                h.setTratamiento(rs.getString("tratamiento"));
                h.setPeso(rs.getDouble("peso"));
                lista.add(h);
            }
        } catch (Exception e) {
            System.out.println("Error listar Historial: " + e.getMessage());
        }
        return lista;
    }

    public int registrar(Historial h) {
        int res = 0;
        String sql = "INSERT INTO historial_medico (id_mascota, id_internamiento, fecha, motivo, tratamiento, peso) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            if (h.getIdMascota() > 0) pst.setInt(1, h.getIdMascota());
            else pst.setNull(1, java.sql.Types.INTEGER);

            if (h.getIdInternamiento() > 0) pst.setInt(2, h.getIdInternamiento());
            else pst.setNull(2, java.sql.Types.INTEGER);

            pst.setString(3, h.getFecha());
            pst.setString(4, h.getMotivo());
            pst.setString(5, h.getTratamiento());
            pst.setDouble(6, h.getPeso());
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error registrar Historial: " + e.getMessage());
        }
        return res;
    }


   
    public int actualizar(Historial h) {
        int res = 0;
        String sql = "UPDATE historial_medico SET fecha = ?, motivo = ?, tratamiento = ?, peso = ? WHERE id_historial = ?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, h.getFecha());
            pst.setString(2, h.getMotivo());
            pst.setString(3, h.getTratamiento());
            pst.setDouble(4, h.getPeso());
            pst.setInt(5, h.getIdHistorial());
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error actualizar Historial: " + e.getMessage());
        }
        return res;
    }

}
