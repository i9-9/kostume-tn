{# Filtros del listado: talle y "solo con stock".
   Tiendanube no tiene filtro por stock, así que se resuelve acá: al abrir el panel se piden todas las
   páginas de la categoría (mismo pedido que "Mostrar más productos") y se filtra con los atributos
   data-filter-* de cada tarjeta (single_product.tpl). Con talle + stock, el stock es el de ese talle.
   Lo elegido queda en la URL (f_talle, f_stock) para compartir o volver desde un producto. #}
<div id="kh-filter" class="js-kh-filter kh-filter" hidden>
    <p class="js-kh-filter-status kh-filter-status" role="status">{{ "Cargando..." | translate }}</p>
    <div class="js-kh-filter-body kh-filter-body" hidden>
        <div class="js-kh-filter-sizes kh-filter-options" role="group" aria-label="{{ "Talle" | translate }}"></div>
        <div class="kh-filter-options">
            <button type="button" class="js-kh-filter-stock btn-variant btn-variant-custom" aria-pressed="false">{{ current_language.lang == 'en' ? 'In stock only' : (current_language.lang == 'pt' ? 'Só com estoque' : 'Solo con stock') }}</button>
        </div>
        <button type="button" class="js-kh-filter-clear kh-filter-clear btn-link" hidden>{{ "Borrar filtros" | translate }}</button>
    </div>
</div>
<script>
document.addEventListener('DOMContentLoaded', function () {
    var panel = document.querySelector('.js-kh-filter');
    var toggle = document.querySelector('.js-kh-filter-toggle');
    var grid = document.querySelector('.category-grid-container > .category-products-grid');
    {# Sin los datos en las tarjetas no hay qué filtrar: el botón no aparece #}
    if (!panel || !toggle || !grid || !grid.querySelector('[data-filter-stock]')) return;
    var TEXT = {
        count: ['{{ current_language.lang == 'en' ? 'product' : 'producto' }}', '{{ current_language.lang == 'en' ? 'products' : 'productos' }}'],
        loading: '{{ "Cargando..." | translate }}',
        none: '{{ current_language.lang == 'en' ? 'No products match these filters' : (current_language.lang == 'pt' ? 'Nenhum produto com esses filtros' : 'No hay productos con esos filtros') }}',
        error: '{{ current_language.lang == 'en' ? 'Filters could not be loaded. Please try again.' : (current_language.lang == 'pt' ? 'Não foi possível carregar os filtros. Tente novamente.' : 'No se pudieron cargar los filtros. Probá de nuevo.') }}',
        size: '{{ "Talle" | translate }}',
        soldOut: '{{ "Sin stock" | translate | lower }}'
    };
    var status = panel.querySelector('.js-kh-filter-status');
    var body = panel.querySelector('.js-kh-filter-body');
    var sizesBox = panel.querySelector('.js-kh-filter-sizes');
    var stockBtn = panel.querySelector('.js-kh-filter-stock');
    var clearBtn = panel.querySelector('.js-kh-filter-clear');
    var container = grid.parentNode;
    var results = document.createElement('div');
    results.className = 'kh-filter-results category-products-grid';
    results.hidden = true;
    {# Después de la grilla: vip-protection.tpl mira la primera y, si está vacía, salta de página #}
    container.insertBefore(results, grid.nextSibling);

    var query = new URLSearchParams(location.search);
    var chosen = (query.get('f_talle') || '').split(',').filter(Boolean);
    var onlyStock = query.get('f_stock') === '1';
    var items = null;
    var loading = null;

    {# "Mostrar más productos" cambia la dirección a /page/N/: se vuelve siempre a la de la categoría #}
    function baseUrl() {
        var url = new URL(location.href);
        url.pathname = url.pathname.replace(/page\/\d+\/?$/, '');
        return url;
    }
    function fetchPage(number) {
        var url = baseUrl();
        url.hash = '';
        url.searchParams.delete('f_talle');
        url.searchParams.delete('f_stock');
        url.searchParams.set('results_only', 'true');
        url.searchParams.set('page', number);
        return fetch(url, { credentials: 'same-origin' }).then(function (r) {
            if (!r.ok) throw new Error(r.status);
            return r.text();
        }).then(function (html) {
            var cards = new DOMParser().parseFromString(html, 'text/html').querySelectorAll('.js-item-product[data-filter-stock]');
            return Array.prototype.slice.call(cards);
        });
    }
    {# De a 4 páginas, hasta que una venga vacía #}
    function fetchAll(from, all) {
        return Promise.all([0, 1, 2, 3].map(function (i) { return fetchPage(from + i); })).then(function (pages) {
            pages.forEach(function (cards) { all = all.concat(cards); });
            return pages[3].length && from < 60 ? fetchAll(from + 4, all) : all;
        });
    }
    function read(card) {
        var index = card.getAttribute('data-filter-names').split('~').findIndex(function (name) {
            return /^(talles?|talla|tamanho|size)$/i.test(name.trim());
        });
        var sizes = {};
        var any = false;
        card.getAttribute('data-filter-stock').split('|').forEach(function (row) {
            if (!row) return;
            var parts = row.split('~');
            var available = parts[3] === '1';
            any = any || available;
            var size = index >= 0 ? parts[index].trim() : '';
            if (size) sizes[size] = sizes[size] || available;
        });
        return { node: document.importNode(card, true), sizes: sizes, available: any };
    }
    function load() {
        if (!loading) {
            loading = fetchAll(1, []).then(function (cards) {
                var seen = {};
                items = cards.filter(function (card) {
                    var id = card.getAttribute('data-product-id');
                    return seen[id] ? false : (seen[id] = true);
                }).map(read);
                drawSizes();
            });
            loading.catch(function () { loading = null; });
        }
        return loading;
    }
    function drawSizes() {
        var all = {};
        items.forEach(function (item) { Object.keys(item.sizes).forEach(function (s) { all[s] = all[s] || item.sizes[s]; }); });
        chosen = chosen.filter(function (s) { return s in all; });
        Object.keys(all).sort(function (a, b) { return a.localeCompare(b, undefined, { numeric: true }); }).forEach(function (s) {
            var b = document.createElement('button');
            b.type = 'button';
            b.className = 'btn-variant btn-variant-custom';
            b.textContent = s;
            b.setAttribute('data-size', s);
            b.setAttribute('data-stock', all[s] ? '1' : '0');
            b.setAttribute('aria-label', TEXT.size + ' ' + s);
            sizesBox.appendChild(b);
        });
    }
    function matches(item) {
        if (!chosen.length) return !onlyStock || item.available;
        return chosen.some(function (s) { return s in item.sizes && (!onlyStock || item.sizes[s]); });
    }
    function press(button, on) {
        button.classList.toggle('selected', on);
        button.setAttribute('aria-pressed', on ? 'true' : 'false');
    }
    function apply() {
        var active = chosen.length > 0 || onlyStock;
        var found = active ? items.filter(matches) : [];
        Array.prototype.forEach.call(sizesBox.children, function (b) {
            var size = b.getAttribute('data-size');
            press(b, chosen.indexOf(size) >= 0);
            {# Con "solo con stock", un talle agotado en toda la categoría no se puede elegir #}
            b.disabled = onlyStock && b.getAttribute('data-stock') === '0';
        });
        press(stockBtn, onlyStock);
        clearBtn.hidden = !active;
        container.classList.toggle('is-filtering', active);
        results.hidden = !active;
        results.textContent = '';
        if (active) {
            var row = document.createElement('div');
            row.className = 'product-row row';
            found.forEach(function (item) { row.appendChild(item.node); });
            results.appendChild(row);
        }
        var total = active ? found.length : items.length;
        status.textContent = total ? total + ' ' + TEXT.count[total === 1 ? 0 : 1] : TEXT.none;
        var url = active ? baseUrl() : new URL(location.href);
        if (chosen.length) url.searchParams.set('f_talle', chosen.join(',')); else url.searchParams.delete('f_talle');
        if (onlyStock) url.searchParams.set('f_stock', '1'); else url.searchParams.delete('f_stock');
        history.replaceState(history.state, '', url);
    }
    function open() {
        panel.hidden = false;
        toggle.setAttribute('aria-expanded', 'true');
        if (!items) status.textContent = TEXT.loading;
        load().then(function () {
            body.hidden = false;
            apply();
        }).catch(function () { status.textContent = TEXT.error; });
    }
    toggle.addEventListener('click', function () {
        if (panel.hidden) { open(); return; }
        panel.hidden = true;
        toggle.setAttribute('aria-expanded', 'false');
    });
    panel.addEventListener('click', function (e) {
        var button = e.target.closest('button');
        if (!button) return;
        if (button === stockBtn) {
            onlyStock = !onlyStock;
            {# Un talle agotado en todos lados deja de estar elegido #}
            if (onlyStock) chosen = chosen.filter(function (s) { return items.some(function (item) { return item.sizes[s]; }); });
        } else if (button === clearBtn) {
            chosen = [];
            onlyStock = false;
            stockBtn.focus();
        } else {
            var size = button.getAttribute('data-size');
            var at = chosen.indexOf(size);
            if (at >= 0) chosen.splice(at, 1); else chosen.push(size);
        }
        apply();
    });
    toggle.classList.add('is-ready');
    if (chosen.length || onlyStock) open();
});
</script>
