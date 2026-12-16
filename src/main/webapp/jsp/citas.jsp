<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, dao.ClienteDAO, dao.MascotaDAO, modelo.Usuario, modelo.Cliente, modelo.Mascota" %>
<%
    Usuario uLogueado = (Usuario) session.getAttribute("usuarioLogueado");
    if (uLogueado == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    String errorCita = (String) request.getAttribute("errorCita");
    String fechaPre = request.getParameter("fecha") != null ? request.getParameter("fecha") : "";
    String horaPre = request.getParameter("hora") != null ? request.getParameter("hora") : "";
    String[] horasTurno = {"09:00","10:00","11:00","12:00","13:00","14:00","15:00","16:00","17:00","18:00","19:00","20:00"};

    List<Cliente> listaClientes = new ClienteDAO().listar();
    List<Mascota> listaMascotas = new MascotaDAO().listar();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Citas Médicas - Veterinaria Meregildo</title>
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

    <%@ include file="sidebar.jsp" %>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold mb-0">Citas Médicas</h3>
                <p class="text-muted small mb-0">Horario de atención: 09:00 a. m. a 09:00 p. m. (12 turnos diarios)</p>
            </div>
        </div>

        <div class="row justify-content-center mt-3">
            <div class="col-md-7 col-lg-6">
                <% if (errorCita != null) { %>
                    <div class="alert alert-danger fw-semibold rounded-3 shadow-sm">
                        ⚠️ <%= errorCita %>
                    </div>
                <% } %>

                <div class="card shadow-sm border-0 rounded-4">
                    <div class="card-header bg-success text-white fw-bold py-3 rounded-top-4 text-center fs-5">
                        Agendar Nueva Cita
                    </div>
                    <div class="card-body p-4">

                        <!-- BUSCADOR RÁPIDO POR DNI -->
                        <div class="p-3 bg-light rounded-3 border mb-3">
                            <label class="form-label small fw-bold text-success mb-1">🔍 ¿Ya es cliente? Buscar por DNI</label>
                            <div class="input-group input-group-sm">
                                <input type="text" id="txtBuscarDni" class="form-control" maxlength="8" 
                                       oninput="this.value = this.value.replace(/[^0-9]/g, '')"
                                       placeholder="Ingrese DNI (8 dígitos)">
                                <button type="button" class="btn btn-success fw-semibold" onclick="buscarPorDni()">Buscar</button>
                                <button type="button" class="btn btn-outline-secondary" onclick="limpiarBusqueda()">Limpiar</button>
                            </div>
                            <small id="msgDni" class="d-block mt-1 text-muted">Si es cliente nuevo, llena los datos abajo directamente.</small>

                            <div id="boxMascotasCliente" class="mt-2 d-none">
                                <label class="form-label small fw-semibold mb-1">Seleccionar Mascota Registrada:</label>
                                <select id="cboMascotasEncontradas" class="form-select form-select-sm" onchange="elegirMascota()"></select>
                            </div>
                        </div>

                        <form action="${pageContext.request.contextPath}/CitaServlet" method="post">
                            <input type="hidden" name="accion" value="registrar">

                            <div class="mb-3">
                                <label class="form-label fw-semibold">Cliente (Propietario) *</label>
                                <input type="text" name="txtCliente" id="txtCliente" class="form-control" 
                                       pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ\s]{2,50}" 
                                       title="Solo se permiten letras y espacios (mínimo 2 caracteres)"
                                       placeholder="Nombres y apellidos del dueño" required>
                            </div>

                            <div class="row g-2 mb-3">
                                <div class="col-7">
                                    <label class="form-label fw-semibold">Nombre de Mascota *</label>
                                    <input type="text" name="txtMascota" id="txtMascota" class="form-control" 
                                           pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ\s]{2,40}" 
                                           title="Solo se permiten letras y espacios"
                                           placeholder="Ej. Firulais" required>
                                </div>
                                <div class="col-5">
                                    <label class="form-label fw-semibold">Tipo *</label>
                                    <select name="cboTipo" id="cboTipo" class="form-select" required>
                                        <option value="Perro">Perro</option>
                                        <option value="Gato">Gato</option>
                                        <option value="Ave">Ave</option>
                                        <option value="Hámster">Hámster</option>
                                        <option value="Conejo">Conejo</option>
                                        <option value="Otro">Otro</option>
                                    </select>
                                </div>
                            </div>

                            <div class="row g-2 mb-3">
                                <div class="col-7">
                                    <label class="form-label fw-semibold">Día *</label>
                                    <input type="date" name="txtFecha" class="form-control" min="2026-12-16" value="<%= fechaPre %>" required>
                                </div>
                                <div class="col-5">
                                    <label class="form-label fw-semibold">Hora (9am - 9pm) *</label>
                                    <select name="txtHora" class="form-select" required>
                                        <option value="">-- Elegir Hora --</option>
                                        <% for (String h : horasTurno) { %>
                                            <option value="<%= h %>" <%= h.equals(horaPre) ? "selected" : "" %>><%= h %></option>
                                        <% } %>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-semibold">Motivo (Consulta / Baño) *</label>
                                <textarea name="txtMotivo" class="form-control" rows="2" minlength="3" maxlength="150" placeholder="Ej. Consulta general, vacuna, baño..." required></textarea>
                            </div>

                            <button type="submit" class="btn btn-success w-100 fw-bold py-2">Guardar en Agenda</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script>
        var clientesBD = [
            <% if (listaClientes != null) {
                for (Cliente cl : listaClientes) { %>
            { id: <%= cl.getIdCliente() %>, dni: '<%= cl.getDni() %>', nombre: '<%= cl.getNombres() %> <%= cl.getApellidos() %>' },
            <% } } %>
        ];

        var mascotasBD = [
            <% if (listaMascotas != null) {
                for (Mascota m : listaMascotas) {
                    String tipoM = (m.getTipo() != null && !m.getTipo().isEmpty()) ? m.getTipo() : "Perro"; %>
            { idCliente: <%= m.getIdCliente() %>, nombre: '<%= m.getNombre() %>', tipo: '<%= tipoM %>' },
            <% } } %>
        ];

        function buscarPorDni() {
            var dni = document.getElementById('txtBuscarDni').value.trim();
            var msg = document.getElementById('msgDni');
            var boxMasc = document.getElementById('boxMascotasCliente');
            var cboMasc = document.getElementById('cboMascotasEncontradas');

            if (dni.length !== 8) {
                msg.className = 'd-block mt-1 text-danger fw-semibold';
                msg.textContent = '⚠️ El DNI debe tener exactamente 8 dígitos numéricos.';
                boxMasc.classList.add('d-none');
                return;
            }

            var encontrado = null;
            for (var i = 0; i < clientesBD.length; i++) {
                if (clientesBD[i].dni === dni) {
                    encontrado = clientesBD[i];
                    break;
                }
            }

            if (encontrado) {
                document.getElementById('txtCliente').value = encontrado.nombre;
                msg.className = 'd-block mt-1 text-success fw-semibold';
                msg.textContent = '✔ Cliente encontrado: ' + encontrado.nombre;

                cboMasc.innerHTML = '';
                var susMascotas = [];
                for (var j = 0; j < mascotasBD.length; j++) {
                    if (mascotasBD[j].idCliente === encontrado.id) {
                        susMascotas.push(mascotasBD[j]);
                    }
                }

                if (susMascotas.length > 0) {
                    boxMasc.classList.remove('d-none');
                    for (var k = 0; k < susMascotas.length; k++) {
                        var opt = document.createElement('option');
                        opt.value = susMascotas[k].nombre;
                        opt.setAttribute('data-tipo', susMascotas[k].tipo);
                        opt.textContent = susMascotas[k].nombre + ' (' + susMascotas[k].tipo + ')';
                        cboMasc.appendChild(opt);
                    }
                    elegirMascota();
                } else {
                    boxMasc.classList.add('d-none');
                }
            } else {
                msg.className = 'd-block mt-1 text-danger';
                msg.textContent = 'No se encontró ese DNI. Ingresa los datos manualmente abajo.';
                boxMasc.classList.add('d-none');
            }
        }

        function elegirMascota() {
            var cbo = document.getElementById('cboMascotasEncontradas');
            if (cbo.options.length > 0) {
                var sel = cbo.options[cbo.selectedIndex];
                document.getElementById('txtMascota').value = sel.value;
                document.getElementById('cboTipo').value = sel.getAttribute('data-tipo');
            }
        }

        function limpiarBusqueda() {
            document.getElementById('txtBuscarDni').value = '';
            document.getElementById('txtCliente').value = '';
            document.getElementById('txtMascota').value = '';
            document.getElementById('boxMascotasCliente').classList.add('d-none');
            document.getElementById('msgDni').className = 'd-block mt-1 text-muted';
            document.getElementById('msgDni').textContent = 'Si es cliente nuevo, llena los datos abajo directamente.';
        }
    </script>
    <script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    