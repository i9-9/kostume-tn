{% if page.handle == 'nosotros' or page.handle == 'about-us' or page.handle == 'about' or page.name == 'Nosotros' %}
	{% include 'snipplets/page/about-us.tpl' %}
{% else %}
<div class="page-content kh-page m-bottom" data-store="page-generic">
	<header class="kh-page-head">
		<h1 class="kh-page-title">{{ page.name }}</h1>
	</header>
	{# All user generated content has the user-content class (pages and product descriptions) #}
	<div class="user-content kh-page-body">
		{{ page.content }}
	</div>
</div>
<script>
	{# El editor de Tiendanube deja párrafos vacíos (&nbsp;) entre preguntas: se sacan para que el ritmo lo dé el diseño #}
	(function () {
		var ps = document.querySelectorAll('.kh-page-body p');
		for (var i = 0; i < ps.length; i++) {
			if (!ps[i].textContent.replace(/[\s\u00a0]+/g, '') && !ps[i].querySelector('img, iframe, video')) { ps[i].parentNode.removeChild(ps[i]); }
		}
	})();
</script>
{% endif %}
