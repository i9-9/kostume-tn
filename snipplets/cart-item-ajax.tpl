{% set show_free_shipping_label = item.product.free_shipping and not (cart.free_shipping.cart_has_free_shipping or cart.free_shipping.min_price_free_shipping.min_price) %}

{# Producto del carrito lateral. is-multiple muestra el precio unitario: lo mantiene al día store.js.tpl #}

<div class="js-cart-item {% if item.product.is_non_shippable %}js-cart-item-non-shippable{% else %}js-cart-item-shippable{% endif %} cart-panel-item {% if item.quantity > 1 %}is-multiple{% endif %}" data-item-id="{{ item.id }}" data-store="cart-item-{{ item.product.id }}">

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
          {# Always place this spinner before the quantity input #}
          <span class="js-cart-input-spinner cart-panel-qty-spinner" style="display: none;">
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
