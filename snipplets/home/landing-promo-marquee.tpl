{# Promo marquee — arriba de todo. Infinito: dos mitades idénticas de 10 frases (~2560px cada una, más que cualquier pantalla); la animación corre -50% y vuelve sin salto #}
{# Promo 6 cuotas solo para Argentina (pedido de Diego, dic 2026); el resto de los países sigue con el texto de siempre. Texto más largo → animación más lenta para mantener la velocidad #}
{% set promo_is_ar = false %}
{% for language in languages %}{% if language.active and language.country == 'AR' %}{% set promo_is_ar = true %}{% endif %}{% endfor %}
{# Igual que la landing: países en inglés ven WORLDWIDE SHIPPING (repetido 3 veces para que la tira tenga el mismo largo y velocidad) #}
{% if promo_is_ar %}
	{% set promo_text = '6 CUOTAS SIN INTERÉS HASTA EL 31 DE DICIEMBRE - 15% OFF POR TRANSFERENCIA BANCARIA ·' %}
{% elseif current_language.lang == 'es' %}
	{% set promo_text = '15% OFF POR TRANSFERENCIA BANCARIA - HASTA 3 CUOTAS SIN INTERÉS ·' %}
{% else %}
	{% set promo_text = 'WORLDWIDE SHIPPING · WORLDWIDE SHIPPING · WORLDWIDE SHIPPING ·' %}
{% endif %}
<div class="landing-promo-marquee" aria-hidden="true">
	<div class="landing-promo-marquee-track"{% if promo_is_ar %} style="animation-duration: 45s;"{% endif %}>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
		<span>{{ promo_text }}&nbsp;</span>
	</div>
</div>