<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="modelo.ServicioProducto" %>
<%@ page import="modelo.Cliente" %>
<%@ page import="modelo.Mascota" %>
<%
    List<ServicioProducto> listaItems = (List<ServicioProducto>) request.getAttribute("listaItems");
    List<Cliente> listaClientes = (List<Cliente>) request.getAttribute("listaClientes");
    List<Mascota> listaMascotas = (List<Mascota>) request.getAttribute("listaMascotas");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Productos y Ventas - Veterinaria Meregildo</title>
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css"
	rel="stylesheet">
    <%@ include file="sidebar.jsp"%>
    
    <style>
        .especie-card { cursor: pointer; transition: all 0.2s; border: 2px solid #e9ecef; background: #fff; border-radius: 12px; }
        .especie-card:hover { transform: translateY(-2px); border-color: #198754; }
        .especie-card.active { background-color: #198754; color: #fff; border-color: #198754; box-shadow: 0 4px 10px rgba(25,135,84,0.25); }
        .cat-pill { cursor: pointer; border-radius: 20px; font-size: 0.85rem; padding: 0.4rem 0.9rem; border: 1px solid #198754; color: #198754; background: #fff; transition: all 0.2s; }
        .cat-pill:hover, .cat-pill.active { background-color: #198754; color: #fff; }
    </style>
</head>
<body>

    <jsp:include page="/jsp/sidebar.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <div>
                <h2 class="fw-bold mb-0">Productos / Ventas</h2>
                <small class="text-muted">Filtra por mascota o categoría y agrega varios ítems a la misma venta</small>
            </div>
        </div>

        <!-- NIVEL 1: Tarjetas de Especie -->
        <div class="row g-2 mb-3">
            <div class="col">
                <div class="especie-card active text-center p-2" onclick="filtrarEspecie('TODOS', this)">
                    <div class="fs-4">🐾</div>
                    <div class="fw-bold small">Todos</div>
                </div>
            </div>
            <div class="col">
                <div class="especie-card text-center p-2" onclick="filtrarEspecie('PERROS', this)">
                    <div class="fs-4">🐶</div>
                    <div class="fw-bold small">Perros</div>
                </div>
            </div>
            <div class="col">
                <div class="especie-card text-center p-2" onclick="filtrarEspecie('GATOS', this)">
                    <div class="fs-4">🐱</div>
                    <div class="fw-bold small">Gatos</div>
                </div>
            </div>
            <div class="col">
                <div class="especie-card text-center p-2" onclick="filtrarEspecie('AVES', this)">
                    <div class="fs-4">🐦</div>
                    <div class="fw-bold small">Aves</div>
                </div>
            </div>
            <div class="col">
                <div class="especie-card text-center p-2" onclick="filtrarEspecie('CONEJOS', this)">
                    <div class="fs-4">🐰</div>
                    <div class="fw-bold small">Conejos</div>
                </div>
            </div>
        </div>

        <!-- NIVEL 2: Sub-cajitas de Categoría -->
        <div class="d-flex flex-wrap gap-2 mb-4">
            <button type="button" class="cat-pill active" onclick="filtrarCategoria('TODOS', this)">Todas las categorías</button>
            <button type="button" class="cat-pill" onclick="filtrarCategoria('ALIMENTOS', this)">🍖 Alimentos</button>
            <button type="button" class="cat-pill" onclick="filtrarCategoria('MEDICAMENTOS', this)">💊 Medicamentos</button>
            <button type="button" class="cat-pill" onclick="filtrarCategoria('ASEO', this)">🧴 Aseo</button>
            <button type="button" class="cat-pill" onclick="filtrarCategoria('ROPA Y ACCESORIOS', this)">👕 Ropa y Accesorios</button>
            <button type="button" class="cat-pill" onclick="filtrarCategoria('SERVICIOS', this)">🩺 Servicios (Citas / Baños / Iny.)</button>
        </div>

        <div class="row g-4">
            <!-- Panel Izquierdo: Catálogo Filtrable -->
            <div class="col-lg-6">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center gap-2">
                        <h6 class="mb-0 fw-bold text-success text-nowrap">Catálogo Disponible</h6>
                        <input type="text" id="txtBuscar" class="form-control form-control-sm" placeholder="🔍 Buscar producto o servicio..." onkeyup="aplicarFiltros()">
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive" style="max-height: 520px; overflow-y: auto;">
                            <table class="table table-hover align-middle mb-0" id="tablaCatalogo">
                                <thead class="table-light sticky-top">
                                    <tr>
                                        <th>Producto / Servicio</th>
                                        <th>Precio</th>
                                        <th>Stock</th>
                                        <th class="text-center">Acción</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if (listaItems != null) {
                                        for (ServicioProducto item : listaItems) { 
                                            String esp = (item.getEspecie() != null) ? item.getEspecie().toUpperCase() : "TODOS";
                                            String cat = (item.getCategoria() != null) ? item.getCategoria().toUpperCase() : "GENERAL";
                                    %>
                                        <tr class="fila-item" data-especie="<%= esp %>" data-categoria="<%= cat %>" data-nombre="<%= item.getNombre().toLowerCase() %>">
                                            <td>
                                                <div class="fw-semibold"><%= item.getNombre() %></div>
                                                <small class="text-muted"><%= esp %> • <%= cat %></small>
                                            </td>
                                            <td class="fw-semibold text-nowrap">S/ <%= String.format("%.2f", item.getPrecio()) %></td>
                                            <td>
                                                <% if ("PRODUCTO".equals(item.getTipo())) { %>
                                                    <span class="badge <%= item.getStock() > 5 ? "bg-secondary" : "bg-danger" %>"><%= item.getStock() %></span>
                                                <% } else { %>
                                                    <span class="badge bg-info text-dark">Serv.</span>
                                                <% } %>
                                            </td>
                                            <td class="text-center">
                                                <button type="button" class="btn btn-sm btn-outline-success fw-bold"
                                                        onclick="agregarAlCarrito('<%= item.getIdServProd() %>', '<%= item.getNombre().replace("'", "") %>', <%= item.getPrecio() %>, <%= item.getStock() %>, '<%= item.getTipo() %>')"
                                                        <%= ("PRODUCTO".equals(item.getTipo()) && item.getStock() <= 0) ? "disabled" : "" %>>
                                                    + Agregar
                                                </button>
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
            <!-- Panel Derecho: Caja y Carrito Multi-Ítem -->
            <div class="col-lg-6">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-success text-white py-3 d-flex justify-content-between align-items-center">
                        <h6 class="mb-0 fw-bold">🛒 Detalle de Venta en Caja</h6>
                        <button type="button" class="btn btn-sm btn-outline-light" onclick="limpiarCarrito()">Vaciar</button>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/VentaServlet?accion=registrar" method="post" onsubmit="return validarVenta()">
                            
                            <!-- Selector Tipo de Cliente -->
                            <div class="btn-group w-100 mb-3" role="group">
                                <input type="radio" class="btn-check" name="rbTipoCliente" id="rbReg" value="REGISTRADO" checked onchange="cambiarTipoCliente()">
                                <label class="btn btn-outline-success fw-semibold" for="rbReg">👤 Cliente Registrado</label>

                                <input type="radio" class="btn-check" name="rbTipoCliente" id="rbNuevo" value="NUEVO" onchange="cambiarTipoCliente()">
                                <label class="btn btn-outline-success fw-semibold" for="rbNuevo">➕ Cliente Nuevo</label>
                            </div>

                            <!-- Bloque 1: Cliente Registrado -->
<div id="bloqueRegistrado">
    <div class="mb-2">
        <label class="form-label small fw-bold mb-1">Buscar Cliente por DNI o Nombre *</label>
        <div class="input-group input-group-sm">
            <span class="input-group-text bg-white">🔍</span>
            <input type="text" id="txtBuscarDni" class="form-control" placeholder="Escribe el DNI (8 dígitos) o apellido..." onkeyup="buscarClientePorDni()">
        </div>
    </div>

    <div class="row g-2 mb-3">
        <div class="col-md-7">
            <label class="form-label small fw-bold mb-1">Cliente Seleccionado *</label>
            <select name="cboCliente" id="cboCliente" class="form-select form-select-sm" onchange="filtrarMascotasCliente()">
                <option value="0">-- Seleccione Cliente --</option>
                <% if (listaClientes != null) {
                    for (Cliente cli : listaClientes) { %>
                    <option value="<%= cli.getIdCliente() %>" 
                            data-dni="<%= cli.getDni() %>" 
                            data-nombre="<%= cli.getNombres() %> <%= cli.getApellidos() %>"
                            data-telefono="<%= (cli.getTelefono() != null) ? cli.getTelefono() : "" %>">
                        <%= cli.getDni() %> - <%= cli.getNombres() %> <%= cli.getApellidos() %>
                    </option>
                <%  }
                } %>
            </select>
        </div>
        <div class="col-md-5">
            <label class="form-label small fw-bold mb-1">Mascota Atendida</label>
            <select name="txtMascotaInfo" id="cboMascota" class="form-select form-select-sm">
                <option value="General / Varias">General / Varias</option>
                <% if (listaMascotas != null) {
                    for (Mascota m : listaMascotas) { %>
                    <option value="<%= m.getNombre() %> (<%= m.getTipo() %>)" data-idcliente="<%= m.getIdCliente() %>">
                        🐾 <%= m.getNombre() %> (<%= m.getTipo() %>)
                    </option>
                <%  }
                } %>
            </select>
        </div>
    </div>
</div>
                            

                            <!-- Bloque 2: Cliente Nuevo -->
                            <div id="bloqueNuevo" style="display: none;">
                                <div class="row g-2 mb-2">
                                    <div class="col-md-4">
                                        <label class="form-label small fw-bold mb-1">DNI *</label>
                                        <input type="text" name="txtDniNuevo" id="txtDniNuevo" class="form-control form-control-sm" maxlength="8" placeholder="8 dígitos">
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label small fw-bold mb-1">Nombres *</label>
                                        <input type="text" name="txtNomNuevo" id="txtNomNuevo" class="form-control form-control-sm" placeholder="Nombres">
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label small fw-bold mb-1">Apellidos *</label>
                                        <input type="text" name="txtApeNuevo" id="txtApeNuevo" class="form-control form-control-sm" placeholder="Apellidos">
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label small fw-bold mb-1">Nombre de Mascota(s)</label>
                                    <input type="text" name="txtMascotaNuevo" id="txtMascotaNuevo" class="form-control form-control-sm" placeholder="Ej. Firulais (Perro)">
                                </div>
                            </div>

                            <!-- Tabla Carrito de Ítems Agregados -->
                            <div class="border rounded p-2 mb-3 bg-light">
                                <div class="small fw-bold text-success mb-2">Ítems en esta venta:</div>
                                <div class="table-responsive" style="max-height: 170px; overflow-y: auto;">
                                    <table class="table table-sm table-borderless align-middle mb-0">
                                        <thead class="border-bottom small text-muted">
                                            <tr>
                                                <th>Descripción</th>
                                                <th style="width: 75px;">Cant.</th>
                                                <th class="text-end">Subtotal</th>
                                                <th style="width: 30px;"></th>
                                            </tr>
                                        </thead>
                                        <tbody id="cuerpoCarrito">
                                            <tr id="filaVacia">
                                                <td colspan="4" class="text-center text-muted small py-3">Haz clic en "+ Agregar" en el catálogo</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                                <!-- Aquí se insertan los inputs ocultos idItem y cantItem -->
                                <div id="inputsOcultos"></div>
                            </div>

                            <!-- Detalle / Indicaciones Médicas y WhatsApp -->
                            <div class="row g-2 mb-3">
                                <div class="col-md-7">
                                    <label class="form-label small fw-bold mb-1">Detalle / Indicaciones Médicas</label>
                                    <input type="text" name="txtDetalle" id="txtDetalle" class="form-control form-control-sm" placeholder="Ej. 1 pastilla cada 12h con comida">
                                </div>
                                <div class="col-md-5">
                                    <label class="form-label small fw-bold mb-1">Celular WhatsApp</label>
                                    <input type="text" id="txtCelular" class="form-control form-control-sm" maxlength="9" placeholder="999888777">
                                </div>
                            </div>

                            <!-- Total General -->
                            <div class="alert alert-success d-flex justify-content-between align-items-center py-2 mb-3">
                                <span class="fw-bold">TOTAL A PAGAR:</span>
                                <span class="fs-4 fw-bold" id="lblTotal">S/ 0.00</span>
                            </div>

                            <!-- Botones de Acción -->
                            <div class="d-flex gap-2">
                                <button type="submit" class="btn btn-success flex-grow-1 fw-bold">
                                    💰 Confirmar Venta
                                </button>
                                <button type="button" class="btn btn-outline-success fw-bold" onclick="enviarWhatsApp()" title="Enviar recibo e indicaciones por WhatsApp">
                                    📲 Enviar Recibo
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        let especieActual = 'TODOS';
        let categoriaActual = 'TODOS';
        let carrito = [];

        function filtrarEspecie(especie, elemento) {
            especieActual = especie;
            document.querySelectorAll('.especie-card').forEach(c => c.classList.remove('active'));
            elemento.classList.add('active');
            aplicarFiltros();
        }

        function filtrarCategoria(categoria, elemento) {
            categoriaActual = categoria;
            document.querySelectorAll('.cat-pill').forEach(b => b.classList.remove('active'));
            elemento.classList.add('active');
            aplicarFiltros();
        }

        function aplicarFiltros() {
            const texto = document.getElementById('txtBuscar').value.toLowerCase().trim();
            document.querySelectorAll('.fila-item').forEach(fila => {
                const esp = fila.getAttribute('data-especie');
                const cat = fila.getAttribute('data-categoria');
                const nom = fila.getAttribute('data-nombre');

                const okEsp = (especieActual === 'TODOS') || (esp === especieActual) || (esp === 'TODOS');
                const okCat = (categoriaActual === 'TODOS') || (cat === categoriaActual);
                const okTxt = nom.includes(texto);

                fila.style.display = (okEsp && okCat && okTxt) ? '' : 'none';
            });
        }

        function cambiarTipoCliente() {
            const esReg = document.getElementById('rbReg').checked;
            document.getElementById('bloqueRegistrado').style.display = esReg ? 'block' : 'none';
            document.getElementById('bloqueNuevo').style.display = esReg ? 'none' : 'block';
            
        }
        function buscarClientePorDni() {
            const filtro = document.getElementById('txtBuscarDni').value.toLowerCase().trim();
            const cbo = document.getElementById('cboCliente');
            const opciones = cbo.options;
            let primeraCoincidencia = -1;

            for (let i = 1; i < opciones.length; i++) {
                const texto = opciones[i].text.toLowerCase();
                const coincide = texto.includes(filtro);
                opciones[i].style.display = coincide ? '' : 'none';
                if (coincide && primeraCoincidencia === -1) {
                    primeraCoincidencia = i;
                }
            }

            // Si escribe un DNI o texto y hay coincidencia, lo selecciona automático
            if (filtro.length >= 3 && primeraCoincidencia !== -1) {
                cbo.selectedIndex = primeraCoincidencia;
                filtrarMascotasCliente();
            } else if (filtro === "") {
                cbo.selectedIndex = 0;
                filtrarMascotasCliente();
            }
        }

        function filtrarMascotasCliente() {
            const cbo = document.getElementById('cboCliente');
            const idCli = cbo.value;
            const opcionSel = cbo.options[cbo.selectedIndex];

            // Jala el teléfono del cliente al campo de WhatsApp si existe
            const tel = opcionSel ? (opcionSel.getAttribute('data-telefono') || "") : "";
            if (tel !== "") {
                document.getElementById('txtCelular').value = tel;
            }

            const cboMascota = document.getElementById('cboMascota');
            const opciones = cboMascota.options;

            cboMascota.value = "General / Varias";
            for (let i = 1; i < opciones.length; i++) {
                const cliMascota = opciones[i].getAttribute('data-idcliente');
                opciones[i].style.display = (idCli !== "0" && cliMascota === idCli) ? '' : 'none';
            }
        }


        function filtrarMascotasCliente() {
            const idCli = document.getElementById('cboCliente').value;
            const cboMascota = document.getElementById('cboMascota');
            const opciones = cboMascota.options;

            cboMascota.value = "General / Varias";
            for (let i = 1; i < opciones.length; i++) {
                const cliMascota = opciones[i].getAttribute('data-idcliente');
                opciones[i].style.display = (idCli !== "0" && cliMascota === idCli) ? '' : 'none';
            }
        }

        function agregarAlCarrito(id, nombre, precio, stock, tipo) {
            const existente = carrito.find(item => item.id === id);
            if (existente) {
                if (tipo === 'PRODUCTO' && existente.cantidad + 1 > stock) {
                    alert("No hay más stock disponible para " + nombre);
                    return;
                }
                existente.cantidad++;
            } else {
                carrito.push({ id: id, nombre: nombre, precio: precio, cantidad: 1, stock: stock, tipo: tipo });
            }
            dibujarCarrito();
        }

        function cambiarCantidad(index, nuevaCant) {
            const cant = parseInt(nuevaCant) || 1;
            const item = carrito[index];
            if (item.tipo === 'PRODUCTO' && cant > item.stock) {
                alert("Stock máximo disponible: " + item.stock);
                item.cantidad = item.stock;
            } else if (cant < 1) {
                item.cantidad = 1;
            } else {
                item.cantidad = cant;
            }
            dibujarCarrito();
        }

        function quitarItem(index) {
            carrito.splice(index, 1);
            dibujarCarrito();
        }

        function limpiarCarrito() {
            carrito = [];
            dibujarCarrito();
        }

        function dibujarCarrito() {
            const tbody = document.getElementById('cuerpoCarrito');
            const divOcultos = document.getElementById('inputsOcultos');
            tbody.innerHTML = '';
            divOcultos.innerHTML = '';

            if (carrito.length === 0) {
                tbody.innerHTML = '<tr><td colspan="4" class="text-center text-muted small py-3">Haz clic en "+ Agregar" en el catálogo</td></tr>';
                document.getElementById('lblTotal').innerText = 'S/ 0.00';
                return;
            }

            let total = 0;
            carrito.forEach((item, idx) => {
                const sub = item.precio * item.cantidad;
                total += sub;

                tbody.innerHTML += `
                    <tr class="border-bottom bg-white">
                        <td class="small fw-semibold">\${item.nombre}</td>
                        <td>
                            <input type="number" class="form-control form-control-sm px-1 text-center" 
                                   value="\${item.cantidad}" min="1" onchange="cambiarCantidad(\${idx}, this.value)">
                        </td>
                        <td class="text-end small fw-bold">S/ \${sub.toFixed(2)}</td>
                        <td class="text-end">
                            <button type="button" class="btn btn-sm text-danger p-0 fw-bold" onclick="quitarItem(\${idx})">✕</button>
                        </td>
                    </tr>
                `;

                divOcultos.innerHTML += `
                    <input type="hidden" name="idItem" value="\${item.id}">
                    <input type="hidden" name="cantItem" value="\${item.cantidad}">
                `;
            });

            document.getElementById('lblTotal').innerText = 'S/ ' + total.toFixed(2);
        }

        function validarVenta() {
            if (carrito.length === 0) {
                alert("Agrega al menos un producto o servicio al carrito.");
                return false;
            }
            const esReg = document.getElementById('rbReg').checked;
            if (esReg && document.getElementById('cboCliente').value === "0") {
                alert("Selecciona un cliente registrado o cambia a Cliente Nuevo.");
                return false;
            }
            if (!esReg && document.getElementById('txtNomNuevo').value.trim() === "") {
                alert("Ingresa el nombre del cliente nuevo.");
                return false;
            }
            return true;
        }

        function enviarWhatsApp() {
            if (carrito.length === 0) {
                alert("Primero agrega productos o servicios para armar el recibo.");
                return;
            }
            const cel = document.getElementById('txtCelular').value.trim();
            if (cel.length < 9) {
                alert("Ingresa un número de celular válido de 9 dígitos.");
                return;
            }

            const esReg = document.getElementById('rbReg').checked;
            let cliente = "";
            let mascota = "";
            if (esReg) {
                const cbo = document.getElementById('cboCliente');
                cliente = cbo.options[cbo.selectedIndex].getAttribute('data-nombre') || "Cliente";
                mascota = document.getElementById('cboMascota').value;
            } else {
                cliente = document.getElementById('txtNomNuevo').value + " " + document.getElementById('txtApeNuevo').value;
                mascota = document.getElementById('txtMascotaNuevo').value || "General";
            }

            let detalleItems = "";
            carrito.forEach(it => {
                detalleItems += `- \${it.cantidad}x \${it.nombre}: S/ \${(it.precio * it.cantidad).toFixed(2)}%0A`;
            });

            const total = document.getElementById('lblTotal').innerText;
            const indicaciones = document.getElementById('txtDetalle').value.trim();

            let mensaje = `*🐾 VETERINARIA MEREGILDO - COMPROBANTE*%0A` +
                          `*Cliente:* \${cliente}%0A` +
                          `*Mascota:* \${mascota}%0A%0A` +
                          `*Detalle de consumo:*%0A\${detalleItems}%0A` +
                          `*Total:* \${total}`;

            if (indicaciones !== "") {
                mensaje += `%0A%0A*📋 Indicaciones / Observaciones:*%0A\${indicaciones}`;
            }

            window.open("https://wa.me" + cel + "?text=" + mensaje, "_blank");
        }
    </script>
</body>
</html>
            