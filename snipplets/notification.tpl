{# Cookie validation #}

{% if show_cookie_banner and not params.preview %}
    <div class="js-notification js-notification-cookie-banner notification notification-fixed-bottom notification-foreground notification-above text-left" style="display: none;">
        <div>
            <div class="pull-left m-top-quarter m-top-none-xs">{{ 'Al navegar por este sitio <strong>aceptás el uso de cookies</strong> para agilizar tu experiencia de compra.' | translate }}</div>
            <div class="text-right pull-right m-top-xs m-right-double m-right-none-xs">
                <a href="#" class="js-notification-close js-acknowledge-cookies btn btn-primary btn-small">{{ "Entendido" | translate }}</a>
            </div>
        </div>
    </div>
{% endif %}

{# Order notification #}

{% if show_order_cancellation %}
    <div class="js-notification js-notification-order-cancellation notification notification-fixed-bottom notification-secondary" data-url="{{ status_page_url }}" style="display:none;">
        <a href="{{ store.contact_url }}?order_cancellation=true"><strong>{{ "Botón de arrepentimiento" | translate }}</strong></a>
        <a class="js-notification-close js-notification-order-cancellation-close pull-right notification-close" href="#">
            {% include "snipplets/svg/times.tpl" with {fa_custom_class: "fa-lg"} %}</a>
        </a>
    </div>
{% endif %}

{% if order_notification and status_page_url %}
    <div class="js-notification js-notification-status-page notification notification-secondary" data-url="{{ status_page_url }}" style="display:none;">
        <a href="{{ status_page_url }}"><strong>{{ "Seguí acá" | translate }}</strong> {{ "tu última compra" | translate }}</a>
        <a class="js-notification-close js-notification-status-page-close pull-right notification-close" href="#">
            {% include "snipplets/svg/times.tpl" with {fa_custom_class: "fa-lg"} %}
        </a>
    </div>
{% endif %}

{# Aviso de producto agregado. Va adentro del header (header-nav.tpl), que es sticky: cuelga de
   "Carrito" y se ve a cualquier altura de la página. Mismo lenguaje que el carrito lateral. #}

{% if add_to_cart %}
    <div class="js-alert-added-to-cart cart-added notification-hidden" role="status" style="display: none;">
        <div class="cart-added-header">
            <span>{% if current_language.lang == 'en' %}Added to cart{% else %}{{ 'Agregado al carrito' | translate }}{% endif %}</span>
            <button type="button" class="js-cart-notification-close cart-added-close" aria-label="{{ 'Cerrar' | translate }}">
                <svg width="12" height="12" viewBox="0 0 16 16" aria-hidden="true"><path d="M1 1l14 14M15 1L1 15" fill="none" stroke="currentColor" stroke-width="1.4"/></svg>
            </button>
        </div>
        <div class="js-cart-notification-item cart-added-item" data-store="cart-notification-item">
            <div class="cart-added-thumb">
                <img src="" class="js-cart-notification-item-img" alt="" />
            </div>
            <div class="cart-added-data">
                <div class="js-cart-notification-item-name cart-added-name"></div>
                <div class="js-cart-notification-item-variant-container cart-added-meta" style="display: none;">
                    <span class="js-cart-notification-item-variant"></span>
                </div>
                <div class="js-cart-notification-item-price cart-added-price"></div>
            </div>
        </div>
        <a href="#" class="js-toggle-cart js-cart-notification-close js-fullscreen-modal-open btn btn-primary btn-block" data-modal-url="modal-fullscreen-cart">{{ "Ver carrito" | translate }}</a>
    </div>
{% endif %}
