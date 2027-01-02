{# Celular: barra de compra fija abajo durante toda la PDP. Va última en la página y es position: sticky,
   así que termina justo antes del footer y no lo tapa. El botón dispara el del formulario, que en
   celular queda oculto (.has-buy-bar) pero sigue siendo el que manda: texto, stock y "Agregando...". #}
<div class="js-buy-bar pdp-buy-bar" hidden>
    <button type="button" class="js-buy-bar-size pdp-buy-bar-size btn btn-secondary" hidden></button>
    <button type="button" class="js-buy-bar-cta btn btn-primary btn-block"></button>
</div>
<script>
(function () {
    var bar = document.querySelector('.js-buy-bar');
    var product = document.querySelector('#single-product .js-product-container');
    var source = product && product.querySelector('.js-buy-source');
    var submit = source && source.querySelector('input.js-addtocart');
    if (!submit) return;
    var cta = bar.querySelector('.js-buy-bar-cta');
    var size = bar.querySelector('.js-buy-bar-size');
    var sizes = product.querySelector('.btn-variant-container[data-variant]');
    var adding = '{{ "Agregando..." | translate }}';
    var added = '{{ current_language.lang == 'en' ? 'Added' : (current_language.lang == 'pt' ? 'Adicionado' : 'Agregado') }}';

    function sync() {
        var busy = submit.style.display === 'none';
        var done = busy && !source.querySelector('.js-addtocart-adding.active');
        var text = done ? added : (busy ? adding : submit.value);
        if (cta.textContent !== text) cta.textContent = text;
        cta.disabled = submit.disabled;
        cta.setAttribute('aria-busy', busy ? 'true' : 'false');
        var chosen = sizes && sizes.querySelector('.js-insta-variant.selected:not(.disabled)');
        size.hidden = !chosen;
        if (chosen) {
            var label = sizes.getAttribute('data-variant') + ' ' + chosen.getAttribute('data-option');
            if (size.textContent !== label) size.textContent = label;
        }
    }
    cta.addEventListener('click', function () {
        if (submit.style.display !== 'none') submit.click();
    });
    {# El talle elegido siempre a la vista; al tocarlo lleva a los talles para cambiarlo #}
    size.addEventListener('click', function () {
        sizes.scrollIntoView({ block: 'center', behavior: matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth' });
    });
    new MutationObserver(sync).observe(product.querySelector('form'), {
        attributes: true, subtree: true, attributeFilter: ['style', 'class', 'value', 'disabled']
    });
    {# El theme cambia el texto con .val(), que no avisa como atributo #}
    document.addEventListener('change', function () { setTimeout(sync, 0); });
    product.addEventListener('click', function () { setTimeout(sync, 0); });
    sync();
    bar.hidden = false;
    document.documentElement.classList.add('has-buy-bar');
})();
</script>
