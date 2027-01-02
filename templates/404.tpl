{% set show_help = not has_products %}
{% if show_help %}
	<div class="row-fluid">
		{% include 'snipplets/defaults/show_help_product.tpl' %}
	</div>
{% else %}
	{# En la 404 no sirve current_language: el idioma se deduce de un texto que sí traduce Tiendanube #}
	{% set all_products = "Ver todos los productos" | translate %}
	<section class="page-404" data-store="page-404">
		<header class="page-404-header">
			<h1 class="page-404-title">{% if 'See all' in all_products %}Page not found{% elseif 'Ver todos os' in all_products %}Página não encontrada{% else %}Página no encontrada{% endif %}</h1>
		</header>

		<div class="page-404-body">
			<p class="page-404-message">{{ "La página que estás buscando no existe." | translate }}</p>
			<a class="page-404-link" href="{{ store.products_url }}">{{ all_products }}</a>
			<a class="page-404-link page-404-link-secondary" href="https://www.kostumeweb.net/">{% if 'See all' in all_products %}Back to home{% elseif 'Ver todos os' in all_products %}Voltar ao início{% else %}Volver al inicio{% endif %}</a>
		</div>

		{% if sections.primary.products %}
			<div class="page-404-featured category-grid-container">
				<h2 class="page-404-featured-title">{{ "Productos destacados" | translate }}</h2>
				<div class="category-products-grid">
					<div class="product-row js-masonry-grid row">
						{% for product in sections.primary.products %}
							{% include 'snipplets/single_product.tpl' %}
						{% endfor %}
					</div>
				</div>
			</div>
		{% endif %}
	</section>
{% endif %}
