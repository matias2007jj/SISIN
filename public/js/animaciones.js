(function () {
    'use strict';

    const sinMovimiento = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

    function animarContadores() {
        if (sinMovimiento) return;
        document.querySelectorAll('.summary-item strong').forEach(function (el) {
            const texto = el.textContent.trim();
            if (!/^\d+$/.test(texto)) return;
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

    function ocultarAvisos() {
        document.querySelectorAll('.alerta-sisin.exito').forEach(function (aviso) {
            if (aviso.querySelector('code')) return;
            setTimeout(function () {
                aviso.classList.add('sx-saliendo');
                aviso.addEventListener('animationend', function () { aviso.remove(); }, { once: true });
            }, 6000);
        });
    }

    document.addEventListener('submit', function (e) {
        const form = e.target;
        if (!(form instanceof HTMLFormElement) || form.target === '_blank') return;

        setTimeout(function () {
            if (e.defaultPrevented) return;
            const boton = e.submitter || form.querySelector('button[type="submit"]');
            if (boton && boton.classList) boton.classList.add('sx-cargando');
        }, 0);
    });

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
