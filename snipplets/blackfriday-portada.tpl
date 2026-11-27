{# BLACK SGNS (el Black Friday de la tienda): portada armada con HTML y CSS que SE ARMA SOLA, como el cartel del Cyber
   (snipplets/cyber-portada.tpl), pero sin neón y sobre negro. Lo incluye snipplets/drop-hero.tpl.
   Secuencia (como un video corto):
     0,0 s  la cámara arranca cerca y se aleja; el SALE gris de fondo sube y empieza a correr
     0,3 s  el marco rojo se dibuja (dos corchetes con esquinas cortadas) y "SGNS STUDIO" se escribe arriba
     0,8 s  BLACK: las letras caen de a una solo en contorno blanco y a 1,6 s se rellenan de blanco
     1,7 s  la franja roja barre de izquierda a derecha y golpea (destello y temblor); SGNS sube letra por letra adentro
     2,4 s  "Descuentos de hasta" y el % que cuenta de 0 al descuento (script de abajo); textos chicos abajo
     3,4 s  en adelante: el SALE corre, un brillo cruza la franja cada tanto, el % late y la cámara respira
   Mientras dura la intro de la página (html.sgns-intro-on) todo queda en pausa en el primer cuadro y arranca cuando el
   velo se va. Con "reducir movimiento" solo aparecen las cosas con un fundido y el % ya está en su número.
   El descuento (bf_hasta) se define en snipplets/drop-hero.tpl, que incluye este archivo. Las reglas de texto van con el id
   y !important porque el tema impone su tipografía a todo (style-redesign.scss, "aplica a absolutamente todo") #}
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Anton&family=Archivo+Black&family=Space+Mono:wght@700&display=block" rel="stylesheet">
<style>
.sgns-bf-portada { position: absolute; inset: 0; overflow: hidden; container-type: size; background: #070707; }
.sgns-bf-portada *, .sgns-bf-portada *::before, .sgns-bf-portada *::after { box-sizing: border-box; }

/* Escena: todo lo que se mueve con la "cámara" (alejamiento inicial, temblor al golpe y respiración lenta) */
.sgns-bf__escena { position: absolute; inset: 0; background: radial-gradient(70% 65% at 50% 45%, #1a1a1a 0%, #101010 50%, #070707 100%); }
.sgns-bf__vineta { position: absolute; inset: 0; pointer-events: none; background: radial-gradient(85% 80% at 50% 50%, transparent 55%, rgba(0,0,0,.6) 100%); }

/* SALE gigante de fondo en gris apenas más claro que el negro. La pista tiene 7 SALE iguales y arranca con la del medio
   centrada; avanza exactamente una palabra y vuelve a empezar sin que se note (sgnsBfCorre). En el celular son tres filas,
   la del medio corre para el otro lado */
.sgns-bf__sale { position: absolute; left: 0; right: 0; overflow: hidden; pointer-events: none; }
/* Centrado a ojo: la portada empieza 40px arriba de la pantalla (debajo del encabezado) y la Anton tiene más aire arriba que abajo */
.sgns-bf__sale--1 { top: 50%; translate: 0 calc(-50% + 3cqh); }
.sgns-bf__sale--2, .sgns-bf__sale--3 { display: none; }
.sgns-bf__pista { display: flex; width: max-content; margin-left: 50%; transform: translateX(-50%); }
#sgns-bf-portada .sgns-bf__pista span { display: block; padding: 0 .14em; margin: 0 !important; font-family: 'Anton', 'Impact', sans-serif !important; font-weight: 400 !important; font-style: normal !important; text-transform: uppercase !important; letter-spacing: -.01em !important; font-size: 100cqh !important; line-height: .86 !important; color: #222 !important; -webkit-text-fill-color: #222 !important; white-space: nowrap; }

/* Textos chicos de cierre, abajo a los costados */
#sgns-bf-portada .sgns-bf__firma { position: absolute; bottom: 6cqh; margin: 0 !important; padding: 0 !important; font-family: 'Space Mono', monospace !important; font-weight: 700 !important; font-style: normal !important; text-transform: uppercase !important; letter-spacing: .24em !important; font-size: 11px !important; line-height: 1 !important; color: rgba(255,255,255,.5) !important; -webkit-text-fill-color: rgba(255,255,255,.5) !important; }
#sgns-bf-portada .sgns-bf__firma--izq { left: 4cqw; }
#sgns-bf-portada .sgns-bf__firma--der { right: 4cqw; }

/* Bloque central: todas las medidas salen de --u */
.sgns-bf__centro { position: absolute; left: 50%; top: 53%; translate: -50% -50%; --u: min(.69cqw, 1.15cqh); width: calc(var(--u) * 64); display: flex; flex-direction: column; align-items: center; text-align: center; }
.sgns-bf__caja { position: relative; width: 100%; padding: calc(var(--u) * 5.4) calc(var(--u) * 4) calc(var(--u) * 4.6); display: flex; flex-direction: column; align-items: center; }
.sgns-bf__marco { position: absolute; inset: 0; width: 100%; height: 100%; overflow: visible; pointer-events: none; }
#sgns-bf-portada p.sgns-bf__kicker { position: absolute; left: 50%; top: 0; translate: -50% -50%; margin: 0 !important; padding: 0 1.2em !important; font-family: 'Archivo Black', 'Arial Black', sans-serif !important; font-weight: 400 !important; font-style: normal !important; text-transform: uppercase !important; letter-spacing: .42em !important; font-size: calc(var(--u) * 1.7) !important; line-height: 1 !important; white-space: nowrap; color: #d4d4d4 !important; -webkit-text-fill-color: #d4d4d4 !important; }
/* BLACK: letras en contorno blanco que después se rellenan */
#sgns-bf-portada p.sgns-bf__negro { margin: 0 !important; padding: 0 !important; font-family: 'Anton', 'Impact', sans-serif !important; font-weight: 400 !important; font-style: normal !important; text-transform: uppercase !important; letter-spacing: .02em !important; font-size: calc(var(--u) * 17) !important; line-height: .88 !important; white-space: nowrap; }
/* El relleno va en -webkit-text-fill-color SIN !important: si no, la animación (de transparente a blanco) no lo puede cambiar */
#sgns-bf-portada p.sgns-bf__negro span { display: inline-block; font: inherit !important; letter-spacing: inherit !important; color: #fff !important; -webkit-text-fill-color: #fff; -webkit-text-stroke: calc(var(--u) * .14) #fff; }
/* SGNS: letras blancas dentro de una franja roja inclinada */
.sgns-bf__franja { position: relative; margin-top: calc(var(--u) * 1.6); padding: calc(var(--u) * .9) calc(var(--u) * 3.4) calc(var(--u) * .4); background: #E60000; transform: skewX(-12deg); transform-origin: left center; overflow: hidden; box-shadow: 0 calc(var(--u) * 1.6) calc(var(--u) * 3) rgba(0,0,0,.55); }
.sgns-bf__brillo { position: absolute; top: 0; bottom: 0; left: 0; width: 40%; background: linear-gradient(90deg, transparent, rgba(255,255,255,.38), transparent); translate: -120% 0; pointer-events: none; }
#sgns-bf-portada p.sgns-bf__sgns { margin: 0 !important; padding: 0 !important; transform: skewX(12deg); font-family: 'Anton', 'Impact', sans-serif !important; font-weight: 400 !important; font-style: normal !important; text-transform: uppercase !important; letter-spacing: .04em !important; font-size: calc(var(--u) * 15) !important; line-height: .92 !important; white-space: nowrap; color: #fff !important; -webkit-text-fill-color: #fff !important; }
#sgns-bf-portada p.sgns-bf__sgns span { display: inline-block; font: inherit !important; letter-spacing: inherit !important; color: inherit !important; }
/* Debajo del marco: "Descuentos de hasta" y el % */
#sgns-bf-portada p.sgns-bf__bajada { margin: calc(var(--u) * 3.6) 0 0 !important; padding: 0 !important; font-family: 'Archivo Black', 'Arial Black', sans-serif !important; font-weight: 400 !important; font-style: normal !important; text-transform: uppercase !important; letter-spacing: .3em !important; font-size: calc(var(--u) * 2.2) !important; line-height: 1 !important; color: #e6e6e6 !important; -webkit-text-fill-color: #e6e6e6 !important; }
#sgns-bf-portada p.sgns-bf__oferta { --p: calc(var(--u) * .08); margin: calc(var(--u) * 1) 0 0 !important; padding: 0 !important; font-family: 'Archivo Black', 'Arial Black', sans-serif !important; font-weight: 400 !important; font-style: normal !important; text-transform: uppercase !important; letter-spacing: -.01em !important; font-size: calc(var(--u) * 9) !important; line-height: 1 !important; color: #fff !important; -webkit-text-fill-color: #fff !important; font-variant-numeric: tabular-nums;
  text-shadow: calc(var(--p) * -1) var(--p) 0 #ff2a2a, calc(var(--p) * -2) calc(var(--p) * 2) 0 #E60000, calc(var(--p) * -3) calc(var(--p) * 3) 0 #c40000, calc(var(--p) * -4) calc(var(--p) * 4) 0 #a00000, calc(var(--p) * -5) calc(var(--p) * 5) 0 #7a0000, calc(var(--p) * -6) calc(var(--p) * 6) 0 #520000, calc(var(--p) * -6) calc(var(--p) * 8) calc(var(--p) * 6) rgba(0,0,0,.5) !important; }
#sgns-bf-portada p.sgns-bf__oferta span, #sgns-bf-portada p.sgns-bf__oferta small { font: inherit !important; color: inherit !important; -webkit-text-fill-color: inherit !important; }
#sgns-bf-portada p.sgns-bf__oferta small { font-size: .5em !important; margin-left: .12em; letter-spacing: .02em !important; }

/* Destello blanco del golpe */
.sgns-bf__flash { position: absolute; inset: 0; background: #fff; opacity: 0; pointer-events: none; mix-blend-mode: soft-light; }

/* El logo del encabezado es negro: sobre la portada va en blanco (mientras el encabezado está arriba de todo) */
html:not(.sgns-island-scrolled) body.sgns-drop-cat .sgns-island-logo img { filter: brightness(0) invert(1) drop-shadow(0 1px 4px rgba(0,0,0,.35)); }

/* Celular (pantalla vertical): el bloque ocupa casi todo el ancho y SALE pasa a tres filas más chicas */
@container (max-aspect-ratio: 4/5) {
  .sgns-bf__centro { --u: 1.3cqw; top: calc(50% - 30px); }
  .sgns-bf__sale--1 { top: 12%; translate: 0 0; }
  .sgns-bf__sale--2 { display: block; top: 50%; translate: 0 -50%; }
  .sgns-bf__sale--3 { display: block; bottom: 12%; translate: 0 0; }
  #sgns-bf-portada .sgns-bf__pista span { font-size: 24cqh !important; }
      #sgns-bf-portada .sgns-bf__firma { font-size: 9px !important; letter-spacing: .16em !important; }
  #sgns-bf-portada .sgns-bf__firma--izq { left: 5cqw; }
  #sgns-bf-portada .sgns-bf__firma--der { right: 5cqw; }
}

/* ===== ANIMACIÓN ===== */
html.sgns-intro-on .sgns-bf-portada, html.sgns-intro-on .sgns-bf-portada * { animation-play-state: paused !important; }
.sgns-bf__escena { animation: sgnsBfDolly 3.6s cubic-bezier(.16,.84,.3,1) both, sgnsBfTemblor .42s linear 2.02s both, sgnsBfRespira 9s ease-in-out 3.6s infinite alternate; }
.sgns-bf__sale--1 .sgns-bf__pista, .sgns-bf__sale--3 .sgns-bf__pista { animation: sgnsBfSube 1.2s cubic-bezier(.2,.8,.2,1) .1s both, sgnsBfCorre 13s linear infinite; }
.sgns-bf__sale--2 .sgns-bf__pista { animation: sgnsBfSube 1.2s cubic-bezier(.2,.8,.2,1) .25s both, sgnsBfCorre 13s linear infinite reverse; }
/* Marco: los corchetes se dibujan y después aparecen los puntos de las puntas */
.sgns-bf-trazo { stroke-dasharray: 1; stroke-dashoffset: 1; animation: sgnsBfDibujo 1.1s cubic-bezier(.65,0,.35,1) .3s both; }
.sgns-bf-trazo--2 { animation-delay: .45s; }
.sgns-bf-punto { opacity: 0; animation: sgnsBfAparece .3s ease-out 1.35s forwards, sgnsBfTitila 1.6s ease-in-out 3.6s infinite; }
#sgns-bf-portada p.sgns-bf__kicker { clip-path: inset(0 100% 0 0); animation: sgnsBfEscribe .9s steps(18, end) .55s forwards; }
/* BLACK: caen de a una en contorno y después se rellenan */
#sgns-bf-portada p.sgns-bf__negro span { animation: sgnsBfCae .5s cubic-bezier(.3,1.5,.5,1) calc(.8s + var(--i) * .08s) both, sgnsBfRelleno .45s ease-out calc(1.55s + var(--i) * .05s) both; }
/* Franja roja: barre, golpea; SGNS sube adentro; el brillo la cruza cada tanto */
.sgns-bf__franja { animation: sgnsBfBarre .38s cubic-bezier(.7,0,.3,1) 1.68s both; }
#sgns-bf-portada p.sgns-bf__sgns span { animation: sgnsBfAsoma .5s cubic-bezier(.2,1.2,.4,1) calc(1.95s + var(--i) * .07s) both; }
.sgns-bf__brillo { animation: sgnsBfCruza 4.5s cubic-bezier(.45,0,.2,1) 3.3s infinite; }
.sgns-bf__flash { animation: sgnsBfFlash .5s ease-out 2.02s both; }
#sgns-bf-portada p.sgns-bf__bajada { animation: sgnsBfSubeTexto .7s cubic-bezier(.2,.8,.2,1) 2.4s both; }
#sgns-bf-portada p.sgns-bf__oferta { animation: sgnsBfSello .6s cubic-bezier(.2,1.5,.4,1) 2.5s both, sgnsBfLatido 2.4s ease-in-out 3.8s infinite; }
#sgns-bf-portada .sgns-bf__firma { animation: sgnsBfAparece .8s ease-out 2.9s both; }

@keyframes sgnsBfDolly { from { scale: 1.14; } to { scale: 1; } }
@keyframes sgnsBfRespira { from { scale: 1; } to { scale: 1.03; } }
@keyframes sgnsBfTemblor { 0% { translate: 0 0; } 15% { translate: -.6cqmin .9cqmin; } 30% { translate: .7cqmin -.5cqmin; } 45% { translate: -.4cqmin -.3cqmin; } 60% { translate: .3cqmin .4cqmin; } 80% { translate: -.15cqmin .1cqmin; } 100% { translate: 0 0; } }
@keyframes sgnsBfSube { from { opacity: 0; translate: 0 35%; } to { opacity: 1; translate: 0 0; } }
/* La pista tiene 7 SALE iguales y arranca con la del medio centrada: avanza exactamente una palabra (1/7 de la pista) y vuelve a empezar sin que se note */
@keyframes sgnsBfCorre { from { transform: translateX(-50%); } to { transform: translateX(calc(-50% - 100% / 7)); } }
@keyframes sgnsBfDibujo { to { stroke-dashoffset: 0; } }
@keyframes sgnsBfAparece { from { opacity: 0; } to { opacity: 1; } }
@keyframes sgnsBfTitila { 0%, 100% { opacity: 1; } 50% { opacity: .3; } }
@keyframes sgnsBfEscribe { to { clip-path: inset(0 0 0 0); } }
@keyframes sgnsBfCae { from { opacity: 0; translate: 0 -55%; } 50% { opacity: 1; } to { opacity: 1; translate: 0 0; } }
@keyframes sgnsBfRelleno { from { -webkit-text-fill-color: transparent; } to { -webkit-text-fill-color: #fff; } }
@keyframes sgnsBfBarre { from { scale: 0 1; } to { scale: 1 1; } }
@keyframes sgnsBfAsoma { from { translate: 0 115%; } to { translate: 0 0; } }
@keyframes sgnsBfCruza { 0% { translate: -120% 0; } 40%, 100% { translate: 320% 0; } }
@keyframes sgnsBfFlash { 0% { opacity: 0; } 18% { opacity: .7; } 100% { opacity: 0; } }
@keyframes sgnsBfSubeTexto { from { opacity: 0; translate: 0 calc(var(--u) * 3); } to { opacity: 1; translate: 0 0; } }
@keyframes sgnsBfSello { from { opacity: 0; scale: 2.2; } 60% { opacity: 1; } to { opacity: 1; scale: 1; } }
@keyframes sgnsBfLatido { 0%, 100% { scale: 1; } 50% { scale: 1.045; } }

/* Reducir movimiento: todo aparece con un fundido, sin cámara, temblor, destello ni SALE corriendo */
@media (prefers-reduced-motion: reduce) {
  .sgns-bf__escena, .sgns-bf__flash, .sgns-bf__brillo { animation: none !important; }
  .sgns-bf__flash { opacity: 0; }
  .sgns-bf__sale .sgns-bf__pista { animation: sgnsBfAparece 1s ease-out .1s both !important; }
  .sgns-bf-trazo { stroke-dashoffset: 0; animation: none !important; }
  .sgns-bf-punto { animation: sgnsBfAparece .6s ease-out .4s forwards !important; }
  #sgns-bf-portada p.sgns-bf__kicker { clip-path: none; animation: sgnsBfAparece .8s ease-out .3s both !important; }
  #sgns-bf-portada p.sgns-bf__negro span, #sgns-bf-portada p.sgns-bf__sgns span { animation: sgnsBfAparece .8s ease-out .5s both !important; }
  .sgns-bf__franja { animation: sgnsBfAparece .8s ease-out .4s both !important; }
  #sgns-bf-portada p.sgns-bf__bajada, #sgns-bf-portada p.sgns-bf__oferta, }
</style>
<div class="sgns-bf-portada" id="sgns-bf-portada" role="img" aria-label="BLACK SGNS: descuentos de hasta {{ bf_hasta }}% off">
    <div class="sgns-bf__escena" aria-hidden="true">
        <div class="sgns-bf__sale sgns-bf__sale--1"><div class="sgns-bf__pista"><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span></div></div>
        <div class="sgns-bf__sale sgns-bf__sale--2"><div class="sgns-bf__pista"><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span></div></div>
        <div class="sgns-bf__sale sgns-bf__sale--3"><div class="sgns-bf__pista"><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span><span>SALE</span></div></div>
        <div class="sgns-bf__vineta"></div>
        <p class="sgns-bf__firma sgns-bf__firma--izq">SGNS Studio</p>
        <p class="sgns-bf__firma sgns-bf__firma--der">Black SGNS · 2026</p>
        <div class="sgns-bf__centro">
            <div class="sgns-bf__caja">
                {# Marco: dos corchetes rojos con las esquinas cortadas; se abren arriba (para el rótulo) y abajo #}
                <svg class="sgns-bf__marco" viewBox="0 0 640 420" preserveAspectRatio="none" fill="none" stroke-linecap="square">
                    <path class="sgns-bf-trazo" pathLength="1" d="M200 3H30L3 30V390L30 417H150" stroke="#E60000" stroke-width="4" vector-effect="non-scaling-stroke"/>
                    <path class="sgns-bf-trazo sgns-bf-trazo--2" pathLength="1" d="M440 3H610L637 30V390L610 417H490" stroke="#E60000" stroke-width="4" vector-effect="non-scaling-stroke"/>
                    <rect class="sgns-bf-punto" x="196" y="-1" width="8" height="8" fill="#E60000" stroke="none"/>
                    <rect class="sgns-bf-punto" x="436" y="-1" width="8" height="8" fill="#E60000" stroke="none"/>
                    <rect class="sgns-bf-punto" x="146" y="413" width="8" height="8" fill="#E60000" stroke="none"/>
                    <rect class="sgns-bf-punto" x="486" y="413" width="8" height="8" fill="#E60000" stroke="none"/>
                </svg>
                <p class="sgns-bf__kicker">SGNS Studio</p>
                <p class="sgns-bf__negro"><span style="--i: 0;">B</span><span style="--i: 1;">L</span><span style="--i: 2;">A</span><span style="--i: 3;">C</span><span style="--i: 4;">K</span></p>
                <div class="sgns-bf__franja">
                    <span class="sgns-bf__brillo"></span>
                    <p class="sgns-bf__sgns"><span style="--i: 0;">S</span><span style="--i: 1;">G</span><span style="--i: 2;">N</span><span style="--i: 3;">S</span></p>
                </div>
            </div>
            <p class="sgns-bf__bajada">Descuentos de hasta</p>
            <p class="sgns-bf__oferta"><span class="js-bf-num">{{ bf_hasta }}</span>%<small>OFF</small></p>
        </div>
    </div>
    <div class="sgns-bf__flash"></div>
</div>
<script>
/* El % cuenta de 0 al descuento cuando aparece (a los 2,5 s de terminar la intro de la página). Con "reducir movimiento"
   o sin JavaScript queda directamente en su número */
(function() {
    var el = document.querySelector('#sgns-bf-portada .js-bf-num');
    if (!el || (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches)) { return; }
    var fin = parseInt(el.textContent, 10) || 0;
    el.textContent = '0';
    var raiz = document.documentElement;
    function contar() {
        var t0 = null;
        function paso(t) {
            if (t0 === null) { t0 = t; }
            var p = Math.min(1, (t - t0) / 900);
            el.textContent = String(Math.round(fin * (1 - Math.pow(1 - p, 3))));
            if (p < 1) { requestAnimationFrame(paso); }
        }
        requestAnimationFrame(paso);
    }
    (function esperar() {
        if (raiz.classList.contains('sgns-intro-on')) { setTimeout(esperar, 100); return; }
        setTimeout(contar, 2500);
    })();
})();
</script>
