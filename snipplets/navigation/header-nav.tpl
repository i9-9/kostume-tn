{% set landing_url %}{% snipplet "helpers/landing-url.tpl" %}{% endset %}
{# Header unificado con la landing (kostumeweb.net): logo / #52SS27 · VER TODO / país, búsqueda, cuenta, carrito #}
{% set country_label = {
    'AR': 'Argentina', 'BR': 'Brasil', 'CL': 'Chile', 'MX': 'México', 'US': 'United States', 'UY': 'Uruguay',
    'BE': 'Belgium', 'DE': 'Germany', 'DK': 'Denmark', 'ES': 'España', 'FR': 'France', 'GB': 'United Kingdom',
    'IT': 'Italy', 'NL': 'Netherlands', 'PT': 'Portugal', 'SE': 'Sweden',
    'AE': 'UAE', 'AU': 'Australia', 'JP': 'Japan', 'KR': 'Korea'
} %}
{% set countries_america = ['AR', 'BR', 'CL', 'MX', 'US', 'UY'] %}
{% set countries_europe = ['BE', 'DE', 'DK', 'ES', 'FR', 'GB', 'IT', 'NL', 'PT', 'SE'] %}
{% set countries_asia = ['AE', 'AU', 'JP', 'KR'] %}
<div class="nav-main navbar js-main-navbar js-search-container mobile-nav kh-header" data-store="head">
    <div class="{% if settings.head_fix %}js-head-fixed {% endif %}kh-bar">

        <div class="kh-left">
            <a href="#" class="js-modal-open kh-burger visible-xs" data-toggle="#nav-hamburger" aria-label="{{ 'Menú' | translate }}">
                <span></span><span></span><span></span>
            </a>
            <div id="logo" class="kh-logo{% if not has_logo %} hidden{% endif %}">
                <a href="{{ landing_url }}" aria-label="{{ store.name }}">
                    {% include "snipplets/svg/logo.tpl" %}
                </a>
            </div>
            <div id="no-logo" class="kh-logo{% if has_logo %} hidden{% endif %}">
                <a class="kh-link" href="{{ landing_url }}">{{ store.name }}</a>
            </div>
        </div>

        <nav class="kh-nav js-desktop-nav-links hidden-xs" data-store="navigation">
            <ul class="kh-nav-list">
                {% for item in navigation %}
                    <li class="kh-nav-item{% if item.subitems and item.subitems | length > 1 %} kh-has-dropdown{% endif %}{% if item.current %} selected{% endif %}">
                        <a href="{{ item.url | setting_url }}" class="kh-link kh-nav-link" {% if item.url | is_external %}target="_blank"{% endif %}>{{ current_language.lang == 'en' and item.name | upper == 'VER TODO' ? 'VIEW ALL' : item.name }}</a>
                        {% if item.subitems and item.subitems | length > 1 %}
                            <div class="kh-dropdown kh-nav-dropdown">
                                <ul>
                                    {% for sub in item.subitems %}
                                        {% if sub.name != ('VER ' ~ item.name) and sub.name != ('Ver ' ~ item.name) and not ('ok' in empty_categories and ('|' ~ (sub.url | setting_url) ~ '|') in empty_categories) %}
                                            <li><a href="{{ sub.url | setting_url }}" class="kh-dropdown-link{% if sub.current %} selected{% endif %}">{{ sub.name }}</a></li>
                                        {% endif %}
                                    {% endfor %}
                                </ul>
                            </div>
                        {% endif %}
                    </li>
                {% endfor %}
            </ul>
        </nav>

        <div class="kh-right">
            {% if languages | length > 1 %}
                <div class="kh-country js-kh-country hidden-xs">
                    <button type="button" class="kh-link kh-country-toggle js-kh-country-toggle" aria-haspopup="true" aria-expanded="false">
                        {% for language in languages %}{% if language.active %}{{ attribute(country_label, language.country) | default(language.country) }}{% endif %}{% endfor %}
                        <svg class="kh-chevron" width="9" height="9" viewBox="0 0 10 10" aria-hidden="true"><path d="M1 3l4 4 4-4" fill="none" stroke="currentColor" stroke-width="1.2"/></svg>
                    </button>
                    <div class="kh-dropdown kh-country-dropdown">
                        {% for group_name in ['America', 'Europe', 'Asia Pacific'] %}
                            <div class="kh-country-group">{{ group_name }}</div>
                            <ul>
                                {% for language in languages %}
                                    {% if (group_name == 'America' and language.country in countries_america) or (group_name == 'Europe' and language.country in countries_europe) or (group_name == 'Asia Pacific' and language.country in countries_asia) %}
                                        <li><a href="{{ language.url }}" class="kh-dropdown-link kh-country-link{% if language.active %} selected{% endif %}">{{ attribute(country_label, language.country) | default(language.country) }}</a></li>
                                    {% endif %}
                                {% endfor %}
                            </ul>
                        {% endfor %}
                    </div>
                </div>
            {% endif %}

            <div class="js-nav-icons kh-icons">
                <a id="show-search" href="#" class="js-toggle-search kh-link kh-search" aria-label="{{ 'Buscar' | translate }}">
                    <span class="hidden-xs">{{ 'Buscar' | translate }}</span>
                    <span class="visible-xs kh-search-icon">{% include "snipplets/svg/search.tpl" %}</span>
                </a>
                {% if store.has_accounts %}
                    {% if customer %}
                        <a href="{{ store.customer_home_url }}" class="kh-link kh-account hidden-xs">{{ 'Mi cuenta' | translate }}</a>
                    {% else %}
                        <a href="{{ store.customer_login_url }}" class="kh-link kh-account hidden-xs">{% if current_language.lang == 'en' %}Account{% else %}{{ 'Cuenta' | translate }}{% endif %}</a>
                    {% endif %}
                {% endif %}
                {% if not store.is_catalog %}
                    {% if settings.ajax_cart and template != 'cart' %}
                        <a href="#" class="js-toggle-cart js-fullscreen-modal-open kh-link kh-cart" data-modal-url="modal-fullscreen-cart">
                    {% else %}
                        <a href="{{ store.cart_url }}" class="kh-link kh-cart">
                    {% endif %}
                        {{ 'Carrito' | translate }} (<span class="js-cart-widget-amount kh-cart-count">{{ cart.items_count }}</span>)
                    </a>
                {% endif %}
            </div>
        </div>



        
        <div class="js-search-form-container kh-search-row" style="background: #070707; color: white;">
            <form class="search-bar input-group js-search-form" action="{{ store.search_url }}" method="get" style="display: none; ">
                <input type="search" autocomplete="off" class="form-control search-input js-search-input" name="q" placeholder="{{ 'Buscar' | translate }}" aria-label="{{ 'Buscador' | translate }}" style="color: white; text-transform: uppercase;">
                <span class="input-group-btn">
                    <button type="submit" class="search-submit hidden-xs btn p-right-none" value="{{ "Buscar" | translate }}" aria-label="{{ "Buscar" | translate }}">
                        {% include "snipplets/svg/search.tpl" with {fa_custom_class: "fa-xl svg-maincolor-color 
                        back-arrow p-left-none"} %}
                    </button>
                    <a href="#" style="display:none;" class="js-delete-search">
                        {% include "snipplets/svg/times.tpl" with {fa_custom_class: "fa-xl svg-maincolor-color 
                        back-arrow p-left-none"} %}
                    </a>
                    <a href="#" class="js-toggle-search js-close-search kh-link kh-search-close">{{ 'Cerrar' | translate }}</a>
                </span>
            </form>
        </div>
    </div> 
    {# Sugerencias del buscador (AJAX). Adentro del header para que bajen con él #}
    <div class="js-search-suggest search-suggest"></div>
    {% include 'snipplets/notification.tpl' with {add_to_cart: true} %}
    {% include 'snipplets/notification.tpl' with {order_notification: true} %}
</div>
{% include 'snipplets/js/header-scroll.js.tpl' %}

{% if not settings.head_fix and ( not store.is_catalog and template != 'cart' ) %}

{# Fixed desktop title and cart widget #}
<div class="navbar navbar-fixed-top js-desktop-fixed-summary fixed-summary hidden-xs">
    <div class="nav-title col-sm-6 col-md-6 h4 text-wrap">
        {% snipplet "navigation/fixed-page-title.tpl" %}
    </div>
    <div class="col-sm-6 col-md-6 text-right m-top-quarter">
        {% if not store.is_catalog and template != 'cart' %}
            {% if settings.ajax_cart %}
                {% snipplet "cart-widget-ajax.tpl" as "cart" %}
            {% else %}
                {% snipplet "cart-widget.tpl" as "cart" %}
            {% endif %}
        {% endif %}
    </div>
</div>
{% endif %}

{# Categories list for mobile #}
<div class="js-categories-mobile-container" style="display:none;">
    <ul class="modal-xs js-categories-mobile mobile-nav-categories-container">
        <li> 
            <a href="#" class="js-toggle-mobile-categories btn btn-floating pull-right p-relative m-all-half" aria-label="{{ "Cerrar" | translate }}">{% include "snipplets/svg/times.tpl" with {fa_custom_class: "fa-xl"} %}</a>
        </li>
        <li>
            <a class="modal-xs-list-item darker text-uppercase weight-strong"  href="{{ store.products_url }}">
                {{ 'Ver todos los productos' | translate }}
            </a>
        </li>
        {% snipplet "navigation/navigation-mobile-categories.tpl" %}
    </ul>
    {% for category in categories %}
        {% snipplet "navigation/navigation-mobile-categories-panels.tpl" %}
    {% endfor %}
</div>

{# AJAX Cart Panel #}
{% if not store.is_catalog and template != 'cart' and settings.ajax_cart %}
    {% snipplet "cart-panel-ajax.tpl" %}
 {% endif %}


{# Search backdrop #}
<div id="search-backdrop" class="js-search-backdrop js-close-search js-toggle-search backdrop search-backdrop" style="display: none;"></div>

{# Go to top button #}
<a href="#" class="js-scroll-top btn-go-top btn-primary btn-icon btn-small hidden-xs" style="display:none;" aria-label="{{ "Subir" | translate }}">
   {% include "snipplets/svg/chevron-up.tpl" with {fa_custom_class: "fa-sm"} %}
</a>

{# Show cookie validation message #}

{% include "snipplets/notification.tpl" with {show_cookie_banner: true} %}

{# Add notification for order cancellation #}
{% if store.country == 'AR' and template == 'home' and status_page_url %}
    {% include "snipplets/notification.tpl" with {show_order_cancellation: true} %}
{% endif %}

{# Selector de país: abre/cierra con click, cierra con click afuera o Escape #}
<script>
(function () {
    document.addEventListener('click', function (e) {
        var toggle = e.target.closest ? e.target.closest('.js-kh-country-toggle') : null;
        var boxes = document.querySelectorAll('.js-kh-country');
        for (var i = 0; i < boxes.length; i++) {
            var box = boxes[i];
            var btn = box.querySelector('.js-kh-country-toggle');
            if (toggle && box.contains(toggle)) {
                var open = !box.classList.contains('open');
                box.classList.toggle('open', open);
                btn.setAttribute('aria-expanded', open ? 'true' : 'false');
            } else if (!box.contains(e.target)) {
                box.classList.remove('open');
                btn.setAttribute('aria-expanded', 'false');
            }
        }
    });
    document.addEventListener('keydown', function (e) {
        if (e.key !== 'Escape') return;
        var boxes = document.querySelectorAll('.js-kh-country.open');
        for (var i = 0; i < boxes.length; i++) {
            boxes[i].classList.remove('open');
            boxes[i].querySelector('.js-kh-country-toggle').setAttribute('aria-expanded', 'false');
        }
    });
})();
</script>

{# Buscador: Escape lo cierra igual que CERRAR #}
<script>
document.addEventListener('keydown', function (e) {
    if (e.key !== 'Escape') return;
    var close = document.querySelector('.kh-header.search-visible .kh-search-close');
    if (close) close.click();
});
</script>

{# Menú mobile en desktop achicado: el theme enlaza el click del menú solo si la ventana ya era < 767px al cargar.
   Si se cargó más ancha y después se achica, el burger no abría. Mismo comportamiento, enlazado en delegado. #}
<script>
(function () {
    if (window.innerWidth < 767) return;
    function toggleBody() { document.body.classList.toggle('overflow-none'); document.body.classList.toggle('modal-active'); }
    function hide(el) { if (el && el.classList.contains('modal-show')) { el.classList.remove('modal-show'); setTimeout(function () { if (!el.classList.contains('modal-show')) el.style.display = 'none'; }, 420); } }
    document.addEventListener('click', function (e) {
        if (window.innerWidth >= 767 || !e.target.closest) return;
        var open = e.target.closest('.js-modal-open');
        var close = e.target.closest('.js-modal-close');
        var overlay = e.target.closest('.js-modal-overlay');
        if (open) {
            e.preventDefault();
            var modal = document.querySelector(open.getAttribute('data-toggle'));
            toggleBody();
            if (!modal) return;
            if (modal.classList.contains('modal-show')) { hide(modal); }
            else { modal.style.display = 'block'; void modal.offsetWidth; modal.classList.add('modal-show'); }
        } else if (close) {
            e.preventDefault();
            toggleBody();
            hide(close.closest('.js-modal'));
        } else if (overlay) {
            e.preventDefault();
            toggleBody();
            var modals = document.querySelectorAll('.js-modal');
            for (var i = 0; i < modals.length; i++) hide(modals[i]);
        }
    });
})();
</script>

{# Carrito: totales AJAX vuelven como "$ 520.000,00" -> "$520.000"; variante "(1)" -> "Talle 1" #}
<script>
(function () {
    var MONEY = '.js-cart-total, .js-cart-subtotal, .js-cart-installments, .js-cart-item-subtotal, .js-ajax-cart-total';
    var VARIANT = '.js-cart-variant';
    function fixMoney(el) {
        var t = el.textContent;
        var n = t.replace(/\$\s+/g, '$').replace(/,00(?!\d)/g, '');
        if (n !== t) el.textContent = n;
    }
    function fixVariant(el) {
        if (el.getAttribute('data-kh-done')) return;
        var v = el.textContent.replace(/[()]/g, '').trim();
        el.textContent = (v.length <= 3 ? '{{ current_language.lang == 'en' ? 'Size' : 'Talle' }} ' : '') + v;
        el.setAttribute('data-kh-done', '1');
    }
    function fixAll(root) {
        var i, els = root.querySelectorAll(MONEY);
        for (i = 0; i < els.length; i++) fixMoney(els[i]);
        els = root.querySelectorAll(VARIANT);
        for (i = 0; i < els.length; i++) fixVariant(els[i]);
    }
    function start() {
        fixAll(document);
        if (!window.MutationObserver) return;
        new MutationObserver(function (muts) {
            for (var i = 0; i < muts.length; i++) {
                var node = muts[i].target.nodeType === 3 ? muts[i].target.parentNode : muts[i].target;
                if (!node || !node.closest) continue;
                var money = node.closest(MONEY);
                if (money) fixMoney(money);
                fixAll(node);
            }
        }).observe(document.body, { childList: true, subtree: true, characterData: true });
    }
    if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start); else start();
})();
</script>
