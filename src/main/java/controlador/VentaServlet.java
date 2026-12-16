package controlador;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import dao.ClienteDAO;
import dao.MascotaDAO;
import dao.VentaDAO;
import modelo.ServicioProducto;
import modelo.Usuario;

@WebServlet("/VentaServlet")
public class VentaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    VentaDAO ventaDao = new VentaDAO();
    ClienteDAO clienteDao = new ClienteDAO();
    MascotaDAO mascotaDao = new MascotaDAO();

    @Override
    protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        HttpSession session = request.getSession();
        Usuario uLog = (Usuario) session.getAttribute("usuarioLogueado");
        boolean esAdmin = (uLog != null && "Administrador".equalsIgnoreCase(uLog.getRol()));

        switch (accion) {
            case "listar":
                request.setAttribute("listaClientes", clienteDao.listar());
                request.setAttribute("listaMascotas", mascotaDao.listar());
                request.setAttribute("listaItems", ventaDao.listarServiciosProductos());
                request.getRequestDispatcher("/jsp/productoventas.jsp").forward(request, response);
                break;

            case "reportes":
                if (!esAdmin) {
                    response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp");
                    return;
                }
                request.setAttribute("listaVentas", ventaDao.listarVentas());
                request.getRequestDispatcher("/jsp/reportes.jsp").forward(request, response);
                break;

            case "registrar":
                int idUsuario = (uLog != null) ? uLog.getIdUsuario() : 1;

                String tipoCliente = request.getParameter("rbTipoCliente");
                int idCliente = 0;
                if ("REGISTRADO".equals(tipoCliente)) {
                    idCliente = Integer.parseInt(request.getParameter("cboCliente"));
                }

                String dniNuevo = request.getParameter("txtDniNuevo");
                String nomNuevo = request.getParameter("txtNomNuevo");
                String apeNuevo = request.getParameter("txtApeNuevo");
                String mascotaInfo = request.getParameter("txtMascotaInfo");
                String detalle = request.getParameter("txtDetalle");

                String[] idsItems = request.getParameterValues("idItem");
                String[] cantidades = request.getParameterValues("cantItem");

                if (idsItems != null && idsItems.length > 0) {
                    ventaDao.registrarVentaMultiple(idCliente, dniNuevo, nomNuevo, apeNuevo, mascotaInfo, detalle, idUsuario, idsItems, cantidades);
                }

                response.sendRedirect(request.getContextPath() + "/VentaServlet?accion=listar");
                break;

            case "inventario":
                if (!esAdmin) {
                    response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp");
                    return;
                }
                request.setAttribute("listaItems", ventaDao.listarServiciosProductos());
                request.getRequestDispatcher("/jsp/inventario.jsp").forward(request, response);
                break;

            case "guardarItem":
                if (!esAdmin) {
                    response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp");
                    return;
                }
                ServicioProducto sp = new ServicioProducto();
                String idStr = request.getParameter("txtIdServProd");
                sp.setNombre(request.getParameter("txtNombre"));
                sp.setTipo(request.getParameter("cboTipo"));
                sp.setEspecie(request.getParameter("cboEspecie"));
                sp.setCategoria(request.getParameter("cboCategoria"));
                sp.setPrecio(Double.parseDouble(request.getParameter("txtPrecio")));
                sp.setStock(Integer.parseInt(request.getParameter("txtStock")));

                if (idStr == null || idStr.isEmpty() || "0".equals(idStr)) {
                    ventaDao.registrarItem(sp);
                } else {
                    sp.setIdServProd(Integer.parseInt(idStr));
                    ventaDao.actualizarItem(sp);
                }
                response.sendRedirect(request.getContextPath() + "/VentaServlet?accion=inventario");
                break;

            case "eliminarItem":
            	
                if (!esAdmin) {
                    response.sendRedirect(request.getContextPath() + "/jsp/principal.jsp");
                    return;
                }
                int idEliminar = Integer.parseInt(request.getParameter("id"));
                ventaDao.eliminarItem(idEliminar);
                response.sendRedirect(request.getContextPath() + "/VentaServlet?accion=inventario");
                break;
               
        }
}
}