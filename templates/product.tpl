{% if product.compare_at_price > product.price %}
{% set price_discount_percentage = ((product.compare_at_price) - (product.price)) * 100 / (product.compare_at_price) %}
{% endif %}

<div id="single-product" class="product-detail js-product-detail js-shipping-calculator-container js-has-new-shipping {% if settings.show_description_bottom %} product-form-below {% endif %}" style="width: 100%; margin-top: 10px;">
    <div class="js-product-container container" data-variants="{{product.variants_object | json_encode }}" style="width: 100%;">
        <div class="row">
            {# Product Image and thumbnails #}
            {% include 'snipplets/product/product-image.tpl' %}
            {#  Product detail, variants, description and social widgets #}
            <div class="product-form-container col-xs-12 {% if settings.show_description_bottom %} text-center text-left-xs container-fluid clear-both {% else %} text-left col-xs-12 col-sm-5 col-md-5 col-lg-5 pdp-form-col {% endif %} m-bottom" data-store="product-info-{{ product.id }}">
                {% if settings.show_description_bottom %}
                <div class="row">
                {% endif %}
                    {# Product name + price (PDP v2 según mockup dic 2026: título grande, precio abajo) #}
                    <div class="pdp-header">
                            <h1 id="product-name" class="product-name pdp-title" itemprop="name" data-store="product-name-{{ product.id }}">{{ product.name }}</h1>
                            <div class="product-price-container pdp-price" data-store="product-price-{{ product.id }}">
                            {% if product.promotional_offer.script.is_percentage_off %}
                                <input class="js-promotional-parameter" type="hidden" value="{{product.promotional_offer.parameters.percent}}">
                            {% endif %}
                            <div class="product-price-row">
                                <span class="js-compare-price-display price-compare" {% if not product.compare_at_price or not product.display_price %}style="display:none;"{% endif %}>
                                    {% if product.compare_at_price %}
                                        {{ product.compare_at_price | money }}
                                    {% endif %}
                                </span>
                                <span class="js-price-display product-price" {% if not product.display_price %}style="display:none;"{% endif %}>
                                    {% if product.display_price %}
                                        {{ product.price | money }}
                                    {% endif %}
                                </span>
                            </div>
                            <div class="product-labels product-labels-price" data-store="product-item-labels">
                                {% if product.promotional_offer %}
                                    <div class="product-label product-label-offer" {% if not product.display_price %}style="display:none;"{% endif %} data-store="product-item-promotion-label">
                                        {% if product.promotional_offer.script.is_percentage_off %}
                                            {{ product.promotional_offer.parameters.percent * 100 }}% OFF
                                        {% elseif product.promotional_offer.script.is_discount_for_quantity %}
                                            {{ product.promotional_offer.selected_threshold.discount_decimal_percentage * 100 }}% OFF
                                            <span class="label-small">{{ "Comprando {1} o más." | translate(product.promotional_offer.selected_threshold.quantity) }}</span>
                                        {% else %}
                                            {% if store.country == 'BR' %}
                                                {{ "Leve {1} Pague {2}" | translate(product.promotional_offer.script.quantity_to_take, product.promotional_offer.script.quantity_to_pay) }}
                                            {% else %}
                                                {{ product.promotional_offer.script.type }}
                                            {% endif %}
                                        {% endif %}
                                    </div>
                                {% else %}
                                    <div class="product-label product-label-offer {% if not product.promotional_offer %} js-offer-label {% endif %}" {% if not product.compare_at_price or product.promotional_offer or not product.display_price %}style="display:none;"{% endif %} data-store="product-item-offer-label">
                                        <span class="js-offer-percentage">{{ price_discount_percentage |round }}</span>% OFF
                                    </div>
                                {% endif %}
                                {% if product.free_shipping %}
                                    <div class="product-label product-label-shipping">
                                        <span class="product-label-icon">
                                            {% include "snipplets/svg/truck.tpl" %}
                                        </span>
                                        <span class="product-label-text">
                                            {{ "Gratis" | translate }}
                                        </span>
                                    </div>
                                {% endif %}
                            </div>
                            {# Precio sin impuestos nacionales (componente nativo de Tiendanube) #}
                            {{ component('price-without-taxes', {
                                    container_classes: "pdp-price-without-taxes",
                                })
                            }}
                            {# Cuotas: máximo sin interés (server-side, formato del mockup) #}
                            {% if product.show_installments and product.display_price and store.country == 'AR' %}
                                {% set pdp_max_no_interest = product.get_max_installments(false) %}
                                {% if pdp_max_no_interest and pdp_max_no_interest.installment > 1 %}
                                    <div class="pdp-installments">{{ pdp_max_no_interest.installment }} cuotas sin interés de {{ pdp_max_no_interest.installment_data.installment_value_cents | money }}</div>
                                {% endif %}
                            {% endif %}
                            <span class="hidden" data-store="stock-product-{{ product.id }}-{% if product.has_stock %}{% if product.stock %}{{ product.stock }}{% else %}infinite{% endif %}{% else %}0{% endif %}"></span>
                            </div>
                    </div>
                    <div class="product-stock-status m-bottom-half" data-store="product-stock-label">
                        <div class="product-label product-label-no-stock js-stock-label" {% if product.has_stock %}style="display:none;"{% endif %}>{{ "Sin stock" | translate }}</div>
                    </div>
                    <div class="pull-left {% if settings.show_description_bottom %}col-xs-12 col-md-6 col-md-offset-3 {% else %} full-width {% endif %}">
                            {% if product.promotional_offer and not product.promotional_offer.script.is_percentage_off and product.display_price %}
                            <div data-store="product-promotion-info">
                                {% if product.promotional_offer.script.is_discount_for_quantity %}
                                    {% for threshold in product.promotional_offer.parameters %}
                                        <h4 class="text-primary promo-title"><strong>{{ "¡{1}% OFF comprando {2} o más!" | translate(threshold.discount_decimal_percentage * 100, threshold.quantity) }}</strong></h4>
                                     {% endfor %}
                                {% else %}
                                    <h4 class="text-primary promo-title"><strong>{{ "¡Llevá {1} y pagá {2}!" | translate(product.promotional_offer.script.quantity_to_take, product.promotional_offer.script.quantity_to_pay) }}</strong></h4>
                                {% endif %}
                                {% if product.promotional_offer.scope_type == 'categories' %}
                                    <p class="font-small promo-message">{{ "Válido para" | translate }} {{ "este producto y todos los de la categoría" | translate }}:
                                    {% for scope_value in product.promotional_offer.scope_value_info %}
                                       {{ scope_value.name }}{% if not loop.last %}, {% else %}.{% endif %}
                                    {% endfor %}</br>{{ "Podés combinar esta promoción con otros productos de la misma categoría." | translate }}</p>
                                {% elseif product.promotional_offer.scope_type == 'all'  %}
                                    <p class="font-small promo-message">{{ "Vas a poder aprovechar esta promoción en cualquier producto de la tienda." | translate }}</p>
                                {% endif %}
                            </div>
                            {% endif %}
                        </div>
                    {# Product Description #}
                    {% if product.description != '' %}
                    <div class="col-xs-12 product-user-description clear-both m-bottom display-when-content-ready" data-store="product-description-{{ product.id }}" style="padding-left: 0;">
                        <div class="user-content">
                            {{ product.description }}
                        </div>
                    </div>
                    {% endif %}
                    {#  **** Product submit form ****  #}
                    {% snipplet 'product/product-form.tpl' %}
                    {# Envíos / Cambios y devoluciones #}
                    {% include 'snipplets/product/product-info-accordions.tpl' %}
                        {% if has_multiple_slides %}
        <div class="hidden-xs clear-both text-center m-top full-width-container">
            <div class="product-thumbnails-slider">
                {% for image in product.images %}
                    <a href="#" class="js-product-thumb product-thumb {% if loop.first %}active{% endif %}" data-slide-index="{{loop.index0}}">
                        <img src="{{ image | product_image_url('small') }}" data-srcset='{{  image | product_image_url('large') }} 480w, {{  image | product_image_url('huge') }} 640w' class="product-thumb-image lazyautosizes lazyload blur-up" {% if image.alt %}alt="{{image.alt}}"{% endif %} />
                    </a>
                {% endfor %}
                
                {# Video thumb #}

                {% include 'snipplets/product/product-video.tpl' with {thumb: true} %}
            </div>
        </div>
    {% endif %}

                    {% snipplet 'placeholders/product-detail-form-placeholder.tpl' %}
                {% if settings.show_description_bottom %}
                </div>
                {% endif %}
            </div>
            {% if settings.show_product_fb_comment_box %}
                {# facebook-comments-user-description-container class is used for external app JS #}
                <div class="facebook-comments-user-description-container col-xs-12 display-when-content-ready">
                    {# Facebook Comments Box #}
                    <div class="fb-comments" data-href="{{ product.social_url }}" data-num-posts="5" data-width="100%"></div>
                </div>
            {% endif %}
        </div>
    </div>
</div>

{# Guía de talles #}
{% include 'snipplets/product/size-guide-modal.tpl' %}

{# Payments modal: must render before related products (they overwrite `product` via include-with) #}
{% set installments_info = product.installments_info_from_any_variant %}
{% include 'snipplets/product/payments/payments.tpl' %}

{# Related Products #}
{% include 'snipplets/product-grid/related-products.tpl' %}

{# Sharing mobile modal 
<div class="modal modal-xs fade modal-xs-bottom" id="sharing-mobile" tabindex="-1" role="dialog" q-hidden="true">
    <div class="modal-xs-dialog">
        <a class="modal-xs-header visible-xs" href="#" data-dismiss="modal">
            {% include "snipplets/svg/times.tpl" with {fa_custom_class: "fa-lg modal-xs-header-icon"} %}
            <span class="modal-xs-header-text">
                {{ 'Compartir ' | translate }} {{ product.name }}
            </span>
        </a>
        <div class="modal-content">
            <div class="modal-xs-body">
                <div class="modal-header hidden-xs">
                    <span class="btn btn-floating pull-right" data-dismiss="modal" aria-label="Close">
                      {% include "snipplets/svg/times.tpl" with {fa_custom_class: "fa-lg "} %}
                    </span>
                    <h4 class="modal-title col-xs-10 p-none m-top-half">{{ 'Compartir ' | translate }}<strong>{{ product.name }}</strong>{{ ' en:' | translate }}</h4>
                </div>
                <div class="modal-body modal-xs-body">
                    {% include "snipplets/product/social-sharing.tpl" with {'mobile': true} %}
                </div>
            </div>
        </div>
    </div>
</div> #}

{# Product video modal on mobile #}

{% include 'snipplets/product/product-video.tpl' with {product_video_modal: true} %}

{# Barra de compra fija en celular: última, para que termine antes del footer #}
{% include 'snipplets/product/buy-bar.tpl' %}
