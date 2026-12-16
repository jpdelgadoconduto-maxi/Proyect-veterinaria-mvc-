<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.List, modelo.Cliente, modelo.Mascota, modelo.Raza, modelo.Historial"%>
<%
    Cliente cEdit = (Cliente) request.getAttribute("clienteEditar");
    List<Cliente> lista = (List<Cliente>) request.getAttribute("listaClientes");
    List<Mascota> listaMascotas = (List<Mascota>) request.getAttribute("listaMascotas");
    List<Raza> listaRazas = (List<Raza>) request.getAttribute("listaRazas");
    List<Historial> listaHistoriales = (List<Historial>) request.getAttribute("listaHistoriales");

    Mascota mEdit = null;
    if (cEdit != null && listaMascotas != null) {
        for (Mascota m : listaMascotas) {
            if (m.getIdCliente() == cEdit.getIdCliente()) {
                mEdit = m;
                break;
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Cliente Pet - Veterinaria Meregildo</title>
<link href="${pageContext.request.contextPath}/css/bootstrap.min.css"
	rel="stylesheet">
<style>
.fila-cliente {
	cursor: pointer;
}
</style>
</head>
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

<body>

	<%@ include file="sidebar.jsp"%>

	<div class="main-content">
		<div class="d-flex justify-content-between align-items-center mb-4">
			<div>
				<h3 class="fw-bold mb-0">Cliente Pet</h3>
				<p class="text-muted small mb-0">Haz clic en un propietario para
					ver sus mascotas e historias clínicas</p>
			</div>
			<button type="button" class="btn btn-success fw-semibold"
				onclick="mostrarFormulario()">+ Nuevo Cliente Pet</button>
		</div>

		<div class="row g-4">
			<div class="col-lg-7">
				<div class="card shadow-sm border-0 rounded-4">
					<div
						class="card-header bg-white border-bottom py-3 d-flex justify-content-between align-items-center">
						<span class="fw-bold text-success">Lista de Propietarios</span> <input
							type="text" id="buscadorCliente"
							class="form-control form-control-sm w-50"
							placeholder="Buscar por DNI o nombre..." onkeyup="filtrarTabla()">
					</div>
					<div class="card-body table-responsive p-0">
						<table class="table table-hover align-middle mb-0"
							id="tablaClientes">
							<thead class="table-light">
								<tr>
									<th class="ps-3">DNI</th>
									<th>Propietario</th>
									<th>Mascotas</th>
									<th class="text-end pe-3">Acciones</th>
								</tr>
							</thead>
							<tbody>
								<% if (lista != null && !lista.isEmpty()) {
                                    for (Cliente c : lista) {
                                        int cantMasc = 0;
                                        if (listaMascotas != null) {
                                            for (Mascota m : listaMascotas) {
                                                if (m.getIdCliente() == c.getIdCliente()) cantMasc++;
                                            }
                                        }
                                %>
								<tr class="fila-cliente" data-id="<%= c.getIdCliente() %>"
									data-dni="<%= c.getDni() %>"
									data-nombre="<%= c.getNombres() %> <%= c.getApellidos() %>"
									data-telefono="<%= c.getTelefono() != null ? c.getTelefono() : "No registrado" %>"
									data-email="<%= c.getEmail() != null ? c.getEmail() : "No registrado" %>"
									data-direccion="<%= c.getDireccion() != null ? c.getDireccion() : "No registrada" %>"
									data-url-editar="${pageContext.request.contextPath}/ClienteServlet?accion=editar&id=<%= c.getIdCliente() %>"
									onclick="verDetalle(this)">
									<td class="ps-3 fw-semibold"><%= c.getDni() %></td>
									<td><%= c.getNombres() %> <%= c.getApellidos() %></td>
									<td><span
										class="badge bg-success-subtle text-success border border-success-subtle"><%= cantMasc %>
											mascota(s)</span></td>
									<td class="text-end pe-3" onclick="event.stopPropagation();">
										<a
										href="${pageContext.request.contextPath}/ClienteServlet?accion=editar&id=<%= c.getIdCliente() %>"
										class="btn btn-warning btn-sm">Editar</a> <a
										href="${pageContext.request.contextPath}/ClienteServlet?accion=eliminar&id=<%= c.getIdCliente() %>"
										class="btn btn-danger btn-sm"
										onclick="return confirm('¿Eliminar cliente?')">Eliminar</a>
									</td>
								</tr>
								<% } } else { %>
								<tr>
									<td colspan="4" class="text-center text-muted py-4">No hay
										clientes registrados.</td>
								</tr>
								<% } %>
							</tbody>
						</table>
					</div>
				</div>
			</div>
			<div class="col-lg-5">
				<div id="panelFormulario" class="card shadow-sm border-0 rounded-4">
					<div
						class="card-header bg-success text-white fw-bold py-3 rounded-top-4">
						<%= (cEdit != null) ? "Editar Cliente Pet" : "Nuevo Cliente Pet" %>
					</div>
					<div class="card-body p-4">
						<form action="${pageContext.request.contextPath}/ClienteServlet"
							method="post">
							<input type="hidden" name="accion"
								value="<%= (cEdit != null) ? "actualizar" : "registrar" %>">
							<% if (cEdit != null) { %>
							<input type="hidden" name="txtId"
								value="<%= cEdit.getIdCliente() %>"> <input
								type="hidden" name="txtIdMascota"
								value="<%= (mEdit != null) ? mEdit.getIdMascota() : 0 %>">
							<% } %>

							<div
								class="text-success fw-bold small text-uppercase mb-2 border-bottom pb-1">1.
								Datos del Propietario</div>
							<div class="row g-2 mb-2">
								<div class="col-5">
									<label class="form-label small fw-semibold">DNI *</label> <input
										type="text" name="txtDni" class="form-control form-control-sm"
										maxlength="8" pattern="[0-9]{8}"
										value="<%= (cEdit != null) ? cEdit.getDni() : "" %>" required>
								</div>
								<div class="col-7">
									<label class="form-label small fw-semibold">Teléfono *</label>
									<input type="text" name="txtTelefono"
										class="form-control form-control-sm" maxlength="9"
										pattern="9[0-9]{8}"
										value="<%= (cEdit != null) ? cEdit.getTelefono() : "" %>"
										required>
								</div>
							</div>
							<div class="row g-2 mb-2">
								<div class="col-6">
									<label class="form-label small fw-semibold">Nombres *</label> <input
										type="text" name="txtNombres"
										class="form-control form-control-sm"
										pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]+"
										value="<%= (cEdit != null) ? cEdit.getNombres() : "" %>"
										required>
								</div>
								<div class="col-6">
									<label class="form-label small fw-semibold">Apellidos *</label>
									<input type="text" name="txtApellidos"
										class="form-control form-control-sm"
										pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]+"
										value="<%= (cEdit != null) ? cEdit.getApellidos() : "" %>"
										required>
								</div>
							</div>
							<div class="row g-2 mb-3">
								<div class="col-6">
									<label class="form-label small fw-semibold">Email</label> <input
										type="email" name="txtEmail"
										class="form-control form-control-sm"
										value="<%= (cEdit != null && cEdit.getEmail() != null) ? cEdit.getEmail() : "" %>">
								</div>
								<div class="col-6">
									<label class="form-label small fw-semibold">Dirección</label> <input
										type="text" name="txtDireccion"
										class="form-control form-control-sm"
										value="<%= (cEdit != null && cEdit.getDireccion() != null) ? cEdit.getDireccion() : "" %>">
								</div>
							</div>

							<div
								class="text-success fw-bold small text-uppercase mb-2 border-bottom pb-1">2.
								Datos de la Mascota</div>
							<div class="row g-2 mb-2">
								<div class="col-5">
									<label class="form-label small fw-semibold">Tipo *</label> <select
										name="cboTipo" class="form-select form-select-sm" required>
										<option value="Perro"
											<%= (mEdit != null && "Perro".equals(mEdit.getTipo())) ? "selected" : "" %>>Perro</option>
										<option value="Gato"
											<%= (mEdit != null && "Gato".equals(mEdit.getTipo())) ? "selected" : "" %>>Gato</option>
										<option value="Ave"
											<%= (mEdit != null && "Ave".equals(mEdit.getTipo())) ? "selected" : "" %>>Ave</option>
										<option value="Hámster"
											<%= (mEdit != null && "Hámster".equals(mEdit.getTipo())) ? "selected" : "" %>>Hámster</option>
										<option value="Conejo"
											<%= (mEdit != null && "Conejo".equals(mEdit.getTipo())) ? "selected" : "" %>>Conejo</option>
										<option value="Otro"
											<%= (mEdit != null && "Otro".equals(mEdit.getTipo())) ? "selected" : "" %>>Otro</option>
									</select>
								</div>
								<div class="col-7">
									<label class="form-label small fw-semibold">Nombre
										Mascota *</label> <input type="text" name="txtNombreMascota"
										class="form-control form-control-sm"
										pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]+"
										value="<%= (mEdit != null && mEdit.getNombre() != null) ? mEdit.getNombre() : "" %>"
										required>
								</div>
							</div>

							<div class="row g-2 mb-2">
								<div class="col-6">
									<label class="form-label small fw-semibold">Raza</label> <select
										name="cboRaza" class="form-select form-select-sm">
										<option value="">-- Seleccione Raza --</option>
										<% if (listaRazas != null) {
                                            for (Raza r : listaRazas) {
                                                boolean selRaza = (mEdit != null && mEdit.getIdRaza() == r.getIdRaza()); %>
										<option value="<%= r.getIdRaza() %>"
											<%= selRaza ? "selected" : "" %>><%= r.getNombreEspecie() %>
											-
											<%= r.getNombre() %></option>
										<% } } %>
									</select>
								</div>
								<div class="col-6">
									<label class="form-label small fw-semibold">Sexo *</label> <select
										name="cboSexo" class="form-select form-select-sm" required>
										<option value="M"
											<%= (mEdit != null && "M".equals(mEdit.getSexo())) ? "selected" : "" %>>Macho</option>
										<option value="H"
											<%= (mEdit != null && "H".equals(mEdit.getSexo())) ? "selected" : "" %>>Hembra</option>
									</select>
								</div>
							</div>

							<div class="row g-2 mb-2">
								<div class="col-4">
									<label class="form-label small fw-semibold">F.
										Nacimiento</label> <input type="date" name="txtFechaNac"
										class="form-control form-control-sm"
										value="<%= (mEdit != null && mEdit.getFechaNacimiento() != null) ? mEdit.getFechaNacimiento() : "" %>">
								</div>
								<div class="col-4">
									<label class="form-label small fw-semibold">Edad *</label> <input
										type="text" name="txtEdad"
										class="form-control form-control-sm" placeholder="Ej. 2 años"
										value="<%= (mEdit != null && mEdit.getEdad() != null) ? mEdit.getEdad() : "" %>"
										required>
								</div>
								<div class="col-4">
									<label class="form-label small fw-semibold">Peso (kg) *</label>
									<input type="number" step="0.01" min="0.1" name="txtPeso"
										class="form-control form-control-sm"
										value="<%= (mEdit != null) ? mEdit.getPeso() : "" %>" required>
								</div>
							</div>

							<div class="row g-2 mb-2">
								<div class="col-12">
									<label class="form-label small fw-semibold">Color *</label> <input
										type="text" name="txtColor"
										class="form-control form-control-sm"
										value="<%= (mEdit != null && mEdit.getColor() != null) ? mEdit.getColor() : "" %>"
										required>
								</div>
							</div>

							<div class="mb-3">
								<label class="form-label small fw-semibold">Observación
									/ Motivo</label>
								<textarea name="txtObservacion"
									class="form-control form-control-sm" rows="2" maxlength="250"><%= (mEdit != null && mEdit.getObservacion() != null) ? mEdit.getObservacion() : "" %></textarea>
							</div>

							<button type="submit" class="btn btn-success w-100 fw-bold"><%= (cEdit != null) ? "Actualizar Cliente Pet" : "Guardar Cliente Pet" %></button>
							<% if (cEdit != null) { %>
							<a
								href="${pageContext.request.contextPath}/ClienteServlet?accion=listar"
								class="btn btn-secondary w-100 mt-2">Cancelar</a>
							<% } %>
						</form>
					</div>
				</div>
				<div id="panelDetalle"
					class="card shadow-sm border-0 rounded-4 d-none">
					<div
						class="card-header bg-success text-white fw-bold py-3 rounded-top-4 d-flex justify-content-between align-items-center">
						<span>Expediente Cliente Pet</span>
						<button type="button"
							class="btn btn-light btn-sm text-success fw-semibold"
							onclick="mostrarFormulario()">+ Nuevo</button>
					</div>
					<div class="card-body p-4">
						<h5 id="detNombre" class="fw-bold mb-1"></h5>
						<span
							class="badge bg-success-subtle text-success border border-success-subtle mb-2">DNI:
							<span id="detDni"></span>
						</span>
						<p class="small mb-1 text-muted">
							Tel: <strong id="detTelefono" class="text-dark"></strong> |
							Correo: <strong id="detEmail" class="text-dark"></strong>
						</p>
						<p class="small mb-3 text-muted">
							Dir: <strong id="detDireccion" class="text-dark"></strong>
						</p>

						<div
							class="d-flex justify-content-between align-items-center border-top pt-3 mb-2">
							<span class="fw-bold text-success small text-uppercase">Mascotas
								Registradas</span>
							<button type="button" class="btn btn-outline-success btn-sm py-0"
								onclick="toggleFormExtra()">+ Añadir Mascota</button>
						</div>

						<div id="formExtraMascota"
							class="p-3 bg-light rounded-3 border mb-3 d-none">
							<form action="${pageContext.request.contextPath}/ClienteServlet"
								method="post">
								<input type="hidden" name="accion" value="agregarMascota">
								<input type="hidden" name="txtIdCliente"
									id="inputIdClienteExtra">
								<div class="row g-2 mb-2">
									<div class="col-5">
										<select name="cboTipo" class="form-select form-select-sm"
											required><option value="Perro">Perro</option>
											<option value="Gato">Gato</option>
											<option value="Ave">Ave</option>
											<option value="Hámster">Hámster</option>
											<option value="Conejo">Conejo</option></select>
									</div>
									<div class="col-7">
										<input type="text" name="txtNombreMascota"
											class="form-control form-control-sm"
											placeholder="Nombre mascota *" required>
									</div>
								</div>
								<div class="row g-2 mb-2">
									<div class="col-4">
										<input type="text" name="txtEdad"
											class="form-control form-control-sm" placeholder="Edad *"
											required>
									</div>
									<div class="col-4">
										<input type="number" step="0.01" min="0.1" name="txtPeso"
											class="form-control form-control-sm" placeholder="Peso kg *"
											required>
									</div>
									<div class="col-4">
										<input type="text" name="txtColor"
											class="form-control form-control-sm" placeholder="Color *"
											required>
									</div>
								</div>
								<input type="text" name="txtObservacion"
									class="form-control form-control-sm mb-2"
									placeholder="Observación / Motivo">
								<button type="submit"
									class="btn btn-success btn-sm w-100 fw-semibold">Guardar
									Mascota</button>
							</form>
						</div>

						<div id="listaMascotasCliente" class="mb-3">
							<% if (listaMascotas != null) {
                                for (Mascota m : listaMascotas) { %>
							<div
								class="item-mascota-cliente p-2 mb-2 bg-light rounded-3 border d-none"
								data-cliente-id="<%= m.getIdCliente() %>">
								<div class="d-flex justify-content-between align-items-start">
									<div>
										<p class="mb-0 fw-bold"><%= m.getNombre() %>
											(<%= m.getTipo() != null ? m.getTipo() : "Mascota" %>) -
											<%= m.getPeso() %>
											kg
										</p>
										<p class="mb-0 small text-muted">
											Edad:
											<%= m.getEdad() != null ? m.getEdad() : "-" %>
											| Color:
											<%= m.getColor() != null ? m.getColor() : "-" %></p>
										<p class="mb-0 small text-success">
											Obs:
											<%= (m.getObservacion() != null && !m.getObservacion().isEmpty()) ? m.getObservacion() : "Sin observaciones" %></p>
											                                        <p class="mb-0 small text-secondary">📅 Con nosotros desde: <strong><%= m.getFechaRegistro() != null ? m.getFechaRegistro() : "-" %></strong></p>
											
									</div>
									<button type="button"
										class="btn btn-success btn-sm fw-semibold"
										onclick="abrirHistorial(<%= m.getIdMascota() %>, '<%= m.getNombre() %>', <%= m.getPeso() %>)">
										📋 Historia</button>
								</div>
							</div>
							<% } } %>
							<p id="sinMascotasMsg"
								class="text-muted small text-center py-2 mb-0 d-none">Este
								propietario aún no tiene mascotas registradas.</p>
						</div>

						<div class="d-flex gap-2">
							<a id="btnDetalleEditar" href="#"
								class="btn btn-warning w-50 fw-semibold">Editar Dueño</a>
							<button type="button" class="btn btn-secondary w-50"
								onclick="mostrarFormulario()">Cerrar Ficha</button>
						</div>
					</div>
				</div>
			</div>
		</div>


	<!-- Modal Historia Clínica por Mascota -->
	<div class="modal fade" id="modalHistorial" tabindex="-1">
		<div
			class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
			<div class="modal-content rounded-4 border-0 shadow">
				<div class="modal-header bg-success text-white rounded-top-4">
					<h5 class="modal-title fw-bold">
						📋 Historia Clínica: <span id="histNombreMascota"></span>
					</h5>
					<button type="button" class="btn-close btn-close-white"
						data-bs-dismiss="modal"></button>
				</div>
				<div class="modal-body p-4">
					<form action="${pageContext.request.contextPath}/ClienteServlet"
						method="post" class="p-3 bg-light rounded-3 border mb-4">
						<input type="hidden" name="accion" id="accionHist"
							value="registrarHistorial"> <input type="hidden"
							name="txtIdHistorial" id="txtIdHistorial" value="0"> <input
							type="hidden" name="txtIdMascotaHist" id="txtIdMascotaHist">

						<div
							class="d-flex justify-content-between align-items-center mb-2">
							<span id="tituloFormHist"
								class="fw-bold text-success small text-uppercase">+
								Registrar Nueva Atención Médica</span>
							<button type="button" id="btnCancelarEdicionHist"
								class="btn btn-outline-secondary btn-sm py-0 d-none"
								onclick="resetFormHistorial()">Cancelar edición</button>
						</div>

						<div class="row g-2 mb-2">
							<div class="col-4">
								<label class="form-label small fw-semibold">Fecha *</label> <input
									type="date" name="txtFechaHist" id="txtFechaHist"
									class="form-control form-control-sm" required>
							</div>
							<div class="col-3">
								<label class="form-label small fw-semibold">Peso (kg)</label> <input
									type="number" step="0.01" name="txtPesoHist" id="txtPesoHist"
									class="form-control form-control-sm">
							</div>
							<div class="col-5">
								<label class="form-label small fw-semibold">Motivo de
									visita *</label> <input type="text" name="txtMotivoHist"
									id="txtMotivoHist" class="form-control form-control-sm"
									placeholder="Ej. Baño, dolor de oído..." required>
							</div>
						</div>
						<div class="mb-2">
							<label class="form-label small fw-semibold">Resumen /
								Procedimiento realizado *</label>
							<textarea name="txtTratamientoHist" id="txtTratamientoHist"
								class="form-control form-control-sm" rows="2"
								placeholder="Ej. Se cortó uñas, limpieza de oído, se aplicó medicamento..."
								required></textarea>
						</div>
						<button type="submit" id="btnGuardarHist"
							class="btn btn-success btn-sm w-100 fw-bold">Guardar en
							Historia Clínica</button>
					</form>

					<div class="fw-bold text-success small text-uppercase mb-2">Resumen
						de Atenciones Anteriores</div>
					<div id="contenedorVisitas">
						<% if (listaHistoriales != null) {
                            for (Historial h : listaHistoriales) {
                                boolean esInternamiento = (h.getIdInternamiento() > 0);
                                String motSafe = (h.getMotivo() != null) ? h.getMotivo().replace("'", "\\'").replace("\r", "").replace("\n", " ") : "";
                                String tratSafe = (h.getTratamiento() != null) ? h.getTratamiento().replace("'", "\\'").replace("\r", "").replace("\n", " ") : "";
                        %>
						<div
							class="item-visita p-3 mb-2 border rounded-3 shadow-sm d-none <%= esInternamiento ? "border-danger bg-danger-subtle" : "bg-white" %>"
							data-mascota-id="<%= h.getIdMascota() %>">
							<div
								class="d-flex justify-content-between align-items-center mb-1">
								<div>
									<% if (esInternamiento) { %>
									<span class="badge bg-danger">🏥 INTERNADO — Día: <%= h.getFecha() %></span>
									<% } else { %>
									<span class="badge bg-success">📅 Día: <%= h.getFecha() %></span>
									<% } %>
									<span class="small text-muted fw-semibold ms-2">Peso: <%= h.getPeso() %>
										kg
									</span>
								</div>
								<button type="button"
									class="btn btn-warning btn-sm py-0 fw-semibold"
									onclick="editarVisita(<%= h.getIdHistorial() %>, '<%= h.getFecha() %>', <%= h.getPeso() %>, '<%= motSafe %>', '<%= tratSafe %>')">
									✏️ Editar</button>
							</div>
							<p class="mb-1 small">
								<strong>Motivo:</strong>
								<%= h.getMotivo() %></p>
							<p class="mb-0 small text-dark">
								<strong>Se realizó:</strong>
								<%= h.getTratamiento() %></p>
						</div>
						<% } } %>
						<p id="sinHistorialMsg"
							class="text-muted small text-center py-3 mb-0 d-none">Esta
							mascota aún no tiene atenciones registradas en su historia.</p>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script>
        var pesoBaseMascota = 0;

        function resetFormHistorial() {
            document.getElementById('accionHist').value = 'registrarHistorial';
            document.getElementById('txtIdHistorial').value = '0';
            document.getElementById('tituloFormHist').textContent = '+ Registrar Nueva Atención Médica';
            document.getElementById('tituloFormHist').className = 'fw-bold text-success small text-uppercase';
            document.getElementById('btnGuardarHist').textContent = 'Guardar en Historia Clínica';
            document.getElementById('btnGuardarHist').className = 'btn btn-success btn-sm w-100 fw-bold';
            document.getElementById('btnCancelarEdicionHist').classList.add('d-none');

            var hoy = new Date().toISOString().split('T')[0];
            document.getElementById('txtFechaHist').value = hoy;
            document.getElementById('txtPesoHist').value = pesoBaseMascota;
            document.getElementById('txtMotivoHist').value = '';
            document.getElementById('txtTratamientoHist').value = '';
        }

        function editarVisita(idHist, fecha, peso, motivo, tratamiento) {
            document.getElementById('accionHist').value = 'actualizarHistorial';
            document.getElementById('txtIdHistorial').value = idHist;
            document.getElementById('txtFechaHist').value = fecha;
            document.getElementById('txtPesoHist').value = peso;
            document.getElementById('txtMotivoHist').value = motivo;
            document.getElementById('txtTratamientoHist').value = tratamiento;

            document.getElementById('tituloFormHist').textContent = '✏️ Editando Atención del ' + fecha;
            document.getElementById('tituloFormHist').className = 'fw-bold text-warning small text-uppercase';
            document.getElementById('btnGuardarHist').textContent = 'Actualizar Atención';
            document.getElementById('btnGuardarHist').className = 'btn btn-warning btn-sm w-100 fw-bold';
            document.getElementById('btnCancelarEdicionHist').classList.remove('d-none');
        }

        function abrirHistorial(idMascota, nombreMascota, pesoActual) {
            pesoBaseMascota = pesoActual;
            document.getElementById('histNombreMascota').textContent = nombreMascota;
            document.getElementById('txtIdMascotaHist').value = idMascota;
            resetFormHistorial();

            var items = document.querySelectorAll('.item-visita');
            var count = 0;
            items.forEach(function(el) {
                if (el.getAttribute('data-mascota-id') == idMascota) {
                    el.classList.remove('d-none');
                    count++;
                } else {
                    el.classList.add('d-none');
                }
            });

            var sinMsg = document.getElementById('sinHistorialMsg');
            if (count === 0) sinMsg.classList.remove('d-none');
            else sinMsg.classList.add('d-none');

            var modal = new bootstrap.Modal(document.getElementById('modalHistorial'));
            modal.show();
        }
    </script>
	<script
		src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
	<script src="${pageContext.request.contextPath}/js/clientes.js"></script>
</body>
</html>
