{#
  PDP: acordeones ENVÍOS y CAMBIOS Y DEVOLUCIONES.
  Contenido de los editables de la clienta (ENVÍOS Y DEVOLUCIONES, dic 2026), en ES y EN.
  Tipografía y espaciado según el artboard original: cuerpo 14 / interlínea 17, títulos de sección 22 bold,
  subtítulos 14 bold. Ver .pdp-info en custom-styles.scss.tpl.
#}
{% set pdp_info_en = current_language.lang == 'en' %}

<div class="pdp-info display-when-content-ready">

    {# ===================== ENVÍOS ===================== #}
    <details class="pdp-info-item">
        <summary class="pdp-info-summary">
            <span>{{ pdp_info_en ? 'SHIPPING' : 'ENVÍOS' }}</span>
            <span class="pdp-info-icon" aria-hidden="true">{% include "snipplets/svg/chevron-down.tpl" with {fa_custom_class: "fa-sm"} %}</span>
        </summary>
        <div class="pdp-info-body">
        {% if pdp_info_en %}
            <section>
                <h4>PAYMENT METHODS</h4>
                <p>We accept Mercado Pago, credit and debit cards, digital wallets and cash payments through Rapipago or Pago Fácil, bank transfers and PayPal.</p>
                <p>Available installment plans and promotions are displayed at checkout.</p>
            </section>
            <section>
                <h4>DOMESTIC SHIPPING</h4>
                <p>We ship throughout Argentina via OCA and Pudo.</p>
                <h5>Delivery options</h5>
                <ul>
                    <li>Home delivery.</li>
                    <li>Pudo parcel lockers.</li>
                    <li>Free pickup at KOSTÜME Store Palermo (Honduras 4771) or KOSTÜME Studio Chacarita, by appointment.</li>
                </ul>
                <p>Shipping costs and available promotions are calculated at checkout based on your location and order total.</p>
            </section>
            <section>
                <h4>DELIVERY TIMES</h4>
                <p>Orders are dispatched within 2 business days after payment confirmation. Processing times may be extended during collection launches and promotional periods. Delivery times depend on the selected shipping provider.</p>
                <h5>Need your order urgently?</h5>
                <p>Contact us on WhatsApp at <a href="https://wa.me/5491167671108" target="_blank" rel="noopener">+54 9 11 6767-1108</a> to arrange express shipping at an additional cost or coordinate a pickup.</p>
                <p>Please verify your shipping address before completing your order. Additional charges apply to reshipments caused by incorrect address details.</p>
            </section>
            <section>
                <h4>INTERNATIONAL SHIPPING</h4>
                <p>We ship worldwide via DHL, with PayPal available as a payment option.</p>
                <p>Shipping costs and estimated delivery times are displayed at checkout. Import duties and taxes are the recipient's responsibility.</p>
                <p>International orders are not eligible for size or style exchanges. For defective or incorrect items, contact us at <a href="mailto:contacto@kostumeweb.net">contacto@kostumeweb.net</a>.</p>
            </section>
        {% else %}
            <section>
                <h4>MEDIOS DE PAGO</h4>
                <p>Aceptamos Mercado Pago, tarjetas de crédito y débito, billetera virtual y efectivo a través de Rapipago o Pago Fácil, transferencia bancaria y PayPal.</p>
                <p>Las cuotas y promociones vigentes se informan al finalizar la compra.</p>
            </section>
            <section>
                <h4>ENVÍOS NACIONALES</h4>
                <p>Realizamos envíos a todo el país a través de OCA y Pudo.</p>
                <h5>Opciones de entrega</h5>
                <ul>
                    <li>Envío a domicilio.</li>
                    <li>Retiro en lockers de Pudo.</li>
                    <li>Retiro sin costo en KOSTÜME Store Palermo (Honduras 4771) o KOSTÜME Studio Chacarita, con cita previa.</li>
                </ul>
                <p>El costo del envío y las promociones vigentes se calculan en el checkout según el destino y el total de la compra.</p>
            </section>
            <section>
                <h4>PLAZOS DE ENTREGA</h4>
                <p>Los pedidos se despachan dentro de los 2 días hábiles posteriores a la acreditación del pago. Durante lanzamientos y promociones, este plazo puede extenderse. Los tiempos de entrega dependen del operador logístico seleccionado.</p>
                <h5>¿Necesitás tu pedido con urgencia?</h5>
                <p>Contactanos por WhatsApp al <a href="https://wa.me/5491167671108" target="_blank" rel="noopener">+54 9 11 6767-1108</a> para consultar opciones de envío express, con costo adicional, o coordinar un retiro.</p>
                <p>Verificá tu dirección antes de finalizar la compra. Los reenvíos por datos incorrectos tienen costo adicional.</p>
            </section>
            <section>
                <h4>ENVÍOS INTERNACIONALES</h4>
                <p>Enviamos a todo el mundo a través de DHL, con opción de pago mediante PayPal.</p>
                <p>Los costos y plazos se informan en el checkout. Los impuestos y aranceles de importación son responsabilidad de quien recibe el pedido.</p>
                <p>Las compras internacionales no admiten cambios de talle ni de modelo. Ante fallas o errores en el pedido, escribinos a <a href="mailto:contacto@kostumeweb.net">contacto@kostumeweb.net</a>.</p>
            </section>
        {% endif %}
        </div>
    </details>

    {# ============ CAMBIOS Y DEVOLUCIONES ============ #}
    <details class="pdp-info-item">
        <summary class="pdp-info-summary">
            <span>{{ pdp_info_en ? 'EXCHANGES & RETURNS' : 'CAMBIOS Y DEVOLUCIONES SIN CARGO' }}</span>
            <span class="pdp-info-icon" aria-hidden="true">{% include "snipplets/svg/chevron-down.tpl" with {fa_custom_class: "fa-sm"} %}</span>
        </summary>
        <div class="pdp-info-body">
        {% if pdp_info_en %}
            <section>
                <h4>PRODUCT EXCHANGES</h4>
                <p>You can exchange your purchase for a different size or style, subject to stock availability, within Argentina.</p>
                <p>To request an exchange, email <a href="mailto:contacto@kostumeweb.net">contacto@kostumeweb.net</a> with your order number within 30 calendar days of receiving your order.</p>
                <h5>Shipping costs</h5>
                <ul>
                    <li>First exchange: we cover shipping costs both ways.</li>
                    <li>Additional exchanges: both shipping costs are the customer's responsibility.</li>
                </ul>
            </section>
            <section>
                <h4>RIGHT OF WITHDRAWAL</h4>
                <p>You have 10 calendar days from receiving your order to cancel your purchase.</p>
                <p>Email <a href="mailto:contacto@kostumeweb.net">contacto@kostumeweb.net</a> with your order number.</p>
                <p>We will issue a full refund and cover the return shipping costs, in accordance with Article 34 of Argentine Consumer Protection Law 24.240.</p>
            </section>
            <section>
                <h4>EXCHANGE &amp; RETURN CONDITION</h4>
                <p>Items must be unworn, in their original condition, with all tags and original packaging intact.</p>
                <h5>Received a defective or incorrect item?</h5>
                <p>Contact us with your order number and a photograph of the item. We will arrange an exchange or a refund at no additional cost.</p>
            </section>
        {% else %}
            <section>
                <h4>CAMBIOS DE PRODUCTO</h4>
                <p>Podés cambiar tu compra por otro talle o modelo, sujeto a disponibilidad de stock, dentro de Argentina.</p>
                <p>Para solicitar un cambio, escribinos a <a href="mailto:contacto@kostumeweb.net">contacto@kostumeweb.net</a> con tu número de orden dentro de los 30 días corridos desde la recepción del pedido.</p>
                <h5>Costos de envío</h5>
                <ul>
                    <li>Primer cambio: nos hacemos cargo de ambos envíos.</li>
                    <li>Cambios posteriores: ambos envíos corren por cuenta del cliente.</li>
                </ul>
            </section>
            <section>
                <h4>ARREPENTIMIENTO DE COMPRA</h4>
                <p>Tenés 10 días corridos desde la recepción del producto para solicitar la cancelación de tu compra.</p>
                <p>Escribinos a <a href="mailto:contacto@kostumeweb.net">contacto@kostumeweb.net</a> con tu número de orden.</p>
                <p>Te reintegramos el importe total de la compra y cubrimos el costo del envío de devolución, conforme al artículo 34 de la Ley 24.240.</p>
            </section>
            <section>
                <h4>CONDICIONES PARA CAMBIOS Y DEVOLUCIONES</h4>
                <p>Las prendas deben encontrarse sin uso, en las mismas condiciones en que fueron recibidas, con sus etiquetas y embalaje originales.</p>
                <h5>¿Recibiste un producto con fallas o incorrecto?</h5>
                <p>Contactanos con tu número de orden y una fotografía del producto. Gestionaremos el cambio o la devolución del dinero sin costo adicional.</p>
            </section>
        {% endif %}
        </div>
    </details>

</div>

{# Animación de apertura/cierre: altura del acordeón con curva propia (abre suave y largo, cierra más corto),
   el contenido entra con un leve fade + desplazamiento. Al abrir, la página se desplaza hasta el comienzo del acordeón.
   Respeta prefers-reduced-motion. #}
<script>
(function () {
    var root = document.currentScript && document.currentScript.previousElementSibling;
    if (!root || !root.classList.contains('pdp-info') || !root.animate) return;
    var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var OPEN = { duration: 560, easing: 'cubic-bezier(0.22, 1, 0.36, 1)' };
    var CLOSE = { duration: 380, easing: 'cubic-bezier(0.65, 0, 0.35, 1)' };

    var GAP = 0; // la línea del acordeón queda en el borde de la pantalla: si no, asoma el de arriba
    var column = root.closest('.pdp-form-col');
    var stopScroll = null;

    // Scroll con el que el acordeón queda arriba de todo. En desktop la columna es sticky: se mide sin
    // sticky y se suma lo que la columna baja acompañando a la galería.
    function scrollTargetFor(d) {
        var slide = 0;
        var top;
        if (column && getComputedStyle(column).position === 'sticky') {
            var previous = column.style.position;
            column.style.position = 'static';
            var parent = column.parentElement;
            var parentStyle = getComputedStyle(parent);
            var parentBottom = parent.getBoundingClientRect().bottom - parseFloat(parentStyle.paddingBottom) - parseFloat(parentStyle.borderBottomWidth);
            var columnBottom = column.getBoundingClientRect().bottom + parseFloat(getComputedStyle(column).marginBottom);
            slide = Math.max(0, parentBottom - columnBottom);
            top = d.getBoundingClientRect().top;
            column.style.position = previous;
        } else {
            top = d.getBoundingClientRect().top;
        }
        var target = window.pageYOffset + top + slide - GAP;
        // Si hay que subir, el header reaparece: se le deja el lugar.
        var header = document.querySelector('.kh-header');
        if (header && target < window.pageYOffset) target -= header.offsetHeight;
        return Math.max(0, target);
    }

    // Acompaña la apertura con la misma duración. Si la persona scrollea o toca la pantalla, se corta.
    function scrollToStart(target) {
        if (stopScroll) stopScroll();
        var from = window.pageYOffset;
        var startTime = null;
        var frame;
        var inputs = ['wheel', 'touchstart', 'keydown', 'mousedown'];
        function stop() {
            cancelAnimationFrame(frame);
            inputs.forEach(function (type) { window.removeEventListener(type, stop); });
            stopScroll = null;
        }
        function step(now) {
            if (startTime === null) startTime = now;
            var t = Math.min(1, (now - startTime) / OPEN.duration);
            window.scrollTo(0, from + (target - from) * (1 - Math.pow(1 - t, 4)));
            // Un cuadro más después de la animación de altura, cuando la página ya tiene su alto final.
            if (now - startTime < OPEN.duration + 60) frame = requestAnimationFrame(step);
            else stop();
        }
        inputs.forEach(function (type) { window.addEventListener(type, stop, { passive: true }); });
        stopScroll = stop;
        frame = requestAnimationFrame(step);
    }

    root.querySelectorAll('details.pdp-info-item').forEach(function (d) {
        var summary = d.querySelector('summary');
        var body = d.querySelector('.pdp-info-body');
        var anim = null;

        summary.addEventListener('click', function (e) {
            if (reduce) {
                // Sin animación: abre el navegador y se salta directo al comienzo.
                if (!d.open) requestAnimationFrame(function () { if (d.open) window.scrollTo(0, scrollTargetFor(d)); });
                return;
            }
            e.preventDefault();
            var closing = d.open && !d.classList.contains('is-closing');
            var start = d.offsetHeight;
            if (anim) anim.cancel();
            d.style.overflow = 'hidden';
            if (stopScroll) stopScroll();

            if (closing) {
                d.classList.add('is-closing');
                var end = summary.offsetHeight + (d.offsetHeight - d.clientHeight);
                anim = d.animate({ height: [start + 'px', end + 'px'] }, CLOSE);
                body.animate({ opacity: [1, 0], transform: ['none', 'translateY(-4px)'] }, { duration: 220, easing: 'ease-out', fill: 'forwards' });
                anim.onfinish = function () {
                    d.open = false;
                    d.classList.remove('is-closing');
                    d.style.overflow = '';
                    body.getAnimations().forEach(function (a) { a.cancel(); });
                    anim = null;
                };
            } else {
                d.classList.remove('is-closing');
                d.open = true;
                var target = d.offsetHeight;
                scrollToStart(scrollTargetFor(d));
                anim = d.animate({ height: [start + 'px', target + 'px'] }, OPEN);
                body.animate({ opacity: [0, 1], transform: ['translateY(-6px)', 'none'] }, { duration: 420, delay: 90, easing: 'cubic-bezier(0.22, 1, 0.36, 1)', fill: 'backwards' });
                anim.onfinish = function () { d.style.overflow = ''; anim = null; };
            }
        });
    });
})();
</script>
