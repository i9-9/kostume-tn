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
	{# El editor de Tiendanube deja párrafos vacíos (&nbsp;) entre preguntas y todo plano:
	   se limpian y se agrupa cada pregunta con su respuesta en una fila (.kh-faq-item) para la grilla #}
	(function () {
		var body = document.querySelector('.kh-page-body');
		if (!body) return;
		var nodes = Array.prototype.slice.call(body.children);
		var isEmpty = function (el) { return el.tagName === 'P' && !el.textContent.replace(/[\s\u00a0]+/g, '') && !el.querySelector('img, iframe, video'); };
		var isQuestion = function (el) { return el.tagName === 'P' && el.firstElementChild && el.firstElementChild.tagName === 'STRONG' && (el.firstChild === el.firstElementChild || !el.firstChild.textContent.trim()); };
		var hasQuestions = nodes.some(isQuestion);
		if (!hasQuestions) { nodes.forEach(function (n) { if (isEmpty(n)) body.removeChild(n); }); return; }
		var item = null;
		nodes.forEach(function (n) {
			if (isEmpty(n)) { body.removeChild(n); return; }
			if (isQuestion(n)) {
				item = document.createElement('section');
				item.className = 'kh-faq-item';
				var q = document.createElement('h2');
				q.className = 'kh-faq-q';
				var strong = n.firstElementChild;
				q.textContent = strong.textContent.trim();
				strong.parentNode.removeChild(strong);
				while (n.firstChild && (n.firstChild.nodeName === 'BR' || (n.firstChild.nodeType === 3 && !n.firstChild.textContent.trim()))) { n.removeChild(n.firstChild); }
				var a = document.createElement('div');
				a.className = 'kh-faq-a';
				item.appendChild(q);
				item.appendChild(a);
				body.insertBefore(item, n);
				if (n.textContent.trim() || n.querySelector('a, img')) { a.appendChild(n); } else { body.removeChild(n); }
			} else if (item) {
				item.lastChild.appendChild(n);
			}
		});
		body.classList.add('kh-faq');
	})();
</script>
{% endif %}
