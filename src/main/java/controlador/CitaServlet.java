package controlador;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import dao.CitaDAO;
import dao.MascotaDAO;
import dao.VentaDAO;
import modelo.Cita;


/**
 * Servlet implementation class CitaServlet
 */
@WebServlet("/CitaServlet")
public class CitaServlet extends HttpServlet {
	 private static final long serialVersionUID = 1L;
	    CitaDAO citaDao = new CitaDAO();
	    MascotaDAO mascotaDao = new MascotaDAO();
	    VentaDAO ventaDao = new VentaDAO();

	    @Override
	    protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	        String accion = request.getParameter("accion");
	        if (accion == null) accion = "listar";

	        switch (accion) {
	            case "listar":
	                request.setAttribute("listaCitas", citaDao.listar());
	                request.setAttribute("listaMascotas", mascotaDao.listar());
	                request.setAttribute("listaVeterinarios", citaDao.listarVeterinarios());
	                request.setAttribute("listaServicios", ventaDao.listarServiciosProductos());
	                request.getRequestDispatcher("/jsp/citas.jsp").forward(request, response);
	                break;
	            case "registrar":
	                String fechaReg = request.getParameter("txtFecha");
	                String horaReg = request.getParameter("txtHora");
	                if (citaDao.existeCruce(fechaReg, horaReg)) {
	                    request.setAttribute("errorCita", "El horario de las " + horaReg + " del " + fechaReg + " ya está ocupado.");
	                    request.getRequestDispatcher("/jsp/citas.jsp").forward(request, response);
	                } else {
	                    Cita c = new Cita();
	                    c.setClienteNombre(request.getParameter("txtCliente"));
	                    c.setMascotaNombre(request.getParameter("txtMascota"));
	                    c.setTipoMascota(request.getParameter("cboTipo"));
	                    c.setFecha(fechaReg);
	                    c.setHora(horaReg);
	                    c.setMotivo(request.getParameter("txtMotivo"));
	                    citaDao.registrar(c);
	                    response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp?msg=ok");

	                }
	                break;


	            case "atender":
	                int idAtender = Integer.parseInt(request.getParameter("id"));
	                citaDao.cambiarEstado(idAtender, "ATENDIDA");
	                response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp");
	                break;
	            case "cancelar":
	                int idCancelar = Integer.parseInt(request.getParameter("id"));
	                citaDao.cambiarEstado(idCancelar, "CANCELADA");
	                response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp?msg=ok");

	                break;
	            case "reagendar":
	                int idReagendar = Integer.parseInt(request.getParameter("txtIdCita"));
	                String nuevaFecha = request.getParameter("txtNuevaFecha");
	                String nuevaHora = request.getParameter("txtNuevaHora");
	                if (!citaDao.existeCruce(nuevaFecha, nuevaHora)) {
	                    citaDao.reagendar(idReagendar, nuevaFecha, nuevaHora);
	                }
	                response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp?msg=ok");

	                break;

	            case "eliminar":
	                int idEliminar = Integer.parseInt(request.getParameter("id"));
	                citaDao.eliminar(idEliminar);
	                response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp?msg=ok");

	                break;

	        }
	    }
	}