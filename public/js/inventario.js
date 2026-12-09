document.addEventListener('DOMContentLoaded', function () {

    // ---------- Formulario "Nuevo inventario" ----------
    var form = document.getElementById('formInventario');
    if (form) {
        var selPrograma = document.getElementById('inv_programa');
        var selSala     = document.getElementById('inv_sala');
        var tbody       = document.getElementById('invBienes');
        var cantidad    = document.getElementById('invCantidad');
        var urlBienes   = form.dataset.urlBienes;
        var opcionesSala = Array.prototype.slice.call(selSala.querySelectorAll('option[data-programa]'));

        function fila(celdas) {
            var tr = document.createElement('tr');
            celdas.forEach(function (c) {
                var td = document.createElement('td');
                td.textContent = c || '-';
                tr.appendChild(td);
            });
            return tr;
        }

        function mensaje(texto) {
            tbody.innerHTML = '';
            var tr = document.createElement('tr');
            var td = document.createElement('td');
            td.colSpan = 7;
            td.className = 'text-center text-muted py-3';
            td.textContent = texto;
            tr.appendChild(td);
            tbody.appendChild(tr);
            cantidad.textContent = '';
        }

        function aplicarPrograma() {
            var opt = selPrograma.options[selPrograma.selectedIndex];
            document.getElementById('inv_coordinador').value = opt && opt.dataset.coordinador ? opt.dataset.coordinador : '';
            document.getElementById('inv_t1').value = opt && opt.dataset.t1 ? opt.dataset.t1 : '';
            document.getElementById('inv_t2').value = opt && opt.dataset.t2 ? opt.dataset.t2 : '';

            var actual = selSala.value;
            opcionesSala.forEach(function (o) {
                var visible = o.dataset.programa === selPrograma.value;
                o.hidden = !visible;
                o.disabled = !visible;
            });
            var sigueValida = opcionesSala.some(function (o) { return o.value === actual && !o.disabled; });
            if (!sigueValida) {
                selSala.value = '';
                mensaje('Seleccione una sala para cargar automáticamente sus bienes.');
            }
        }

        function cargarBienes() {
            if (!selSala.value) {
                mensaje('Seleccione una sala para cargar automáticamente sus bienes.');
                return;
            }
            mensaje('Cargando bienes...');
            fetch(urlBienes.replace('__ID__', selSala.value), { headers: { 'Accept': 'application/json' } })
                .then(function (r) { return r.ok ? r.json() : Promise.reject(); })
                .then(function (data) {
                    if (!data.bienes.length) {
                        mensaje('Esta sala no tiene bienes registrados.');
                        return;
                    }
                    tbody.innerHTML = '';
                    data.bienes.forEach(function (b) {
                        tbody.appendChild(fila([b.grupo, b.cbi, b.desc, b.marca, b.modelo, b.serie, b.otras]));
                    });
                    cantidad.textContent = '(' + data.bienes.length + ')';
                })
                .catch(function () { mensaje('No se pudieron cargar los bienes de la sala.'); });
        }

        selPrograma.addEventListener('change', aplicarPrograma);
        selSala.addEventListener('change', cargarBienes);

        if (selPrograma.options.length === 1) {
            selPrograma.selectedIndex = 0;
        }
        aplicarPrograma();
        if (selSala.value) cargarBienes();
    }

    // ---------- Reporte: N° DRELM editable ----------
    document.querySelectorAll('input.js-drelm').forEach(function (input) {
        input.addEventListener('change', function () {
            input.classList.remove('guardado', 'error');
            fetch(input.dataset.url, {
                method: 'PATCH',
                headers: {
                    'Accept': 'application/json',
                    'Content-Type': 'application/json',
                    'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]') ? document.querySelector('meta[name="csrf-token"]').content : input.dataset.token
                },
                body: JSON.stringify({ nro_drelm: input.value })
            }).then(function (r) {
                input.classList.add(r.ok ? 'guardado' : 'error');
            }).catch(function () { input.classList.add('error'); });
        });
    });

    // ---------- Reporte: Separar Estaciones PC (de 4 en 4) y Otros Equipos (de 20 en 20) ----------
    var headersGrupo = Array.prototype.slice.call(document.querySelectorAll('.js-grupo-header'));

    if (headersGrupo.length) {
        var gruposPC = headersGrupo.filter(function (h) { return h.dataset.tipo === 'PC'; });
        var gruposOtros = headersGrupo.filter(function (h) { return h.dataset.tipo === 'OTROS'; });

        var btnTabPC = document.getElementById('btnTabPC');
        var btnTabOtros = document.getElementById('btnTabOtros');
        var countPC = document.getElementById('countPC');
        var countOtros = document.getElementById('countOtros');
        var resumenPag = document.getElementById('textoResumenPag');
        var botonesPag = document.getElementById('botonesPagInventario');
        var barraTabs = document.getElementById('barraTabsInventario');

        if (countPC) countPC.textContent = gruposPC.length;

        var totalItemsOtros = 0;
        gruposOtros.forEach(function (h) {
            var idx = h.dataset.grupoIdx;
            var tabla = document.querySelector('.js-grupo-tabla[data-grupo-idx="' + idx + '"]');
            if (tabla) totalItemsOtros += tabla.querySelectorAll('.fila-bien-inv').length;
        });
        if (countOtros) countOtros.textContent = totalItemsOtros;

        var vistaActual = gruposPC.length > 0 ? 'PC' : 'OTROS';
        var paginaActual = 1;

        function setVisibleGrupo(idx, visible) {
            var h = document.querySelector('.js-grupo-header[data-grupo-idx="' + idx + '"]');
            var t = document.querySelector('.js-grupo-tabla[data-grupo-idx="' + idx + '"]');
            if (h) h.style.display = visible ? '' : 'none';
            if (t) t.style.display = visible ? '' : 'none';
        }

        function actualizarTabs() {
            if (!btnTabPC || !btnTabOtros) return;
            btnTabPC.style.display = gruposPC.length ? '' : 'none';
            btnTabOtros.style.display = gruposOtros.length ? '' : 'none';

            btnTabPC.className = vistaActual === 'PC' ? 'btn btn-sm btn-primary' : 'btn btn-sm btn-outline-secondary';
            btnTabOtros.className = vistaActual === 'OTROS' ? 'btn btn-sm btn-primary' : 'btn btn-sm btn-outline-secondary';
        }

        function dibujarBotones(totalPaginas) {
            if (!botonesPag) return;
            botonesPag.innerHTML = '';
            if (totalPaginas <= 1) return;

            function crearBoton(texto, paginaDestino, deshabilitado, activo) {
                var btn = document.createElement('button');
                btn.type = 'button';
                btn.className = 'btn ' + (activo ? 'btn-primary' : 'btn-outline-secondary');
                btn.textContent = texto;
                btn.disabled = deshabilitado;
                if (!deshabilitado) {
                    btn.addEventListener('click', function () {
                        paginaActual = paginaDestino;
                        renderizarPagina();
                        if (barraTabs) barraTabs.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                    });
                }
                return btn;
            }

            botonesPag.appendChild(crearBoton('« Anterior', paginaActual - 1, paginaActual === 1, false));
            for (var i = 1; i <= totalPaginas; i++) {
                botonesPag.appendChild(crearBoton(String(i), i, false, i === paginaActual));
            }
            botonesPag.appendChild(crearBoton('Siguiente »', paginaActual + 1, paginaActual === totalPaginas, false));
        }

        function renderizarPagina() {
            headersGrupo.forEach(function (h) { setVisibleGrupo(h.dataset.grupoIdx, false); });

            if (vistaActual === 'PC') {
                var pcsPorPagina = 4;
                var totalPaginas = Math.ceil(gruposPC.length / pcsPorPagina) || 1;
                if (paginaActual > totalPaginas) paginaActual = totalPaginas;

                var inicio = (paginaActual - 1) * pcsPorPagina;
                var fin = inicio + pcsPorPagina;

                gruposPC.forEach(function (h, i) {
                    var visible = i >= inicio && i < fin;
                    setVisibleGrupo(h.dataset.grupoIdx, visible);
                    if (visible) {
                        var t = document.querySelector('.js-grupo-tabla[data-grupo-idx="' + h.dataset.grupoIdx + '"]');
                        if (t) {
                            t.querySelectorAll('.fila-bien-inv').forEach(function (f) { f.style.display = ''; });
                        }
                    }
                });

                var mostrados = Math.min(fin, gruposPC.length);
                if (resumenPag) {
                    resumenPag.textContent = 'Mostrando estaciones ' + (inicio + 1) + ' a ' + mostrados + ' de ' + gruposPC.length + ' (4 PCs por página)';
                }
                dibujarBotones(totalPaginas);

            } else {
                var todasLasFilas = [];
                gruposOtros.forEach(function (h) {
                    var idx = h.dataset.grupoIdx;
                    var t = document.querySelector('.js-grupo-tabla[data-grupo-idx="' + idx + '"]');
                    if (t) {
                        t.querySelectorAll('.fila-bien-inv').forEach(function (fila) {
                            todasLasFilas.push({ fila: fila, grupoIdx: idx });
                        });
                    }
                });

                var filasPorPagina = 20;
                var totalPaginasOtros = Math.ceil(todasLasFilas.length / filasPorPagina) || 1;
                if (paginaActual > totalPaginasOtros) paginaActual = totalPaginasOtros;

                var inicioOtros = (paginaActual - 1) * filasPorPagina;
                var finOtros = inicioOtros + filasPorPagina;

                todasLasFilas.forEach(function (item, i) {
                    var visible = i >= inicioOtros && i < finOtros;
                    item.fila.style.display = visible ? '' : 'none';
                    if (visible) setVisibleGrupo(item.grupoIdx, true);
                });

                var mostradosOtros = Math.min(finOtros, todasLasFilas.length);
                if (resumenPag) {
                    resumenPag.textContent = 'Mostrando bienes ' + (inicioOtros + 1) + ' a ' + mostradosOtros + ' de ' + todasLasFilas.length + ' (20 por página)';
                }
                dibujarBotones(totalPaginasOtros);
            }
        }

        if (btnTabPC) {
            btnTabPC.addEventListener('click', function () {
                vistaActual = 'PC';
                paginaActual = 1;
                actualizarTabs();
                renderizarPagina();
            });
        }

        if (btnTabOtros) {
            btnTabOtros.addEventListener('click', function () {
                vistaActual = 'OTROS';
                paginaActual = 1;
                actualizarTabs();
                renderizarPagina();
            });
        }

        actualizarTabs();
        renderizarPagina();
    }
});