package controlador;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import dao.ClienteDAO;
import dao.InternamientoDAO;
import dao.MascotaDAO;
import modelo.Internamiento;
import dao.HistorialDAO;
import modelo.Historial;


@WebServlet("/MascotaServlet")
public class MascotaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    InternamientoDAO internamientoDao = new InternamientoDAO();
    MascotaDAO mascotaDao = new MascotaDAO();
    ClienteDAO clienteDao = new ClienteDAO();
    HistorialDAO historialDao = new HistorialDAO();

    @Override
    protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        switch (accion) {
        case "listar":
            request.setAttribute("listaInternados", internamientoDao.listar());
            request.setAttribute("listaMascotas", mascotaDao.listar());
            request.setAttribute("listaClientes", clienteDao.listar());
            request.setAttribute("listaHistoriales", historialDao.listar());
            request.getRequestDispatcher("/jsp/mascotas.jsp").forward(request, response);
            break;


            case "registrar":
                Internamiento in = new Internamiento();
                in.setCubiculo(request.getParameter("txtCubiculo"));
                in.setNombreMascota(request.getParameter("txtNombreMascota"));
                in.setTipoMascota(request.getParameter("cboTipo"));
                in.setMotivoEstadia(request.getParameter("txtMotivo"));
                in.setDuenoNombre(request.getParameter("txtDueno"));
                in.setDuenoTelefono(request.getParameter("txtTelefono"));
                in.setFechaIngreso(request.getParameter("txtFechaIngreso"));
                in.setObservaciones(request.getParameter("txtObservaciones"));
                internamientoDao.registrar(in);
                response.sendRedirect(request.getContextPath() + "/MascotaServlet?accion=listar&msg=ok");

                break;

            case "alta":
                int idAlta = Integer.parseInt(request.getParameter("id"));
                internamientoDao.darAlta(idAlta);
                response.sendRedirect(request.getContextPath() + "/MascotaServlet?accion=listar&msg=ok");

                break;
            case "registrarHistorial":
                Historial h = new Historial();
                String idMascStr = request.getParameter("txtIdMascotaHist");
                String idIntStr = request.getParameter("txtIdInternamientoHist");
                h.setIdMascota((idMascStr != null && !idMascStr.isEmpty()) ? Integer.parseInt(idMascStr) : 0);
                h.setIdInternamiento((idIntStr != null && !idIntStr.isEmpty()) ? Integer.parseInt(idIntStr) : 0);
                h.setFecha(request.getParameter("txtFechaHist"));
                h.setMotivo(request.getParameter("txtMotivoHist"));
                h.setTratamiento(request.getParameter("txtTratamientoHist"));
                String pesoStr = request.getParameter("txtPesoHist");
                h.setPeso((pesoStr != null && !pesoStr.isEmpty()) ? Double.parseDouble(pesoStr) : 0);
                historialDao.registrar(h);
                response.sendRedirect(request.getContextPath() + "/MascotaServlet?accion=listar&msg=ok");

                break;


        }
    }
}
