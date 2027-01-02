<form class="js-product-form {% if settings.show_description_bottom %}col-xs-12 col-sm-6 col-sm-offset-3 col-md-6 col-md-offset-3 col-lg-6 col-lg-offset-3 {% else %} full-width {% endif %} display-when-content-ready" method="post" action="{{ store.cart_url }}" data-store="product-form-{{ product.id }}">
    <input type="hidden" name="add_to_cart" value="{{product.id}}">

    {# PDP v2 (mockup): sin selector de cantidad; se compra de a 1 #}
    {% set show_product_quantity = false %}
    <input type="hidden" class="js-quantity-input" name="quantity" value="1">

    <div class="product-size-qty-row{% if show_product_quantity %} has-quantity{% endif %}">
        {# Product Variants #}
        {% if product.variations %}
            {% include "snipplets/product/variants.tpl" with {'quickshop': false} %}
        {% endif %}

        {# Talle único: si el producto no tiene variante de talle, igual mostramos la guía #}
        {# No se muestra en accesorios: primera palabra del nombre (GAFAS, CARTERA, FAJA...) o la gift card.
           Las categorías no sirven acá: varios accesorios cuelgan solo de la colección (#49AW25). #}
        {% set pdp_first_word = product.name | lower | split(' ') | first %}
        {% set pdp_is_accessory = pdp_first_word in ['gafas', 'anteojos', 'cartera', 'bolso', 'faja', 'cinturon', 'cinturón', 'lazo', 'gorra', 'gorro', 'gift', 'giftcard'] %}
        {% for variation in product.variations if variation.name|lower in ['talle', 'talles', 'talla', 'size'] %}
        {% else %}
        {% if not pdp_is_accessory %}
            <div class="product-variants pull-left full-width">
                <div class="variant-container btn-variant-container text-left">
                    <span class="variant-label">
                        <span>{{ current_language.lang == 'en' ? 'ONE SIZE' : 'TALLE ÚNICO' }}</span>
                        <a href="#size-guide-modal" class="js-trigger-modal-zindex-top js-size-guide-open size-guide-link btn-link">{{ current_language.lang == 'en' ? 'SIZE GUIDE' : 'GUÍA DE TALLES' }}</a>
                    </span>
                </div>
            </div>
        {% endif %}
        {% endfor %}

        {% if show_product_quantity %}
            <div class="product-quantity product-quantity-inline {% if product.show_installments and not product.variations %} border-none-xs p-top-none-xs {% endif %}">
                <div class="quantity form-group">
                    <label class="quantity-label" for="product-quantity-input">
                        {{ "Cantidad" | translate }}
                    </label>
                    <div class="product-quantity-controls">
                        <button type="button" class="js-quantity-down product-quantity-btn" aria-label="{{ 'Reducir cantidad' | translate }}">
                            <span class="product-quantity-btn-icon" aria-hidden="true">
                                {% include "snipplets/svg/minus.tpl" %}
                            </span>
                        </button>
                        <input id="product-quantity-input" class="js-product-quantity js-quantity-input quantity-input form-control" value="1" type="number" name="quantity{{ item.id }}" min="1" inputmode="numeric" aria-label="{{ "Cantidad" | translate }}">
                        <button type="button" class="js-quantity-up product-quantity-btn" aria-label="{{ 'Aumentar cantidad' | translate }}">
                            <span class="product-quantity-btn-icon" aria-hidden="true">
                                {% include "snipplets/svg/plus.tpl" %}
                            </span>
                        </button>
                    </div>
                </div>
            </div>
        {% endif %}
    </div>

    {# Product Add to Cart button #}
    <div class="row m-top">
        <div class="add-to-cart col-xs-12 col-sm-12 {% if settings.show_description_bottom %} col-md-8 col-md-offset-2 col-lg-8 col-lg-offset-2 {% else %} col-md-12 col-lg-12 {% endif %} m-bottom">
             {% set state = store.is_catalog ? 'catalog' : (product.available ? product.display_price ? 'cart' : 'contact' : 'nostock') %}
            {% set texts = {'cart': "Agregar al carrito", 'contact': "Consultar precio", 'nostock': "Sin stock", 'catalog': "Consultar"} %}

            {# Add to cart CTA. En celular lo reemplaza la barra fija (buy-bar.tpl) #}
            <div class="js-buy-source">
            <input type="submit" class="js-prod-submit-form btn btn-primary js-addtocart {{state}} btn-block" value="{{ texts[state] | translate }}" aria-label="{{ texts[state] | translate }}"  {% if state == 'nostock' %}disabled{% endif %} data-store="product-buy-button">

            {# Fake add to cart CTA visible during add to cart event #}
            {% include 'snipplets/placeholders/button-placeholder.tpl' %}
            </div>

            {% if settings.ajax_cart %}
                <div class="js-added-to-cart-product-message added-to-cart-message pull-left full-width m-bottom-half m-top-quarter" style="display: none;">
                    {% include "snipplets/svg/check-circle.tpl" with {fa_custom_class: "fa-md svg-icon-primary m-right-quarter"} %}
                    <span class="icon-align-middle d-inline-block">
                        {{'Ya agregaste este producto.' | translate }}
                        <a href="#" class="js-toggle-cart js-fullscreen-modal-open btn btn-link p-left-quarter" data-modal-url="modal-fullscreen-cart">{{ 'Ver carrito' | translate }}</a>
                    </span>
                </div>
            {% endif %}
        </div>
    </div>

</form>
{% include 'snipplets/js/product-sizes.js.tpl' %}

{# PDP v2 (mockup): sin link de medios de pago ni calculador de envío; la info va en los acordeones. #}
