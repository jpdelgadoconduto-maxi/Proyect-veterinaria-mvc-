S<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.List, dao.CitaDAO, modelo.Usuario, modelo.Cita"%>
<%
Usuario u = (Usuario) session.getAttribute("usuarioLogueado");
if (u == null) {
	response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
	return;
}
List<Cita> listaCitas = new CitaDAO().listar();
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Panel Principal - Veterinaria Meregildo</title>
<link href="${pageContext.request.contextPath}/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f4f7f5;
	font-family: 'Segoe UI', sans-serif;
	margin: 0;
}

.sidebar {
	position: fixed;
	top: 0;
	left: 0;
	width: 250px;
	height: 100vh;
	background-color: #198754 !important;
	color: #ffffff;
	display: flex;
	flex-direction: column;
}

.sidebar-brand {
	padding: 1.4rem;
	font-size: 1.2rem;
	font-weight: 700;
	color: #ffffff;
	text-decoration: none;
	border-bottom: 1px solid rgba(255, 255, 255, 0.2);
}

.sidebar-menu {
	padding: 1rem 0.75rem;
	flex-grow: 1;
}

.sidebar-link {
	display: block;
	padding: 0.75rem 1rem;
	color: #ffffff;
	text-decoration: none;
	border-radius: 8px;
	margin-bottom: 6px;
	font-weight: 500;
}

.sidebar-link:hover, .sidebar-link.active {
	background-color: rgba(255, 255, 255, 0.22);
	color: #ffffff;
}

.sidebar-footer {
	padding: 1rem;
	border-top: 1px solid rgba(255, 255, 255, 0.2);
}

.main-content {
	margin-left: 250px;
	padding: 2rem;
}

.calendar-grid {
	display: grid;
	grid-template-columns: repeat(7, 1fr);
	border-top: 1px solid #dee2e6;
	border-left: 1px solid #dee2e6;
}

.calendar-header {
	background: #f8faf9;
	padding: 10px;
	text-align: center;
	font-weight: 700;
	font-size: 0.85rem;
	color: #198754;
	border-right: 1px solid #dee2e6;
	border-bottom: 1px solid #dee2e6;
}

.calendar-day {
	min-height: 100px;
	padding: 8px;
	border-right: 1px solid #dee2e6;
	border-bottom: 1px solid #dee2e6;
	background: #fff;
}

.calendar-day.today {
	background: #e8f5ee;
}

.badge-cita {
	display: block;
	font-size: 0.75rem;
	padding: 3px 6px;
	border-radius: 5px;
	margin-top: 4px;
	background: #d1e7dd;
	color: #0f5132;
	border-left: 3px solid #198754;
}

.badge-cita {
	cursor: pointer;
}

.badge-pendiente {
	background: #fff3cd;
	color: #664d03;
	border-left: 3px solid #ffc107;
}

.badge-atendida {
	background: #d1e7dd;
	color: #0f5132;
	border-left: 3px solid #198754;
}

.badge-cancelada {
	background: #f8d7da;
	color: #842029;
	border-left: 3px solid #dc3545;
	text-decoration: line-through;
}
</style>


