package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import interfaces.CitaInterface;
import modelo.Cita;
import util.MySQLConexion;


public class CitaDAO implements CitaInterface {

	@Override
	public List<Cita> listar() {
		List<Cita> lista = new ArrayList<>();
        String sql = "SELECT ci.*, " +
                     "COALESCE(ci.mascota_nombre, m.nombre) AS mascota, " +
                     "COALESCE(ci.cliente_nombre, CONCAT(cl.nombres, ' ', cl.apellidos)) AS cliente, " +
                     "CONCAT(v.nombres, ' ', v.apellidos) AS vet, " +
                     "sp.nombre AS servicio " +
                     "FROM cita ci " +
                     "LEFT JOIN mascota m ON ci.id_mascota = m.id_mascota " +
                     "LEFT JOIN cliente cl ON m.id_cliente = cl.id_cliente " +
                     "LEFT JOIN veterinario v ON ci.id_veterinario = v.id_veterinario " +
                     "LEFT JOIN servicio_producto sp ON ci.id_serv_prod = sp.id_serv_prod " +
                     "ORDER BY ci.fecha DESC, ci.hora ASC";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                Cita c = new Cita();
                c.setIdCita(rs.getInt("id_cita"));
                c.setFecha(rs.getString("fecha"));
                c.setHora(rs.getString("hora"));
                c.setMotivo(rs.getString("motivo"));
                c.setEstado(rs.getString("estado"));
                c.setClienteNombre(rs.getString("cliente"));
                c.setMascotaNombre(rs.getString("mascota"));
                c.setTipoMascota(rs.getString("tipo_mascota"));
                c.setNombreMascota(rs.getString("mascota"));
                c.setNombreVeterinario(rs.getString("vet"));
                c.setNombreServicio(rs.getString("servicio"));
                lista.add(c);
            }
        } catch (Exception e) {
            System.out.println("Error listar Cita: " + e.getMessage());
        }
        return lista;
	}

	@Override
	public int registrar(Cita c) {
        int res = 0;
        String sql = "INSERT INTO cita (cliente_nombre, mascota_nombre, tipo_mascota, fecha, hora, motivo, estado) " +
                     "VALUES (?, ?, ?, ?, ?, ?, 'PENDIENTE')";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, c.getClienteNombre());
            pst.setString(2, c.getMascotaNombre());
            pst.setString(3, c.getTipoMascota());
            pst.setString(4, c.getFecha());
            pst.setString(5, c.getHora());
            pst.setString(6, c.getMotivo());
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error registrar Cita: " + e.getMessage());
        }
        return res;
	}

	@Override
	public int cambiarEstado(int idCita, String nuevoEstado) {
		
		int res = 0;
        String sql = "UPDATE cita SET estado = ? WHERE id_cita = ?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, nuevoEstado);
            pst.setInt(2, idCita);
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error cambiarEstado Cita: " + e.getMessage());
        }
        return res;
	}

	@Override
	public int eliminar(int idCita) {
		
		int res = 0;
        String sql = "DELETE FROM cita WHERE id_cita = ?";
        try (Connection con = MySQLConexion.getConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, idCita);
            res = pst.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error eliminar Cita: " + e.getMessage());
        }
        return res;
	}
	public List<modelo.Veterinario> listarVeterinarios() {
	    List<modelo.Veterinario> lista = new ArrayList<>();
	    String sql = "SELECT id_veterinario, nombres, apellidos, especialidad FROM veterinario ORDER BY apellidos";
	    try (Connection con = MySQLConexion.getConexion();
	         PreparedStatement pst = con.prepareStatement(sql);
	         ResultSet rs = pst.executeQuery()) {
	        while (rs.next()) {
	            modelo.Veterinario v = new modelo.Veterinario();
	            v.setIdVeterinario(rs.getInt("id_veterinario"));
	            v.setNombres(rs.getString("nombres"));
	            v.setApellidos(rs.getString("apellidos"));
	            v.setEspecialidad(rs.getString("especialidad"));
	            lista.add(v);
	        }
	    } catch (Exception e) {
	        System.out.println("Error listarVeterinarios: " + e.getMessage());
	    }
	    return lista;
	}
	public int reagendar(int idCita, String nuevaFecha, String nuevaHora) {
		int res = 0;
		String sql = "UPDATE cita SET fecha = ?, hora = ?, estado = 'PENDIENTE' WHERE id_cita = ?";
		try (Connection con = MySQLConexion.getConexion();
			 PreparedStatement pst = con.prepareStatement(sql)) {
			pst.setString(1, nuevaFecha);
			pst.setString(2, nuevaHora);
			pst.setInt(3, idCita);
			res = pst.executeUpdate();
		} catch (Exception e) {
			System.out.println("Error reagendar Cita: " + e.getMessage());
		}
		return res;
	}
	public boolean existeCruce(String fecha, String hora) {
		boolean ocupado = false;
		String sql = "SELECT COUNT(*) FROM cita WHERE fecha = ? AND hora = ? AND estado != 'CANCELADA'";
		try (Connection con = MySQLConexion.getConexion();
			 PreparedStatement pst = con.prepareStatement(sql)) {
			pst.setString(1, fecha);
			pst.setString(2, hora);
			try (ResultSet rs = pst.executeQuery()) {
				if (rs.next() && rs.getInt(1) > 0) {
					ocupado = true;
				}
			}
		} catch (Exception e) {
			System.out.println("Error existeCruce Cita: " + e.getMessage());
		}
		return ocupado;
	}


}
