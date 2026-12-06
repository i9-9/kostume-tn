{# La landing (www.kostumeweb.net) es la home del eshop. Cualquier link a la raíz (logo del checkout, que no se puede editar desde el theme, etc.) va a la landing.
   Solo se redirige la home (/ y /xx/), nunca en la vista previa del admin. Las demás páginas del eshop no se tocan. #}
{% if not params.preview %}
	{% set _landing = settings.landing_url | trim %}
	{% set landing_target = 'https://www.kostumeweb.net/' %}
	{% if _landing and _landing != 'store' %}{% set landing_target = _landing %}{% endif %}
	<script>
		(function () {
			if (/^\/([a-z]{2}\/?)?$/i.test(location.pathname) && !/[?&]preview=/.test(location.search)) {
				location.replace('{{ landing_target | escape('js') }}');
			}
		})();
	</script>
	<noscript><meta http-equiv="refresh" content="0;url={{ landing_target }}"></noscript>
{% endif %}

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