</head>
<body>

	<div class="sidebar shadow">
		<a href="${pageContext.request.contextPath}/jsp/principal.jsp"
			class="sidebar-brand">🐾 Veterinaria Meregildo</a>

		<div class="sidebar-menu">
			<a href="${pageContext.request.contextPath}/jsp/principal.jsp"
				class="sidebar-link active">📅 Inicio / Agenda</a> <small
				class="text-uppercase text-white-50 px-3 mt-3 mb-1 d-block"
				style="font-size: 0.9rem;">Atención Clínica</small> <a
				href="${pageContext.request.contextPath}/ClienteServlet?accion=listar"
				class="sidebar-link">👥 Clientes Pet</a> <a
				href="${pageContext.request.contextPath}/MascotaServlet?accion=listar"
				class="sidebar-link">🐶 Mascotas In</a> <a
				href="${pageContext.request.contextPath}/CitaServlet?accion=listar"
				class="sidebar-link">🩺 Citas Médicas</a> <small
				class="text-uppercase text-white-50 px-3 mt-3 mb-1 d-block"
			        <small class="text-uppercase text-white-50 px-3 mt-3 mb-1 d-block" style="font-size: 0.7rem;">Tienda y Caja</small>
        <a href="${pageContext.request.contextPath}/VentaServlet?accion=listar" class="sidebar-link">📦 Productos / Ventas</a>

        <% 
            modelo.Usuario uMenu = (modelo.Usuario) session.getAttribute("usuarioLogueado");
            if (uMenu != null && "Administrador".equalsIgnoreCase(uMenu.getRol())) { 
        %>
            <a href="${pageContext.request.contextPath}/VentaServlet?accion=reportes" class="sidebar-link">📊 Reportes</a>
            <a href="${pageContext.request.contextPath}/VentaServlet?accion=inventario" class="sidebar-link">📋 Inventario / Precios</a>
        <% } %>
			
				
		</div>

		<div
			class="sidebar-footer d-flex justify-content-between align-items-center">
			<div>
				<div class="fw-bold small"><%=u.getUsername()%></div>
				<span class="badge bg-info text-dark"><%=u.getRol()%></span>
			</div>
			<a
				href="${pageContext.request.contextPath}/UsuarioServlet?accion=cerrar"
				class="btn btn-outline-light btn-sm">Salir</a>
		</div>
	</div>

	<div class="main-content">
		<div class="d-flex justify-content-between align-items-center mb-4">
			<div>
				<h3 class="fw-bold mb-0">Agenda de Citas Veterinarias</h3>
				<p class="text-muted small mb-0">
					Bienvenido, <strong><%=u.getUsername()%></strong> — Vista general
					del calendario
				</p>
			</div>
			<a
				href="${pageContext.request.contextPath}/CitaServlet?accion=listar"
				class="btn btn-success fw-semibold">+ Nueva Cita</a>
		</div>

		<div class="card shadow-sm border-0 rounded-4 p-4">
			<div
				class="d-flex flex-wrap justify-content-between align-items-center mb-3 gap-2">
				<div class="btn-group">
					<button type="button" class="btn btn-outline-secondary btn-sm"
						onclick="moverFecha(-1)">◀ Anterior</button>
					<button type="button" class="btn btn-outline-secondary btn-sm"
						onclick="irHoy()">Hoy</button>
					<button type="button" class="btn btn-outline-secondary btn-sm"
						onclick="moverFecha(1)">Siguiente ▶</button>
				</div>
				<h5 id="tituloFecha" class="fw-bold text-capitalize mb-0"></h5>
				<div class="btn-group">
					<button type="button" id="btnMes" class="btn btn-success btn-sm"
						onclick="cambiarVista('mes')">Mes</button>
					<button type="button" id="btnSemana"
						class="btn btn-outline-success btn-sm"
						onclick="cambiarVista('semana')">Semana</button>
					<button type="button" id="btnDia"
						class="btn btn-outline-success btn-sm"
						onclick="cambiarVista('dia')">Día</button>
				</div>
			</div>

			<div id="zonaCalendario"></div>
			<!-- Modal Detalle y Acciones de Cita -->
			<div class="modal fade" id="modalCita" tabindex="-1">
				<div class="modal-dialog modal-dialog-centered">
					<div class="modal-content rounded-4 border-0 shadow">
						<div class="modal-header bg-success text-white rounded-top-4">
							<h5 class="modal-title fw-bold">Gestionar Cita</h5>
							<button type="button" class="btn-close btn-close-white"
								data-bs-dismiss="modal"></button>
						</div>
						<div class="modal-body p-4">
							<p class="mb-1">
								<strong>Paciente:</strong> <span id="mMascota"></span> (<span
									id="mTipo"></span>)
							</p>
							<p class="mb-1">
								<strong>Propietario:</strong> <span id="mCliente"></span>
							</p>
							<p class="mb-1">
								<strong>Fecha y Hora:</strong> <span id="mFechaHora"></span>
							</p>
							<p class="mb-2">
								<strong>Motivo:</strong> <span id="mMotivo"></span>
							</p>
							<p class="mb-3">
								<strong>Estado actual:</strong> <span id="mEstado"
									class="badge bg-secondary"></span>
							</p>

							<div class="d-flex gap-2 mb-3">
								<a id="btnVino" href="#"
									class="btn btn-success btn-sm w-50 fw-semibold">✔ Vino
									(Atendida)</a> <a id="btnNoVino" href="#"
									class="btn btn-danger btn-sm w-50 fw-semibold">✖ No vino /
									Cancelar</a>
							</div>

							<form action="${pageContext.request.contextPath}/CitaServlet"
								method="post" class="p-3 bg-light rounded-3 border mb-3">
								<input type="hidden" name="accion" value="reagendar"> <input
									type="hidden" name="txtIdCita" id="txtIdCitaReagendar">
								<label class="form-label small fw-bold text-success mb-1">📅
									Reagendar Cita</label>
								<div class="row g-2">
									<div class="col-6">
										<input type="date" name="txtNuevaFecha" id="txtNuevaFecha"
											class="form-control form-control-sm" required>
									</div>
									<div class="col-6">
										<select name="txtNuevaHora" id="txtNuevaHora"
											class="form-select form-select-sm" required>
											<option value="09:00">09:00</option>
											<option value="10:00">10:00</option>
											<option value="11:00">11:00</option>
											<option value="12:00">12:00</option>
											<option value="13:00">13:00</option>
											<option value="14:00">14:00</option>
											<option value="15:00">15:00</option>
											<option value="16:00">16:00</option>
											<option value="17:00">17:00</option>
											<option value="18:00">18:00</option>
											<option value="19:00">19:00</option>
											<option value="20:00">20:00</option>
										</select>
									</div>

								</div>
								<button type="submit"
									class="btn btn-warning btn-sm w-100 fw-semibold mt-2">Guardar
									Nueva Fecha</button>
							</form>

							<div class="text-end">
								<a id="btnEliminarCita" href="#"
									class="btn btn-outline-danger btn-sm"
									onclick="return confirm('¿Eliminar esta cita?')">🗑
									Eliminar Cita</a>
							</div>
						</div>
					</div>
				</div>
			</div>

		</div>
	</div>

	<script>
    var rutaBase = '${pageContext.request.contextPath}';
    var citasReales = [
        <% if (listaCitas != null) {
            for (Cita c : listaCitas) {
                String horaCorta = (c.getHora() != null && c.getHora().length() >= 5)
                    ? c.getHora().substring(0, 5)
                    : c.getHora();
                String nombreM = (c.getMascotaNombre() != null) ? c.getMascotaNombre().replace("'", "") : "Mascota";
                String clienteC = (c.getClienteNombre() != null) ? c.getClienteNombre().replace("'", "") : "Cliente";
                String tipoM = (c.getTipoMascota() != null) ? c.getTipoMascota() : "Mascota";
                String motivoC = (c.getMotivo() != null) ? c.getMotivo().replace("'", "") : "Cita";
                String estadoC = (c.getEstado() != null) ? c.getEstado().toUpperCase() : "PENDIENTE";

                String iconoC = "📅 ";
                if ("ATENDIDA".equals(estadoC)) {
                    iconoC = "✓ ";
                } else if ("CANCELADA".equals(estadoC) || "NO VINO".equals(estadoC)) {
                    iconoC = "✕ ";
                } else if ("REAGENDADA".equals(estadoC)) {
                    iconoC = "🕒 ";
                }
        %>
        {
            id: <%= c.getIdCita() %>,
            fecha: '<%= c.getFecha() %>',
            hora: '<%= horaCorta %>',
            mascota: '<%= nombreM %>',
            cliente: '<%= clienteC %>',
            tipo: '<%= tipoM %>',
            motivo: '<%= motivoC %>',
            estado: '<%= estadoC %>',
            texto: '<%= iconoC %><%= horaCorta %> <%= nombreM %> (<%= motivoC %>)'
        },
        <%  }
        } %>
    ];

    </script>
	<script
		src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
	<script src="${pageContext.request.contextPath}/js/calendario.js?v=4"></script>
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

</body>
</html>
