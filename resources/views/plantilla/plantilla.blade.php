@if(auth()->check() || (session('usuario') && session('id_perfil')))
@php
    $nombreUsuario = auth()->user()->name ?? session('usuario') ?? 'Usuario';
    $nombreUsuario = is_scalar($nombreUsuario) ? (string) $nombreUsuario : 'Usuario';
@endphp
<!DOCTYPE html>
<html lang="es" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>@yield('title', 'SISIN')</title>

    <link rel="icon" type="image/png" href="{{ asset('img/SISIN_ICONO.png') }}?v=2" />
    <link rel="shortcut icon" type="image/png" href="{{ asset('img/SISIN_ICONO.png') }}?v=2" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="{{ asset('css/menu.css') }}" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('css/plantilla.css') }}?v=6">
    @stack('styles')
    <link href="{{ asset('css/animaciones.css') }}" rel="stylesheet">
</head>
<body style="background-color: #0b1114; color: #ffffff;">

    @include('partials.navegacion')

    @hasSection('titulo')
        <main class="container plantilla-page pb-5">
            <div class="plantilla-card">
                <header class="plantilla-header">
                    <h2>@yield('titulo')</h2>

                    @if ($__env->hasSection('boton') && ($puedeCrear ?? true))
                        <button type="button" class="btn btn-green" data-bs-toggle="modal" data-bs-target="#@yield('modal_id', 'modalAgregar')">
                            @yield('boton')
                        </button>
                    @endif
                </header>

                <div class="plantilla-body">
                    @if (session('aviso_error'))
                        <div class="alert alert-danger alert-dismissible fade show border-0 mb-4 text-white" style="background-color: rgba(239, 68, 68, 0.2); border-left: 4px solid #ef4444 !important;" role="alert">
                            {{ session('aviso_error') }}
                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert" aria-label="Cerrar"></button>
                        </div>
                    @endif

                    @yield('contenido')
                </div>
            </div>
        </main>
    @else
        <main>
            @yield('contenido')
        </main>
    @endif

    @yield('modales')

    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script>
        window.urlSalir = "{{ route('salir.index') }}";
    </script>
    <script src="{{ asset('js/plantilla.js') }}"></script>
    <script src="{{ asset('js/salir.js') }}"></script>
    <script src="{{ asset('js/mensaje.js') }}"></script>
    <script src="{{ asset('js/animaciones.js') }}"></script>

    @stack('scripts')
    <script>
    document.addEventListener('DOMContentLoaded', () => {
        const POR_PAGINA = 20;

        document.querySelectorAll('table.table-sisin, table#tablaRegistros').forEach((tabla) => {
            const tbody = tabla.querySelector('tbody');
            const wrapper = tabla.closest('.table-sisin-wrapper') || tabla;
            if (!tbody || !wrapper) return;

            let paginaActual = 1;

            const barra = document.createElement('div');
            barra.className = 'sisin-paginacion-bar d-none';
            barra.innerHTML = `
                <div class="sisin-paginacion-info"></div>
                <div class="sisin-paginacion-controles"></div>
            `;
            wrapper.insertAdjacentElement('afterend', barra);

            const infoEl = barra.querySelector('.sisin-paginacion-info');
            const controlesEl = barra.querySelector('.sisin-paginacion-controles');

            const observer = new MutationObserver(() => {
                paginaActual = 1;
                renderizarPagina();
            });

            function conectarObserver() {
                observer.observe(tbody, {
                    attributes: true,
                    attributeFilter: ['class', 'style'],
                    subtree: true,
                    childList: true
                });
            }

            function obtenerFilasDisponibles() {
                return Array.from(tbody.querySelectorAll('tr')).filter((tr) => {
                    if (tr.id === 'rowSinDatos' || tr.id === 'filaSinResultados') return false;
                    if (tr.classList.contains('fila-oculta-filtro') || tr.classList.contains('d-none')) return false;
                    if (tr.style.display === 'none') return false;
                    return true;
                });
            }

            function renderizarPagina() {
                observer.disconnect();

                const filas = obtenerFilasDisponibles();
                const total = filas.length;
                const totalPaginas = Math.max(1, Math.ceil(total / POR_PAGINA));

                if (paginaActual > totalPaginas) paginaActual = totalPaginas;
                if (paginaActual < 1) paginaActual = 1;

                const inicio = (paginaActual - 1) * POR_PAGINA;
                const fin = inicio + POR_PAGINA;

                Array.from(tbody.querySelectorAll('tr')).forEach((tr) => {
                    tr.classList.remove('fila-oculta-pagina');
                });

                filas.forEach((tr, idx) => {
                    if (idx < inicio || idx >= fin) {
                        tr.classList.add('fila-oculta-pagina');
                    }
                });

                if (total <= POR_PAGINA) {
                    barra.classList.add('d-none');
                    conectarObserver();
                    return;
                }

                barra.classList.remove('d-none');
                const desde = inicio + 1;
                const hasta = Math.min(fin, total);
                infoEl.textContent = `Mostrando ${desde}–${hasta} de ${total} registros`;

                controlesEl.innerHTML = '';

                const crearBoton = (texto, pagina, activo = false, deshabilitado = false) => {
                    const btn = document.createElement('button');
                    btn.type = 'button';
                    btn.className = 'sisin-page-btn' + (activo ? ' active' : '');
                    btn.textContent = texto;
                    btn.disabled = deshabilitado;
                    btn.addEventListener('click', () => {
                        paginaActual = pagina;
                        renderizarPagina();
                        wrapper.scrollTop = 0;
                    });
                    return btn;
                };

                controlesEl.appendChild(crearBoton('« Anterior', paginaActual - 1, false, paginaActual === 1));

                const rango = 1;
                for (let p = 1; p <= totalPaginas; p++) {
                    if (p === 1 || p === totalPaginas || (p >= paginaActual - rango && p <= paginaActual + rango)) {
                        controlesEl.appendChild(crearBoton(String(p), p, p === paginaActual));
                    } else if (p === paginaActual - rango - 1 || p === paginaActual + rango + 1) {
                        const puntos = document.createElement('span');
                        puntos.textContent = '...';
                        puntos.className = 'px-1 text-muted';
                        controlesEl.appendChild(puntos);
                    }
                }

                controlesEl.appendChild(crearBoton('Siguiente »', paginaActual + 1, false, paginaActual === totalPaginas));

                conectarObserver();
            }

            renderizarPagina();
        });
    });
    </script>
</body>
</html>
@else
    <script>
        alert("Usted debe loguearse para ingresar al sistema");
        window.location.href = "{{ route('acceso.index') }}";
    </script>
@endif