{# PDP: los talles sin stock se ven como un botón deshabilitado y no se pueden elegir.
   El stock sale de data-variants. Va pegado al formulario para que no se vea el cambio al cargar. #}
<script>
(function () {
    var box = document.querySelector('#single-product .js-product-container');
    if (!box) return;
    var variants;
    try { variants = JSON.parse(box.getAttribute('data-variants')) || []; } catch (e) { return; }
    var selects = box.querySelectorAll('.js-variation-option');
    var groups = box.querySelectorAll('.btn-variant-container[data-variant]');

    {# ¿Hay stock de esta opción, con lo elegido en las otras variantes (ej. el color)? #}
    function inStock(index, value) {
        return variants.some(function (v) {
            if (!v.available || String(v['option' + index]) !== value) return false;
            for (var i = 0; i < selects.length; i++) {
                if (i !== index && String(v['option' + i]) !== selects[i].value) return false;
            }
            return true;
        });
    }
    function update() {
        for (var g = 0; g < groups.length; g++) {
            var name = groups[g].getAttribute('data-variant');
            {# El color se puede elegir siempre: cambia qué talles hay #}
            var isColor = /^(color|cor)$/i.test(name);
            var index = -1;
            for (var s = 0; s < selects.length; s++) {
                var label = selects[s].parentNode.querySelector('.variant-label');
                if (label && label.textContent.trim() === name) index = s;
            }
            if (index < 0) continue;
            var options = groups[g].querySelectorAll('.js-insta-variant');
            for (var o = 0; o < options.length; o++) {
                var el = options[o];
                var value = el.getAttribute('data-option');
                var off = !isColor && !inStock(index, value);
                el.classList.toggle('disabled', off);
                el.setAttribute('aria-disabled', off ? 'true' : 'false');
                el.setAttribute('aria-pressed', selects[index].value === value ? 'true' : 'false');
                el.setAttribute('aria-label', name + ' ' + value + (off ? ', {{ "Sin stock" | translate | lower }}' : ''));
                el.tabIndex = off ? -1 : 0;
            }
        }
    }
    {# En captura, antes que el click del theme #}
    box.addEventListener('click', function (e) {
        if (e.target.closest('.js-insta-variant.disabled')) { e.preventDefault(); e.stopPropagation(); return; }
        if (e.target.closest('.js-insta-variant')) setTimeout(update, 0);
    }, true);
    box.addEventListener('keydown', function (e) {
        var el = e.target.closest('.js-insta-variant');
        if (el && (e.key === 'Enter' || e.key === ' ')) { e.preventDefault(); el.click(); }
    });
    update();
})();
</script>
