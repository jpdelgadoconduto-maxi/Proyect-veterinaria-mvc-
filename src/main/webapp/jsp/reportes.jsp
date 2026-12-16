<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.HashSet" %>
<%@ page import="modelo.Venta" %>
<%
    List<Venta> listaVentas = (List<Venta>) request.getAttribute("listaVentas");
    double sumaTotal = 0;
    int totalItems = 0;
    HashSet<Integer> ventasUnicas = new HashSet<>();

    if (listaVentas != null) {
        for (Venta v : listaVentas) {
            sumaTotal += (v.getPrecioUnitario() * v.getCantidad());
            totalItems += v.getCantidad();
            ventasUnicas.add(v.getIdVenta());
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Reportes de Ventas - Veterinaria Meregildo</title>
 <link href="${pageContext.request.contextPath}/css/bootstrap.min.css"
	rel="stylesheet">
    <style>
        @media print {
            .sidebar, .no-print { display: none !important; }
            .main-content { margin-left: 0 !important; padding: 0 !important; }
        }
    </style>
</head>
<body>

    <jsp:include page="/jsp/sidebar.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold mb-0">Reportes de Ventas</h2>
                <small class="text-muted">Control de ingresos, historial de comprobantes y movimientos de caja</small>
            </div>
            <button type="button" class="btn btn-success fw-bold no-print" onclick="window.print()">
                🖨️ Imprimir Reporte
            </button>
        </div>

        <!-- Tarjetas de Resumen (KPIs) -->
        <div class="row g-3 mb-4">
            <div class="col-md-4">
                <div class="card border-0 shadow-sm border-start border-success border-4">
                    <div class="card-body">
                        <div class="text-muted small fw-bold text-uppercase">Ingresos Totales</div>
                        <div class="fs-3 fw-bold text-success" id="kpiIngresos">S/ <%= String.format("%.2f", sumaTotal) %></div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card border-0 shadow-sm border-start border-primary border-4">
                    <div class="card-body">
                        <div class="text-muted small fw-bold text-uppercase">Comprobantes Emitidos</div>
                        <div class="fs-3 fw-bold text-dark" id="kpiVentas"><%= ventasUnicas.size() %></div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card border-0 shadow-sm border-start border-warning border-4">
                    <div class="card-body">
                        <div class="text-muted small fw-bold text-uppercase">Productos / Servicios Vendidos</div>
                        <div class="fs-3 fw-bold text-dark" id="kpiItems"><%= totalItems %></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Tabla de Historial con Filtros -->
        <div class="card shadow-sm border-0">
            <div class="card-header bg-white py-3">
                <div class="row g-2 align-items-center">
                    <div class="col-md-4">
                        <h6 class="mb-0 fw-bold text-success">Historial de Ventas Realizadas</h6>
                    </div>
                    <div class="col-md-4 no-print">
                        <input type="text" id="txtBuscarReporte" class="form-control form-control-sm" placeholder="🔍 Filtrar por cliente o producto..." onkeyup="filtrarReporte()">
                    </div>
                    <div class="col-md-3 no-print">
                        <input type="date" id="txtFechaReporte" class="form-control form-control-sm" onchange="filtrarReporte()">
                    </div>
                    <div class="col-md-1 no-print text-end">
                        <button type="button" class="btn btn-sm btn-outline-secondary w-100" onclick="limpiarFiltrosReporte()" title="Limpiar filtros">↺</button>
                    </div>
                </div>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th># Venta</th>
                                <th>Fecha y Hora</th>
                                <th>Cliente</th>
                                <th>Producto / Servicio</th>
                                <th class="text-center">Cant.</th>
                                <th class="text-end">P. Unitario</th>
                                <th class="text-end">Subtotal</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (listaVentas != null && !listaVentas.isEmpty()) {
                                for (Venta v : listaVentas) { 
                                    double subtotal = v.getPrecioUnitario() * v.getCantidad();
                                    String soloFecha = (v.getFecha() != null && v.getFecha().length() >= 10) ? v.getFecha().substring(0, 10) : "";
                            %>
                                <tr class="fila-reporte" 
                                    data-texto="<%= (v.getNombreCliente() + " " + v.getNombreServicio() + " #" + v.getIdVenta()).toLowerCase() %>"
                                    data-fecha="<%= soloFecha %>"
                                    data-venta="<%= v.getIdVenta() %>"
                                    data-cant="<%= v.getCantidad() %>"
                                    data-sub="<%= subtotal %>">
                                    <td class="fw-bold text-success">#<%= v.getIdVenta() %></td>
                                    <td class="small text-muted"><%= v.getFecha() %></td>
                                    <td class="fw-semibold"><%= v.getNombreCliente() %></td>
                                    <td><%= v.getNombreServicio() %></td>
                                    <td class="text-center"><span class="badge bg-light text-dark border"><%= v.getCantidad() %></span></td>
                                    <td class="text-end">S/ <%= String.format("%.2f", v.getPrecioUnitario()) %></td>
                                    <td class="text-end fw-bold text-success">S/ <%= String.format("%.2f", subtotal) %></td>
                                </tr>
                            <%  }
                            } else { %>
                                <tr>
                                    <td colspan="7" class="text-center text-muted py-4">Aún no hay ventas registradas.</td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script>
        function filtrarReporte() {
            const texto = document.getElementById('txtBuscarReporte').value.toLowerCase().trim();
            const fecha = document.getElementById('txtFechaReporte').value; // formato YYYY-MM-DD
            const filas = document.querySelectorAll('.fila-reporte');

            let totalFiltrado = 0;
            let itemsFiltrados = 0;
            let ventasSet = new Set();

            filas.forEach(fila => {
                const txtFila = fila.getAttribute('data-texto');
                const fechaFila = fila.getAttribute('data-fecha');

                const okTexto = txtFila.includes(texto);
                const okFecha = (fecha === "") || (fechaFila === fecha);

                if (okTexto && okFecha) {
                    fila.style.display = '';
                    totalFiltrado += parseFloat(fila.getAttribute('data-sub')) || 0;
                    itemsFiltrados += parseInt(fila.getAttribute('data-cant')) || 0;
                    ventasSet.add(fila.getAttribute('data-venta'));
                } else {
                    fila.style.display = 'none';
                }
            });

            document.getElementById('kpiIngresos').innerText = 'S/ ' + totalFiltrado.toFixed(2);
            document.getElementById('kpiVentas').innerText = ventasSet.size;
            document.getElementById('kpiItems').innerText = itemsFiltrados;
        }

        function limpiarFiltrosReporte() {
            document.getElementById('txtBuscarReporte').value = '';
            document.getElementById('txtFechaReporte').value = '';
            filtrarReporte();
        }
    </script>

</body>
</html>
