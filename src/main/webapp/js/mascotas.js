function verDetalleMascota(fila) {
    document.querySelectorAll('.fila-mascota').forEach(function(f) {
        f.classList.remove('table-success');
    });
    fila.classList.add('table-success');

    document.getElementById('detNombre').textContent = fila.dataset.nombre;
    document.getElementById('detRaza').textContent = fila.dataset.raza;
    document.getElementById('detDueno').textContent = fila.dataset.dueno;
    document.getElementById('detSexo').textContent = fila.dataset.sexo === 'M' ? 'Macho' : 'Hembra';
    document.getElementById('detPeso').textContent = fila.dataset.peso + ' kg';
    document.getElementById('detFechaNac').textContent = fila.dataset.fechanac;
    document.getElementById('btnDetalleEditar').href = fila.dataset.urlEditar;

    document.getElementById('panelFormulario').classList.add('d-none');
    document.getElementById('panelDetalle').classList.remove('d-none');
}

function mostrarFormulario() {
    document.querySelectorAll('.fila-mascota').forEach(function(f) {
        f.classList.remove('table-success');
    });
    document.getElementById('panelDetalle').classList.add('d-none');
    document.getElementById('panelFormulario').classList.remove('d-none');
}

function filtrarTabla() {
    var texto = document.getElementById('buscadorMascota').value.toLowerCase();
    document.querySelectorAll('#tablaMascotas tbody tr').forEach(function(fila) {
        fila.style.display = fila.textContent.toLowerCase().includes(texto) ? '' : 'none';
    });
}
