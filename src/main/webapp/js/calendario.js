var fecha = new Date();
var vista = 'mes';
var meses = ['enero','febrero','marzo','abril','mayo','junio','julio','agosto','septiembre','octubre','noviembre','diciembre'];
var dias = ['Dom','Lun','Mar','Mié','Jue','Vie','Sáb'];
var horasTurno = ['09:00','10:00','11:00','12:00','13:00','14:00','15:00','16:00','17:00','18:00','19:00','20:00'];
var citas = (typeof citasReales !== 'undefined') ? citasReales : [];

function formatearFecha(anio, mes, dia) {
    var m = (mes + 1 < 10) ? '0' + (mes + 1) : (mes + 1);
    var d = (dia < 10) ? '0' + dia : dia;
    return anio + '-' + m + '-' + d;
}

function claseEstado(estado) {
    if (estado === 'ATENDIDA') return 'badge-cita badge-atendida';
    if (estado === 'CANCELADA') return 'badge-cita badge-cancelada';
    return 'badge-cita badge-pendiente';
}

function abrirModalCita(c) {
    document.getElementById('mMascota').textContent = c.mascota;
    document.getElementById('mTipo').textContent = c.tipo;
    document.getElementById('mCliente').textContent = c.cliente;
    document.getElementById('mFechaHora').textContent = c.fecha + ' a las ' + c.hora;
    document.getElementById('mMotivo').textContent = c.motivo;
    document.getElementById('mEstado').textContent = c.estado;

    document.getElementById('btnVino').href = rutaBase + '/CitaServlet?accion=atender&id=' + c.id;
    document.getElementById('btnNoVino').href = rutaBase + '/CitaServlet?accion=cancelar&id=' + c.id;
    document.getElementById('btnEliminarCita').href = rutaBase + '/CitaServlet?accion=eliminar&id=' + c.id;

    document.getElementById('txtIdCitaReagendar').value = c.id;
    document.getElementById('txtNuevaFecha').value = c.fecha;
    document.getElementById('txtNuevaHora').value = c.hora;

    var modal = new bootstrap.Modal(document.getElementById('modalCita'));
    modal.show();
}

function cambiarVista(v) {
    vista = v;
    document.getElementById('btnMes').className = v === 'mes' ? 'btn btn-success btn-sm' : 'btn btn-outline-success btn-sm';
    document.getElementById('btnSemana').className = v === 'semana' ? 'btn btn-success btn-sm' : 'btn btn-outline-success btn-sm';
    document.getElementById('btnDia').className = v === 'dia' ? 'btn btn-success btn-sm' : 'btn btn-outline-success btn-sm';
    dibujar();
}

function moverFecha(n) {
    if (vista === 'mes') fecha.setMonth(fecha.getMonth() + n);
    else if (vista === 'semana') fecha.setDate(fecha.getDate() + (n * 7));
    else fecha.setDate(fecha.getDate() + n);
    dibujar();
}

function irHoy() {
    fecha = new Date();
    dibujar();
}

