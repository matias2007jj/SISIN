/* SISIN · Animaciones: contadores, avisos que se ocultan solos y botones "en proceso". */
(function () {
    'use strict';

    const sinMovimiento = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

    // 1) Números del resumen del panel: cuentan desde 0 hasta su valor
    function animarContadores() {
        if (sinMovimiento) return;
        document.querySelectorAll('.summary-item strong').forEach(function (el) {
            const texto = el.textContent.trim();
            if (!/^\d+$/.test(texto)) return;           // solo enteros simples
            const destino = parseInt(texto, 10);
            if (destino < 2) return;

            const duracion = 900;
            const inicio = performance.now();
            el.textContent = '0';

            (function paso(ahora) {
                const t = Math.min((ahora - inicio) / duracion, 1);
                const suave = 1 - Math.pow(1 - t, 3);   // ease-out
                el.textContent = Math.round(destino * suave).toLocaleString('es-PE');
                if (t < 1) requestAnimationFrame(paso);
                else el.textContent = texto;
            })(inicio);
        });
    }

    // 2) Avisos de éxito: se ocultan solos a los 6 s (los de error y los que muestran credenciales se quedan)
    function ocultarAvisos() {
        document.querySelectorAll('.alerta-sisin.exito').forEach(function (aviso) {
            if (aviso.querySelector('code')) return;
            setTimeout(function () {
                aviso.classList.add('sx-saliendo');
                aviso.addEventListener('animationend', function () { aviso.remove(); }, { once: true });
            }, 6000);
        });
    }

    // 3) Botón "Guardar/Importar/Inactivar" en proceso al enviar el formulario (evita dobles clics)
    document.addEventListener('submit', function (e) {
        const form = e.target;
        if (!(form instanceof HTMLFormElement) || form.target === '_blank') return;

        // Espera a que otros manejadores (por ejemplo el confirm de "Inactivar") decidan si se cancela
        setTimeout(function () {
            if (e.defaultPrevented) return;
            const boton = e.submitter || form.querySelector('button[type="submit"]');
            if (boton && boton.classList) boton.classList.add('sx-cargando');
        }, 0);
    });

    // Al volver con el botón "atrás" no debe quedar ningún botón girando
    window.addEventListener('pageshow', function (e) {
        if (e.persisted) {
            document.querySelectorAll('.sx-cargando').forEach(function (b) { b.classList.remove('sx-cargando'); });
        }
    });

    document.addEventListener('DOMContentLoaded', function () {
        animarContadores();
        ocultarAvisos();
    });
})();
