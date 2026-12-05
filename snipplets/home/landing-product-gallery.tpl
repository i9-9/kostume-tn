{# Galería home = mismos productos del carrusel de kostume-location.
   Imágenes en static/images/landing-carousel/; hover cambia foto cuando hay par. #}
{% set img_base = 'images/landing-carousel/' %}
{% set landing_items = [
	{'name': 'CAMISA CASKET NEGRA', 'primary': 'CASKET_NEGRA.webp', 'hover': 'CASKET_NEGRA.webp', 'url': '/productos/camisa-casket-blanca-copia-u4yfw/'},
	{'name': 'VESTIDO UNTITLED', 'primary': 'UNTITLED.webp', 'hover': 'UNTITLED_2.webp', 'url': '/productos/vestido-untitled-odiit/'},
	{'name': 'CAMISA CASKET BLANCA', 'primary': 'CASKET_BLANCA.webp', 'hover': 'CASKET_BLANCA.webp', 'url': '/productos/camisa-casket-azul-copia-1fcz5/'},
	{'name': 'FALDA CRIMEA', 'primary': 'CRIMEA.webp', 'hover': 'CRIMEA.webp', 'url': '/productos/falda-crimea-1by8c/'},
	{'name': 'TOP DAZE', 'primary': 'TOP_DAZE.webp', 'hover': 'TOP_DAZE.webp', 'url': '/productos/top-daze-1ygbq/'},
	{'name': 'ANTEOJOS MANIFESTO', 'primary': 'MANIFESTO.webp', 'hover': 'MANIFESTO_2.webp', 'url': '/productos/anteojos-avalon-copia-1uscj/'},
	{'name': 'BLUSA DEMOLITION BLANCA', 'primary': 'DEMOLITION_BLANCA.webp', 'hover': 'DEMOLITION_BLANCA.webp', 'url': '/productos/blusa-demolition-blanca-1mqmb/'},
	{'name': 'PANTALON HIGHER', 'primary': 'HIGHER.webp', 'hover': 'HIGHER.webp', 'url': '/productos/pantalon-higher-1aubs/'},
	{'name': 'CAMPERA LAMAZE', 'primary': 'LAMAZE.webp', 'hover': 'LAMAZE.webp', 'url': '/productos/campera-lamaze-ex93a/'},
	{'name': 'CAMISA CASKET AZUL', 'primary': 'CASKET_AZUL.webp', 'hover': 'CASKET_AZUL.webp', 'url': '/productos/camisa-casket-azul-169so/'},
	{'name': 'SWEATER STEINER', 'primary': 'STEINER.webp', 'hover': 'STEINER.webp', 'url': '/productos/sweater-steiner-1hs45/'},
	{'name': 'CARDIGAN ASCEND', 'primary': 'ASCEND.webp', 'hover': 'ASCEND.webp', 'url': '/productos/cardigan-ascen-1qenh/'},
	{'name': 'TOP CABOOSE', 'primary': 'CABOSSE.webp', 'hover': 'CABOSSE.webp', 'url': '/productos/top-caboose-76m1i/'},
	{'name': 'BLUSA DEMOLITION NEGRA', 'primary': 'DEMOLITION_NEGRO.webp', 'hover': 'DEMOLITION_NEGRO.webp', 'url': '/productos/blusa-demolition-negra-xhbpg/'},
	{'name': 'FAJA SANDTRAP', 'primary': 'SANDTRAP.webp', 'hover': 'SANDTRAP.webp', 'url': '/productos/faja-sandtrap-e78x1/'},
	{'name': 'TOP INFAMIA', 'primary': 'INFAMIA.webp', 'hover': 'INFAMIA.webp', 'url': '/productos/top-infamia-m7z81/'},
	{'name': 'VESTIDO SYMBIOSIS', 'primary': 'VESTIDO_SYMBIOSIS.webp', 'hover': 'VESTIDO_SYMBIOSIS.webp', 'url': '/productos/vestido-symbiosis-7ams3/'},
	{'name': 'TAPADO NONSENSE', 'primary': 'NON_SENSE_COAT.webp', 'hover': 'NON_SENSE_COAT.webp', 'url': '/productos/tapado-nonsense/'},
	{'name': 'FALDA SYMBIOSIS', 'primary': 'FALDA_SYMBIOSIS.webp', 'hover': 'FALDA_SYMBIOSIS.webp', 'url': '/productos/falda-symbiosis-4gtif/'},
	{'name': 'FALDA SISSY', 'primary': 'SISSY.webp', 'hover': 'SISSY.webp', 'url': '/productos/falda-sissy-ayrwo/'},
	{'name': 'PANTALON MODULATIONS', 'primary': 'MODULATIONS.webp', 'hover': 'MODULATIONS_2.webp', 'url': '/productos/pantalon-modulations-tuzjy/'},
	{'name': 'SACO STARDUST', 'primary': 'STARDUST.webp', 'hover': 'STARDUST.webp', 'url': '/productos/saco-stardust-c4078/'},
	{'name': 'CAMPERA CONTRARIAN NEGRO', 'primary': 'CONTRARIAN_NEGRO.webp', 'hover': 'CONTRARIAN_NEGRO_2.webp', 'url': '/productos/campera-contrarian-negro-1aap0/'},
	{'name': 'ANTEOJOS AVALON', 'primary': 'AVALON.webp', 'hover': 'AVALON.webp', 'url': '/productos/avalon-sunglasses-15btq/'}
] %}

<section class="landing-product-gallery" data-store="home-landing-gallery" aria-label="Productos">
	<div class="js-landing-gallery-track landing-product-gallery-track">
		{% for item in landing_items %}
			{% set has_hover = item.primary != item.hover %}
			<a href="{{ store.url }}{{ item.url }}" class="landing-product-gallery-item{% if has_hover %} has-hover{% endif %}" aria-label="{{ item.name }}">
				<div class="landing-product-gallery-media">
					<img
						class="landing-product-gallery-img landing-product-gallery-img-primary"
						src="{{ (img_base ~ item.primary) | static_url }}"
						alt="{{ item.name }}"
						loading="{% if loop.index <= 3 %}eager{% else %}lazy{% endif %}"
						width="600"
						height="800"
						draggable="false"
					/>
					{% if has_hover %}
						<img
							class="landing-product-gallery-img landing-product-gallery-img-hover"
							src="{{ (img_base ~ item.hover) | static_url }}"
							alt="{{ item.name }}"
							loading="lazy"
							width="600"
							height="800"
							draggable="false"
						/>
					{% endif %}
				</div>
				<p class="landing-product-gallery-name">{{ item.name }}</p>
			</a>
		{% endfor %}
	</div>
	<button type="button" class="js-landing-gallery-prev landing-product-gallery-nav landing-product-gallery-nav-prev" aria-label="Anterior" hidden>
		<svg width="28" height="28" viewBox="0 0 24 24" fill="none" aria-hidden="true"><path d="M15 6L9 12L15 18" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
	</button>
	<button type="button" class="js-landing-gallery-next landing-product-gallery-nav landing-product-gallery-nav-next" aria-label="Siguiente">
		<svg width="28" height="28" viewBox="0 0 24 24" fill="none" aria-hidden="true"><path d="M9 6L15 12L9 18" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
	</button>
</section>

<script>
(function () {
	var root = document.querySelector('.landing-product-gallery');
	if (!root) return;
	var track = root.querySelector('.js-landing-gallery-track');
	var prev = root.querySelector('.js-landing-gallery-prev');
	var next = root.querySelector('.js-landing-gallery-next');
	if (!track || !prev || !next) return;

	function step() {
		var item = track.querySelector('.landing-product-gallery-item');
		if (!item) return 280;
		var styles = window.getComputedStyle(track);
		var gap = parseFloat(styles.columnGap || styles.gap) || 16;
		return item.getBoundingClientRect().width + gap;
	}

	function updateNav() {
		var max = track.scrollWidth - track.clientWidth - 4;
		prev.hidden = track.scrollLeft <= 4;
		next.hidden = track.scrollLeft >= max;
	}

	prev.addEventListener('click', function () {
		track.scrollBy({ left: -step(), behavior: 'smooth' });
	});
	next.addEventListener('click', function () {
		track.scrollBy({ left: step(), behavior: 'smooth' });
	});
	track.addEventListener('scroll', updateNav, { passive: true });
	window.addEventListener('resize', updateNav);
	updateNav();
})();
</script>
