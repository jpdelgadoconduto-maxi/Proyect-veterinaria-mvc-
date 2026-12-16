package controlador;

import java.io.IOException;
import dao.UsuarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import modelo.Usuario;
/**
 * Servlet implementation class UsuarioServlet
 */
@WebServlet("/UsuarioServlet")
public class UsuarioServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    UsuarioDAO dao = new UsuarioDAO();

    @Override
    protected void service(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        if (accion == null) accion = "login";

        switch (accion) {
            case "login":
                iniciarSesion(request, response);
                break;
            case "cerrar":
                cerrarSesion(request, response);
                break;
            default:
                request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
                break;
        }
    }

    private void iniciarSesion(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String user = request.getParameter("txtUsuario");
        String pass = request.getParameter("txtPassword");

        Usuario u = dao.validarLogin(user, pass);

        if (u != null) {
            HttpSession session = request.getSession();
            session.setAttribute("usuarioLogueado", u);
            response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp");
        } else {
            request.setAttribute("mensaje", "Usuario o contraseña incorrectos");
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
        }
    }

    private void cerrarSesion(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        session.invalidate();
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
    }
}