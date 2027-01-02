{# Menú mobile con el layout de la landing (kostumeweb.net): cruz + logo arriba, filas con filete,
   categorías de VER TODO siempre visibles (con "Ver todo" primero) y selector de país abajo. #}
{% set landing_url %}{% snipplet "helpers/landing-url.tpl" %}{% endset %}
<div class="modal-with-fixed-footer kh-mnav">
    <div class="modal-scrollable-area">
        <div class="kh-mnav-top">
            <a href="#" class="js-modal-close kh-mnav-close" aria-label="{{ 'Cerrar' | translate }}">
                <svg width="16" height="16" viewBox="0 0 16 16" aria-hidden="true"><path d="M1 1l14 14M15 1L1 15" fill="none" stroke="currentColor" stroke-width="1"/></svg>
            </a>
            <a href="{{ landing_url }}" class="kh-mnav-logo" aria-label="{{ store.name }}">
                {% include "snipplets/svg/logo.tpl" %}
            </a>
        </div>

        <ul class="kh-mnav-list" data-store="navigation">
            {% for item in navigation %}
                {% if item.subitems and item.subitems | length > 1 %}
                    <li class="kh-mnav-item kh-mnav-group">
                        <a href="{{ item.url | setting_url }}" class="kh-mnav-row{% if item.current %} selected{% endif %}">
                            {{ current_language.lang == 'en' and item.name | upper == 'VER TODO' ? 'VIEW ALL' : item.name }}
                            <svg class="kh-mnav-arrow" width="9" height="9" viewBox="0 0 10 10" aria-hidden="true"><path d="M3 1l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.4"/></svg>
                        </a>
                        <ul class="kh-mnav-sub">
                            {# Si la categoría ya se llama "Ver todo", no repetir el link #}
                            {% set kh_all_label = current_language.lang == 'en' ? 'VIEW ALL' : ('Ver todo' | translate | upper) %}
                            {% if item.name | upper != 'VER TODO' and item.name | upper != 'VIEW ALL' and item.name | upper != kh_all_label %}
                                <li><a href="{{ item.url | setting_url }}" class="kh-mnav-sublink kh-mnav-sublink-all">{{ kh_all_label }}</a></li>
                            {% endif %}
                            {% for sub in item.subitems %}
                                {% if sub.name != ('VER ' ~ item.name) and sub.name != ('Ver ' ~ item.name) and not ('ok' in empty_categories and ('|' ~ (sub.url | setting_url) ~ '|') in empty_categories) %}
                                    <li><a href="{{ sub.url | setting_url }}" class="kh-mnav-sublink{% if sub.current %} selected{% endif %}">{{ sub.name }}</a></li>
                                {% endif %}
                            {% endfor %}
                        </ul>
                    </li>
                {% else %}
                    <li class="kh-mnav-item">
                        <a href="{{ item.url | setting_url }}" class="kh-mnav-row{% if item.current %} selected{% endif %}" {% if item.url | is_external %}target="_blank"{% endif %}>
                            {{ current_language.lang == 'en' and item.name | upper == 'VER TODO' ? 'VIEW ALL' : item.name }}
                            <svg class="kh-mnav-arrow" width="9" height="9" viewBox="0 0 10 10" aria-hidden="true"><path d="M3 1l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.4"/></svg>
                        </a>
                    </li>
                {% endif %}
            {% endfor %}
        </ul>

        {% if languages | length > 1 %}
            {% set country_label = {
                'AR': 'Argentina', 'BR': 'Brasil', 'CL': 'Chile', 'MX': 'México', 'US': 'United States', 'UY': 'Uruguay',
                'BE': 'Belgium', 'DE': 'Germany', 'DK': 'Denmark', 'ES': 'España', 'FR': 'France', 'GB': 'United Kingdom',
                'IT': 'Italy', 'NL': 'Netherlands', 'PT': 'Portugal', 'SE': 'Sweden',
                'AE': 'UAE', 'AU': 'Australia', 'JP': 'Japan', 'KR': 'Korea'
            } %}
            {% set countries_america = ['AR', 'BR', 'CL', 'MX', 'US', 'UY'] %}
            {% set countries_europe = ['BE', 'DE', 'DK', 'ES', 'FR', 'GB', 'IT', 'NL', 'PT', 'SE'] %}
            {% set countries_asia = ['AE', 'AU', 'JP', 'KR'] %}
            {# País: fila más con el resto del menú; al tocarla despliega los países en 3 columnas (como la portada de la landing) #}
            <div class="js-kh-country kh-mnav-country">
                <button type="button" class="kh-mnav-row kh-mnav-country-row js-kh-country-toggle" aria-haspopup="true" aria-expanded="false">
                    <span class="kh-mnav-label">{{ 'País' | translate }}</span>
                    <span class="kh-mnav-country-current">
                        {% for language in languages %}{% if language.active %}{{ attribute(country_label, language.country) | default(language.country) }}{% endif %}{% endfor %}
                        <svg class="kh-mnav-chevron" width="9" height="9" viewBox="0 0 10 10" aria-hidden="true"><path d="M1 3l4 4 4-4" fill="none" stroke="currentColor" stroke-width="1.2"/></svg>
                    </span>
                </button>
                <div class="kh-mnav-countries">
                    {% for group_name in ['America', 'Europe', 'Asia Pacific'] %}
                        <div class="kh-mnav-countries-col">
                            <div class="kh-mnav-label">{{ group_name }}</div>
                            <ul>
                                {% for language in languages %}
                                    {% if (group_name == 'America' and language.country in countries_america) or (group_name == 'Europe' and language.country in countries_europe) or (group_name == 'Asia Pacific' and language.country in countries_asia) %}
                                        <li><a href="{{ language.url }}" class="kh-mnav-country-link{% if language.active %} selected{% endif %}">{{ attribute(country_label, language.country) | default(language.country) }}</a></li>
                                    {% endif %}
                                {% endfor %}
                            </ul>
                        </div>
                    {% endfor %}
                </div>
            </div>
        {% endif %}
    </div>
    <div class="hamburger-panel-first-row">
        <ul class="mobile-nav-fixed-bottom clear-both">
            <div class="mobile-accounts p-top-half p-bottom-half" data-store="account-links">
                 {% if not customer %}
                    {% if 'mandatory' not in store.customer_accounts %}
                    <li class="mobile-accounts-item">{{ "Crear cuenta" | translate | a_tag(store.customer_register_url, '', 'font-body border-bottom-none-xs border-top-none-xs text-primary')}}</li>
                    {% endif %}
                    <li class="mobile-accounts-item">{{ "Iniciar sesión" | translate | a_tag(store.customer_login_url, '', 'font-body border-top-none-xs text-primary') }}</li>
                {% else %}
                    {% set customer_short_name = customer.name|split(' ')|slice(0, 1)|join %}
                    <li class="mobile-accounts-item">{{ "¡Hola, {1}!" | t(customer_short_name) | a_tag(store.customer_home_url, {class: 'font-body border-bottom-none-xs border-top-none-xs text-primary weight-strong'})}}</li>
                    <li class="mobile-accounts-item">{{ "Cerrar sesión" | translate | a_tag(store.customer_logout_url, '', 'font-body border-top-none-xs text-primary') }}</li>
                {% endif %}
            </div>
        </ul>
    </div>
</div>
