{# Promo marquee — arriba de todo. Infinito: dos mitades idénticas de 10 frases (~2560px cada una, más que cualquier pantalla); la animación corre -50% y vuelve sin salto #}
{# Argentina: 15% off por transferencia (la promo de 6 cuotas terminó el 31/12). Resto del mundo: WORLDWIDE SHIPPING #}
{% set promo_is_ar = false %}
{% for language in languages %}{% if language.active and language.country == 'AR' %}{% set promo_is_ar = true %}{% endif %}{% endfor %}
{# Todos los demás países (también los de habla hispana) ven WORLDWIDE SHIPPING, igual que la landing.
   Repetido 3 veces para que la tira tenga el mismo largo y velocidad #}
{% if promo_is_ar %}
	{% set promo_text = '15% OFF POR TRANSFERENCIA BANCARIA · 15% OFF POR TRANSFERENCIA BANCARIA ·' %}
{% else %}
	{% set promo_text = 'WORLDWIDE SHIPPING · WORLDWIDE SHIPPING · WORLDWIDE SHIPPING ·' %}
{% endif %}
<div class="landing-promo-marquee" aria-hidden="true">
	<div class="landing-promo-marquee-track">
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