function verDiaEspecifico(anio, mes, dia) {
    fecha = new Date(anio, mes, dia);
    cambiarVista('dia');
}
function dibujar() {
    var anio = fecha.getFullYear();
    var mes = fecha.getMonth();
    var hoy = new Date();
    document.getElementById('tituloFecha').textContent = (vista === 'dia')
        ? (fecha.getDate() + ' de ' + meses[mes] + ' ' + anio)
        : (meses[mes] + ' ' + anio);
    var zona = document.getElementById('zonaCalendario');
    zona.innerHTML = '';

    if (vista === 'mes') {
        var grid = document.createElement('div');
        grid.className = 'calendar-grid';
        dias.forEach(function(d) {
            var h = document.createElement('div');
            h.className = 'calendar-header';
            h.textContent = d;
            grid.appendChild(h);
        });
        var inicio = new Date(anio, mes, 1).getDay();
        var totalDias = new Date(anio, mes + 1, 0).getDate();
        for (var b = 0; b < inicio; b++) {
            var vacio = document.createElement('div');
            vacio.className = 'calendar-day bg-light';
            grid.appendChild(vacio);
        }
        for (var d = 1; d <= totalDias; d++) {
            (function(diaActual) {
                var celda = document.createElement('div');
                var esHoy = (diaActual === hoy.getDate() && mes === hoy.getMonth() && anio === hoy.getFullYear());
                celda.className = 'calendar-day' + (esHoy ? ' today' : '');
                celda.style.cursor = 'pointer';
                celda.onclick = function() { verDiaEspecifico(anio, mes, diaActual); };

                var num = document.createElement('strong');
                num.textContent = diaActual;
                celda.appendChild(num);

                var fechaCelda = formatearFecha(anio, mes, diaActual);
                citas.forEach(function(c) {
                    if (c.fecha === fechaCelda) {
                        var tag = document.createElement('span');
                        tag.className = claseEstado(c.estado);
                        tag.textContent = c.texto;
                        tag.onclick = function(e) { e.stopPropagation(); abrirModalCita(c); };
                        celda.appendChild(tag);
                    }
                });
                grid.appendChild(celda);
            })(d);
        }
        zona.appendChild(grid);
    } else if (vista === 'semana') {
        var dom = new Date(fecha);
        dom.setDate(fecha.getDate() - fecha.getDay());
        var grid = document.createElement('div');
        grid.className = 'calendar-grid';
        for (var i = 0; i < 7; i++) {
            var tmp = new Date(dom);
            tmp.setDate(dom.getDate() + i);
            var h = document.createElement('div');
            h.className = 'calendar-header';
            h.textContent = dias[i] + ' ' + tmp.getDate();
            grid.appendChild(h);
        }
        for (var i = 0; i < 7; i++) {
            var tmp = new Date(dom);
            tmp.setDate(dom.getDate() + i);
            var celda = document.createElement('div');
            celda.className = 'calendar-day';
            celda.style.minHeight = '220px';

            var fechaCelda = formatearFecha(tmp.getFullYear(), tmp.getMonth(), tmp.getDate());
            citas.forEach(function(c) {
                if (c.fecha === fechaCelda) {
                    var tag = document.createElement('span');
                    tag.className = claseEstado(c.estado) + ' py-2';
                    tag.textContent = c.texto;
                    tag.onclick = function() { abrirModalCita(c); };
                    celda.appendChild(tag);
                }
            });
            grid.appendChild(celda);
        }
        zona.appendChild(grid);
    } else {
        var fechaCelda = formatearFecha(anio, mes, fecha.getDate());
        var box = document.createElement('div');
        box.className = 'p-3 bg-light rounded-3 border';

        var headerBox = document.createElement('div');
        headerBox.className = 'd-flex justify-content-between align-items-center mb-3';
        headerBox.innerHTML = '<h6 class="fw-bold text-success mb-0">Disponibilidad del ' + fechaCelda + ' (9:00 a.m. - 9:00 p.m.)</h6>' +
                              '<button type="button" class="btn btn-outline-secondary btn-sm" onclick="cambiarVista(\'mes\')">← Volver al Mes</button>';
        box.appendChild(headerBox);

        var tabla = document.createElement('table');
        tabla.className = 'table table-bordered bg-white align-middle mb-0';
        tabla.innerHTML = '<thead class="table-light"><tr><th style="width:110px">Hora</th><th>Estado / Paciente</th><th style="width:160px" class="text-end">Acción</th></tr></thead>';
        var tbody = document.createElement('tbody');

        horasTurno.forEach(function(horaSlot) {
            var citaEnHora = null;
            citas.forEach(function(c) {
                if (c.fecha === fechaCelda && c.hora === horaSlot && c.estado !== 'CANCELADA') {
                    citaEnHora = c;
                }
            });

            var tr = document.createElement('tr');
            if (citaEnHora) {
                tr.className = (citaEnHora.estado === 'ATENDIDA') ? 'table-success' : 'table-warning';
                tr.innerHTML = '<td class="fw-bold">' + horaSlot + '</td>' +
                               '<td><strong>OCUPADO:</strong> ' + citaEnHora.mascota + ' (' + citaEnHora.cliente + ') — <em>' + citaEnHora.motivo + '</em></td>' +
                               '<td class="text-end"><button type="button" class="btn btn-dark btn-sm">Gestionar</button></td>';
                tr.querySelector('button').onclick = function() { abrirModalCita(citaEnHora); };
            } else {
                tr.innerHTML = '<td class="fw-bold text-success">' + horaSlot + '</td>' +
                               '<td><span class="badge bg-success-subtle text-success border border-success-subtle">DISPONIBLE</span></td>' +
                               '<td class="text-end"><a href="' + rutaBase + '/jsp/citas.jsp?fecha=' + fechaCelda + '&hora=' + horaSlot + '" class="btn btn-success btn-sm fw-semibold">+ Agendar aquí</a></td>';
            }
            tbody.appendChild(tr);
        });

        tabla.appendChild(tbody);
        box.appendChild(tabla);
        zona.appendChild(box);
    }
}
dibujar();
