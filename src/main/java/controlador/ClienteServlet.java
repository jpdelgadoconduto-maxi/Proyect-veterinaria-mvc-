package controlador;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import dao.CitaDAO;
import dao.ClienteDAO;
import dao.MascotaDAO;

import modelo.Cliente;
import modelo.Mascota;
import dao.HistorialDAO;
import modelo.Historial;



@WebServlet("/ClienteServlet")
public class ClienteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    ClienteDAO dao = new ClienteDAO();
    MascotaDAO mascotaDao = new MascotaDAO();
    CitaDAO citaDao = new CitaDAO();
    HistorialDAO historialDao = new HistorialDAO();


    private void cargarDatosVista(HttpServletRequest request) {
        request.setAttribute("listaClientes", dao.listar());
        request.setAttribute("listaMascotas", mascotaDao.listar());
        request.setAttribute("listaCitas", citaDao.listar());
        request.setAttribute("listaRazas", mascotaDao.listarRazas());
        request.setAttribute("listaHistoriales", historialDao.listar());

    }

    @Override
    protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        switch (accion) {
            case "listar":
                cargarDatosVista(request);
                request.getRequestDispatcher("/jsp/clientes.jsp").forward(request, response);
                break;

            case "registrar":
                Cliente c = new Cliente();
                c.setDni(request.getParameter("txtDni"));
                c.setNombres(request.getParameter("txtNombres"));
                c.setApellidos(request.getParameter("txtApellidos"));
                c.setTelefono(request.getParameter("txtTelefono"));
                c.setEmail(request.getParameter("txtEmail"));
                c.setDireccion(request.getParameter("txtDireccion"));
                dao.registrar(c);

                // Si también llenó los datos de su primera mascota en el formulario:
                String nombreMasc = request.getParameter("txtNombreMascota");
                if (nombreMasc != null && !nombreMasc.trim().isEmpty()) {
                    List<Cliente> todos = dao.listar(); // El primero es el recién registrado
                    if (!todos.isEmpty()) {
                        int idNuevoCliente = todos.get(0).getIdCliente();
                        Mascota m = new Mascota();
                        m.setNombre(nombreMasc);
                        m.setTipo(request.getParameter("cboTipo"));
                        m.setSexo(request.getParameter("cboSexo"));
                        m.setEdad(request.getParameter("txtEdad"));
                        m.setPeso(Double.parseDouble(request.getParameter("txtPeso")));
                        m.setColor(request.getParameter("txtColor"));
                        m.setObservacion(request.getParameter("txtObservacion"));
                        m.setIdCliente(idNuevoCliente);

                        // Raza (opcional)
                        String razaStr = request.getParameter("cboRaza");
                        if (razaStr != null && !razaStr.isEmpty()) {
                            m.setIdRaza(Integer.parseInt(razaStr));
                        }

                        // Fecha de nacimiento (opcional)
                        String fechaNac = request.getParameter("txtFechaNac");
                        if (fechaNac != null && !fechaNac.isEmpty()) {
                            m.setFechaNacimiento(fechaNac);
                        }

                        mascotaDao.registrar(m);
                    }
                }
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar&msg=ok");

                break;

            case "agregarMascota":
                Mascota mNueva = new Mascota();
                mNueva.setNombre(request.getParameter("txtNombreMascota"));
                mNueva.setTipo(request.getParameter("cboTipo"));
                mNueva.setSexo(request.getParameter("cboSexo") != null ? request.getParameter("cboSexo") : "M");
                mNueva.setEdad(request.getParameter("txtEdad"));
                mNueva.setPeso(Double.parseDouble(request.getParameter("txtPeso")));
                mNueva.setColor(request.getParameter("txtColor"));
                mNueva.setObservacion(request.getParameter("txtObservacion"));
                mNueva.setIdCliente(Integer.parseInt(request.getParameter("txtIdCliente")));

                String razaNueva = request.getParameter("cboRaza");
                if (razaNueva != null && !razaNueva.isEmpty()) {
                    mNueva.setIdRaza(Integer.parseInt(razaNueva));
                }
                String fechaNueva = request.getParameter("txtFechaNac");
                if (fechaNueva != null && !fechaNueva.isEmpty()) {
                    mNueva.setFechaNacimiento(fechaNueva);
                }

                mascotaDao.registrar(mNueva);
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar&msg=ok");

                break;

            case "editar":
                int idEditar = Integer.parseInt(request.getParameter("id"));
                request.setAttribute("clienteEditar", dao.obtenerPorId(idEditar));
                cargarDatosVista(request);
                request.getRequestDispatcher("/jsp/clientes.jsp").forward(request, response);
                break;

            case "actualizar":
                int idClienteAct = Integer.parseInt(request.getParameter("txtId"));
                Cliente cAct = new Cliente();
                cAct.setIdCliente(idClienteAct);
                cAct.setDni(request.getParameter("txtDni"));
                cAct.setNombres(request.getParameter("txtNombres"));
                cAct.setApellidos(request.getParameter("txtApellidos"));
                cAct.setTelefono(request.getParameter("txtTelefono"));
                cAct.setEmail(request.getParameter("txtEmail"));
                cAct.setDireccion(request.getParameter("txtDireccion"));
                dao.actualizar(cAct);

                // Actualizar también los datos de la mascota
                String idMascStr = request.getParameter("txtIdMascota");
                String nomMascAct = request.getParameter("txtNombreMascota");
                if (idMascStr != null && !idMascStr.isEmpty() && Integer.parseInt(idMascStr) > 0
                        && nomMascAct != null && !nomMascAct.trim().isEmpty()) {
                    Mascota mAct = new Mascota();
                    mAct.setIdMascota(Integer.parseInt(idMascStr));
                    mAct.setNombre(nomMascAct);
                    mAct.setTipo(request.getParameter("cboTipo"));
                    mAct.setSexo(request.getParameter("cboSexo"));
                    mAct.setEdad(request.getParameter("txtEdad"));
                    mAct.setPeso(Double.parseDouble(request.getParameter("txtPeso")));
                    mAct.setColor(request.getParameter("txtColor"));
                    mAct.setObservacion(request.getParameter("txtObservacion"));
                    mAct.setIdCliente(idClienteAct);

                    String razaAct = request.getParameter("cboRaza");
                    if (razaAct != null && !razaAct.isEmpty()) {
                        mAct.setIdRaza(Integer.parseInt(razaAct));
                    }
                    String fechaAct = request.getParameter("txtFechaNac");
                    if (fechaAct != null && !fechaAct.isEmpty()) {
                        mAct.setFechaNacimiento(fechaAct);
                    }

                    mascotaDao.actualizar(mAct);
                }
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar&msg=ok");

                break;

            case "eliminar":
                int idEliminar = Integer.parseInt(request.getParameter("id"));
                dao.eliminar(idEliminar);
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar&msg=ok");

                break;
            case "registrarHistorial":
                Historial h = new Historial();
                h.setIdMascota(Integer.parseInt(request.getParameter("txtIdMascotaHist")));
                h.setFecha(request.getParameter("txtFechaHist"));
                h.setMotivo(request.getParameter("txtMotivoHist"));
                h.setTratamiento(request.getParameter("txtTratamientoHist"));
                String pesoStr = request.getParameter("txtPesoHist");
                h.setPeso((pesoStr != null && !pesoStr.isEmpty()) ? Double.parseDouble(pesoStr) : 0);
                historialDao.registrar(h);
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar&msg=ok");

                break;
            case "actualizarHistorial":
                Historial hAct = new Historial();
                hAct.setIdHistorial(Integer.parseInt(request.getParameter("txtIdHistorial")));
                hAct.setFecha(request.getParameter("txtFechaHist"));
                hAct.setMotivo(request.getParameter("txtMotivoHist"));
                hAct.setTratamiento(request.getParameter("txtTratamientoHist"));
                String pesoActStr = request.getParameter("txtPesoHist");
                hAct.setPeso((pesoActStr != null && !pesoActStr.isEmpty()) ? Double.parseDouble(pesoActStr) : 0);
                historialDao.actualizar(hAct);
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar&msg=ok");

                break;

        }
    }


}
