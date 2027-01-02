{# Header: se esconde al bajar y reaparece al subir (estilos: .kh-header-away en custom-styles).
   Es position: sticky, porque con el filtro del <body> position: fixed no se pega a la ventana.
   --kh-header-h: alto ocupado arriba cuando está a la vista; lo usa la columna de info de la PDP. #}
<script>
(function () {
    var header = document.querySelector('.kh-header');
    if (!header) return;
    header.classList.add('kh-header-sticky');
    var root = document.documentElement;
    var last = window.pageYOffset;
    var ticking = false;

    function busy() {
        var body = document.body.classList;
        return body.contains('overflow-none') || body.contains('modal-active') || body.contains('modal-open') ||
            header.classList.contains('search-visible') || !!header.querySelector('.cart-added.notification-visible') || !!header.querySelector('.js-kh-country.open');
    }
    function show(visible) {
        header.classList.toggle('kh-header-away', !visible);
        root.style.setProperty('--kh-header-h', visible ? header.offsetHeight + 'px' : '0px');
    }
    function update() {
        ticking = false;
        {# Sin el rebote de iOS arriba de todo ni al final #}
        var max = root.scrollHeight - window.innerHeight;
        var y = Math.min(Math.max(window.pageYOffset, 0), Math.max(max, 0));
        if (busy()) { last = y; return; }
        {# Arriba de todo siempre a la vista #}
        if (y <= header.offsetHeight) { show(true); last = y; return; }
        if (Math.abs(y - last) < 6) return;
        show(y < last);
        last = y;
    }
    window.addEventListener('scroll', function () {
        if (!ticking) { ticking = true; requestAnimationFrame(update); }
    }, { passive: true });
    {# Menú del celular: se abre a la altura en la que está la página, y al cerrarlo se sigue ahí #}
    header.addEventListener('click', function (e) {
        if (e.target.closest('.js-modal-open')) root.style.setProperty('--kh-scroll-y', window.pageYOffset + 'px');
    }, true);
    {# Con teclado: si el foco entra al header, se muestra #}
    header.addEventListener('focusin', function () { show(true); });
    {# Al agregar un producto, el aviso cuelga del header: se muestra a la altura que sea #}
    var added = header.querySelector('.cart-added');
    if (added) new MutationObserver(function () {
        if (added.classList.contains('notification-visible')) show(true);
    }).observe(added, { attributes: true, attributeFilter: ['class'] });
    show(true);
})();
</script>
