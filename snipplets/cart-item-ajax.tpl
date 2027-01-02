{% set show_free_shipping_label = item.product.free_shipping and not (cart.free_shipping.cart_has_free_shipping or cart.free_shipping.min_price_free_shipping.min_price) %}

{# Producto del carrito lateral. is-multiple muestra el precio unitario: lo mantiene al día store.js.tpl #}

<div class="js-cart-item {% if item.product.is_non_shippable %}js-cart-item-non-shippable{% else %}js-cart-item-shippable{% endif %} cart-panel-item {% if item.quantity > 1 %}is-multiple{% endif %}" data-item-id="{{ item.id }}" data-store="cart-item-{{ item.product.id }}">

{# TEMPORAL (2/1/2027). Las páginas quedan en caché hasta 24 h con la hoja de estilos anterior, pero
   el producto del carrito llega siempre con la plantilla nueva: trae sus estilos para verse bien ahí.
   Copia del bloque .cart-panel-item de custom-styles.scss.tpl. Borrar este bloque desde el 4/1/2027. #}
<style>.ajax-cart-table-header{display:none!important}.cart-panel-item{display:flex;gap:var(--k-space-6)}.cart-panel-item+.cart-panel-item{margin-top:var(--k-space-6)}.cart-panel-item-thumb{flex:none;width:46%;max-width:240px}.cart-panel-item-thumb img{display:block;width:100%;aspect-ratio:2/3;object-fit:cover}.cart-panel-item-data{display:flex;flex:1 1 auto;flex-direction:column;min-width:0}.cart-panel-item-name{color:inherit;font-size:var(--k-text-lead);font-weight:700;line-height:1.25;text-transform:uppercase;overflow-wrap:break-word}.cart-panel-item-meta,.cart-panel-item-unit,.cart-panel-item-note{color:var(--k-muted);font-size:var(--k-text-base)}.cart-panel-item-meta{margin-top:var(--k-space-2);text-transform:uppercase}.cart-panel-item-price{margin-top:var(--k-space-4);font-size:var(--k-text-lead)}.cart-panel-item-unit{display:none}.cart-panel-item.is-multiple .cart-panel-item-unit{display:block}.cart-panel-item-actions{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:var(--k-space-2);margin-top:auto;padding-top:var(--k-space-4)}.cart-panel-qty{display:flex;height:var(--k-control-h-sm);border:var(--k-border-w) solid var(--k-ink)}.cart-panel-qty-btn{display:flex;align-items:center;justify-content:center;width:var(--k-control-h-sm);padding:0;background:none;border:0}.cart-panel-qty-btn svg{width:8px;height:8px;fill:var(--k-ink)}.cart-panel-qty-value{position:relative;width:28px}.cart-panel-qty-input{width:100%;height:100%;padding:0;background:none;border:0;color:var(--k-ink);font-size:var(--k-text-base);font-weight:700;text-align:center;-moz-appearance:textfield}.cart-panel-qty-input::-webkit-outer-spin-button,.cart-panel-qty-input::-webkit-inner-spin-button{margin:0;-webkit-appearance:none}.cart-panel-qty .cart-panel-qty-spinner{position:absolute;inset:0;margin:0;background:var(--k-raised)}.cart-panel-qty .cart-panel-qty-spinner svg{position:absolute;top:calc(50% - 6px);left:calc(50% - 6px);width:12px;height:12px;margin:0}.cart-panel-remove{height:var(--k-control-h-sm);padding:0;background:none;border:0;color:var(--k-muted);font-size:var(--k-text-base);text-decoration:underline;text-underline-offset:4px}.cart-panel-remove:hover{color:var(--k-ink)}</style>

  {# Cart item image #}
  <a href="{{ item.url }}" class="cart-panel-item-thumb">
    <img src="{{ item.featured_image | product_image_url('large') }}" alt="{{ item.short_name }}" />
  </a>

  <div class="cart-panel-item-data">

    {# Cart item info #}
    <a href="{{ item.url }}" class="cart-panel-item-name">{{ item.short_name }}</a>
    {% if item.short_variant_name %}
      <div class="cart-panel-item-meta js-cart-variant">{{ item.short_variant_name }}</div>
    {% endif %}

    {# Cart item subtotal #}
    <div class="cart-panel-item-price">
      <span class="js-cart-item-subtotal" data-line-item-id="{{ item.id }}">{{ item.subtotal | money }}</span>
    </div>
    <div class="cart-panel-item-unit">{{ item.unit_price | money }} {% if current_language.lang == 'en' %}each{% else %}c/u{% endif %}</div>
    {% if show_free_shipping_label %}
      <div class="cart-panel-item-note">{{ "Envío" | translate }}: {{ "Gratis" | translate }}</div>
    {% endif %}

    <div class="cart-panel-item-actions">

      {# Cart item quantity controls #}
      <div class="cart-panel-qty">
        <button type="button" class="js-cart-quantity-btn cart-panel-qty-btn" onclick="LS.minusQuantity({{ item.id }}, true)" aria-label="{% if current_language.lang == 'en' %}Decrease quantity{% else %}Restar uno{% endif %}">
          {% include "snipplets/svg/minus.tpl" %}
        </button>
        <div class="cart-panel-qty-value">
          {# Always place this spinner before the quantity input. Tiendanube lo apaga por la clase cart-item-spinner #}
          <span class="js-cart-input-spinner cart-item-spinner cart-panel-qty-spinner" style="display: none;">
            {% include "snipplets/svg/spinner.tpl" with {fa_custom_class: "fa-sm fa-spin svg-text-fill"} %}
          </span>
          <input type="number" name="quantity[{{ item.id }}]" data-item-id="{{ item.id }}" value="{{ item.quantity }}" class="js-cart-quantity-input cart-panel-qty-input" aria-label="{{ 'Cantidad' | translate }}"/>
        </div>
        <button type="button" class="js-cart-quantity-btn cart-panel-qty-btn" onclick="LS.plusQuantity({{ item.id }}, true)" aria-label="{% if current_language.lang == 'en' %}Increase quantity{% else %}Sumar uno{% endif %}">
          {% include "snipplets/svg/plus.tpl" %}
        </button>
      </div>

      {# Cart item delete #}
      <button type="button" class="cart-panel-remove" onclick="LS.removeItem({{ item.id }}, true)">{{ 'Eliminar' | translate }}</button>
    </div>
  </div>
</div>
