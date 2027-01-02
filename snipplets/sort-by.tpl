{% set sort_text = {
    'user': 'Destacado',
    'price-ascending': 'Precio: Menor a Mayor',
    'price-descending': 'Precio: Mayor a Menor',
    'alpha-ascending': 'A - Z',
    'alpha-descending': 'Z - A',
    'created-ascending': 'Más Viejo al más Nuevo',
    'created-descending': 'Más Nuevo al más Viejo',
    'best-selling': 'Más Vendidos',
} %}
{% set has_filters = insta_colors|length > 0 or other_colors|length > 0 or size_properties_values|length > 0 or variants_properties|length > 0 %}

<div class="row">
    <div class="{% if has_filters or show_filters %}col-sm-12 col-xs-6{% else %}col-sm-12{% endif %} form-group select-container sort-by-container m-bottom-half-xs">
        {% if products %}
            {# Filtros propios de talle y stock: product-grid/size-stock-filter.tpl #}
            <button type="button" class="js-kh-filter-toggle kh-filter-toggle" aria-expanded="false" aria-controls="kh-filter">{{ 'Filtrar' | translate }}</button>
        {% endif %}
        <div class="sort-by-field">
        {# Chevron fino, mismo que el selector de país del header #}
        <svg class="sort-by-arrow" width="9" height="9" viewBox="0 0 10 10" aria-hidden="true"><path d="M1 3l4 4 4-4" fill="none" stroke="currentColor" stroke-width="1.2"/></svg>
        <select id="sort" aria-label="{{ 'Ordenar por:' | translate }}" class="js-sort-by sort-by form-control select" style="text-transform: uppercase;">
            {% for sort_method in sort_methods %}
                {# This is done so we only show the user sorting method when the user chooses it #}
                {% if sort_method != 'user' or category.sort_method == 'user' %}
                    <option value="{{ sort_method }}" {% if sort_by == sort_method %}selected{% endif %}>{{ sort_text[sort_method] | t }}</option>
                {% endif %}
            {% endfor %}
        </select>
        </div>
    </div>

    {# Mobile filters #}
    {% if has_filters or show_filters %}
        <div class="col-xs-6 p-top-double text-right visible-xs">
            <a data-target="#filters-mobile" data-modal-url="modal-fullscreen-filters" data-toggle="modal" href="#" class="js-fullscreen-modal-open d-inline-block modal-icon">
                <span class="d-inline-block align-top m-top-quarter text-primary text-uppercase">{{ 'Filtrar' | translate }}</span>
                <div class="nav-icon p-top-none">
                    {% include "snipplets/svg/filter.tpl" %}
                </div>
            </a>
        </div>
    {% endif %}

</div>
