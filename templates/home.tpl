{# Brand landing (ported from kostume-location /home)
   - Video hero + tagline + galería de productos (sections.primary)
   - Marquee: layout.tpl (arriba del navbar)
   - Header + footer = los del theme TN (layout.tpl) #}

{% set show_help = not has_products %}

{% if show_help and not params.preview %}
	{% include 'snipplets/defaults/show_help.tpl' %}
{% else %}

	{% include 'snipplets/home/landing-video-hero.tpl' %}

	<h1 class="landing-tagline">
		Original ready-to-wear designed in Buenos Aires. Made in Argentina
	</h1>

	{% include 'snipplets/home/landing-product-gallery.tpl' %}

{% endif %}
