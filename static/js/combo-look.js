// Bloque de combo (app huapps) en la página de producto: título con el ahorro, color sin repetir y total dentro del botón.
(function () {
  function plata(n) {
    return '$' + Math.round(n).toLocaleString('es-AR');
  }

  function armar(grupo) {
    var productos = grupo.querySelector('.huapps-kit-group-products');
    if (!productos) return;

    var cabecera = grupo.querySelector('.sgns-combo-cabecera');
    if (!cabecera) {
      cabecera = document.createElement('div');
      cabecera.className = 'sgns-combo-cabecera';
      cabecera.innerHTML = '<span class="sgns-combo-titulo">Llevá el look completo</span><span class="sgns-combo-ahorro"></span>';
      productos.parentNode.insertBefore(cabecera, productos);
    }

    // Kit "armá tu combo" (el cliente elige 1 de cada grupo, precio fijo): tiene su propio armado
    var pasos = grupo.querySelectorAll('.js-huapps-kit-sub-group');
    if (pasos.length) {
      armarElegir(grupo, cabecera, pasos);
      return;
    }

    // "BUZO JOIN NEGRO (NEGRO)" -> nombre sin el color y el color abajo, sin paréntesis
    grupo.querySelectorAll('.huapps-kit-group-item-name a').forEach(function (a) {
      var variante = a.querySelector('.js-huapps-buy-together-item-name-variant');
      // La app reescribe el texto al elegir talle, ej. "(40, CHOCOLATE)": dejar solo el color
      if (!variante || variante.textContent.indexOf('(') === -1) return;
      var partes = variante.textContent.replace(/[()]/g, '').split(',');
      var color = partes[partes.length - 1].trim();
      a.childNodes.forEach(function (nodo) {
        if (nodo.nodeType === 3 && color) {
          var limpio = nodo.nodeValue.replace(new RegExp('\\s+' + color + '\\s*$', 'i'), ' ');
          if (limpio.trim()) nodo.nodeValue = limpio;
        }
      });
      variante.textContent = color;
    });

    var antes = 0, ahora = 0;
    grupo.querySelectorAll('.js-huapps-buy-together-get-product.is-checked').forEach(function (p) {
      var de = p.querySelector('.js-huapps-buy-together-item-get-prices-de');
      var por = p.querySelector('.js-huapps-buy-together-item-get-prices-por');
      var precio = por ? parseFloat(por.dataset.price) || 0 : 0;
      ahora += precio;
      antes += de ? parseFloat(de.dataset.price) || precio : precio;
    });

    var ahorro = cabecera.querySelector('.sgns-combo-ahorro');
    // Solo escribir si cambia: el MutationObserver de abajo vuelve a llamar a armar() con cada cambio
    var texto = antes > ahora ? 'Ahorrás ' + plata(antes - ahora) : '';
    if (ahorro.textContent !== texto) ahorro.textContent = texto;
    if (ahorro.hidden !== !texto) ahorro.hidden = !texto;

    var form = grupo.closest('form') || document;
    var boton = form.querySelector('.js-huapps-buy-together-add-all-to-cart');
    if (boton && ahora) {
      if (boton.getAttribute('data-total') !== plata(ahora)) boton.setAttribute('data-total', plata(ahora));
      if (!boton.classList.contains('sgns-combo-cta')) boton.classList.add('sgns-combo-cta');
      // El botón vive fuera del recuadro, abajo del probador: se mueve adentro para verlo sin scrollear
      if (boton.parentNode !== grupo) grupo.appendChild(boton);
    }
  }

  // Ojo: el MutationObserver de abajo vuelve a llamar con cada cambio, así que solo se escribe lo que cambió.
  function poner(el, texto) {
    if (el && el.textContent !== texto) el.textContent = texto;
  }
  function clase(el, nombre, si) {
    if (el && el.classList.contains(nombre) !== si) el.classList.toggle(nombre, si);
  }

  function armarElegir(grupo, cabecera, pasos) {
    clase(grupo, 'sgns-kit-elegir', true);
    poner(cabecera.querySelector('.sgns-combo-titulo'), 'Armá tu combo');

    var listos = 0;
    pasos.forEach(function (paso, i) {
      if (paso.getAttribute('data-paso') !== String(i + 1)) paso.setAttribute('data-paso', i + 1);
      // Al cerrarse la lista (por ejemplo al elegir), si el paso quedó arriba fuera de pantalla, se vuelve a él
      var abierto = paso.classList.contains('is-open') ? '1' : '';
      if ((paso.getAttribute('data-abierto') || '') !== abierto) {
        paso.setAttribute('data-abierto', abierto);
        if (!abierto && paso.getBoundingClientRect().top < 0) {
          paso.scrollIntoView({ block: 'center', behavior: 'smooth' });
        }
      }
      // Título de la ventana en celular ("ELEGÍ TU REMERA")
      var lista = paso.querySelector('.js-huapps-kit-sub-group-products-group');
      var etiqueta = paso.querySelector('.huapps-kit-sub-group-label');
      if (lista && etiqueta && lista.getAttribute('data-sgns-titulo') !== etiqueta.textContent.trim()) {
        lista.setAttribute('data-sgns-titulo', etiqueta.textContent.trim());
      }
      // Celular: la lista es una ventana con scroll propio; el scroll suave (Lenis, smooth-scroll.js) se
      // queda afuera para que el dedo mueva la lista y no la página de atrás. En compu la lista va dentro de
      // la página y la rueda tiene que seguir moviendo la página, así que ahí no se marca.
      if (lista) {
        var enCelu = window.matchMedia('(max-width: 767px)').matches;
        if (lista.hasAttribute('data-lenis-prevent') !== enCelu) {
          if (enCelu) lista.setAttribute('data-lenis-prevent', '');
          else lista.removeAttribute('data-lenis-prevent');
        }
      }
      // Prendas con talles: hasta que no se elige uno, el botón "Elegir" no funciona
      paso.querySelectorAll('.js-huapps-buy-together-get-product').forEach(function (prod) {
        // Cada grupo de opciones (talle, color...) tiene que tener una marcada; el color único viene marcado solo
        var falta = false;
        prod.querySelectorAll('.huapps-product-item-variations').forEach(function (grupoOpc) {
          if (grupoOpc.querySelector('.js-huapps-variant-button-cta') && !grupoOpc.querySelector('.js-huapps-variant-button-cta.cta-huapps-active')) falta = true;
        });
        clase(prod, 'sgns-sin-talle', falta && !prod.classList.contains('is-checked'));
      });
      var elegido = paso.querySelector('.js-huapps-buy-together-get-product.is-checked');
      if (elegido) listos++;
      // Foto del producto elegido a la izquierda del paso
      var img = elegido && elegido.querySelector('img.huapps-buy-together-item-image');
      var src = img ? img.getAttribute('src') || '' : '';
      var foto = paso.querySelector('.sgns-kit-foto');
      if (!foto) {
        foto = document.createElement('span');
        foto.className = 'sgns-kit-foto';
        foto.setAttribute('aria-hidden', 'true');
        paso.appendChild(foto);
      }
      if (foto.getAttribute('data-src') !== src) {
        foto.setAttribute('data-src', src);
        foto.style.backgroundImage = src ? 'url("' + src + '")' : '';
      }
    });

    var completo = listos === pasos.length;
    clase(grupo, 'sgns-kit-completo', completo);
    var progreso = cabecera.querySelector('.sgns-combo-ahorro');
    clase(progreso, 'sgns-kit-progreso', true);
    poner(progreso, completo ? 'Combo completo' : listos + ' de ' + pasos.length + ' elegidos');
    if (progreso && progreso.hidden) progreso.hidden = false;

    // El aviso de la app ("Selecciona entre 3 y 3 artículos... elimine al menos 6") se cambia por uno claro
    poner(grupo.querySelector('.huapps-kit-group-rules-alert-info'), 'Elegí 1 de cada uno para completar tu combo');

    // Botón adentro del recuadro, con el precio fijo del kit (el de la página, no la suma de los productos)
    var form = grupo.closest('form') || document;
    var boton = form.querySelector('.js-huapps-buy-together-add-all-to-cart');
    var precio = document.getElementById('price_display');
    if (boton) {
      var total = precio ? precio.textContent.trim() : '';
      if (total && boton.getAttribute('data-total') !== total) boton.setAttribute('data-total', total);
      clase(boton, 'sgns-combo-cta', true);
      if (boton.parentNode !== grupo) grupo.appendChild(boton);
    }
  }

  // Cartelito rojo arriba de un botón ("Seleccioná talle"); se va solo
  function avisar(boton, texto) {
    var ancla = boton.parentNode;
    var aviso = ancla.querySelector(':scope > .sgns-aviso');
    if (!aviso) {
      aviso = document.createElement('span');
      aviso.className = 'sgns-aviso';
      aviso.setAttribute('role', 'alert');
      ancla.classList.add('sgns-aviso-ancla');
      ancla.appendChild(aviso);
    }
    aviso.textContent = texto;
    // Centrado arriba del botón (el ancla es su contenedor, con position: relative)
    aviso.style.left = (boton.offsetLeft + boton.offsetWidth / 2) + 'px';
    aviso.style.top = (boton.offsetTop - 10) + 'px';
    aviso.classList.add('is-visible');
    clearTimeout(aviso._sgnsReloj);
    aviso._sgnsReloj = setTimeout(function () { aviso.classList.remove('is-visible'); }, 1800);
  }

  // El botón se ve siempre habilitado, pero sin talle (o con el combo incompleto) el clic no pasa a la app
  document.addEventListener('click', function (e) {
    if (!e.target.closest) return;
    var elegir = e.target.closest('.sgns-kit-elegir .huapps-buy-together-item-choice-checkbox-label');
    var prod = elegir && elegir.closest('.sgns-sin-talle');
    if (prod) {
      e.preventDefault();
      e.stopImmediatePropagation();
      prod.classList.remove('sgns-falta-talle');
      void prod.offsetWidth;
      prod.classList.add('sgns-falta-talle');
      setTimeout(function () { prod.classList.remove('sgns-falta-talle'); }, 1200);
      avisar(elegir, 'Seleccioná talle');
      return;
    }
    var agregar = e.target.closest('.sgns-kit-elegir .js-huapps-buy-together-add-all-to-cart');
    var grupo = agregar && agregar.closest('.sgns-kit-elegir');
    if (grupo && !grupo.classList.contains('sgns-kit-completo')) {
      e.preventDefault();
      e.stopImmediatePropagation();
      var faltan = [];
      grupo.querySelectorAll('.js-huapps-kit-sub-group:not(.product-selected) .huapps-kit-sub-group-label').forEach(function (l) {
        faltan.push(l.textContent.trim().replace(/^eleg[ií] tu /i, ''));
      });
      avisar(agregar, faltan.length ? 'Falta elegir: ' + faltan.join(', ') : 'Completá tu combo');
    }
  }, true);

  function iniciar() {
    // Si la app de combos no aparece en 10 s, mostrar el formulario normal del producto
    setTimeout(function () {
      document.querySelectorAll('.js-product-form.sgns-es-kit').forEach(function (form) {
        if (!form.querySelector('.js-huapps-buy-together-kit-content')) form.classList.add('sgns-kit-sin-app');
      });
    }, 10000);

    var pendiente = false;
    function revisar() {
      if (pendiente) return;
      pendiente = true;
      requestAnimationFrame(function () {
        pendiente = false;
        document.querySelectorAll('.js-huapps-buy-together-kit-content').forEach(armar);
      });
    }
    revisar();
    new MutationObserver(revisar).observe(document.body, { childList: true, subtree: true, attributes: true, attributeFilter: ['class'] });
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', iniciar);
  else iniciar();
})();
