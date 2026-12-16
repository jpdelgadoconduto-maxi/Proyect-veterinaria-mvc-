package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import interfaces.UsuarioInterface;
import modelo.Usuario;
import util.MySQLConexion;

public class UsuarioDAO implements UsuarioInterface{

	@Override
	public Usuario validarLogin(String username, String password) {
		Usuario u = null;
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            con = MySQLConexion.getConexion();
            String sql = "SELECT * FROM usuario WHERE username = ? AND password = ? AND estado = 1";
            pst = con.prepareStatement(sql);
            pst.setString(1, username);
            pst.setString(2, password);
            rs = pst.executeQuery();

            if (rs.next()) {
                u = new Usuario();
                u.setIdUsuario(rs.getInt("id_usuario"));
                u.setUsername(rs.getString("username"));
                u.setPassword(rs.getString("password"));
                u.setRol(rs.getString("rol"));
                u.setEstado(rs.getInt("estado"));
            }
        } catch (Exception e) {
            System.out.println("Error en validarLogin: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (pst != null) pst.close();
                if (con != null) con.close();
            } catch (Exception e2) {
                System.out.println("Error al cerrar conexión: " + e2.getMessage());
            }
        }
        return u;
		
	}

}
