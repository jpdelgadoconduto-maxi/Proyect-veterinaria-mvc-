function verDetalle(fila) {
    var filas = document.querySelectorAll('.fila-cliente');
    for (var i = 0; i < filas.length; i++) {
        filas[i].classList.remove('table-success');
    }
    fila.classList.add('table-success');

    var idCliente = fila.getAttribute('data-id');
    document.getElementById('detNombre').textContent = fila.getAttribute('data-nombre');
    document.getElementById('detDni').textContent = fila.getAttribute('data-dni');
    document.getElementById('detTelefono').textContent = fila.getAttribute('data-telefono');
    document.getElementById('detEmail').textContent = fila.getAttribute('data-email');
    document.getElementById('detDireccion').textContent = fila.getAttribute('data-direccion');
    document.getElementById('btnDetalleEditar').href = fila.getAttribute('data-url-editar');
    document.getElementById('inputIdClienteExtra').value = idCliente;

    var hayMascotas = false;
    var tarjetas = document.querySelectorAll('.item-mascota-cliente');
    for (var j = 0; j < tarjetas.length; j++) {
        if (tarjetas[j].getAttribute('data-cliente-id') === idCliente) {
            tarjetas[j].classList.remove('d-none');
            hayMascotas = true;
        } else {
            tarjetas[j].classList.add('d-none');
        }
    }

    var msgVacio = document.getElementById('sinMascotasMsg');
    if (msgVacio) {
        if (hayMascotas) {
            msgVacio.classList.add('d-none');
        } else {
            msgVacio.classList.remove('d-none');
        }
    }

    document.getElementById('formExtraMascota').classList.add('d-none');
    document.getElementById('panelFormulario').classList.add('d-none');
    document.getElementById('panelDetalle').classList.remove('d-none');
}

function toggleFormExtra() {
    document.getElementById('formExtraMascota').classList.toggle('d-none');
}

function mostrarFormulario() {
    var filas = document.querySelectorAll('.fila-cliente');
    for (var i = 0; i < filas.length; i++) {
        filas[i].classList.remove('table-success');
    }
    document.getElementById('panelDetalle').classList.add('d-none');
    document.getElementById('panelFormulario').classList.remove('d-none');
}

function filtrarTabla() {
    var texto = document.getElementById('buscadorCliente').value.toLowerCase();
    var filas = document.querySelectorAll('#tablaClientes tbody tr');
    for (var i = 0; i < filas.length; i++) {
        var contenido = filas[i].textContent.toLowerCase();
        filas[i].style.display = contenido.indexOf(texto) !== -1 ? '' : 'none';
    }
}
