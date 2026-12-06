{#
  PDP: modal GUÍA DE TALLES. Imágenes exportadas del editable "Guía de talles unisex" (bilingüe).
  Se abre desde el link .js-size-guide-open en snipplets/product/variants.tpl con .js-trigger-modal-zindex-top:
  store.js mueve el modal a <html> (fuera del body invertido) para que quede fijo a la pantalla.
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
