<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="modelo.ServicioProducto" %>
<%
    List<ServicioProducto> listaItems = (List<ServicioProducto>) request.getAttribute("listaItems");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Inventario y Precios - Veterinaria Meregildo</title>
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

    <jsp:include page="/jsp/sidebar.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold mb-0">Inventario y Precios</h2>
                <small class="text-muted">Registra nuevos ítems, modifica precios, repón stock o elimina productos</small>
            </div>
        </div>

        <div class="row g-4">
            <!-- Panel Izquierdo: Listado General -->
            <div class="col-lg-8">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center gap-2">
                        <h6 class="mb-0 fw-bold text-success">Catálogo General</h6>
                        <input type="text" id="txtBuscarInv" class="form-control form-control-sm w-50" placeholder="🔍 Buscar producto, especie o categoría..." onkeyup="filtrarInventario()">
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive" style="max-height: 540px; overflow-y: auto;">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="table-light sticky-top">
                                    <tr>
                                        <th>Producto / Servicio</th>
                                        <th>Especie / Categoría</th>
                                        <th>Precio</th>
                                        <th>Stock</th>
                                        <th class="text-center">Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if (listaItems != null) {
                                        for (ServicioProducto item : listaItems) { %>
                                        <tr class="fila-inv" data-texto="<%= (item.getNombre() + " " + item.getEspecie() + " " + item.getCategoria()).toLowerCase() %>">
                                            <td class="fw-semibold"><%= item.getNombre() %></td>
                                            <td>
                                                <span class="badge bg-light text-dark border"><%= item.getEspecie() %></span>
                                                <small class="text-muted d-block"><%= item.getCategoria() %></small>
                                            </td>
                                            <td class="fw-bold text-success">S/ <%= String.format("%.2f", item.getPrecio()) %></td>
                                            <td>
                                                <% if ("PRODUCTO".equals(item.getTipo())) { %>
                                                    <span class="badge <%= item.getStock() > 5 ? "bg-secondary" : "bg-danger" %>"><%= item.getStock() %> unid.</span>
                                                <% } else { %>
                                                    <span class="badge bg-info text-dark">Servicio</span>
                                                <% } %>
                                            </td>
                                            <td class="text-center text-nowrap">
                                                <button type="button" class="btn btn-sm btn-outline-primary"
                                                        onclick="cargarEdicion('<%= item.getIdServProd() %>', '<%= item.getNombre().replace("'", "") %>', '<%= item.getTipo() %>', '<%= item.getEspecie() %>', '<%= item.getCategoria() %>', '<%= item.getPrecio() %>', '<%= item.getStock() %>')">
                                                    ✏️ Editar
                                                </button>
                                                <a href="${pageContext.request.contextPath}/VentaServlet?accion=eliminarItem&id=<%= item.getIdServProd() %>"
                                                   class="btn btn-sm btn-outline-danger"
                                                   onclick="return confirm('¿Seguro que deseas eliminar este producto o servicio?');">
                                                    🗑️
                                                </a>
                                            </td>
                                        </tr>
                                    <%  }
                                    } %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Panel Derecho: Formulario Registrar / Editar Precio y Stock -->
            <div class="col-lg-4">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-success text-white py-3 d-flex justify-content-between align-items-center">
                        <h6 class="mb-0 fw-bold" id="tituloForm">➕ Nuevo Producto / Servicio</h6>
                        <button type="button" class="btn btn-sm btn-outline-light" onclick="limpiarForm()">Limpiar</button>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/VentaServlet?accion=guardarItem" method="post">
                            <input type="hidden" name="txtIdServProd" id="txtIdServProd" value="0">

                            <div class="mb-2">
                                <label class="form-label small fw-bold mb-1">Nombre *</label>
                                <input type="text" name="txtNombre" id="txtNombre" class="form-control form-control-sm" required placeholder="Ej. Antipulgas Bravecto">
                            </div>

                            <div class="row g-2 mb-2">
                                <div class="col-6">
                                    <label class="form-label small fw-bold mb-1">Tipo *</label>
                                    <select name="cboTipo" id="cboTipo" class="form-select form-select-sm" onchange="ajustarStockServicio()">
                                        <option value="PRODUCTO">PRODUCTO</option>
                                        <option value="SERVICIO">SERVICIO</option>
                                    </select>
                                </div>
                                <div class="col-6">
                                    <label class="form-label small fw-bold mb-1">Especie *</label>
                                    <select name="cboEspecie" id="cboEspecie" class="form-select form-select-sm">
                                        <option value="TODOS">TODOS</option>
                                        <option value="PERROS">PERROS</option>
                                        <option value="GATOS">GATOS</option>
                                        <option value="AVES">AVES</option>
                                        <option value="CONEJOS">CONEJOS</option>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-2">
                                <label class="form-label small fw-bold mb-1">Categoría *</label>
                                <select name="cboCategoria" id="cboCategoria" class="form-select form-select-sm">
                                    <option value="ALIMENTOS">ALIMENTOS</option>
                                    <option value="MEDICAMENTOS">MEDICAMENTOS</option>
                                    <option value="ASEO">ASEO</option>
                                    <option value="ROPA Y ACCESORIOS">ROPA Y ACCESORIOS</option>
                                    <option value="SERVICIOS">SERVICIOS</option>
                                </select>
                            </div>

                            <div class="row g-2 mb-3">
                                <div class="col-6">
                                    <label class="form-label small fw-bold mb-1">Precio (S/) *</label>
                                    <input type="number" step="0.01" min="0" name="txtPrecio" id="txtPrecio" class="form-control form-control-sm" required placeholder="0.00">
                                </div>
                                <div class="col-6">
                                    <label class="form-label small fw-bold mb-1">Stock Actual *</label>
                                    <input type="number" min="0" name="txtStock" id="txtStock" class="form-control form-control-sm" required value="0">
                                </div>
                            </div>

                            <button type="submit" class="btn btn-success w-100 fw-bold">
                                💾 Guardar Cambios
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function cargarEdicion(id, nombre, tipo, especie, categoria, precio, stock) {
            document.getElementById('tituloForm').innerText = '✏️ Editando Ítem #' + id;
            document.getElementById('txtIdServProd').value = id;
            document.getElementById('txtNombre').value = nombre;
            document.getElementById('cboTipo').value = tipo;
            document.getElementById('cboEspecie').value = especie;
            document.getElementById('cboCategoria').value = categoria;
            document.getElementById('txtPrecio').value = precio;
            document.getElementById('txtStock').value = stock;
        }

        function limpiarForm() {
            document.getElementById('tituloForm').innerText = '➕ Nuevo Producto / Servicio';
            document.getElementById('txtIdServProd').value = '0';
            document.getElementById('txtNombre').value = '';
            document.getElementById('cboTipo').value = 'PRODUCTO';
            document.getElementById('cboEspecie').value = 'TODOS';
            document.getElementById('cboCategoria').value = 'ALIMENTOS';
            document.getElementById('txtPrecio').value = '';
            document.getElementById('txtStock').value = '0';
        }

        function ajustarStockServicio() {
            if (document.getElementById('cboTipo').value === 'SERVICIO') {
                document.getElementById('txtStock').value = '0';
                document.getElementById('cboCategoria').value = 'SERVICIOS';
            }
        }

        function filtrarInventario() {
            const texto = document.getElementById('txtBuscarInv').value.toLowerCase().trim();
            document.querySelectorAll('.fila-inv').forEach(fila => {
                const txt = fila.getAttribute('data-texto');
                fila.style.display = txt.includes(texto) ? '' : 'none';
            });
        }
    </script>

</body>
</html>
