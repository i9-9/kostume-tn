{# About Us — Spanish only when the active country is Argentina. #}
{% set about_ar = current_language.country == 'AR' %}

<article class="about-us" data-store="page-about" lang="{% if about_ar %}es{% else %}en{% endif %}">
	<figure class="about-us-photo about-us-photo-studio">
		<img
			src="{{ 'images/about/creators-studio.jpg' | static_url }}"
			alt="{% if about_ar %}Camila Milessi y Emiliano Blanco, creadores de Kostüme{% else %}Camila Milessi and Emiliano Blanco, founders of Kostüme{% endif %}"
			width="682"
			height="1024"
		>
	</figure>

	<div class="about-us-copy">
		{% if about_ar %}
			<p class="about-us-tagline">Somos una marca de Prêt-à-porter original diseñado en Buenos Aires. Hecho en Argentina.</p>

			<h2 class="about-us-heading">Los creadores</h2>
			<p>Camila Milessi y Emiliano Blanco crearon Kostüme en el año 2001 respondiendo al deseo de hacer lo que les gustaba. La marca integró un movimiento que sentó las bases del diseño independiente argentino, gestado por los primeros egresados de la carrera de Diseño de Indumentaria de la Universidad de Buenos Aires. La resignificación de elementos de la arquitectura, el cine, la música y las vanguardias artísticas, moldeó una identidad con impronta local, que se consolidó a lo largo de más de 40 colecciones que se sucedieron desde entonces. Su naturaleza dinámica los impulsa a salir una y otra vez de la zona de confort. Esa es la base de la evolución de la marca y se refleja en la incorporación de nuevas generaciones de usuarios.</p>
		{% else %}
			<p class="about-us-tagline">We are an original prêt-à-porter brand designed in Buenos Aires. Made in Argentina.</p>

			<h2 class="about-us-heading">The creators</h2>
			<p>Camila Milessi and Emiliano Blanco founded Kostüme in 2001, answering a desire to do what they loved. The brand became part of a movement that laid the foundations of independent Argentine design, born among the first graduates of the Fashion Design program at the University of Buenos Aires. A rereading of architecture, cinema, music, and the artistic avant-garde shaped an identity with a local imprint — one that has taken hold across more than forty collections since then. Their restlessness keeps pushing them out of their comfort zone, again and again. That is the basis of the brand’s evolution, and it shows in the arrival of new generations of wearers.</p>
		{% endif %}
	</div>

	<figure class="about-us-photo about-us-photo-light">
		<img
			src="{{ 'images/about/creators-light.jpg' | static_url }}"
			alt="Camila Milessi y Emiliano Blanco"
			width="1024"
			height="682"
		>
	</figure>

	<div class="about-us-copy">
		{% if about_ar %}
			<h2 class="about-us-heading">Concepto</h2>
			<p>Kostüme entiende el poder de la síntesis. Cada colección está atravesada por un universo de referencias, que van desde un viaje a Berlín, hasta la obra de Juergen Teller, pasando por Stanley Kubrick o la movida Mánchester, porque como dicen los diseñadores, “siempre volvés a lo que te emociona”. De la abstracción al producto real, se interpone un método de pensamiento capaz de traducir ese mundo propio, en prendas y accesorios de líneas puras y funcionales. A partir de la visión del cuerpo en movimiento, la marca adopta atributos de la indumentaria deportiva independientemente de las ocasiones de uso. La experimentación se verifica en las formas y en la incorporación de los tejidos de última generación que dialogan con las telas nobles y tradicionales. Las colecciones resisten el paso del tiempo, reflejando el espíritu de su época sin responder a tendencias pasajeras.</p>
			<p class="about-us-quote">“Kostüme es un discurso sobre el presente y futuro de la moda como posición frente al mundo. Vestirse no es solo cubrirse el cuerpo, se trata de transmitir un mensaje que te identifica”. Camila Milessi</p>

			<h2 class="about-us-heading">Productos</h2>
			<p>La forma sigue a la función y menos es más, son dos de los principios que articulan las líneas de producto de Kostüme. A la ropa de hombre y de mujer — que acepta una mirada sin distinción de género — se suman los zapatos, las gafas y otras series de accesorios de edición limitada como bolsos, carteras y joyería contemporánea. El denim, un material presente desde el inicio de la marca, da lugar a colecciones cápsula que complementan las líneas habituales. La deconstrucción de las tipologías tradicionales, los sistemas de ajuste y los elementos sporty, son algunos de los recursos constructivos que se repiten en vestidos, pantalones, enteros, tops, trajes de baño, camisas, buzos, abrigos y demás tipologías. Además de permitir que las prendas se adapten a las formas naturales de cada cuerpo, estos recursos habilitan mutaciones en función de las necesidades y deseos del usuario: de día a noche, de femenino a masculino, de vestido a chaqueta o de mono a pantalón, entre otras. La búsqueda de una apariencia simple se apoya en una paleta con base en el blanco y el negro, con la adición de colores insignia como el anaranjado, el amarillo o los metalizados, que ponen el acento en cada temporada.</p>
			<p class="about-us-quote">“Más allá del espíritu de la marca, su historia y su honestidad intelectual, lo que define una compra es el producto en sí mismo. La relación primaria es la que establecemos con la persona que tiene puestas nuestras prendas. Este tipo de proyecto se sostiene con pasión por lo que hacés. Kostüme es un proyecto de vida”. Camila Milessi y Emiliano Blanco</p>
		{% else %}
			<h2 class="about-us-heading">Concept</h2>
			<p>Kostüme understands the power of synthesis. Every collection is threaded through with a universe of references — from a journey to Berlin to the work of Juergen Teller, by way of Stanley Kubrick or the Manchester scene — because, as the designers put it, “you always return to what moves you.” Between abstraction and the finished piece stands a way of thinking able to translate that private world into garments and accessories of pure, functional lines. Starting from the body in motion, the brand takes on attributes of sportswear regardless of the occasion of wear. Experimentation is borne out in the silhouettes and in the use of next-generation textiles that converse with noble, traditional cloths. The collections hold against time: they reflect the spirit of their moment without answering to passing trends.</p>
			<p class="about-us-quote">“Kostüme is a statement on the present and future of fashion as a position in the world. Dressing is not merely covering the body; it is transmitting a message that identifies you.” Camila Milessi</p>

			<h2 class="about-us-heading">Products</h2>
			<p>Form follows function, and less is more: two principles that articulate Kostüme’s product lines. Alongside menswear and womenswear — which welcome a gaze without distinction of gender — come shoes, eyewear, and other limited-edition accessory series such as bags, handbags, and contemporary jewelry. Denim, a material present from the brand’s beginning, gives rise to capsule collections that complement the regular lines. The deconstruction of traditional typologies, systems of fit, and sporty elements are among the constructive devices that recur in dresses, trousers, jumpsuits, tops, swimwear, shirts, sweatshirts, coats, and the rest. Beyond allowing each garment to adapt to the natural shape of a body, these devices enable mutations according to the wearer’s needs and desires: from day to night, feminine to masculine, dress to jacket, or jumpsuit to trousers, among others. The pursuit of a simple appearance rests on a palette grounded in black and white, with the addition of signature colors — orange, yellow, the metallics — that set the accent of each season.</p>
			<p class="about-us-quote">“Beyond the spirit of the brand, its history, and its intellectual honesty, what defines a purchase is the product itself. The primary relationship is the one we establish with the person wearing our clothes. A project of this kind is sustained by passion for what you do. Kostüme is a life project.” Camila Milessi and Emiliano Blanco</p>
		{% endif %}
	</div>
</article>
