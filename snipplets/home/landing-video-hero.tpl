{# Brand landing video hero — ported from kostume-location VideoHero
   Vimeo cover (desktop landscape / mobile 9:16). Click → colección. #}
{% set hero_vimeo_id = '1183457699' %}
{% set hero_link = store.url ~ '/51aw26/ver-51aw26/' %}
{% set hero_embed = 'https://player.vimeo.com/video/' ~ hero_vimeo_id ~ '?autoplay=1&muted=1&loop=1&autopause=0&title=0&byline=0&portrait=0&controls=0&playsinline=1' %}

<section class="js-landing-video-hero landing-video-hero" data-store="home-landing-hero" aria-label="KOSTÜME Hero Video">
    <a href="{{ hero_link }}" class="landing-video-hero-link" aria-label="Ver colección 51AW26">
        {# Mobile: marco vertical 9:16 + video 16:9 cover #}
        <div class="landing-video-hero-mobile visible-xs">
            <div class="landing-video-hero-frame">
                <iframe
                    class="js-landing-vimeo-iframe landing-video-hero-iframe landing-video-hero-iframe-mobile"
                    title="KOSTÜME Hero Video"
                    allow="autoplay; fullscreen; picture-in-picture; clipboard-write; encrypted-media"
                    referrerpolicy="strict-origin-when-cross-origin"
                    data-src="{{ hero_embed }}"
                ></iframe>
            </div>
        </div>
        {# Desktop: cover landscape #}
        <div class="landing-video-hero-desktop hidden-xs">
            <iframe
                class="js-landing-vimeo-iframe landing-video-hero-iframe landing-video-hero-iframe-desktop"
                title="KOSTÜME Hero Video"
                allow="autoplay; fullscreen; picture-in-picture; clipboard-write; encrypted-media"
                referrerpolicy="strict-origin-when-cross-origin"
                data-src="{{ hero_embed }}"
            ></iframe>
        </div>
    </a>
</section>

<script>
(function () {
    var root = document.querySelector('.js-landing-video-hero');
    if (!root || !('IntersectionObserver' in window)) {
        var iframes = document.querySelectorAll('.js-landing-vimeo-iframe[data-src]');
        for (var i = 0; i < iframes.length; i++) {
            iframes[i].src = iframes[i].getAttribute('data-src');
        }
        return;
    }
    var observer = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
            if (!entry.isIntersecting) return;
            var iframes = root.querySelectorAll('.js-landing-vimeo-iframe[data-src]');
            for (var i = 0; i < iframes.length; i++) {
                var el = iframes[i];
                if (!el.getAttribute('src')) {
                    el.setAttribute('src', el.getAttribute('data-src'));
                }
            }
            observer.disconnect();
        });
    }, { threshold: 0.01 });
    observer.observe(root);
})();
</script>
