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
});
