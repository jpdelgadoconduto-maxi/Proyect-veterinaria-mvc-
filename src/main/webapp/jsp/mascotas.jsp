<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, modelo.Usuario, modelo.Internamiento, modelo.Cliente, modelo.Mascota, modelo.Historial" %>
<%
    Usuario uLogueado = (Usuario) session.getAttribute("usuarioLogueado");
    if (uLogueado == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    List<Internamiento> listaInternados = (List<Internamiento>) request.getAttribute("listaInternados");
    List<Cliente> listaClientes = (List<Cliente>) request.getAttribute("listaClientes");
    List<Mascota> listaMascotas = (List<Mascota>) request.getAttribute("listaMascotas");
    List<Historial> listaHistoriales = (List<Historial>) request.getAttribute("listaHistoriales");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Mascotas IN - Veterinaria Meregildo</title>
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

    <%@ include file="sidebar.jsp" %>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold mb-0">Mascotas IN (Hospitalización y Estadía)</h3>
                <p class="text-muted small mb-0">Control rápido de cubículos, pacientes internados y mascotas en adopción</p>
            </div>
            <button type="button" class="btn btn-success fw-semibold" data-bs-toggle="modal" data-bs-target="#modalNuevoIngreso">
                + Nuevo Ingreso
            </button>
        </div>
                <% if ("ok".equals(request.getParameter("msg"))) { %>
            <div id="alertaExito" class="bg-success text-white fw-bold fs-5 px-4 py-3 rounded-4 shadow-lg position-fixed top-50 start-50 translate-middle text-center" style="z-index: 9999;">
                ✅ ¡Guardado con éxito!
            </div>
            <script>
                setTimeout(function() {
                    var a = document.getElementById('alertaExito');
                    if (a) a.remove();
                }, 2500);
            </script>
        <% } %>
        

        <div class="card shadow-sm border-0 rounded-4">
            <div class="card-header bg-white border-bottom py-3 d-flex flex-wrap justify-content-between align-items-center gap-2">
                <div class="btn-group btn-group-sm">
                    <button type="button" id="btnFiltroTodos" class="btn btn-success fw-semibold" onclick="filtrarEstado('TODOS')">Todos</button>
                    <button type="button" id="btnFiltroInternado" class="btn btn-outline-success fw-semibold" onclick="filtrarEstado('INTERNADO')">Internados</button>
                    <button type="button" id="btnFiltroAlta" class="btn btn-outline-success fw-semibold" onclick="filtrarEstado('ALTA')">De Alta</button>
                </div>
                <input type="text" id="buscadorInternados" class="form-control form-control-sm w-50" placeholder="Buscar por cubículo, mascota, dueño o motivo..." onkeyup="aplicarFiltros()">
            </div>

            <div class="card-body table-responsive p-0">
                <table class="table table-hover align-middle mb-0" id="tablaInternados">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-3">Cubículo</th>
                            <th>Mascota / Tipo</th>
                            <th>Motivo de Estadía</th>
                            <th>Dueño / Teléfono</th>
                            <th>Ingreso</th>
                            <th>Observaciones</th>
                            <th>Estado</th>
                            <th class="text-end pe-3">Acción</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (listaInternados != null && !listaInternados.isEmpty()) {
                            for (Internamiento in : listaInternados) {
                                boolean esInternado = "INTERNADO".equals(in.getEstado());
                                int idMascEncontrada = 0;
                                if (listaMascotas != null) {
                                    for (Mascota m : listaMascotas) {
                                        if (m.getNombre() != null && m.getNombre().equalsIgnoreCase(in.getNombreMascota())) {
                                            idMascEncontrada = m.getIdMascota();
                                            break;
                                        }
                                    }
                                }
                        %>
                        <tr class="fila-internado" data-estado="<%= in.getEstado() %>">
                            <td class="ps-3 fw-bold text-success"><%= in.getCubiculo() %></td>
                            <td>
                                <div class="d-flex align-items-center gap-2">
                                    <div>
                                        <span class="fw-bold d-block"><%= in.getNombreMascota() %></span>
                                        <small class="text-muted"><%= in.getTipoMascota() %></small>
                                    </div>
                                    <button type="button" class="btn btn-outline-success btn-sm py-0 px-2"
                                        onclick="verHistorialIn(<%= idMascEncontrada %>, <%= in.getIdInternamiento() %>, '<%= in.getNombreMascota() %>')">
                                        📋 Historia
                                    </button>
                                </div>
                            </td>
                            <td><%= in.getMotivoEstadia() %></td>
                            <td>
                                <% if (in.getDuenoNombre() != null && !in.getDuenoNombre().trim().isEmpty()) { %>
                                    <span class="fw-semibold d-block"><%= in.getDuenoNombre() %></span>
                                    <small class="text-muted">📞 <%= (in.getDuenoTelefono() != null && !in.getDuenoTelefono().isEmpty()) ? in.getDuenoTelefono() : "Sin teléfono" %></small>
                                <% } else { %>
                                    <span class="badge bg-info-subtle text-info border border-info-subtle">Sin dueño / En adopción</span>
                                <% } %>
                            </td>
                            <td class="small"><%= in.getFechaIngreso() %></td>
                            <td class="small text-muted"><%= (in.getObservaciones() != null && !in.getObservaciones().isEmpty()) ? in.getObservaciones() : "-" %></td>
                            <td>
                                <% if (esInternado) { %>
                                    <span class="badge bg-warning text-dark">INTERNADO</span>
                                <% } else { %>
                                    <span class="badge bg-success">DE ALTA</span>
                                <% } %>
                            </td>
                            <td class="text-end pe-3">
                                <% if (esInternado) { %>
                                    <a href="${pageContext.request.contextPath}/MascotaServlet?accion=alta&id=<%= in.getIdInternamiento() %>"
                                       class="btn btn-outline-success btn-sm fw-semibold"
                                       onclick="return confirm('¿Confirmar alta médica de <%= in.getNombreMascota() %>?')">
                                       ✔ Dar de Alta
                                    </a>
                                <% } else { %>
                                    <span class="text-muted small">Finalizado</span>
                                <% } %>
                            </td>
                        </tr>
                        <% } } else { %>
                        <tr><td colspan="8" class="text-center text-muted py-4">No hay pacientes registrados en Mascotas IN.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <!-- Modal Nuevo Ingreso a Cubículo -->
    <div class="modal fade" id="modalNuevoIngreso" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header bg-success text-white rounded-top-4">
                    <h5 class="modal-title fw-bold">+ Registrar Ingreso (Mascotas IN)</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="p-2 bg-light rounded-3 border mb-3">
                        <label class="form-label small fw-bold text-success mb-1">🔍 ¿Tiene dueño registrado? Buscar DNI (Opcional)</label>
                        <div class="input-group input-group-sm">
                            <input type="text" id="dniIngreso" class="form-control" maxlength="8" placeholder="DNI del dueño">
                            <button type="button" class="btn btn-success" onclick="buscarDuenoIngreso()">Buscar</button>
                            <button type="button" class="btn btn-outline-secondary" onclick="limpiarIngreso()">Sin dueño</button>
                        </div>
                        <div id="boxMascIngreso" class="mt-2 d-none">
                            <select id="cboMascIngreso" class="form-select form-select-sm" onchange="elegirMascIngreso()"></select>
                        </div>
                    </div>

                    <form action="${pageContext.request.contextPath}/MascotaServlet" method="post">
                        <input type="hidden" name="accion" value="registrar">
                        <div class="row g-2 mb-2">
                            <div class="col-4">
                                <label class="form-label small fw-semibold">Cubículo # *</label>
                                <input type="text" name="txtCubiculo" class="form-control form-control-sm" placeholder="Ej. C-01" required>
                            </div>
                            <div class="col-5">
                                <label class="form-label small fw-semibold">Mascota *</label>
                                <input type="text" name="txtNombreMascota" id="txtNombreMascotaIn" class="form-control form-control-sm" required>
                            </div>
                            <div class="col-3">
                                <label class="form-label small fw-semibold">Tipo *</label>
                                <select name="cboTipo" id="cboTipoIn" class="form-select form-select-sm">
                                    <option value="Perro">Perro</option>
                                    <option value="Gato">Gato</option>
                                    <option value="Ave">Ave</option>
                                    <option value="Conejo">Conejo</option>
                                    <option value="Otro">Otro</option>
                                </select>
                            </div>
                        </div>

                        <div class="row g-2 mb-2">
                            <div class="col-7">
                                <label class="form-label small fw-semibold">Motivo de Estadía *</label>
                                <input type="text" name="txtMotivo" class="form-control form-control-sm" placeholder="Ej. Post-operatorio / Adopción" required>
                            </div>
                            <div class="col-5">
                                <label class="form-label small fw-semibold">Fecha Ingreso *</label>
                                <input type="date" name="txtFechaIngreso" id="txtFechaIngresoIn" class="form-control form-control-sm" required>
                            </div>
                        </div>

                        <div class="row g-2 mb-2">
                            <div class="col-7">
                                <label class="form-label small fw-semibold">Dueño (Vacío si es adopción)</label>
                                <input type="text" name="txtDueno" id="txtDuenoIn" class="form-control form-control-sm" placeholder="Nombre del propietario">
                            </div>
                            <div class="col-5">
                                <label class="form-label small fw-semibold">Teléfono Dueño</label>
                                <input type="text" name="txtTelefono" id="txtTelefonoIn" class="form-control form-control-sm" placeholder="Ej. 987654321">
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Observaciones / Cuidados</label>
                            <textarea name="txtObservaciones" class="form-control form-control-sm" rows="2" placeholder="Medicamentos, dieta, comportamiento..."></textarea>
                        </div>

                        <button type="submit" class="btn btn-success w-100 fw-bold">Registrar Ingreso</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Historia Clínica / Evolución en Mascotas IN -->
    <div class="modal fade" id="modalHistorialIn" tabindex="-1">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header bg-success text-white rounded-top-4">
                    <h5 class="modal-title fw-bold">📋 Historia / Evolución: <span id="titMascotaHistIn"></span></h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <form action="${pageContext.request.contextPath}/MascotaServlet" method="post" class="p-3 bg-light rounded-3 border mb-3">
                        <input type="hidden" name="accion" value="registrarHistorial">
                        <input type="hidden" name="txtIdMascotaHist" id="txtIdMascotaHistIn" value="0">
                        <input type="hidden" name="txtIdInternamientoHist" id="txtIdInternamientoHistIn" value="0">
                        <div class="fw-bold text-success small text-uppercase mb-2">+ Anotar Evolución / Medicamento Administrado</div>
                        <div class="row g-2 mb-2">
                            <div class="col-4">
                                <label class="form-label small fw-semibold">Fecha *</label>
                                <input type="date" name="txtFechaHist" id="txtFechaHistIn" class="form-control form-control-sm" required>
                            </div>
                            <div class="col-3">
                                <label class="form-label small fw-semibold">Peso (kg)</label>
                                <input type="number" step="0.01" name="txtPesoHist" class="form-control form-control-sm" placeholder="0.0">
                            </div>
                            <div class="col-5">
                                <label class="form-label small fw-semibold">Motivo / Control *</label>
                                <input type="text" name="txtMotivoHist" class="form-control form-control-sm" placeholder="Ej. Curación atropello, suero..." required>
                            </div>
                        </div>
                        <div class="mb-2">
                            <label class="form-label small fw-semibold">Detalle / Medicación aplicada *</label>
                            <textarea name="txtTratamientoHist" class="form-control form-control-sm" rows="2" placeholder="Ej. Se aplicó analgésico, limpieza de herida..." required></textarea>
                        </div>
                        <button type="submit" class="btn btn-success btn-sm w-100 fw-bold">Guardar Evolución</button>
                    </form>

                    <div class="fw-bold text-success small text-uppercase mb-2">Registro de Atenciones</div>
                    <% if (listaHistoriales != null) {
                        for (Historial h : listaHistoriales) {
                            boolean esInternamiento = (h.getIdInternamiento() > 0);
                    %>
                    <div class="visita-in p-3 mb-2 border rounded-3 shadow-sm d-none <%= esInternamiento ? "border-danger bg-danger-subtle" : "bg-white" %>"
                         data-mascota-id="<%= h.getIdMascota() %>"
                         data-internamiento-id="<%= h.getIdInternamiento() %>">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <% if (esInternamiento) { %>
                                <span class="badge bg-danger">🏥 INTERNADO — Día: <%= h.getFecha() %></span>
                            <% } else { %>
                                <span class="badge bg-success">📅 Día: <%= h.getFecha() %></span>
                            <% } %>
                            <span class="small text-muted fw-semibold">Peso: <%= h.getPeso() %> kg</span>
                        </div>
                        <p class="mb-1 small"><strong>Motivo:</strong> <%= h.getMotivo() %></p>
                        <p class="mb-0 small text-dark"><strong>Se realizó:</strong> <%= h.getTratamiento() %></p>
                    </div>
                    <% } } %>
                    <p id="msgSinHistIn" class="text-muted small text-center py-3 mb-0 d-none">Aún no hay evoluciones registradas para este paciente.</p>
                </div>
            </div>
        </div>
    </div>
        <script>
        var estadoFiltroActual = 'TODOS';
        document.getElementById('txtFechaIngresoIn').value = new Date().toISOString().split('T')[0];

        function filtrarEstado(estado) {
            estadoFiltroActual = estado;
            document.getElementById('btnFiltroTodos').className = (estado === 'TODOS') ? 'btn btn-success fw-semibold' : 'btn btn-outline-success fw-semibold';
            document.getElementById('btnFiltroInternado').className = (estado === 'INTERNADO') ? 'btn btn-success fw-semibold' : 'btn btn-outline-success fw-semibold';
            document.getElementById('btnFiltroAlta').className = (estado === 'ALTA') ? 'btn btn-success fw-semibold' : 'btn btn-outline-success fw-semibold';
            aplicarFiltros();
        }

        function aplicarFiltros() {
            var texto = document.getElementById('buscadorInternados').value.toLowerCase();
            var filas = document.querySelectorAll('.fila-internado');
            filas.forEach(function(fila) {
                var est = fila.getAttribute('data-estado');
                var contenido = fila.textContent.toLowerCase();
                var cumpleEstado = (estadoFiltroActual === 'TODOS' || est === estadoFiltroActual);
                var cumpleTexto = contenido.indexOf(texto) > -1;
                fila.style.display = (cumpleEstado && cumpleTexto) ? '' : 'none';
            });
        }

        var clientesIn = [
            <% if (listaClientes != null) {
                for (Cliente cl : listaClientes) { %>
            { id: <%= cl.getIdCliente() %>, dni: '<%= cl.getDni() %>', nombre: '<%= cl.getNombres() %> <%= cl.getApellidos() %>', tel: '<%= cl.getTelefono() != null ? cl.getTelefono() : "" %>' },
            <% } } %>
        ];

        var mascotasIn = [
            <% if (listaMascotas != null) {
                for (Mascota m : listaMascotas) {
                    String t = (m.getTipo() != null && !m.getTipo().isEmpty()) ? m.getTipo() : "Perro"; %>
            { idCliente: <%= m.getIdCliente() %>, nombre: '<%= m.getNombre() %>', tipo: '<%= t %>' },
            <% } } %>
        ];

        function buscarDuenoIngreso() {
            var dni = document.getElementById('dniIngreso').value.trim();
            var enc = null;
            for (var i = 0; i < clientesIn.length; i++) {
                if (clientesIn[i].dni === dni) { enc = clientesIn[i]; break; }
            }
            var box = document.getElementById('boxMascIngreso');
            var cbo = document.getElementById('cboMascIngreso');
            if (enc) {
                document.getElementById('txtDuenoIn').value = enc.nombre;
                document.getElementById('txtTelefonoIn').value = enc.tel;
                cbo.innerHTML = '';
                var tiene = false;
                for (var j = 0; j < mascotasIn.length; j++) {
                    if (mascotasIn[j].idCliente === enc.id) {
                        var opt = document.createElement('option');
                        opt.value = mascotasIn[j].nombre;
                        opt.setAttribute('data-tipo', mascotasIn[j].tipo);
                        opt.textContent = mascotasIn[j].nombre + ' (' + mascotasIn[j].tipo + ')';
                        cbo.appendChild(opt);
                        tiene = true;
                    }
                }
                if (tiene) { box.classList.remove('d-none'); elegirMascIngreso(); }
                else { box.classList.add('d-none'); }
            } else {
                alert('No se encontró ese DNI en Clientes Pet.');
            }
        }

        function elegirMascIngreso() {
            var cbo = document.getElementById('cboMascIngreso');
            if (cbo.options.length > 0) {
                var sel = cbo.options[cbo.selectedIndex];
                document.getElementById('txtNombreMascotaIn').value = sel.value;
                document.getElementById('cboTipoIn').value = sel.getAttribute('data-tipo');
            }
        }

        function limpiarIngreso() {
            document.getElementById('dniIngreso').value = '';
            document.getElementById('txtDuenoIn').value = '';
            document.getElementById('txtTelefonoIn').value = '';
            document.getElementById('txtNombreMascotaIn').value = '';
            document.getElementById('boxMascIngreso').classList.add('d-none');
        }

        function verHistorialIn(idMascota, idInternamiento, nombreMascota) {
            document.getElementById('titMascotaHistIn').textContent = nombreMascota;
            document.getElementById('txtIdMascotaHistIn').value = idMascota;
            document.getElementById('txtIdInternamientoHistIn').value = idInternamiento;
            document.getElementById('txtFechaHistIn').value = new Date().toISOString().split('T')[0];

            var items = document.querySelectorAll('.visita-in');
            var count = 0;
            items.forEach(function(el) {
                var mId = parseInt(el.getAttribute('data-mascota-id')) || 0;
                var iId = parseInt(el.getAttribute('data-internamiento-id')) || 0;
                var coincide = (idMascota > 0 && mId === idMascota) || (idInternamiento > 0 && iId === idInternamiento);
                if (coincide) {
                    el.classList.remove('d-none');
                    count++;
                } else {
                    el.classList.add('d-none');
                }
            });
            var msg = document.getElementById('msgSinHistIn');
            if (count === 0) msg.classList.remove('d-none');
            else msg.classList.add('d-none');

            var modal = new bootstrap.Modal(document.getElementById('modalHistorialIn'));
            modal.show();
        }
    </script>
    <script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    