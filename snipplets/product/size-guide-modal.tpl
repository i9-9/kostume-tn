{#
  PDP: modal GUÍA DE TALLES. Imágenes exportadas del editable "Guía de talles unisex" (bilingüe).
  Se abre desde el link .js-size-guide-open en snipplets/product/variants.tpl.
#}
<div id="size-guide-modal" class="modal fade size-guide-modal" tabindex="-1" role="dialog" aria-labelledby="size-guide-title" aria-hidden="true">
    <div class="modal-dialog size-guide-dialog" role="document">
        <div class="modal-content size-guide-content">
            <div class="size-guide-header">
                <span id="size-guide-title" class="size-guide-title">{{ current_language.lang == 'en' ? 'SIZE GUIDE' : 'GUÍA DE TALLES' }}</span>
                <button type="button" class="size-guide-close" data-dismiss="modal" aria-label="{{ 'Cerrar' | translate }}">
                    {% include "snipplets/svg/times.tpl" with {fa_custom_class: "fa-md"} %}
                </button>
            </div>
            <div class="size-guide-body">
                <img class="lazyload" src="{{ 'images/empty-placeholder.png' | static_url }}" data-src="{{ 'images/guia-talles-1.jpg' | static_url }}" width="1400" height="1704" alt="Guía de talles unisex: pecho, cintura natural y cadera en cm para talles 1 a 4, con equivalencias EU y S a XL. Estatura de referencia 174 cm, largo de brazo 61 cm.">
                <img class="lazyload" src="{{ 'images/empty-placeholder.png' | static_url }}" data-src="{{ 'images/guia-talles-2.jpg' | static_url }}" width="1400" height="1704" alt="Tipos de calce: al cuerpo, recto y oversize.">
            </div>
        </div>
    </div>
</div>
<script>
  {# El body tiene filter:invert(1), así que position:fixed se ancla al body y no al viewport:
     el modal quedaba arriba de la página, más alto que la pantalla y sin poder cerrarse.
     Al abrir, lo posicionamos sobre la parte visible y con el alto de la ventana (scroll interno). #}
  (function () {
    function placeSizeGuide() {
      var m = document.getElementById('size-guide-modal');
      if (!m) return;
      m.style.position = 'absolute';
      m.style.top = (window.pageYOffset || document.documentElement.scrollTop) + 'px';
      m.style.height = window.innerHeight + 'px';
      m.style.bottom = 'auto';
    }
    document.addEventListener('click', function (e) {
      if (e.target.closest && e.target.closest('.js-size-guide-open')) placeSizeGuide();
    }, true);
    window.addEventListener('resize', function () {
      var m = document.getElementById('size-guide-modal');
      if (m && m.classList.contains('in')) m.style.height = window.innerHeight + 'px';
    });
  })();
</script>
