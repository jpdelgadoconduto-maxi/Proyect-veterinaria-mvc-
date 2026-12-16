package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class MySQLConexion {
	 public static Connection getConexion() {
	        Connection cone = null;
	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");
	            String url = "jdbc:mysql://localhost:3307/bd_veterinaria_meregildo?useSSL=false&useTimezone=true&serverTimezone=UTC";
	            String usr = "root";
	            String psw = "Asrradmitrioncintos1@"; 
	            cone = DriverManager.getConnection(url, usr, psw);
	        } catch (ClassNotFoundException e) {
	            System.out.println("Error >> Driver no instalado: " + e.getMessage());
	        } catch (SQLException e) {
	            System.out.println("Error >> de conexión con la BD: " + e.getMessage());
	        } catch (Exception e) {
	            System.out.println("Error >> general: " + e.getMessage());
	        }
	        return cone;
	    }
	 public static void main(String[]args) {
		 
				Connection cone=getConexion(); 
			if(cone!=null) { 
				System.out.println("conexion exitosa a MYSQL 8.4.13");
			}else {
				System.out.println("error al conectarse a MYSQL"); 				
			}			
	 }
}
