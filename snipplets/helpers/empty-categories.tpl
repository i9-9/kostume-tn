{# Imprime las URLs de las categorías sin productos, entre barras: |https://.../tejidos/|
   Para capturar con {% set x %}{% include %}{% endset %}; lo usan los dos menús (ver layout.tpl).
   Por las dudas: antecede "ok" solo si alguna categoría informó productos. Si la plataforma dejara de
   informarlos, no hay "ok" y el menú muestra todas. No usa {% set %} en loops. #}
{% for category in categories %}{% for sub in category.subcategories %}{% if sub.products | length > 0 %}ok{% else %}|{{ sub.url }}|{% endif %}{% endfor %}{% endfor %}
