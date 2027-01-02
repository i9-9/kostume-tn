
{#/*============================================================================

custom-styles.scss.tpl

    -This file contains all the theme styles related to settings defined by user from config/settings.txt
    -Rest of styling can be found in:
        -static/css/style.scss.tpl --> For the rest of the theme styles
        -static/css/checkout.scss.tpl --> For color and font styles related to config/settings.txt applied on the checkout

==============================================================================*/#}

{#/*============================================================================

  Table of Contents
  #Colors and fonts
    // Colors
    // Font families
    // Texts
  #Components
    // Mixins
    // Wrappers
    // Placeholders 
    // Breadcrumbs
    // Buttons
    // Links
    // Chips
    // Modals
    // Forms
    // Tabs
    // Cards
    // Panels
    // Pills
    // Dividers
    // Preloaders
    // Banners
    // Modules with image and text
    // Sliders
    // Tables
    // Video
  #Social
    // Instafeed
    // Facebook
  #Header and nav
    // Nav desktop
    // Search
    // Logo
  #Product grid
    // Filters
    // Grid item
    // Labels
    // Paginator
  #Product detail
    // Image
    // Form and info
  #Footer
  #Cart page
    // Cart table
    // Ajax cart
    // Totals
  #Utilities color classes
  #Media queries
    // Max width 767px
        //// Colors and fonts
        //// Components
        //// Header and nav
        //// Product grid
        //// Product detail

==============================================================================*/#}

{#/*============================================================================
  #Colors and fonts
==============================================================================*/#}

{# /* // Colors */ #}

$primary-color: {{ settings.primary_brand_color }};
$accent-color: {{ settings.accent_brand_color }};
$main-foreground: {{ settings.text_color }};
$main-background: {{ settings.background_color }};
$foreground-btn: lighten($main-background, 10%);

{# /* Kostume dark-first tokens (pre-invert).
   Con body filter:invert → light theme.
   Sin invert → dark nativo. NO usar colores cromáticos (rojo/verde/azul Bootstrap)
   en UI de sistema: el invert los vuelve celestes/magentas/naranjas.
   Revertir light: borrar el bloque invert en layouts/layout.tpl. */ #}
$kostume-bg: var(--k-paper);
$kostume-surface: var(--k-surface);
$kostume-fg: var(--k-ink);
$kostume-border: var(--k-line);
$kostume-muted: var(--k-muted);

{# /* // Font families */ #}

{# Una sola familia, la de la marca. Las fuentes del panel de Tiendanube no se usan. #}
$heading-font: var(--k-font);
$body-font: var(--k-font);
$logo-font: var(--k-font);

{# /* // Texts */ #}

{# /* Body */ #}

.font-medium {
    font-size: var(--k-text-lead);
}
body,
.font-body {
  font-size: var(--k-text-base);
}
.font-small {
  font-size: 11px;
}
.font-small-extra {
  font-size: var(--k-text-nav);
}

body {
    background-color: $main-background;
}


{# /* Icons */ #}

.fa-min {
    font-size: var(--k-text-micro);
}
.fa-huge{
    font-size: 120px;
}

{# /* Weight */ #}

.weight-normal {
  font-weight: 400 !important;
}
.weight-strong {
  font-weight: 700 !important;
}
.weight-light {
  font-weight: 300 !important;
}

/* Color */

small{
    color:inherit !important;
}
.text-primary,
.text-primary:hover,
.text-primary:focus {
    color: $primary-color;
}
.text-accent {
    color: $accent-color;
}

{#/*============================================================================
  #Components
==============================================================================*/#}

{# /* // Mixins */ #}

@mixin text-decoration-none(){
    text-decoration: none;
    outline: 0;
    &:hover,
    &:focus{
        text-decoration: none;
        outline: 0;
    }
}

@mixin link-default(){
    color:$main-foreground;
    &:hover,
    &:focus{
        color:$main-foreground;
        text-decoration: underline;
    }
}

@mixin border-radius() {
  border-radius: 3px;
}

@mixin drop-shadow(){
  -moz-box-shadow: 0 0 3px #ccc;
  -webkit-box-shadow: 0 0 3px #ccc;
  box-shadow: 0 0 3px #ccc;
}


{# /* // Wrappers */ #}

body{
    color: $main-foreground;
    font-family: $body-font;
    {% if settings.background_pattern %}
        background-image: url( "{{ ("images/patterns/" ~ settings.background_pattern ~ ".png") | static_url }}" );
    {% else %}
        background-color: $main-background;
    {% endif %}
}

{# /* Thin scrollbar (portfolio-2).
   Body usa filter:invert(1), así que:
   - scrollers internos: colores pre-invertidos (#000 track → blanco)
   - html (viewport): fuera del filter → blanco directo */ #}
* {
    scrollbar-width: thin;
    scrollbar-color: #777 var(--k-raised);
}

*::-webkit-scrollbar {
    width: 6px;
    height: 6px;
}

*::-webkit-scrollbar-track {
    background: var(--k-raised);
}

*::-webkit-scrollbar-thumb {
    background: #777;
    border-radius: 3px;
}

*::-webkit-scrollbar-thumb:hover {
    background: #999;
}

html {
    scrollbar-color: #888 var(--k-page);
    {# El body va con filter:invert(1) pero el fondo de la ventana no: si queda una ranura entre bloques
       (pasa en iPhone entre el header y el contenido) asomaba negro. Por eso usa --k-page, el color ya visto en pantalla. #}
    background-color: var(--k-page);
}

html::-webkit-scrollbar-track {
    background: var(--k-page);
}

html::-webkit-scrollbar-thumb {
    background: #888;
}

html::-webkit-scrollbar-thumb:hover {
    background: #666;
}

.main-content {
    background-color: $main-background;
    color: $main-foreground;
}
.box-title {
  float: left;
  width: 100%;
  padding-bottom: 20px;
  font-weight: bold;
  font-size: var(--k-text-base);
  text-transform: uppercase;
}

.bg-foreground {
    background: rgba($main-foreground, .05);
}

{# /* // Placeholders */ #}

.placeholder-container{
    background-color:$main-background;
}
.placeholder-figures-container{
    background-color:darken($main-background, 2%);
}
.product-placeholder-container{
    background: rgba($primary-color,.1);
}
.placeholder-preloader{
    fill:rgba($main-foreground, 0.07);
}
.placeholder-color,
.placeholder-line{
    background-color:rgba($main-foreground, 0.07);
}
.placeholder-color-primary{
    background-color:rgba($primary-color, 0.5);
}
.placeholder-icon{
    fill:rgba($main-foreground, 0.2);
}
.spinner-multicolor {
    width: 65px;
    height: 65px;
    -webkit-animation: rotator 1.4s linear infinite;
    animation: rotator 1.4s linear infinite;
    &-path {
        stroke-dasharray: 187;
        stroke-dashoffset: 0;
        -webkit-transform-origin: center;
        transform-origin: center;
        -webkit-animation: dash 1.4s ease-in-out infinite, colors 5.6s ease-in-out infinite;
        animation: dash 1.4s ease-in-out infinite, colors 5.6s ease-in-out infinite;
    }
}

@-webkit-keyframes rotator {
    0% {
        -webkit-transform: rotate(0deg);
        transform: rotate(0deg);
    }
    100% {
        -webkit-transform: rotate(270deg);
        transform: rotate(270deg);
    }
}

@keyframes rotator {
    0% {
        -webkit-transform: rotate(0deg);
        transform: rotate(0deg);
    }
    100% {
        -webkit-transform: rotate(270deg);
        transform: rotate(270deg);
    }
}

@-webkit-keyframes colors {
    0% {
        stroke: $primary-color;
    }
    50% {
        stroke: $accent-color;
    }
    50% {
        stroke: $primary-color;
    }
    75% {
        stroke: $accent-color;
    }
    100% {
        stroke: $primary-color;
    }
}

@keyframes colors {
    0% {
        stroke: $primary-color;
    }
    50% {
        stroke: $accent-color;
    }
    50% {
        stroke: $primary-color;
    }
    75% {
        stroke: $accent-color;
    }
    100% {
        stroke: $primary-color;
    }
}
@-webkit-keyframes dash {
    0% {
        stroke-dashoffset: 187;
    }
    50% {
        stroke-dashoffset: 46.75;
        -webkit-transform: rotate(135deg);
        transform: rotate(135deg);
    }
    100% {
        stroke-dashoffset: 187;
        -webkit-transform: rotate(450deg);
        transform: rotate(450deg);
    }
}
@keyframes dash {
    0% {
        stroke-dashoffset: 187;
    }
    50% {
        stroke-dashoffset: 46.75;
        -webkit-transform: rotate(135deg);
        transform: rotate(135deg);
    }
    100% {
        stroke-dashoffset: 187;
        -webkit-transform: rotate(450deg);
        transform: rotate(450deg);
    }
}

{# /* // SVG Icons */ #}

.svg-icon-primary{
   fill:$primary-color;
}
.svg-icon-text{
    fill:$main-foreground;
}
.svg-icon-background{
    fill:$main-background;
}

{# /* // Breadcrumbs */ #}

.breadcrumb{
    background: var(--k-paper) !important;
    background-color: var(--k-paper) !important;
    border-radius: 0;
    margin: 0;
    color: $main-foreground;
  &-crumb{
    color: $main-foreground;
    &.active{
        color: $main-foreground;
    }
  }
  &-divider{
    color: rgba($main-foreground, 0.45);
  }
}

.product-breadcrumb,
.product-breadcrumb.breadcrumb {
    background: var(--k-paper) !important;
    background-color: var(--k-paper) !important;
    margin: 0 !important;
    width: 100%;
    padding: 10px 15px;
    box-sizing: border-box;
}

.title-container .breadcrumb,
.breadcrumb-product .breadcrumb {
    width: auto;
    padding: 0;
    background: transparent !important;
    background-color: transparent !important;
}

.product-breadcrumb .breadcrumb-crumb,
.product-breadcrumb .breadcrumb-crumb.current {
    color: $main-foreground;
    text-shadow: none;
}

{# /* // Buttons */ #}

{# KOSTÜME · COMPONENTE BOTÓN (inicio)
   Único lugar donde se define cómo se ve un botón. Guía: docs/SISTEMA-DE-DISENO.md
   Las clases conservan los nombres de Tiendanube (.btn-primary, etc.) porque su JS
   y sus componentes las usan. Los valores salen de las variables --k-* (critical-css.tpl).

   Tipos:    .btn-primary (pleno) · .btn-secondary / .btn-default (borde) · .btn-link (texto)
   Tamaños:  44px por defecto · .btn-small 32px
   Formas:   .btn-block (ancho completo) · .btn-icon (cuadrado, solo ícono)

   En otras partes del theme solo se ubica el botón (margin, max-width, position).
   Lo controla scripts/check_design.py. #}

{# Base mínima de Tiendanube: la usan los botones sin caja (lupa, ojo, cerrar) #}
.btn {
    position: relative;
    padding: 10px 8px;
    background-color: transparent;
    border: 0;
    border-radius: 0;
    text-transform: uppercase;
    @include text-decoration-none();
}

.btn-primary {
    --btn-bg: var(--k-ink);
    --btn-fg: var(--k-paper);
    --btn-bg-hover: var(--k-paper);
    --btn-fg-hover: var(--k-ink);
}

.btn-secondary,
.btn-default {
    --btn-bg: transparent;
    --btn-fg: var(--k-ink);
    --btn-bg-hover: var(--k-ink);
    --btn-fg-hover: var(--k-paper);
}

.btn-primary,
.btn-secondary,
.btn-default {
    --btn-h: var(--k-control-h);
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: var(--k-space-2);
    box-sizing: border-box;
    height: var(--btn-h);
    padding: 0 var(--k-space-4);
    border: var(--k-border-w) solid var(--k-ink);
    border-radius: 0;
    box-shadow: none;
    font-family: inherit;
    font-size: var(--k-label-size);
    font-weight: var(--k-label-weight);
    letter-spacing: var(--k-label-tracking);
    line-height: 1.2;
    text-align: center;
    text-transform: uppercase;
    white-space: nowrap;
    cursor: pointer;
    transition: background-color var(--k-duration) var(--k-ease), color var(--k-duration) var(--k-ease);

    {# Todos los estados se nombran para ganarle a a:hover / a:focus y a Bootstrap #}
    &,
    &:hover,
    &:focus,
    &:active,
    &:active:hover,
    &:active:focus,
    &.active {
        background: var(--btn-bg);
        border-color: var(--k-ink);
        color: var(--btn-fg);
        box-shadow: none;
        text-decoration: none;
    }

    svg {
        flex: none;
        fill: currentColor;
    }

    {# Solo con mouse: en pantallas táctiles el hover queda pegado después del toque #}
    @media (hover: hover) {
        &:hover,
        &:active:hover {
            background: var(--btn-bg-hover);
            color: var(--btn-fg-hover);
        }
    }

    &[disabled],
    &[disabled]:hover,
    &.disabled,
    &.disabled:hover {
        background: var(--k-disabled-bg);
        border-color: var(--k-disabled-bg);
        color: var(--k-disabled-fg);
        opacity: 1;
        cursor: not-allowed;
    }
}

.btn-small {
    --btn-h: var(--k-control-h-sm);
    padding: 0 var(--k-space-3);
}

.btn-block {
    display: flex;
    width: 100%;
}

{# .btn-circle es el nombre histórico del theme para el botón de ícono #}
.btn-icon,
.btn-circle {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    flex: none;
    width: var(--btn-h, var(--k-control-h));
    height: var(--btn-h, var(--k-control-h));
    padding: 0;
    line-height: 0;

    svg {
        width: var(--k-control-icon);
        height: var(--k-control-icon);
        fill: currentColor;
    }

    &.btn-small svg {
        width: var(--k-control-icon-sm);
        height: var(--k-control-icon-sm);
    }
}

{# Ícono sin caja (eliminar del carrito) #}
.btn-icon-plain {
    border: 0;
    background: transparent;
    color: var(--k-ink);
    cursor: pointer;

    &.btn-small svg {
        width: var(--k-control-icon);
        height: var(--k-control-icon);
    }
}

.btn-link {
    padding: 0;
    font-size: var(--k-label-size);
    font-weight: var(--k-label-weight);
    letter-spacing: var(--k-label-tracking);
    line-height: 1.4;
    text-transform: uppercase;
    cursor: pointer;

    &,
    &:hover,
    &:focus,
    &:active {
        color: var(--k-ink);
        text-decoration: underline;
        text-underline-offset: 3px;
    }

    @media (hover: hover) {
        &:hover {
            text-decoration: none;
        }
    }

    &.btn-block {
        display: block;
        padding: var(--k-space-3) 0;
        text-align: center;
    }
}

{# Talle: secundario chico; el elegido es el primario. Color: muestra de 24px #}
.btn-variant {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    box-sizing: border-box;
    margin: 0 var(--k-space-2) var(--k-space-2) 0;
    padding: 1px;
    border: var(--k-border-w) solid var(--k-line);
    vertical-align: top;
    cursor: pointer;

    &.selected {
        border-color: var(--k-ink);
    }

    .btn-variant-content {
        display: block;
        width: 24px;
        height: 24px;
    }
}

.btn-variant.btn-variant-custom {
    min-width: var(--k-control-h-sm);
    height: var(--k-control-h-sm);
    padding: 0 var(--k-space-2);
    border-color: var(--k-ink);
    font-size: var(--k-label-size);
    font-weight: var(--k-label-weight);
    line-height: 1;
    text-transform: uppercase;
    transition: background-color var(--k-duration) var(--k-ease), color var(--k-duration) var(--k-ease);

    &,
    &:hover,
    &:focus {
        background: transparent;
        color: var(--k-ink);
        text-decoration: none;
    }

    &.selected,
    &.selected:hover,
    &.selected:focus {
        background: var(--k-ink);
        color: var(--k-paper);
    }

    {# Sin stock: gris y sin click, igual que un botón deshabilitado. Sin tachar #}
    &.disabled,
    &.disabled:hover,
    &.disabled:focus,
    &[disabled],
    &[disabled]:hover {
        background: var(--k-disabled-bg);
        border-color: var(--k-disabled-bg);
        color: var(--k-disabled-fg);
        cursor: not-allowed;
    }

    .btn-variant-content {
        width: auto;
        height: auto;
    }
}

{# El foco de teclado está en FOCO, más abajo: es el mismo para botones, links y controles #}

{# "Agregando...": reemplaza al botón un momento. Lleva .disabled pero no se ve apagado #}
.btn-primary.btn-transition,
.btn-primary.btn-transition:hover {
    background: var(--k-ink);
    border-color: var(--k-ink);
    color: var(--k-paper);

    {# Media línea hacia arriba, para centrarlo #}
    .transition-container.active {
        margin-top: -0.6em;
    }
}

{# Botón cerrar de paneles #}
.btn-floating {
    position: absolute;
    top: 0;
    right: 0;
    padding: 3px 4px 1px 4px;
    color: var(--k-ink);
    fill: var(--k-ink);
    background-color: transparent;
    font-size: 18px;
    z-index: 100;
    line-height: 18px;
    &:hover,
    &:focus {
        opacity: 0.8;
    }
    &.fixed-bottom {
        position: fixed;
        top: auto;
        bottom: 20px;
        right: 15px;
    }
}

{# KOSTÜME · COMPONENTE BOTÓN (fin) #}

{#/*============================================================================
  #KOSTÜME · FOCO de teclado
  Un solo contorno para todo lo que se puede activar. Solo aparece con teclado (:focus-visible),
  nunca con mouse o dedo. Los campos de texto no lo llevan: muestran el cursor.
  El :focus:focus le gana a los outline: 0 del theme. Nada más define outline.
==============================================================================*/#}

a,
button,
summary,
select,
input[type="submit"],
input[type="checkbox"],
input[type="radio"],
[role="button"],
[tabindex="0"] {
    &:focus-visible:focus:focus:focus:focus {
        outline: var(--k-focus-w) solid var(--k-ink);
        outline-offset: var(--k-focus-w);
        opacity: 1;
    }
}

{# Foto de producto: el contorno va por dentro, porque afuera lo corta la grilla #}
.item-image-link:focus-visible:focus:focus:focus:focus {
    outline-offset: calc(var(--k-focus-w) * -1);
}

.added-to-cart-message,
.js-added-to-cart-product-message {
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    line-height: 1.4;
}

{# /* // Links */ #}

a,
a:hover,
a:focus{
    color: $main-foreground;
    &:active,
    &:focus,
    &:hover {
        outline: 0;
        box-shadow: none;
    }
}

.link-module{
    .link-icon svg {
        width: 20px;
        fill: $primary-color;
        vertical-align: bottom;
    }
}

.link-module + .link-module{
    border-top:0;
}

.link-module-icon{
    fill:$main-foreground;
}
.link-module-icon-right{
    fill:$accent-color;
}

{# /* // Chips */ #}

.chip {
    color: $main-foreground;
    background-color: rgba($main-foreground,.1);
    border: none;
    &-remove-icon{
        fill: $main-foreground;
        background: rgba($main-foreground, .2);
    }
    &:hover,
    &:focus {
        opacity: 0.8;
    }
}

{# /* // Icons */ #}

.svg-background-icon { 
    fill: $main-background;
}
.svg-maincolor-color { 
    fill: $primary-color;
}


{# /* // Modals */ #}

.modal-body,
.modal-dialog,
.modal-content,
.modal-xs-dialog{
    background: darken($main-background, 2%);
    color: $main-foreground;
}

.modal-header {
    border-bottom:1px solid rgba($main-foreground, 0.1);

    {# Bootstrap clearfix pseudo-elements break flex headers (title/X spacing) #}
    &:before,
    &:after {
        display: none !important;
        content: none !important;
    }
}

{# /* País de entrega / small centered modals */ #}
.js-modal-shipping-country.modal,
.js-modal-viewport-fixed.modal {
    .modal-dialog {
        width: 100% !important;
        max-width: 420px !important;
        margin: 0 auto !important;
        float: none !important;
        box-sizing: border-box !important;
    }

    .modal-content {
        margin: 0 !important;
        border-radius: 0;
        box-sizing: border-box !important;
    }

    .modal-header {
        position: relative;
        margin: 0;
        padding: 14px 44px 14px 15px !important;
        border-bottom: 1px solid rgba($main-foreground, 0.1);

        h3 {
            margin: 0 !important;
            padding: 0 !important;
            font-size: var(--k-text-base) !important;
            font-weight: 700;
            letter-spacing: 0.1em;
            text-transform: uppercase;
            line-height: 1.3;
            text-align: left !important;
        }

        .btn-floating {
            position: absolute !important;
            top: 10px;
            right: 10px;
            margin: 0 !important;
            padding: 0 !important;
            width: 32px;
            height: 32px;
            display: -webkit-inline-box;
            display: -ms-inline-flexbox;
            display: inline-flex;
            -webkit-box-align: center;
            -ms-flex-align: center;
            align-items: center;
            -webkit-box-pack: center;
            -ms-flex-pack: center;
            justify-content: center;
            float: none !important;

            svg {
                width: 14px;
                height: 14px;
            }
        }
    }

    .modal-body {
        padding: 15px !important;
    }

    .modal-footer {
        padding: 12px 15px 14px !important;
        text-align: left;
        border-top: 1px solid rgba($main-foreground, 0.1);
    }
}

{# /* Shipping pickup addresses modal — viewport-centered (also see layout.tpl html> rules) */ #}
.shipping-pickup-modal.modal,
.js-modal-shipping-suboptions.modal {
    position: fixed !important;
    top: 0 !important;
    right: 0 !important;
    bottom: 0 !important;
    left: 0 !important;
    width: 100% !important;
    max-width: none !important;
    height: 100% !important;
    max-height: none !important;
    margin: 0 !important;
    padding: 15px !important;
    overflow: hidden !important;
    background: transparent !important;
    border: 0 !important;
    border-radius: 0 !important;
    -webkit-transform: none !important;
    -ms-transform: none !important;
    transform: none !important;
    box-shadow: none !important;

    &.in,
    &.fade.in {
        display: -webkit-box !important;
        display: -ms-flexbox !important;
        display: flex !important;
        -webkit-box-align: center;
        -ms-flex-align: center;
        align-items: center;
        -webkit-box-pack: center;
        -ms-flex-pack: center;
        justify-content: center;
        opacity: 1 !important;
        -webkit-transform: none !important;
        -ms-transform: none !important;
        transform: none !important;
    }
}

.shipping-pickup-modal-dialog {
    width: 100% !important;
    max-width: 420px !important;
    max-height: 80vh !important;
    margin: 0 auto !important;
    float: none !important;
    -webkit-box-sizing: border-box !important;
    box-sizing: border-box !important;
}

.shipping-pickup-modal-content {
    display: -webkit-box !important;
    display: -ms-flexbox !important;
    display: flex !important;
    -webkit-box-orient: vertical;
    -webkit-box-direction: normal;
    -ms-flex-direction: column;
    flex-direction: column;
    width: 100% !important;
    max-height: 80vh !important;
    overflow: hidden !important;
    border: 1px solid rgba($main-foreground, 0.12);
    border-radius: 0;
    background: $main-background !important;
    color: $main-foreground !important;
    box-shadow: 0 12px 40px rgba(0, 0, 0, 0.35);
    -webkit-box-sizing: border-box !important;
    box-sizing: border-box !important;
}

.shipping-pickup-modal-header {
    position: relative;
    display: -webkit-box !important;
    display: -ms-flexbox !important;
    display: flex !important;
    -webkit-box-align: center;
    -ms-flex-align: center;
    align-items: center !important;
    -webkit-box-pack: justify;
    -ms-flex-pack: justify;
    justify-content: space-between !important;
    gap: 12px;
    flex: 0 0 auto;
    width: 100% !important;
    margin: 0;
    padding: 15px !important;
    border-bottom: 1px solid rgba($main-foreground, 0.1);
    cursor: pointer;
    -webkit-box-sizing: border-box !important;
    box-sizing: border-box !important;

    {# Bootstrap clearfix ::before/::after become flex items and wreck alignment #}
    &:before,
    &:after {
        display: none !important;
        content: none !important;
    }
}

.shipping-pickup-modal-title {
    flex: 1 1 auto;
    min-width: 0;
    margin: 0 !important;
    padding: 0 !important;
    font-size: var(--k-text-base) !important;
    font-weight: 700;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    line-height: 1.2 !important;
    text-align: left !important;
}

.shipping-pickup-modal-close {
    position: static !important;
    top: auto !important;
    right: auto !important;
    display: -webkit-inline-box !important;
    display: -ms-inline-flexbox !important;
    display: inline-flex !important;
    -webkit-box-align: center;
    -ms-flex-align: center;
    align-items: center !important;
    -webkit-box-pack: center;
    -ms-flex-pack: center;
    justify-content: center !important;
    flex: 0 0 32px;
    width: 32px !important;
    height: 32px !important;
    margin: 0 !important;
    padding: 0 !important;
    float: none !important;
    opacity: 1;
    color: $main-foreground;
    fill: $main-foreground;
    transition: opacity 0.15s ease;

    svg,
    .svg-icon-text,
    .svg-text-fill {
        width: 14px !important;
        height: 14px !important;
        fill: $main-foreground !important;
        color: $main-foreground !important;
    }

    &:hover {
        opacity: 0.7;
    }
}

.shipping-pickup-modal-body {
    float: none !important;
    flex: 1 1 auto !important;
    width: 100% !important;
    min-height: 0 !important;
    max-height: none !important;
    margin: 0 !important;
    padding: 0 !important;
    overflow-x: hidden !important;
    overflow-y: auto !important;
    -webkit-overflow-scrolling: touch;
}

.shipping-pickup-list {
    margin: 0;
    padding: 0;
}

.shipping-pickup-item {
    display: -webkit-box;
    display: -ms-flexbox;
    display: flex;
    -webkit-box-align: flex-start;
    -ms-flex-align: start;
    align-items: flex-start;
    gap: 10px;
    margin: 0 !important;
    padding: 12px 15px;
    border-bottom: 1px solid rgba($main-foreground, 0.08);
    text-transform: none !important;
    line-height: 1.45;

    &:last-child {
        border-bottom: 0;
    }
}

.shipping-pickup-item-icon {
    flex: 0 0 auto;
    margin-top: 2px;
    opacity: 0.55;
    line-height: 1;
}

.shipping-pickup-item-text {
    flex: 1 1 auto;
    min-width: 0;
    font-size: var(--k-text-base);
    font-weight: 400;
    letter-spacing: 0.01em;
    text-transform: none;
    word-break: break-word;
}

.shipping-pickup-modal-footer {
    flex: 0 0 auto;
    padding: 12px 15px 14px;
    border-top: 1px solid rgba($main-foreground, 0.1);
    background: rgba($main-foreground, 0.03);
}

.shipping-pickup-modal-zip {
    margin-bottom: 6px;
    font-size: 11px;
    letter-spacing: 0.04em;
    text-transform: uppercase;

    strong {
        margin-left: 4px;
        font-weight: 700;
    }
}

.shipping-pickup-modal-hint {
    display: -webkit-box;
    display: -ms-flexbox;
    display: flex;
    -webkit-box-align: flex-start;
    -ms-flex-align: start;
    align-items: flex-start;
    gap: 6px;
    font-size: 11px;
    line-height: 1.4;
    opacity: 0.65;
    font-style: normal;

    i, em {
        font-style: normal;
    }
}

a.js-shipping-ver-direcciones,
a.js-shipping-ver-direcciones:hover,
a.js-shipping-ver-direcciones:focus,
a.js-shipping-ver-direcciones:active {
    text-decoration: none !important;
    border-bottom: 0 !important;
    box-shadow: none !important;
}

@media (max-width: 767px) {
    .shipping-pickup-modal.modal,
    .js-modal-shipping-suboptions.modal {
        padding: 15px !important;

        &.modal-xs-centered,
        &.modal-xs-centered.fade.in {
            width: 100% !important;
            height: 100% !important;
            top: 0 !important;
            left: 0 !important;
            -webkit-transform: none !important;
            -ms-transform: none !important;
            transform: none !important;
        }
    }

    .shipping-pickup-modal-dialog,
    .shipping-pickup-modal-content {
        max-height: 78vh !important;
    }
}

.modal-icon {
    .nav-icon { 
        color:var(--k-ink);
        fill:var(--k-ink);
    }
}

{# /* // Forms
   Dark-first palette (pre-invert). Con body filter:invert → campos claros.
   Sin invert → tema dark nativo. No usar #fff/#eee en fondos de input. */ #}

$kostume-input-bg: var(--k-surface);
$kostume-input-fg: var(--k-ink);
$kostume-input-border: var(--k-line);
$kostume-input-focus: var(--k-ink);

.form-control {
    box-sizing: border-box;
    height: 44px;
    padding: 10px 12px !important;
    border: 0;
    border-bottom: 1px solid $kostume-input-border;
    border-radius: 0;
    background: $kostume-input-bg !important;
    color: $kostume-input-fg !important;
    box-shadow: none;
    -webkit-transition: none;
    transition: none;

    &:focus {
        border-bottom: 2px solid $kostume-input-focus;
        background: $kostume-input-bg !important;
        color: $kostume-input-fg !important;
        outline: 0;
        box-shadow: none;
        & + label {
           color: $primary-color;
        }
    }

    &::placeholder {
        color: rgba(var(--k-ink-rgb), 0.35);
        opacity: 1;
    }
}

{# Autofill del browser pinta blanco → con invert se ve negro. Forzar paleta dark. #}
input.form-control:-webkit-autofill,
input.form-control:-webkit-autofill:hover,
input.form-control:-webkit-autofill:focus,
textarea.form-control:-webkit-autofill,
select.form-control:-webkit-autofill {
    -webkit-text-fill-color: $kostume-input-fg !important;
    -webkit-box-shadow: 0 0 0 1000px $kostume-input-bg inset !important;
    box-shadow: 0 0 0 1000px $kostume-input-bg inset !important;
    caret-color: $kostume-input-fg;
    transition: background-color 99999s ease-out;
}

.category-controls > .row {
    margin-left: 0;
    margin-right: 0;
}
.category-controls .sort-by-container {
    padding-left: 0 !important;
    padding-right: 0 !important;
}

{# Selector de orden slim: solo texto + chevron fino, como el selector de país del header #}
.sort-by-container .sort-by.form-control,
.select-container .sort-by {
    height: 24px;
    min-height: 0;
    padding: 0 16px 0 0 !important;
    border: 0;
    border-radius: 0;
    background: transparent !important;
    color: $kostume-input-fg;
    box-shadow: none;
    cursor: pointer;
    font-size: var(--k-text-nav);
    font-weight: 700;
    letter-spacing: normal;
    line-height: 24px;
    text-align: right;
    text-align-last: right;
    -webkit-appearance: none;
    appearance: none;
    transition: opacity .15s ease;
    &:hover,
    &:focus {
        border: 0;
        background: transparent !important;
        outline: none;
        box-shadow: none;
        opacity: .6;
    }
}
.sort-by-container .sort-by-arrow {
    right: 0;
    top: 50%;
    bottom: auto;
    width: 9px;
    height: 9px;
    color: $kostume-input-fg;
    fill: none;
    transform: translateY(-50%);
    pointer-events: none;
}
.search-input{
    color:$primary-color;
    &:focus {
        border: 0;
    }
}

.radio-button {
    fill: $main-foreground;
    input[type="radio"]{
        & +  .radio-button-content .unchecked{
          border: 2px solid $primary-color;
        }
        & + .radio-button-content .checked{
          background-color: $primary-color;
        }
        & + .radio-button-content .radio-circle-checked{
          background-color: rgba($primary-color,.15);
        }
        &:checked + .radio-button-content{
            color: $primary-color;
            fill: $primary-color;
        }
    }
}

{# /*
   Spacing scale (product + shipping)
   x = 8px. Use only multiples / halves of x.
   0.5x=4 · 1x=8 · 1.5x=12 · 2x=16 · 3x=24 · 4x=32 · 5x=40 · 6x=48
*/ #}
$space-x: 8px;
$space-05: $space-x * 0.5;
$space-1: $space-x;
$space-15: $space-x * 1.5;
$space-2: $space-x * 2;
$space-3: $space-x * 3;
$space-4: $space-x * 4;
$space-5: $space-x * 5;
$space-6: $space-x * 6;

{# /*
   Shipping calculator type scale (product + cart)
   - Label / section: 11 / 700 / 0.08em
   - Primary (name, price, form): 12 / 700 / 0.06em
   - Secondary meta: 11 / 400 / 0.06em
   - Micro action: 10 / 700 / 0.10em
   All uppercase for a single editorial voice.
*/ #}
.product-shipping-calculator,
.shipping-calculator {
    font-size: var(--k-text-base);
    line-height: 1.45;
    letter-spacing: 0.06em;
    text-transform: uppercase;

    {# /* Label / section */ #}
    .js-shipping-calculator-with-zipcode,
    .js-shipping-calculator-with-zipcode .d-table,
    .js-shipping-calculator-current-zip,
    .js-product-shipping-label,
    .shipping-smart-dates-note,
    .js-free-shipping-title,
    .js-free-shipping-title-min-cost,
    .js-free-shipping-message,
    .js-shipping-calculator-label,
    .js-shipping-calculator-label-default,
    .full-width-container {
        font-size: 11px;
        font-weight: 700;
        letter-spacing: 0.08em;
        line-height: 1.4;
        text-transform: uppercase;
    }

    .free-shipping-title.text-left,
    .free-shipping-title.text-left .js-free-shipping-title,
    .free-shipping-title.text-left .js-free-shipping-title-min-cost {
        text-align: left !important;
    }

    {# /* Spacing rhythm: 1x / 1.5x / 2x */ #}
    .full-width-container {
        float: left;
        clear: both;
        width: 100%;
        margin: 0 0 $space-1;
        padding: 0;
    }

    .shipping-calculator-response {
        clear: both;
        margin-top: $space-15 !important;
        padding-top: 0 !important;
        font-size: var(--k-text-base);
    }

    .js-product-shipping-label {
        display: block;
        clear: both;
        margin: 0 0 $space-15 !important;
        padding: 0 !important;
    }

    .shipping-smart-dates-note {
        display: block;
        float: left;
        clear: both;
        width: 100%;
        margin: $space-15 0 0 !important;
        padding: 0 !important;
    }

    {# /* Primary */ #}
    .shipping-option-name,
    .shipping-option-extra,
    .shipping-price,
    .js-calculate-shipping,
    .shipping-zipcode {
        font-size: var(--k-text-base);
        font-weight: 700;
        letter-spacing: 0.06em;
        line-height: 1.4;
        text-transform: uppercase;
    }

    .shipping-price {
        display: block;
        font-size: var(--k-text-base) !important;
        line-height: 1.3;
    }

    {# /* Secondary meta */ #}
    .shipping-option-meta,
    .shipping-price-old,
    .shipping-calculator-response > .font-small {
        font-size: 11px !important;
        font-weight: 400;
        letter-spacing: 0.06em;
        line-height: 1.4;
        text-transform: uppercase;
        opacity: 0.65;
    }

    .shipping-calculator-response > .font-small strong {
        font-weight: 700;
        opacity: 1;
    }

    .shipping-option-meta {
        margin-top: $space-05;
    }

    .shipping-price-old {
        display: block;
        margin-top: $space-05;
        text-decoration: line-through;
        opacity: 0.45;
    }

    .shipping-calculator-response > .font-small {
        margin-top: $space-1;
    }

    .js-toggle-more-shipping-options {
        clear: both;
        margin: $space-1 0 0 !important;
        padding: 0 !important;
    }

    {# /* Micro actions */ #}
    .js-shipping-ver-direcciones,
    .js-shipping-zipcode-help {
        font-size: var(--k-text-nav) !important;
        font-weight: 700;
        letter-spacing: 0.10em;
        line-height: 1.3;
        text-transform: uppercase;
    }

    .js-shipping-ver-direcciones {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        margin-top: 2px;
        text-decoration: none !important;
        border-bottom: 0 !important;
        padding-bottom: 0;
        cursor: pointer;
        pointer-events: auto;
        position: relative;
        z-index: 2;
        box-shadow: none !important;

        &:hover,
        &:focus,
        &:active {
            text-decoration: none !important;
            border-bottom: 0 !important;
            opacity: 0.75;
        }
    }

    .radio-button-icons {
        display: none;
    }
    .box-container {
        float: left;
        clear: both;
        width: 100%;
        padding: 0;
        margin: 0 0 $space-2;
        box-shadow: none;
        border: 0;
        font-size: var(--k-text-base);

        &.m-bottom {
            margin-bottom: $space-2 !important;
        }
    }
    .list-readonly .list-item,
    .list-item {
        margin: 0;
        padding: $space-15 0;
        border-bottom: 1px solid var(--k-line);
        font-size: var(--k-text-base);
        &:only-child,
        &:last-of-type {
            margin-bottom: 0;
            border-bottom: 0;
            padding-bottom: 0;
        }
        &:first-of-type {
            padding-top: 0;
        }
    }
    .radio-button-label {
        margin-top: 0;
        padding-left: 0;
    }
    .shipping-option-row {
        display: flex;
        align-items: flex-start;
        justify-content: space-between;
        gap: 12px;
        width: 100%;
    }
    .shipping-option-info {
        flex: 1 1 auto;
        min-width: 0;
    }
    .shipping-option-suboptions {
        margin-top: 8px;
        position: relative;
        z-index: 2;
    }
    .shipping-option-price {
        flex: 0 0 auto;
        min-width: 7.5em;
        text-align: right;
        white-space: nowrap;
    }
    .radio-button-label,
    .radio-button-text,
    .btn-link-small,
    .h5 {
        font-size: var(--k-text-base) !important;
        line-height: 1.45;
        letter-spacing: 0.06em;
        text-transform: uppercase;
    }
}

{# /* Product form stack spacing — hierarchy via multiples of x */ #}
.product-form-container {
    {# 6x: title/price as hero block #}
    .product-title-price-row {
        margin-bottom: $space-6 !important;
    }

    {# 1x under CTA, 4x before shipping block #}
    .product-payments-link {
        margin: $space-1 0 $space-4 !important;
        padding: 0;
    }

    #product-shipping-container {
        margin-top: 0 !important;
        margin-bottom: $space-1 !important;
    }

    {# CTA + payments as one block: 4x air above #}
    .add-to-cart.m-bottom {
        margin-top: $space-4 !important;
        margin-bottom: 0 !important;
    }

    .js-product-form > .row.m-top {
        margin-top: $space-15 !important;
    }
}

{# Product descriptions come from the CMS with inline color:#000.
   Body filter:invert turns that into white on a light page. Dark-first #fff
   inverts to black so the copy is readable. #}
.product-detail .product-user-description,
.product-detail .product-user-description .user-content,
.product-detail .product-user-description .user-content * {
    color: var(--k-ink) !important;
}

{# About Us: same column as the mockup. Photos object-fit:contain so nothing is cropped.
   Studio portrait stays a centered complete frame; light photo is full column width. #}
.about-us {
    width: 100%;
    max-width: 1080px;
    margin: 0 auto 64px;
    padding: 24px 24px 48px;
    box-sizing: border-box;
    color: var(--k-ink);
    overflow: visible;
}

.about-us-photo {
    margin: 0 auto 48px;
    padding: 0;
    overflow: visible;
}

.about-us-photo img {
    display: block;
    width: 100%;
    max-width: 100%;
    height: auto !important;
    margin: 0 auto;
    object-fit: contain;
    object-position: center;
    overflow: visible;
}

.about-us-photo-studio {
    max-width: 640px !important;
}

.about-us-photo-light {
    max-width: 100%;
    margin-top: 48px;
    margin-bottom: 48px;
}

.about-us-copy {
    max-width: 100%;
    margin: 0 auto;
}

.about-us-tagline {
    margin: 0 0 $space-5;
    font-size: 15px;
    line-height: 1.55;
    font-style: italic;
    font-weight: 400;
}

.about-us-heading {
    margin: $space-4 0 $space-2;
    font-size: 15px;
    font-weight: 700;
    line-height: 1.4;
    letter-spacing: 0;
    text-transform: none;
}

.about-us-copy p {
    margin: 0 0 $space-3;
    font-size: 14px;
    line-height: 1.7;
    text-align: justify;
}

.about-us-quote {
    margin: 0 0 $space-5;
}

@media (max-width: 767px) {
    .about-us {
        padding: 16px 16px 32px;
        max-width: 100%;
    }

    .about-us-photo-studio {
        max-width: 100%;
    }

    .about-us-copy p {
        text-align: left;
        font-size: 13px;
    }
}

{# /* Product shipping: kill fixed heights that leave empty air around free-shipping label */ #}
.product-shipping-calculator {
    .shipping-calculator-head {
        margin-top: 0 !important;
        margin-bottom: $space-3 !important; {# 3x below zip / free-shipping block #}
    }

    .shipping-calculator-head.with-zip,
    .shipping-calculator-head.with-zip.with-free-shipping,
    .shipping-calculator-head.with-form,
    .shipping-calculator-head.with-error {
        height: auto !important;
    }

    {# Keep the active panel in flow so height:auto actually wraps content #}
    .js-shipping-calculator-with-zipcode.transition-up-active,
    .js-shipping-calculator-form.transition-up-active {
        position: relative !important;
        top: 0 !important;
        opacity: 1 !important;
        pointer-events: auto !important;
    }

    .free-shipping-title {
        position: relative;
        height: auto !important;
        min-height: 0 !important;
        margin: 0 0 $space-1 !important;
        padding: 0 !important;
    }

    {# Absolute free-shipping labels leave a 50px hole; pin them in normal flow when active #}
    .free-shipping-title .js-free-shipping-title,
    .free-shipping-title .js-free-shipping-title-min-cost {
        position: static !important;
        display: none;
        width: auto !important;
        margin: 0 !important;
        padding: 0 !important;
        top: auto !important;
        -webkit-transform: none !important;
        -ms-transform: none !important;
        transform: none !important;
        opacity: 1 !important;
        pointer-events: auto !important;
    }

    .free-shipping-title .js-free-shipping-title.transition-up-active,
    .free-shipping-title .js-free-shipping-title-min-cost.transition-up-active {
        display: block !important;
    }

    {# Label ↔ zip row ↔ help: misma distancia (8px) #}
    .shipping-calculator-form-label {
        margin: 0 0 $space-1 !important;
        padding: 0 !important;
    }
    .shipping-calculator-zipcode-help {
        clear: both;
        margin: $space-1 0 0 !important;
        padding: 0 !important;
    }

    {# Input CP y botón Calcular: mismo alto #}
    .js-shipping-input.shipping-zipcode.form-control {
        margin: 0 !important;
        padding: 0 var(--k-space-3) !important;
        font-size: var(--k-label-size) !important;
        text-transform: uppercase;
    }

}

.product-form-container > .display-when-content-ready {
    margin-bottom: $space-1 !important;
}

{# /* Mobile PDP gutters: 15px content, gallery full-bleed (no stack with .container 10px) */ #}
@media (max-width: 767px) {
    .js-product-container.container {
        padding-left: 0 !important;
        padding-right: 0 !important;
    }
    .js-product-image-container {
        padding-left: 0 !important;
        padding-right: 0 !important;
    }
    .product-form-container.text-left {
        padding-left: 15px !important;
        padding-right: 15px !important;
    }
}

{# /* Payments modal spacing */ #}
#installments-modal {
    .modal-xs-header {
        display: flex !important;
        flex-direction: row !important;
        flex-wrap: nowrap !important;
        align-items: center !important;
        gap: 12px;
        padding: 28px 15px 18px !important;
        padding-top: calc(28px + env(safe-area-inset-top, 0px)) !important;
        box-sizing: border-box;
        border-bottom: 1px solid var(--k-line);
        text-decoration: none !important;
        letter-spacing: 0.1em;
        text-transform: uppercase;
        font-size: 11px;
        font-weight: 700;
        line-height: 1.2;

        &:before,
        &:after {
            display: none !important;
            content: none !important;
        }
    }

    .modal-xs-header-icon,
    .modal-xs-header-icon.modal-xs-right-header-icon {
        position: static !important;
        top: auto !important;
        left: auto !important;
        right: auto !important;
        display: block !important;
        flex: 0 0 22px;
        width: 22px !important;
        max-width: 22px !important;
        height: 22px !important;
        margin: 0 !important;
    }

    .modal-xs-header-text,
    .modal-xs-header-text.modal-xs-right-header-text {
        display: block !important;
        flex: 1 1 auto;
        min-width: 0;
        margin: 0 !important;
        padding: 0 !important;
        font-size: 11px !important;
        font-weight: 700;
        letter-spacing: 0.1em;
        line-height: 1.2;
        text-transform: uppercase;
    }

    .modal-body,
    .modal-xs-body {
        padding: 15px !important;
    }

    .nav-tabs-container {
        margin: 0;
        padding: 0 15px;
        box-sizing: border-box;
    }

    .box-title {
        margin: 0 0 8px;
        padding: 0 0 8px;
        text-transform: uppercase;
        letter-spacing: 0.08em;
        font-size: 11px;
        font-weight: 700;
    }

    .box-container {
        margin: 0 0 16px;
        padding: 12px 0;
        box-shadow: none;
        border: 0;
        border-bottom: 1px solid var(--k-line);

        &:last-child {
            margin-bottom: 0;
            border-bottom: 0;
        }
    }

    .divider {
        margin: 12px 0 !important;
    }

    h4 {
        margin: 0 0 8px;
    }

    .legal-info {
        margin: 0 0 8px;
        padding: 0 !important;
    }

    .installments-card {
        margin: 0 8px 8px 0;
    }

    .modal-header.with-tabs {
        padding: 0;
    }
}

{# /* // Tabs */ #}

.nav-tabs-container{
    border-bottom:1px solid rgba($main-foreground, 0.1);
}
.nav-tabs-links{
    border-bottom:0;
}
.nav-tabs {
    .tab.active{
        .tab-link{
            color: $primary-color;
            background-color:transparent;
            border:0;
            border-bottom:3px solid $primary-color;
        }
    }
    .tab-link{
        background-color: transparent;
        &:hover,
        &:focus{
            background-color: transparent!important;
        }
    }
    .tab-check.active{
        .tab-check-link,
        .tab-check-link:focus{
            outline:2px solid $primary-color;
        }
    }
    .tab-check-link-text{
        outline:1px solid rgba($main-foreground, .3);
    }
    .tab-check-icon{
        color: $primary-color;
        .fa-inverse{
            color:$main-background;
        }
    }
}

{# /* // Cards */ #}

.material-card{
    background-color:$main-background;
}

{# /* // Panels */ #}

.panel{
    background-color: $main-background;
    border:1px solid rgba($main-foreground, .2);
    @include border-radius();
    &-heading{
        background-color: $main-background!important;
        border-bottom:1px solid rgba($main-foreground, .2);
    }
    &-footer{
        background-color: $main-background;
        border-top:1px solid rgba($main-foreground, .2);
    }
}

{# /* // Pills */ #}

.pills-container{
    background-color:$main-background;
}
.pill-link{
    color: $primary-color;
    background-color: rgba($primary-color, .3);
    &:hover,
    &:focus{
        opacity: 0.6;
    }
}

{# /* // Dividers */ #}

.divider{
    float: left;
    width: 100%;
    margin: 20px 0;
    border-bottom:1px solid rgba($main-foreground, .1);
}

{# /* // Preloaders */ #}

.spinner{
    color:$primary-color;
    &.inverse{
        background: transparent;
        color:$main-background;
    }
}

{# /* // Banners */ #}

.banner-with-text {
    background: rgba($primary-color,.1);
    .text-container {
        color: white;
        .banner-with-text-title {
            font-family: $heading-font;
        }
    }
}

.banner-card .banner-info-container{
    background-color: $main-background;
}
.services-container{
    background-color: $main-background;
    .service-icon{
        color: $primary-color;
        fill: $primary-color;
        background:rgba($main-foreground, 0.05);
    }   
}

.marquee {
    height: 30px;
    overflow: hidden;
    background-color: var(--k-paper);
    color: var(--k-ink);
    padding-top: 10px;
    text-transform: uppercase;
    text-align: center;
    font-size: var(--k-text-nav);
    line-height: 16px;
}

{#/*============================================================================
  #Brand landing home (kostume-location port)
==============================================================================*/#}

.landing-promo-marquee {
    overflow: hidden;
    background: var(--k-paper);
    color: var(--k-ink);
    border-bottom: 1px solid rgba(var(--k-ink-rgb), 0.12);
    text-transform: uppercase;
    font-size: var(--k-text-legal);
    line-height: 1.4;
    {# 4.5 arriba / 3.5 abajo: con 4/4 las mayúsculas quedaban medio px por encima del centro #}
    padding: 4.5px 0 3.5px;
    white-space: nowrap;
}

.landing-promo-marquee-track {
    display: flex;
    width: max-content;
    animation: landing-marquee 35s linear infinite;
}

.landing-promo-marquee-track span {
    flex: 0 0 auto;
}

@keyframes landing-marquee {
    from { transform: translate3d(0, 0, 0); }
    to { transform: translate3d(-50%, 0, 0); }
}

.landing-video-hero {
    position: relative;
    width: 100%;
    /* Viewport bajo marquee + locations + navbar */
    height: calc(100dvh - 120px);
    min-height: 360px;
    max-height: 920px;
    overflow: hidden;
    background: var(--k-raised);
}

.landing-video-hero-link {
    display: block;
    width: 100%;
    height: 100%;
    position: relative;
}

.landing-video-hero-mobile,
.landing-video-hero-desktop {
    position: absolute;
    inset: 0;
    overflow: hidden;
    background: var(--k-raised);
}

.landing-video-hero-mobile {
    display: block;
}

{# Full-bleed: el video cubre todo el hero sin marco 9:16 #}
.landing-video-hero-frame {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    overflow: hidden;
    background: var(--k-raised);
}

.landing-video-hero-iframe {
    position: absolute;
    top: 50%;
    left: 50%;
    border: 0;
    pointer-events: none;
    max-width: none;
}

{# Mobile: iframe 16:9 anclado a la altura del hero → cover horizontal #}
.landing-video-hero-iframe-mobile {
    height: 100%;
    width: auto;
    aspect-ratio: 16 / 9;
    min-width: 100%;
    transform: translate(-50%, -50%) scale(1.08);
    transform-origin: center center;
}

{# Desktop: cover landscape #}
.landing-video-hero-iframe-desktop {
    width: 100vw;
    height: 56.25vw;
    min-width: 100%;
    min-height: 100%;
    transform: translate(-50%, -50%) scale(1.1);
    transform-origin: center center;
}

.landing-tagline {
    margin: 16px 0;
    padding: 16px;
    background: var(--k-paper);
    color: var(--k-ink);
    text-align: center;
    font-size: var(--k-text-base);
    font-weight: 700;
    line-height: 1.4;
    letter-spacing: 0.02em;
}

{# Galería home: mismos productos del carrusel de la landing + hover de foto #}
.landing-product-gallery {
    position: relative;
    margin: 0 0 24px;
    padding: 8px 0 16px;
}

.landing-product-gallery-track {
    display: flex;
    gap: 16px;
    overflow-x: auto;
    scroll-behavior: smooth;
    scroll-snap-type: x mandatory;
    -webkit-overflow-scrolling: touch;
    padding: 0 15px;
    scrollbar-width: none;
}

.landing-product-gallery-track::-webkit-scrollbar {
    display: none;
}

.landing-product-gallery-item {
    flex: 0 0 calc((100% - 32px) / 3);
    max-width: calc((100% - 32px) / 3);
    scroll-snap-align: start;
    text-decoration: none;
    color: inherit;
}

.landing-product-gallery-media {
    position: relative;
    width: 100%;
    aspect-ratio: 3 / 4;
    overflow: hidden;
    background: #111;
}

.landing-product-gallery-img {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    object-fit: contain;
    transition: opacity 0.45s ease;
}

.landing-product-gallery-img-hover {
    opacity: 0;
}

.landing-product-gallery-item.has-hover:hover .landing-product-gallery-img-primary {
    opacity: 0;
}

.landing-product-gallery-item.has-hover:hover .landing-product-gallery-img-hover {
    opacity: 1;
}

.landing-product-gallery-name {
    margin: 8px 0 0;
    padding: 0;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.06em;
    text-transform: uppercase;
    line-height: 1.3;
}

.landing-product-gallery-nav {
    position: absolute;
    top: 0;
    bottom: 28px;
    width: 48px;
    z-index: 2;
    border: 0;
    background: rgba(var(--k-paper-rgb), 0.55);
    color: var(--k-ink);
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 0;
}

.landing-product-gallery-nav:hover {
    background: rgba(var(--k-paper-rgb), 0.8);
}

.landing-product-gallery-nav-prev {
    left: 0;
}

.landing-product-gallery-nav-next {
    right: 0;
}

@media (max-width: 767px) {
    .landing-product-gallery-item {
        flex: 0 0 calc((100% - 16px) / 2);
        max-width: calc((100% - 16px) / 2);
    }

    .landing-product-gallery-nav {
        width: 36px;
    }
}

@media (max-width: 767px) {
    .landing-video-hero {
        /* Marquee + locations + nav mobile suelen ser más altos */
        height: calc(100dvh - 150px);
        min-height: 280px;
        max-height: none;
    }
}

{# /* // Modules with image and text */ #}

.module-text-wrapper {
    background-color: $main-background;
}

.module-image .placeholder {
    background-color: darken($main-background, 5%);
}

{# /* // Sliders */ #}

.slider-wrapper{
    background-color: $main-background;
}

.swiper-button-invert{
    fill: $main-background;
    -webkit-filter: drop-shadow( 0 0 2px rgba(0, 0, 0, .7));
    filter: drop-shadow( 0 0 2px rgba(0, 0, 0, .7));
}
.swiper-pagination-bullet {
    background: $main-foreground;
}
.swiper-pagination-bullet-active {
    background: $primary-color;
}

{# /* // Tables */ #}

.table-striped {
    tbody>tr:nth-child(odd) {
        >th,
        >td {
            background-color: rgba($main-foreground, .03);
            border-top:0;
        }
    }
    >tbody>tr>td {
        border-top:0;
    }
}
.table {
    >thead>tr>th,
    >tbody>tr>th,
    >tfoot>tr>th,
    >thead>tr>td,
    >tbody>tr>td,
    >tfoot>tr>td{
        border:0;
    }
}

{# /* // Video */ #}

.video-container {
    background: rgba($primary-color,.1);
}

.embed-responsive {
  background: $main-foreground;
}

{#/*============================================================================
  #Social
==============================================================================*/#}

{# /* // Instafeed */ #}

.instafeed-module {
    .instafeed-item {
        position: relative;
        @include border-radius();
        @include drop-shadow();   
        .instafeed-info { 
            background-color: $accent-color;
            color:$main-background;
            fill:$main-background;
        }
        &.instafeed-user {
            .instafeed-title {
                background-color: $accent-color;
                color:$main-background;
                a {
                    color:$main-background;
                    &:hover{
                        text-decoration: none;
                    }
                }
            }
        }
    }
    .svg-social-icon {
        height:34px;
    }
}

{# /* // Facebook */ #}

{% if has_logo %}
.fb-page-img-container{
    background: $main-background;
}
{% endif %}


{#/*============================================================================
  #Header and nav
==============================================================================*/#}

{# /* // Nav desktop */ #}

.navbar{
    background-color: $primary-color;
    color:$foreground-btn;
}
.nav-main{
    .nav-top{
        background-color:darken($primary-color, 30%);
        &-link{
            color: white;
        }
    }
    .desktop-nav{
        & > .desktop-nav-item.selected{
            border-bottom: 3px solid $foreground-btn;
        }
        &-item,
        &-link{
            color:$foreground-btn;
        }
        &-list{
        }
    }
}
.nav-icon{
    color:var(--k-ink);
    fill:var(--k-ink);
}
.cart-summary-items{
    background-color:$main-background;
    color:$primary-color; 
}
.cart-summary-icon{
    color: var(--k-ink);
    fill: var(--k-ink);
}
.inverse{
  background: white;
  color:$primary-color;
  a,
  i,
  input{
    background: white;
    color:$primary-color;
    &::-webkit-input-placeholder,
    &:-moz-placeholder,
    &::-moz-placeholder,
    &:-ms-input-placeholder{
        color:$primary-color;
    }
  }
}

{# /* // Search */ #}

.search-suggest{
    background-color: $main-background;
    &-link,
    &-icon{
        color: rgba($main-foreground, 0.8);
        &:hover,
        &:focus{
            color: rgba($main-foreground, 0.6);
            background-color: darken($main-background, 3%);
        }
    }
    &-price{
        color: $primary-color;
        font-weight: bold;
    }
    &-all-link{
        background-color: darken($main-background, 3%);
    }
}

{# /* // Logo */ #}

.logo-text{
    color: $primary-color;
    line-height: initial;
}

{#/*============================================================================
  #Product grid
==============================================================================*/#}

{# /* // Filters */ #}

.checkbox-container{
    .checkbox {
        color: $main-foreground;
        &-color {
            border: 1px solid rgba($main-foreground,.1);
        }
        &:hover input ~ .checkbox-icon {
            border: 2px solid $primary-color;
        }
        input:checked ~ .checkbox-icon {
            border: 2px solid $primary-color;
            background: $primary-color;
        }
        &-icon {
            background: $main-background;
            border: 2px solid $main-foreground;
            border-radius: 3px;
            &:after {
                border: solid $main-background;
                border-width: 0 3px 3px 0;
            }
        }
    }
}

.filters-overlay {
    background-color: rgba($main-background, .85);
}

{# /* // Grid item */ #}

.item-container .item,
.item {
    border-radius: 0 !important;
    box-shadow: none !important;
}

.item{
    &-image-container{
        background-color: var(--k-paper);
    }
    &-price,
    &-price-compare{
         color:$primary-color;
     }
    &-info-container{
        background-color: var(--k-paper);
       
        &-name{
            @include link-default();
        }
    }
    &-installments strong{
        color:$primary-color;
    }
    &-quickshop-link{
        background-color: $primary-color;
        color:$main-background;
        &:hover,
        &:focus{
            color:$main-background;
        }
    }
    &-colors-bullet {
        border: 1px solid rgba($main-foreground, .5);
        background: $main-background;
        &.selected {
            border: 2px solid $main-foreground;
        }
    }
}

/* Colecciones: info más cerca de la foto; sin aire extra antes de la siguiente fila */
.category-products-grid .item-info-container {
    padding-top: 2px !important;
    padding-bottom: 0 !important;
}

{# /* // Labels */ #}

.product-label{
    color: $foreground-btn;
    fill: $foreground-btn;
    border-radius: 0;
    &.product-label-offer{
        background-color: rgba($primary-color,.8);
    }
    &.product-label-shipping{
        background-color:rgba($accent-color,.8);
    }
    &.product-label-no-stock{
        {# Pre-invert: blanco/negro → con invert badge negro / texto blanco #}
        background-color: var(--k-ink) !important;
        color: var(--k-paper) !important;
        border-radius: 0 !important;
        padding: 7px 8px 3px; {# compensa la fuente, que dibuja 2px arriba del centro #}
        font-size: 9px;
        font-weight: 700;
        letter-spacing: 0.12em;
        line-height: 1.2;
    }
}

.label-accent {
    background-color: rgba($primary-color,.8);
    color: $foreground-btn;
}

.label-primary {
  background-color: $accent-color;
}

{# /* // Paginator */ #}

.pagination{
    &>li>a{
        background-color: $main-background;
        color:$main-foreground;
        fill:$main-foreground;
        padding: 6px 8px;
        min-width: 42px;
    }
    &>li>a:hover{
        background-color: rgba($primary-color, .05);
        color:$main-foreground;
        fill:$main-foreground;
    }
    &>.active>a,
    &>.active>a:focus,
    &>.active>a:hover{
        background-color:$primary-color;
        border-color:$primary-color;
    }
    &-icon{
        float: left;
        color:$main-foreground;
        fill:$main-foreground;
    }
}

{#/*============================================================================
  #Product detail
==============================================================================*/#}

{# /* // Header */ #}

.product-name{
    color: $main-foreground;
}

{# Keep PDP product title as the sole h1 without inheriting Bootstrap h1 size #}
h1.product-name {
    font-size: 14px;
    line-height: 1.42857143;
    margin: 0;
}

.page-header-title {
    margin: 0 0 15px;
    font-size: 24px;
    font-weight: 700;
    text-transform: uppercase;
}

{# Category UI already exposes the name via breadcrumbs; h1 remains for SEO/a11y #}
.page-header-title-category {
    position: absolute;
    width: 1px;
    height: 1px;
    padding: 0;
    margin: -1px;
    overflow: hidden;
    clip: rect(0, 0, 0, 0);
    border: 0;
}

{# /* Account auth: login / register — brand voice, pre-invert palette */ #}
.account-auth {
    width: 100%;
    max-width: 100%;
    margin: 0 auto 48px;
    padding: 24px 15px 40px;
    box-sizing: border-box;
}

.account-auth-header {
    margin: 0 0 32px;
    text-align: center;
}

.account-auth-title {
    margin: 0;
    font-size: var(--k-text-base);
    font-weight: 700;
    letter-spacing: 0.14em;
    text-transform: uppercase;
    line-height: 1.3;
}

.account-auth-form {
    width: 100%;
    max-width: 420px;
    margin: 0 auto;
    float: none !important;
    padding: 0;
    box-sizing: border-box;
}

.account-auth-field {
    margin: 0 0 20px;
    float: none !important;
    clear: both;

    label {
        display: block;
        margin: 0 0 8px;
        font-size: 11px;
        font-weight: 700;
        letter-spacing: 0.1em;
        text-transform: uppercase;
        line-height: 1.2;
    }

    .form-control {
        width: 100%;
        height: 44px;
        margin: 0;
        padding: 10px 12px !important;
        border: 0 !important;
        border-bottom: 1px solid var(--k-line) !important;
        border-radius: 0 !important;
        background: var(--k-surface) !important;
        color: var(--k-ink) !important;
        box-shadow: none !important;
        font-size: 14px;
        line-height: 1.3;

        &:focus {
            border-bottom-color: var(--k-ink) !important;
            background: var(--k-surface) !important;
            color: var(--k-ink) !important;
            outline: 0;
            box-shadow: none !important;
        }

        &.input-error {
            border-bottom-color: var(--k-muted) !important;
        }
    }

    {# Ojo de contraseña centrado sobre el input (el 50% contaba también el label y quedaba bajo) #}
    .form-toggle-eye {
        top: auto !important;
        bottom: 1px !important;
        right: 8px !important;
        margin-top: 0;
        background: transparent !important;
        border: 0 !important;
        box-shadow: none !important;
    }
}

.account-auth-forgot {
    margin: -8px 0 24px;
    text-align: left;
}

.account-auth-text-link,
.account-auth-text-link:hover,
.account-auth-text-link:focus,
.account-auth a.account-auth-text-link {
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    text-decoration: none !important;
    border-bottom: 0 !important;
    cursor: pointer;
    color: inherit !important;
    opacity: 0.7;

    &:hover {
        opacity: 1;
    }
}

.account-auth-submit {
    margin-bottom: 20px;
}

.account-auth-switch {
    margin: 0;
    padding: 0;
    float: none !important;
    width: 100% !important;
    text-align: center !important;
    font-size: 11px;
    font-weight: 400;
    letter-spacing: 0.06em;
    text-transform: uppercase;
    line-height: 1.5;
    opacity: 0.75;
}

.account-auth-alert {
    margin: 0 0 16px;
    padding: 12px 14px;
    border: 1px solid var(--k-line);
    border-radius: 0;
    background: transparent !important;
    box-shadow: none !important;
    color: inherit !important;
    font-size: var(--k-text-base);
    line-height: 1.45;
    letter-spacing: 0.02em;

    p {
        margin: 0;
    }
}

.account-auth-alert-title {
    margin: 0 0 8px;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.1em;
    text-transform: uppercase;
}

.account-auth-resend {
    margin: 0 0 20px;
    text-align: center;
    font-size: 11px;
    letter-spacing: 0.04em;
    text-transform: uppercase;
}

.account-auth-recaptcha {
    margin: 0 0 20px;
}

.account-auth {
    .btn.facebook {
        margin-bottom: var(--k-space-4);
    }

    .facebook-divider {
        float: none !important;
        width: 100% !important;
        margin: 0 0 20px;
        padding: 0;

        h4 {
            margin: 0 0 12px;
            font-size: var(--k-text-nav);
            font-weight: 700;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            opacity: 0.55;
        }

        .divider,
        hr {
            margin: 0;
            border: 0;
            border-top: 1px solid var(--k-line);
        }
    }

    .col-xs-12,
    .col-sm-12,
    .col-md-12,
    .col-lg-12 {
        float: none !important;
        width: 100% !important;
        padding-left: 0 !important;
        padding-right: 0 !important;
    }
}

@media (min-width: 768px) {
    .account-auth {
        padding-top: 40px;
        padding-bottom: 64px;
    }

    .account-auth-title {
        font-size: 13px;
        letter-spacing: 0.16em;
    }
}

{# /* // Image */ #}

.mobile-zoom-panel{
    background:$main-background;
}

.product-thumb{
    background:$main-background;
    border: 1px solid rgba($main-foreground, .5);
    &.active{
        border: 1px solid $primary-color;
    }
}

{# /* // Form and info */ #}

.product-price-container{
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 4px;

    .product-price-row {
        display: flex;
        flex-wrap: nowrap;
        align-items: baseline;
        justify-content: flex-end;
        gap: 8px;
        margin: 0;
        line-height: 1.2;
    }

    .product-price{
        display: inline-block;
        margin: 0 !important;
        padding: 0 !important;
        color: $primary-color;
        font-size: 13px;
        font-weight: 700;
        letter-spacing: 0.02em;
        line-height: 1.2;
        white-space: nowrap;
    }

    .price-compare {
        display: inline-block;
        margin: 0 !important;
        padding: 0 !important;
        border: 0 !important;
        color: $primary-color;
        font-size: 11px;
        font-weight: 400;
        letter-spacing: 0.02em;
        line-height: 1.2;
        white-space: nowrap;
        opacity: 0.4;
        text-decoration: line-through;
        text-decoration-thickness: 1px;
        text-decoration-color: currentColor;
    }

    .product-labels-price {
        display: flex;
        justify-content: flex-end;
        align-items: center;
        flex-wrap: wrap;
        gap: 4px;
        margin: 0;
        margin-left: 0 !important;
    }

    .product-label-offer {
        display: inline-block;
        margin: 0 !important;
        padding: 3px 6px !important;
        border-radius: 0 !important;
        /* Pre-invert: blanco/negro → con invert badge negro / texto blanco */
        background-color: var(--k-ink) !important;
        color: var(--k-paper) !important;
        font-size: 9px !important;
        font-weight: 700;
        letter-spacing: 0.12em;
        line-height: 1.2;
        text-transform: uppercase;
    }

    .product-label-offer .label-small {
        display: block;
        margin-top: 2px;
        font-size: var(--k-text-micro);
        letter-spacing: 0.08em;
        font-weight: 500;
        opacity: 0.75;
    }
}
.price-compare {
    display: inline-block;
    margin: 0;
    padding: 0;
    text-decoration: line-through;
    text-decoration-thickness: 1px;
    border-right: 0;
    opacity: 0.4;
    &.no-line{
        margin: 0;
        padding: 0;
        border-right: 0;
        text-decoration: none;
    }
}



.product-variants{
    margin-bottom: 20px;
}

/* PDP: talle y cantidad al mismo alto */
.product-size-qty-row .product-quantity-controls {
    height: var(--k-control-h-sm) !important;
    min-height: var(--k-control-h-sm) !important;
    max-height: var(--k-control-h-sm) !important;
    gap: var(--k-space-2);
    border: 0 !important;
}
.product-size-qty-row .product-quantity-btn,
.product-size-qty-row .product-quantity-inline .quantity-input,
.product-size-qty-row .product-quantity-inline .form-control.quantity-input {
    border: var(--k-border-w) solid var(--k-ink) !important;
    height: var(--k-control-h-sm) !important;
    box-sizing: border-box !important;
}

{#/*============================================================================
  #Footer
==============================================================================*/#}

.footer{
   background-color: var(--k-paper);
   color: var(--k-ink);
    /* Sin padding horizontal en el container: el gutter de 15px lo dan
       las cols Bootstrap (igual que antes entre columnas). Así solo
       se mueve el borde exterior al margen del sitio. */
    > .container,
    .footer-legal > .container {
        padding-left: 0 !important;
        padding-right: 0 !important;
        width: 100%;
        max-width: none;
    }
    a{
        color:var(--k-ink);
        text-transform: uppercase;
    }
    a:hover,
    a:focus,
    a:active {
        text-decoration: underline;
        transform: scaleX(0);
        webkit-transition: all .3s ease-in-out;
        transition: all .3s ease-in-out;
    }
    .btn-footer{
        background:$main-background;
        color: darken($primary-color, 18%);
        fill: darken($primary-color, 18%);
        &:hover,
        &:focus,
        &:active,
        &:active:hover{
            color: darken($primary-color, 18%);
            fill: darken($primary-color, 18%);
            opacity: 0.8;
        }
        svg {
            fill: darken($primary-color, 18%);
        }
    }
    @include text-decoration-none();
    .svg-background-icon { 
        fill: $main-background;
    }
    .svg-maincolor-color { 
        fill: darken($primary-color, 18%);
    }
}
.footer-legal{
   color: var(--k-ink);
   background-color: var(--k-paper);

    .footer-legal-row {
        display: flex;
        flex-wrap: nowrap;
        align-items: center;
        justify-content: space-between;
        margin-left: 0;
        margin-right: 0;
        min-height: 24px;
    }

    .copyright-container,
    .powered-by {
        float: none;
        display: flex;
        align-items: center;
        margin-top: 0 !important;
        margin-bottom: 0 !important;
        padding-top: 0;
        padding-bottom: 0;
        min-height: 24px;
        line-height: 1.2;
        font-size: var(--k-text-legal);
    }

    .copyright-container {
        justify-content: flex-start;
    }

    .powered-by {
        justify-content: flex-end;
        text-align: right;
    }

    .footer-powered-by-link {
        display: inline-flex !important;
        align-items: center;
        float: none !important;
        line-height: 0;
        visibility: visible !important;
        opacity: 1 !important;
    }

    .footer-powered-by-link a,
    .powered-by a {
        display: inline-flex !important;
        align-items: center;
        line-height: 0;
        visibility: visible !important;
        opacity: 1 !important;
    }

    .powered-by-logo {
        display: inline-block !important;
        line-height: 0;
        width: 70px;
        max-width: 70px;
        visibility: visible !important;
        opacity: 1 !important;
    }

    .powered-by-logo svg {
        display: block !important;
        width: 70px !important;
        max-width: 70px !important;
        height: 8px !important;
        margin: 0 !important;
        fill: var(--k-ink) !important;
        visibility: visible !important;
        opacity: 1 !important;
        overflow: visible;
    }
}

.powered-by-logo svg { 
   fill: var(--k-ink) !important;
   width: 70px;
   max-width: 70px;
   height: 8px;
   margin: 0;
}

.footer-title {
    font-weight: bold;
}

{# Newsletter footer: campo y botón en una línea (el alto sale de --k-control-h) #}
.footer [data-store="newsletter-form"] {
    .row {
        display: flex;
        align-items: stretch;
        margin-left: 0;
        margin-right: 0;
    }

    .form-container,
    .submit-container {
        float: none;
        margin-top: 0 !important;
        margin-bottom: 0;
    }

    .form-control {
        margin-top: 0 !important;
    }

    .form-container {
        flex: 1 1 auto;
        width: auto;
    }

    .submit-container {
        flex: 0 0 auto;
        width: auto;
    }
}

@-webkit-keyframes kostume-menu-item-in {
    from {
        opacity: 0;
        -webkit-transform: translate3d(0, 8px, 0);
        transform: translate3d(0, 8px, 0);
    }
    to {
        opacity: 1;
        -webkit-transform: translate3d(0, 0, 0);
        transform: translate3d(0, 0, 0);
    }
}
@keyframes kostume-menu-item-in {
    from {
        opacity: 0;
        -webkit-transform: translate3d(0, 8px, 0);
        transform: translate3d(0, 8px, 0);
    }
    to {
        opacity: 1;
        -webkit-transform: translate3d(0, 0, 0);
        transform: translate3d(0, 0, 0);
    }
}


.cart-empty-state,
.empty-cart-messages.cart-empty-state {
    margin: 24px 0;
    padding: 0;
    background: transparent !important;
    border: 0 !important;
    box-shadow: none !important;
    color: inherit !important;
}

.cart-empty-state-text {
    margin: 0 0 12px;
    font-size: var(--k-text-base);
    font-weight: 700;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    line-height: 1.45;
    opacity: 0.55;
}

.cart-empty-state-link {
    display: inline-block;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.12em;
    text-transform: uppercase;
    text-decoration: none;
    border-bottom: 1px solid currentColor;
    padding-bottom: 1px;
}

{#/*============================================================================
  #Cart — grid layout (panel + page)
==============================================================================*/#}

{# /* Shared item grid — fixed qty/subtotal tracks so header + rows align */ #}
.cart-item-grid {
    display: grid;
    grid-template-columns: 64px minmax(0, 1fr) 100px 110px 28px;
    grid-template-areas: "thumb info qty subtotal delete";
    gap: 12px;
    align-items: start;
    width: 100%;
    padding: 14px 0;
    margin: 0;
    float: none;
    border-bottom: 1px solid var(--k-line);
    background: transparent;

    &:last-child {
        border-bottom: 0;
    }
}

.cart-item-grid-header {
    display: grid;
    grid-template-columns: 64px minmax(0, 1fr) 100px 110px 28px;
    grid-template-areas: "product product qty subtotal delete";
    gap: 12px;
    align-items: end;
    padding: 0 0 10px;
    margin-bottom: 4px;
    border-bottom: 1px solid var(--k-line);
    font-size: var(--k-text-nav);
    font-weight: 700;
    letter-spacing: 0.12em;
    text-transform: uppercase;
    background: transparent;

    span {
        opacity: 0.55;
    }
}

.cart-item-grid-header-product {
    grid-area: product;
}

.cart-item-grid-header-qty {
    grid-area: qty;
    justify-self: start;
    text-align: left;
    width: 100%;
}

.cart-item-grid-header-subtotal,
.cart-item-grid-header-price {
    grid-area: subtotal;
    justify-self: end;
    text-align: right;
    width: 100%;
}

.cart-item-grid-header-delete {
    grid-area: delete;
}

.cart-item-grid-thumb {
    grid-area: thumb;
    display: block;
    width: 64px;
    overflow: hidden;
    background: var(--k-paper);

    img {
        display: block;
        width: 100%;
        height: auto;
    }
}

.cart-item-grid-info {
    grid-area: info;
    min-width: 0;
}

.cart-item-name,
.ajax-cart-item-link {
    a {
        display: block;
        font-size: var(--k-text-base);
        font-weight: 700;
        letter-spacing: 0.04em;
        text-transform: uppercase;
        text-decoration: none;
        line-height: 1.35;
        color: inherit;

        small {
            display: block;
            margin-top: 2px;
            font-size: var(--k-text-nav);
            font-weight: 400;
            letter-spacing: 0.06em;
            opacity: 0.55;
            text-transform: uppercase;
        }
    }
}

.cart-item-unit-price,
.ajax-cart-item-unit-price {
    margin-top: 6px;
    font-size: 11px;
    letter-spacing: 0.02em;
    opacity: 0.65;
    float: none;
    width: auto;
}

.cart-item-free-label {
    margin-top: 6px;
}

.cart-item-grid-qty,
.cart-quantity-controls {
    grid-area: qty;
    display: inline-flex;
    align-items: center;
    justify-self: start;
    gap: 0;
    float: none;
}

.cart-item-grid .cart-quantity-input-container {
    position: relative;
    float: none;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 36px;
    margin: 0;
}

.cart-item-grid .cart-quantity-input {
    width: 36px;
    height: var(--k-control-h-sm);
    padding: 0;
    margin: 0;
    border: var(--k-border-w) solid var(--k-ink);
    border-left: 0;
    border-right: 0;
    border-radius: 0;
    background: var(--k-paper);
    color: var(--k-ink) !important;
    text-align: center;
    font-size: var(--k-text-base);
    font-weight: 700;
    -moz-appearance: textfield;
    opacity: 1;

    &::-webkit-outer-spin-button,
    &::-webkit-inner-spin-button {
        -webkit-appearance: none;
        margin: 0;
    }
}

.cart-item-grid .cart-item-spinner,
.cart-item-grid .js-cart-input-spinner {
    position: absolute;
    top: 50%;
    left: 50%;
    margin: 0 !important;
    transform: translate(-50%, -50%);
    z-index: 2;
    width: 100%;
    height: 100%;
    pointer-events: none;
    background: var(--k-paper);
    text-align: center;
    line-height: var(--k-control-h-sm);

    svg,
    .svg-text-fill {
        vertical-align: middle;
    }
}

.cart-item-grid-subtotal {
    grid-area: subtotal;
    text-align: right;
    white-space: nowrap;
    font-size: var(--k-text-base);
    letter-spacing: 0.02em;
    align-self: start;
    padding-top: 2px;
}

.cart-item-grid-delete {
    grid-area: delete;
    display: flex;
    justify-content: flex-end;
    float: none;
}

{# /* Summary rows */ #}
.cart-summary-row {
    display: flex;
    align-items: baseline;
    justify-content: space-between;
    gap: 12px;
    width: 100%;
    float: none;
    margin: 0;
    padding: 8px 0;
    font-size: var(--k-text-base);
    line-height: 1.4;
}

.cart-summary-label {
    flex: 1 1 auto;
    min-width: 0;
    text-align: left;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    font-size: 11px;
    font-weight: 700;
}

.cart-summary-value {
    flex: 0 0 auto;
    text-align: right;
    white-space: nowrap;
    font-size: var(--k-text-base);
}

.cart-summary-total {
    padding-top: 12px;
    margin-top: 4px;
    border-top: 1px solid var(--k-line);

    .cart-summary-label,
    .cart-summary-value {
        font-size: 14px;
        font-weight: 700;
    }
}

.cart-installments {
    margin-top: 4px;
    text-align: right;
    font-size: 11px;
    opacity: 0.65;
    float: none;
    clear: none;
}

{# /* Carrito lateral. Manda el producto: foto grande, y total + botón siempre a la vista */ #}
.ajax-cart-container {
    background: var(--k-raised);
    font-family: var(--k-font);
    font-size: var(--k-text-base);

    &.modal-right {
        {# Sin borde: el fondo ya separa el panel, y la línea se veía negra y gruesa #}
        border-left: 0;
        overflow: hidden;
    }

    .modal-xs-dialog {
        display: flex;
        flex-direction: column;
        width: 100%;
        height: 100%;
        background: transparent;
    }

    .ajax-cart-header {
        display: flex;
        flex: none;
        align-items: center;
        justify-content: space-between;
        padding: var(--k-space-4);
    }

    .ajax-cart-title {
        font-size: var(--k-label-size);
        font-weight: var(--k-label-weight);
        letter-spacing: var(--k-label-tracking);
        text-transform: uppercase;
    }

    {# Área de 32 px para tocar cómodo, con el ícono al ras del margen #}
    .ajax-cart-close {
        display: flex;
        align-items: center;
        justify-content: flex-end;
        width: var(--k-control-h-sm);
        height: var(--k-control-h-sm);

        &:hover {
            opacity: 0.7;
        }
    }

    .ajax-cart-close-icon {
        display: block;
        width: var(--k-control-icon);
        height: var(--k-control-icon);
        margin-right: -4px;
        fill: var(--k-ink);
    }

    .ajax-cart-body {
        display: flex;
        flex: 1 1 auto;
        flex-direction: column;
        min-height: 0;
        background: transparent;
    }

    .ajax-cart-scroll {
        flex: 1 1 auto;
        min-height: 0;
        padding: var(--k-space-2) var(--k-space-4) var(--k-space-6);
        overflow-y: auto;
        -webkit-overflow-scrolling: touch;
    }

    .ajax-cart-footer {
        flex: none;
        margin: 0 var(--k-space-4);
        padding: var(--k-space-3) 0 calc(var(--k-space-4) + env(safe-area-inset-bottom, 0px));
        border-top: var(--k-border-w) solid var(--k-line);
    }

    .cart-summary-row {
        padding: var(--k-space-1) 0;
    }

    .cart-summary-label,
    .cart-summary-value {
        font-size: var(--k-text-base);
        font-weight: 400;
        letter-spacing: normal;
        text-transform: none;
    }

    {# Sin promociones, el subtotal repite el total #}
    .ajax-cart-subtotal {
        display: none;
    }

    .ajax-cart-footer:has(.js-total-promotions-detail-row) .ajax-cart-subtotal {
        display: flex;
    }

    .ajax-cart-footer .cart-promotion-number {
        position: static;
        width: auto;
        font-weight: 400;
    }

    .ajax-cart-promotions,
    .cart-total {
        float: none;
        width: 100%;
        margin: 0;
        color: inherit;
    }

    .ajax-cart-shipping-free,
    .ajax-cart-shipping-free.transition-up-active + .ajax-cart-shipping-next {
        display: none;
    }

    .ajax-cart-shipping-free.transition-up-active {
        display: inline;
    }

    .cart-summary-total {
        margin: 0;
        border-top: 0;

        .cart-summary-label,
        .cart-summary-value {
            font-size: var(--k-text-lead);
            font-weight: 700;
        }
    }

    .cart-installments {
        margin: 0;
        color: var(--k-muted);
        font-size: var(--k-text-base);
        font-weight: 400;
        opacity: 1;
    }

    .ajax-cart-bottom {
        margin-top: var(--k-space-4);
    }

    .cart-empty-state {
        margin: var(--k-space-2) 0 0;
    }

    {# "Acceso rápido" de Tiendanube: solo repite el mail; el checkout reconoce a la persona igual #}
    #emailPanelCart {
        display: none;
    }
}

.cart-panel-item {
    display: flex;
    gap: var(--k-space-6);

    & + & {
        margin-top: var(--k-space-6);
    }
}

.cart-panel-item-thumb {
    flex: none;
    width: 46%;
    max-width: 240px;

    img {
        display: block;
        width: 100%;
        aspect-ratio: 2 / 3;
        object-fit: cover;
    }
}

.cart-panel-item-data {
    display: flex;
    flex: 1 1 auto;
    flex-direction: column;
    min-width: 0;
}

.cart-panel-item-name {
    color: inherit;
    font-size: var(--k-text-lead);
    font-weight: 700;
    line-height: 1.25;
    text-transform: uppercase;
    overflow-wrap: break-word;
}

.cart-panel-item-meta,
.cart-panel-item-unit,
.cart-panel-item-note {
    color: var(--k-muted);
    font-size: var(--k-text-base);
}

.cart-panel-item-meta {
    margin-top: var(--k-space-2);
    text-transform: uppercase;
}

.cart-panel-item-price {
    margin-top: var(--k-space-4);
    font-size: var(--k-text-lead);
}

.cart-panel-item-unit {
    display: none;
}

.cart-panel-item.is-multiple .cart-panel-item-unit {
    display: block;
}

.cart-panel-item-actions {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: var(--k-space-2);
    margin-top: auto;
    padding-top: var(--k-space-4);
}

.cart-panel-qty {
    display: flex;
    height: var(--k-control-h-sm);
    border: var(--k-border-w) solid var(--k-ink);
}

.cart-panel-qty-btn {
    display: flex;
    align-items: center;
    justify-content: center;
    width: var(--k-control-h-sm);
    padding: 0;
    background: none;
    border: 0;

    svg {
        width: 8px;
        height: 8px;
        fill: var(--k-ink);
    }
}

.cart-panel-qty-value {
    position: relative;
    width: 28px;
}

.cart-panel-qty-input {
    width: 100%;
    height: 100%;
    padding: 0;
    background: none;
    border: 0;
    color: var(--k-ink);
    font-size: var(--k-text-base);
    font-weight: 700;
    text-align: center;
    -moz-appearance: textfield;

    &::-webkit-outer-spin-button,
    &::-webkit-inner-spin-button {
        margin: 0;
        -webkit-appearance: none;
    }
}

.cart-panel-qty .cart-panel-qty-spinner {
    position: absolute;
    inset: 0;
    margin: 0;
    background: var(--k-raised);

    svg {
        position: absolute;
        top: calc(50% - 6px);
        left: calc(50% - 6px);
        width: 12px;
        height: 12px;
        margin: 0;
    }
}

.cart-panel-remove {
    height: var(--k-control-h-sm);
    padding: 0;
    background: none;
    border: 0;
    color: var(--k-muted);
    font-size: var(--k-text-base);
    text-decoration: underline;
    text-underline-offset: 4px;

    &:hover {
        color: var(--k-ink);
    }
}

@media (min-width: 768px) {
    .ajax-cart-container {
        &.modal-right {
            width: 520px;
        }

        .ajax-cart-header {
            padding: var(--k-space-4) var(--k-space-8);
        }

        .ajax-cart-scroll {
            padding-right: var(--k-space-8);
            padding-left: var(--k-space-8);
        }

        {# Ancho fijo: si el navegador muestra la barra, ocupa el margen y no corre los productos #}
        .ajax-cart-table {
            width: calc(520px - 2 * var(--k-space-8));
        }

        .ajax-cart-footer {
            margin: 0 var(--k-space-8);
            padding-bottom: var(--k-space-6);
        }
    }
}

{# Ventana muy baja (celular acostado): se desplaza todo, para que el pie no tape los productos #}
@media (max-height: 480px) {
    .ajax-cart-container {
        &.modal-right {
            overflow-y: auto;
        }

        .modal-xs-dialog {
            height: auto;
        }

        .ajax-cart-scroll {
            overflow: visible;
        }
    }
}

{# /* Cart page */ #}
.cart-page-form,
#shoppingCartPage {
    .cart-page-table,
    .cart-table {
        float: none;
        width: 100%;
        margin: 0 0 24px;
        padding: 0;
        background: transparent;
    }

    .cart-item-grid-page {
        grid-template-columns: 80px minmax(0, 1fr) auto auto auto 28px;
        grid-template-areas: "thumb info qty price subtotal delete";
    }

    .cart-item-grid-header-page {
        grid-template-columns: 80px minmax(0, 1fr) auto auto auto 28px;
    }

    .cart-item-grid-price {
        grid-area: price;
        text-align: right;
        white-space: nowrap;
        font-size: var(--k-text-base);
        align-self: start;
        padding-top: 2px;
    }

    .cart-page-totals {
        display: grid;
        grid-template-columns: 1fr;
        gap: 24px;
        padding: 0 0 40px;
        margin: 0;
        float: none;
    }

    .cart-page-fulfillment,
    .cart-page-summary {
        float: none;
        width: 100%;
        text-align: left;
    }

    .cart-page-summary {
        padding-top: 8px;
        border-top: 1px solid var(--k-line);
    }

    .cart-page-cta {
        margin-top: 16px;
    }

    .ajax-cart-checkout-btn {
        max-width: 320px;
    }

    .cart-continue-mobile {
        margin-top: 12px;
    }

    .cart-total,
    .total-promotions-row {
        color: inherit;
    }
}

@media (min-width: 768px) {
    #shoppingCartPage .cart-page-totals,
    .cart-page-form .cart-page-totals {
        grid-template-columns: 1fr minmax(280px, 360px);
        align-items: start;
    }

    #shoppingCartPage .cart-page-summary,
    .cart-page-form .cart-page-summary {
        border-top: 0;
        padding-top: 0;
        padding-left: 24px;
        border-left: 1px solid var(--k-line);
    }
}

@media (max-width: 767px) {
    {# Mobile cart item: thumb | name+price | delete / qty | subtotal #}
    .cart-item-grid,
    .cart-page-form .cart-item-grid,
    #shoppingCartPage .cart-item-grid {
        position: relative;
        display: grid;
        grid-template-columns: 64px minmax(0, 1fr) 28px;
        grid-template-areas:
            "thumb info delete"
            "thumb qty subtotal";
        gap: 10px 12px;
        align-items: start;
        padding: 14px 0;
        float: none;
    }

    .cart-item-grid-thumb {
        width: 64px;
        align-self: stretch;

        img {
            height: 100%;
            object-fit: cover;
        }
    }

    .cart-item-grid-info {
        min-width: 0;
    }

    .cart-item-name,
    .ajax-cart-item-link,
    .cart-item-grid .cart-item-name {
        float: none;
        width: auto;
        padding: 0;
        margin: 0;

        a {
            font-size: 11px;
            line-height: 1.35;
            padding-right: 0;
        }
    }

    .cart-item-unit-price,
    .ajax-cart-item-unit-price {
        margin-top: 4px;
        font-size: 11px;
    }

    .cart-item-grid-qty {
        align-self: end;
        justify-self: start;
    }

    .cart-item-grid .cart-quantity-input {
        width: 40px;
    }

    .cart-item-grid-subtotal,
    .cart-item-grid .cart-item-subtotal {
        align-self: end;
        justify-self: end;
        margin: 0;
        padding: 0;
        text-align: right;
        font-size: var(--k-text-base);
        white-space: nowrap;
    }

    .cart-item-grid-delete,
    .cart-item-grid .cart-delete-container {
        position: static;
        right: auto;
        padding: 0;
        justify-self: end;
        align-self: start;
    }

    .cart-item-grid-page {
        grid-template-columns: 64px minmax(0, 1fr) 28px;
        grid-template-areas:
            "thumb info delete"
            "thumb qty subtotal";
    }

    .cart-item-grid-page .cart-item-grid-price {
        display: none;
    }


    #shoppingCartPage {
        padding-left: 15px;
        padding-right: 15px;

        .cart-page-summary {
            border-top: 1px solid var(--k-line);
            padding-top: 12px;
        }

        .ajax-cart-checkout-btn {
            max-width: none;
        }

    }

    .cart-table-row.cart-item-grid {
        position: relative;
    }
}


{# /* // Alerts and notifications */ #}

{# Bootstrap alert-* usan rojo/verde/naranja/azul → con invert quedan celestes/feos.
   Todo mono dark-first: correcto con y sin invert. #}
.alert,
.alert-danger,
.alert-success,
.alert-warning,
.alert-info,
.alert-primary {
    background-color: $kostume-surface !important;
    color: $kostume-fg !important;
    border: 1px solid $kostume-border !important;
    border-radius: 0 !important;
    box-shadow: none !important;

    a {
        color: $kostume-fg !important;
        opacity: 0.8;
    }
}

.alert-danger-input,
.alert.alert-danger-input,
.js-ship-calculator-error,
.js-ship-calculator-error.alert-danger-input {
    margin-top: 8px !important;
    padding: 0 !important;
    background: transparent !important;
    color: $kostume-fg !important;
    border: 0 !important;
    box-shadow: none !important;
    text-align: left !important;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.06em;
    line-height: 1.45;
    text-transform: uppercase;

    a {
        color: $kostume-fg !important;
        opacity: 0.7;
        text-decoration: underline;
        text-transform: uppercase;
        letter-spacing: 0.06em;
    }
}

.input-error,
.form-control.input-error {
    border-color: $kostume-fg !important;
}

.alert-primary {
    border: 1px solid $kostume-border !important;
    color: $kostume-fg !important;
    background-color: $kostume-surface !important;
}

.notification-primary{
  color: $primary-color;
  background-color: $main-background;
}

.notification-secondary {
  background: darken($main-background, 3%);
  color: rgba($main-foreground, .8);
  a {
    color: $accent-color;
  }
}

.notification-foreground {
    {# Pre-invert palette (#070707 / #fff) so body filter:invert shows a light bar.
       Using $main-foreground as bg flips twice under invert → banner negro. #}
    background-color: var(--k-paper) !important;
    color: var(--k-ink) !important;
    a:not(.btn),
    svg {
        color: var(--k-ink) !important;
        fill: var(--k-ink) !important;
    }
}

.js-notification-cookie-banner.notification-fixed-bottom {
    border-radius: 0;
    box-shadow: none;
    border: 1px solid var(--k-line);
}

{# Texto y botón de cookies centrados en vertical en una sola fila (antes flotaban con márgenes distintos y el botón caía abajo) #}
.js-notification-cookie-banner > div {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;

    &::before,
    &::after {
        display: none;
    }

    > div {
        float: none !important;
        margin: 0 !important;
    }

    > div:first-child {
        flex: 1 1 auto;
        line-height: 1.4;
    }

    > div:last-child {
        flex: 0 0 auto;
    }
}

.notification-footer {
    background-color:darken($main-background, .5%);
}

{# TEMPORAL (2/1/2027). Aviso anterior: lo usan las páginas que quedan en caché hasta 24 h.
   El nuevo es .cart-added. Borrar los .cart-toast dos días después de publicar. #}
.cart-toast.notification-floating {
    width: 320px;
    max-width: calc(100vw - 24px);
    border-radius: 0;
    box-shadow: none;
}

.cart-toast-card.notification,
.cart-toast-card {
    float: none !important;
    width: 100%;
    padding: 0 !important;
    text-align: left !important;
    border: 1px solid var(--k-line) !important;
    border-radius: 0 !important;
    background: var(--k-paper) !important;
    color: var(--k-ink) !important;
    fill: var(--k-ink) !important;
    box-shadow: none !important;
}

.cart-toast-close {
    position: absolute;
    top: 8px;
    right: 8px;
    z-index: 2;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 28px;
    height: 28px;
    padding: 0;
    border: 0;
    background: transparent;
    color: var(--k-ink);
    fill: var(--k-ink);
    opacity: 0.55;
    cursor: pointer;

    svg,
    .svg-icon-text,
    .svg-text-fill {
        width: 12px;
        height: 12px;
        fill: var(--k-ink) !important;
        color: var(--k-ink) !important;
    }

    &:hover,
    &:focus {
        opacity: 1;
        outline: 0;
    }
}

.cart-toast-status {
    padding: 14px 40px 0 14px;
    font-size: var(--k-text-nav);
    font-weight: 700;
    letter-spacing: 0.12em;
    text-transform: uppercase;
    line-height: 1.3;
    opacity: 0.55;
}

.cart-toast-item {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    padding: 12px 14px 14px;
}

.cart-toast-img {
    flex: 0 0 56px;
    width: 56px;
    overflow: hidden;
    background: var(--k-paper);

    img {
        display: block;
        width: 100%;
        height: auto;
    }
}

.cart-toast-info {
    flex: 1 1 auto;
    min-width: 0;
    padding-right: 4px;
}

.cart-toast-name {
    margin-bottom: 4px;
    font-size: var(--k-text-base);
    font-weight: 700;
    letter-spacing: 0.04em;
    text-transform: uppercase;
    line-height: 1.35;
    word-break: break-word;
    color: var(--k-ink);
}

.cart-toast-variant {
    display: block;
    margin-top: 2px;
    font-size: var(--k-text-nav);
    font-weight: 400;
    letter-spacing: 0.06em;
    text-transform: uppercase;
    opacity: 0.55;
}

.cart-toast-meta {
    margin-top: 6px;
    font-size: 11px;
    font-weight: 400;
    letter-spacing: 0.02em;
    opacity: 0.65;
}

.cart-toast-meta-sep {
    margin: 0 2px;
}

.cart-toast-footer {
    width: auto !important;
    margin: 0 !important;
    padding: 12px 14px 14px !important;
    border-top: 1px solid var(--k-line);
    border-radius: 0 !important;
    background: transparent !important;
}

.cart-toast-total {
    display: flex;
    align-items: baseline;
    justify-content: space-between;
    gap: 12px;
    margin-bottom: 12px;
}

.cart-toast-total-label {
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.08em;
    text-transform: uppercase;
}

.cart-toast-total-count {
    margin-left: 4px;
    font-weight: 400;
    letter-spacing: 0.04em;
    opacity: 0.55;
    text-transform: lowercase;
}

.cart-toast-total-price {
    font-size: var(--k-text-base);
    font-weight: 700;
    letter-spacing: 0.02em;
    text-transform: uppercase;
    white-space: nowrap;
}

@media (max-width: 767px) {
    .cart-toast.notification-floating {
        width: calc(100% - 20px);
    }
}

{#/*============================================================================
  #Utilities color classes
==============================================================================*/#}

.border-top {
  border-top: 1px solid rgba($main-foreground, 0.2) !important;
}
.border-bottom {
  border-bottom: 1px solid rgba($main-foreground, 0.2);
}

.border-right {
    border-right: 1px solid $primary-color;
}

{#/*============================================================================
  #Media queries
==============================================================================*/#}

{# /* // Max width 767px */ #}

@media (max-width: 767px){

    {# /* //// Colors and fonts */ #}

    {# /* Texts */ #}

    {# /* Headings */ #}

    .title-container h1{
        font-size: 24px;
    }
    
    .h1-xs {
        font-size: 36px;
    }
    .h2-xs {
        font-size: 30px;
    }
    .h3-xs {
        font-size: 24px;
    }
    .h4-xs {
        font-size: 18px;
    }
    .h5-xs {
      font-size: 14px;
    }
    .h6-xs {
        font-size: var(--k-text-base);
    }

    {# /* Body */ #}
    
    .font-body-xs {
        font-size: 14px;
    }
    .font-small-xs {
      font-size: var(--k-text-base);
    }
    .font-small-extra-xs {
        font-size: var(--k-text-nav);
    } 

    {# /* Weight */ #}

    .weight-normal-xs {
        font-weight: 400;
    }
    .weight-strong-xs {
        font-weight: 700;
    }
    .weight-light-xs {
        font-weight: 100;
    }

    {# /* //// Components */ #}

    {# /* Wrappers */ #}

    .backdrop{
        background: rgba($main-background, .9);
    }

    {# /* Buttons and links */ #}

    .btn-floating-sticky {
        position: sticky;
        z-index: 9;
        top: 10px;
    }

    .btn-module {
        color: $main-foreground;
        border-radius: 0;
        &:hover
        &:focus{
            color: $main-foreground;
        }
        &-icon{
            fill:$accent-color;
        }
    }
    .link-module{
        border-top: 1px solid rgba($main-foreground, .2); 
    }
    
    {# /* Modals */ #}

    .modal-xs{
        background: darken($main-background, 2%);
        &.sheet-bottom {
           background-color: transparent;
        }
        .sheet-bottom-body {
            background-color:$main-background; 
        }
        .modal-xs-header{
            background-color:rgba($main-foreground, .04);
            color: $primary-color;
            &.sheet-bottom-header{
                background-color:darken($main-background, 2%);
                &:active{
                    background-color:darken($main-background, 2%);
                    color: $main-foreground;
                }
            }
            &-icon{
                font-size: 30px;
                color:$primary-color;
                fill:$primary-color;
            }
            &:active{
                background-color:$primary-color;
                color:$main-background;
                .modal-xs-header-icon{
                    color:$main-background;
                    fill:$main-background;
                }
            }
        }
        &-footer {
            border:0;
        }
    }

    .modal-xs-list-item{
        color: rgba($main-foreground, .8);
        border-bottom: 1px solid rgba($main-foreground, .25);
        &.darker{
            background-color:rgba($main-foreground, 0.02);
        }
        .modal-xs-list-icon{
            fill:$primary-color;
        }
        .icon-checked{
            display: none;
        }
        .icon-unchecked{
          display: block;
        }
        &:active{
            background-color:$primary-color;
            color:$main-background;
            .modal-xs-list-icon{
                color:$main-background;
                fill:$main-background;
            }
        }
        &.selected{
            color: $main-background;
            border-right: 0;
            border-left: 0;
            border-bottom: 0;
            background: $primary-color;
            .modal-xs-radio-icon {
                color: $main-background;
                fill: $main-background;
            }
            .icon-checked{
                display: block;
            }
            .icon-unchecked{
              display: none;
            }
        }
        .modal-xs-radio-icon {
            color: $primary-color;
            fill: $primary-color;
        }
    }

    .material-card-xs{
        background-color:$main-background;
    }

    {# /* //// Header and nav */ #}

    {# /* // Nav mobile */ #}

    .navbar-header {
        background-color: $foreground-btn;
        color: $primary-color;
    }

    .mobile-nav{
        .mobile-page-title{
            font-family: $logo-font;
        }
        &-tab.selected{
            border-bottom: none;
        }
        &-tab-text,
        &-tab-icon{
            color:$foreground-btn;
            color:$foreground-btn;
        }
    }
    .mobile-nav-tabs-container {
        border-top: 1px solid var(--k-line);
        border-bottom: 1px solid var(--k-line);
        border-left: none;
        border-right: none;
        box-sizing: border-box;
        overflow: hidden;
        width: 100%;
        .mobile-nav-tab {
            border: none;
            box-sizing: border-box;
            padding-top: 12px !important;
            padding-bottom: 12px !important;
            line-height: 1.2;
            & + .mobile-nav-tab {
                border-left: 1px solid var(--k-line);
            }
            &.selected {
                border-bottom: none;
            }
        }
    }

    .nav-main.mobile-nav,
    .js-main-navbar.nav-main {
        padding-top: 0 !important;
        padding-bottom: 0 !important;
    }

    .category-title-row {
        flex-direction: column !important;
        align-items: stretch !important;
        padding: 14px 15px 0 !important;
        margin-bottom: 10px !important;
        gap: 12px;

        .breadcrumb-product {
            display: block;
            width: 100%;
        }
        .breadcrumb {
            margin: 0 !important;
            padding: 0 !important;
            float: none;
        }
        .category-controls {
            width: 100% !important;
            float: none !important;
            margin: 0 !important;
            padding: 0 !important;
            text-align: left;
        }
        .sort-by-container,
        .sort-by {
            width: 100%;
        }
    }
    .mobile-nav-first-row {
        background-color: var(--k-paper);
        color: $primary-color;
        .nav-icon{
            color:var(--k-ink);
            fill:var(--k-ink);
        }
        .btn-hamburger {
        background-color: var(--k-paper);
            .nav-icon {
                fill: var(--k-ink);
            }
        }
    }

    .mobile-nav-fixed-bottom {
        background: $main-background;
    }
    
    .mobile-nav-categories-container{
        background-color: $main-background;
        box-shadow: 2px 0px 1px 1px rgba(0, 0, 0, 0.14), 0 3px 1px -2px rgba(0, 0, 0, 0.2), 0 1px 5px 0 rgba(0, 0, 0, 0.12);
    }

    
    
    .hamburger-panel{
        background-color:$main-background;
        color:$main-foreground;
        fill:$main-foreground;
        &-first-row{
            background-color:rgba($main-foreground, 0.05);
        }
        &-accordion{
            background:rgba($main-foreground, 0.05);
        }
        &-link{
            color:$main-foreground;
            border-bottom: 1px solid rgba($main-foreground, .2);
        }
        .list-items > li.hamburger-panel-main-item > .hamburger-panel-link,
        .list-items > li.hamburger-panel-main-item > .js-hamburger-panel-toggle-accordion .hamburger-panel-link,
        .list-items > li.hamburger-panel-main-item > .js-hamburger-panel-toggle-accordion .hamburger-panel-link span {
            font-weight: 700 !important;
        }
        {# Entrada staggered solo al abrir. Sin opacity:0 en reposo:
           al quitar .modal-show los items no saltan/desaparecen al cerrar. #}
        .list-items > li.hamburger-panel-main-item {
            opacity: 1;
            -webkit-transform: none;
            transform: none;
        }
        &.modal-show .list-items > li.hamburger-panel-main-item {
            -webkit-animation: kostume-menu-item-in 0.42s cubic-bezier(0.16, 0.68, 0.43, 0.99) both;
            animation: kostume-menu-item-in 0.42s cubic-bezier(0.16, 0.68, 0.43, 0.99) both;
        }
        @for $i from 1 through 24 {
            &.modal-show .list-items > li.hamburger-panel-main-item:nth-child(#{$i}) {
                -webkit-animation-delay: #{0.04 + ($i - 1) * 0.03}s;
                animation-delay: #{0.04 + ($i - 1) * 0.03}s;
            }
        }
        .mobile-accounts,
        .mobile-accounts a {
            text-transform: uppercase;
            letter-spacing: 0.04em;
            font-weight: 700 !important;
        }

        .hamburger-panel-first-row,
        .mobile-nav-fixed-bottom {
            width: 100% !important;
            margin: 0 !important;
            padding: 0 !important;
            box-sizing: border-box;
        }

        .mobile-accounts {
            display: flex !important;
            flex-direction: row !important;
            flex-wrap: nowrap !important;
            align-items: stretch !important;
            width: 100% !important;
            max-width: 100% !important;
            margin: 0 !important;
            padding: 0 !important;
            box-sizing: border-box;
            list-style: none;
            border-top: 1px solid var(--k-line) !important;
        }

        .mobile-accounts-item {
            display: flex !important;
            flex: 1 1 50% !important;
            width: 50% !important;
            max-width: 50% !important;
            margin: 0 !important;
            padding: 0 !important;
            float: none !important;
            border: 0 !important;
            box-sizing: border-box;
        }

        .mobile-accounts-item + .mobile-accounts-item {
            border-left: 1px solid var(--k-line) !important;
        }

        .mobile-accounts-item a {
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
            width: 100% !important;
            margin: 0 !important;
            padding: 14px 8px !important;
            text-align: center !important;
            box-sizing: border-box;
            border: 0 !important;
        }
    }

    .account-links,
    .account-links .nav-top-link,
    .account-links .nav-top-item > a {
        text-transform: uppercase;
        letter-spacing: 0.04em;
        font-weight: 700 !important;
    }

    .mobile-accounts,
    .mobile-accounts a {
        text-transform: uppercase;
        letter-spacing: 0.04em;
        font-weight: 700 !important;
    }

    {# /* //// Product grid */ #}

    {# /* Paginator */ #}

    .pagination .pagination-icon{
        color:$primary-color;
        fill:$primary-color;
    }

    {# /* //// Product detail */ #}

    .product-breadcrumb,
    .product-breadcrumb .breadcrumb-crumb,
    .product-name{
        color: $main-foreground !important;
    }

    .quantity{
        border-top: 1px solid rgba($main-foreground, .2);
        border-bottom: 1px solid rgba($main-foreground, .2);
        &-no-border{
            border: 0; 
        }
    }
 
}

{#/*============================================================================
  #PDP: Envíos / Cambios y devoluciones (acordeones) + Guía de talles (modal)
  Medidas tomadas del editable de la clienta (artboard 800pt, cuerpo 14/17).
  Paleta pre-invert ($kostume-*): con el filter:invert del layout se ve claro.
==============================================================================*/#}

$pdp-info-font: $body-font;

.pdp-info {
    clear: both;
    width: 100%;
    padding-top: $space-4;
    margin-bottom: $space-4;
    font-family: $pdp-info-font;
    color: $main-foreground;

    .pdp-info-item {
        border-top: 1px solid rgba($main-foreground, 0.2);

        &:last-child {
            border-bottom: 1px solid rgba($main-foreground, 0.2);
        }
    }

    .pdp-info-summary {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 10px 0;
        font-size: var(--k-text-base);
        line-height: 16px;
        text-transform: uppercase;
        cursor: pointer;
        list-style: none;

        &::-webkit-details-marker { display: none; }
        &::marker { content: ""; }
    }

    .pdp-info-icon {
        display: inline-flex;
        transition: transform .5s cubic-bezier(0.22, 1, 0.36, 1);

        svg { width: 12px; height: 12px; fill: currentColor; }
    }

    details[open] > .pdp-info-summary .pdp-info-icon {
        transform: rotate(180deg);
    }

    details.is-closing > .pdp-info-summary .pdp-info-icon {
        transform: none;
    }

    .pdp-info-body {
        padding: 8px 0 24px;
        font-size: var(--k-text-base);
        line-height: 16px;
        font-weight: 400;

        section + section { margin-top: 28px; }

        h4 {
            margin: 0 0 4px;
            font-family: $pdp-info-font;
            font-size: var(--k-text-lead);
            line-height: 20px;
            font-weight: 700;
            letter-spacing: 0;
            text-transform: uppercase;
        }

        h5 {
            margin: 0;
            font-family: $pdp-info-font;
            font-size: var(--k-text-base);
            line-height: 16px;
            font-weight: 700;
            letter-spacing: 0;
            text-transform: none;
        }

        p {
            margin: 0 0 12px;
            font-size: var(--k-text-base);
            line-height: 16px;

            &:last-child { margin-bottom: 0; }
        }

        ul {
            margin: 0;
            padding: 0;
            list-style: none;

            li {
                position: relative;
                padding-left: 18px;

                &::before {
                    content: "-";
                    position: absolute;
                    left: 0;
                }
            }
        }

        a {
            color: inherit;
            text-decoration: none;
            &:hover { text-decoration: underline; }
        }
    }
}

@media (max-width: 767px) {
    .pdp-info .pdp-info-body h4 {
        font-size: 14px;
        line-height: 18px;
    }
}

{# Link GUÍA DE TALLES junto al label TALLE (posición final en el bloque PDP v2) #}
.size-guide-link {
    display: inline-block;
    margin-left: var(--k-space-3);
}

{# Modal guía de talles #}
.size-guide-modal {
    {# Abierto vía .js-trigger-modal-zindex-top: el modal vive en <html>, fijo a la pantalla.
       El diálogo entra en la ventana y solo scrollea el contenido; la X queda siempre visible. #}
    .size-guide-dialog {
        width: 100%;
        max-width: 640px;
        max-height: 100%;
        margin: 0 auto;
        display: flex;
    }

    .size-guide-content {
        display: flex;
        flex-direction: column;
        width: 100%;
        max-height: calc(100vh - 30px);
        overflow: hidden;
    }

    .size-guide-body {
        flex: 1 1 auto;
        overflow-y: auto;
        -webkit-overflow-scrolling: touch;
    }

    .size-guide-content {
        border: 0;
        border-radius: 0;
        box-shadow: none;
        background: $kostume-bg;
        color: $kostume-fg;
    }

    .size-guide-header {
        flex: 0 0 auto;
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 16px 20px;
        border-bottom: 1px solid $kostume-border;
    }

    .size-guide-title {
        font-family: $pdp-info-font;
        font-size: 13px;
        font-weight: 700;
        color: $kostume-fg;
    }

    .size-guide-close {
        padding: 0;
        border: 0;
        background: none;
        color: $kostume-fg;
        line-height: 1;

        svg { width: 16px; height: 16px; fill: currentColor; }
    }

    .size-guide-body img {
        display: block;
        width: 100%;
        height: auto;
    }
}



{#/*============================================================================
  #PDP v2 (mockup "MOCK UP PÁGINA DE PRODUCTO", dic 2026)
  Medidas tomadas del mockup (captura ~1470px de ancho):
  Título grande como en el mockup; el resto usa la escala del sitio
  (body 12, small 11, medium 16, 24 para el precio) y $body-font, a pedido de Iván.
  Paleta pre-invert: $main-foreground es blanco y el layout invierte todo.
==============================================================================*/#}

.product-form-container.pdp-form-col {
    padding-left: 36px !important;
    padding-right: 15px !important;
    font-family: $pdp-info-font;
    color: $main-foreground;

    .pdp-header {
        margin: 0 0 22px !important;
    }

    .pdp-title {
        margin: 0 0 26px;
        padding: 0;
        font-family: var(--k-font);
        font-size: clamp(20px, 2.6vw, 38px);
        line-height: .9;
        font-weight: 700 !important;
        letter-spacing: -0.01em;
        text-transform: uppercase;
        color: $main-foreground;
        word-break: normal;
        overflow-wrap: break-word;
    }

    .pdp-price {
        width: auto;
        padding: 0;
        text-align: left !important;
        align-items: flex-start !important;
        float: none;

        .product-price-row {
            display: flex;
            align-items: baseline;
            gap: 12px;
            justify-content: flex-start;
        }

        .product-price {
            font-family: $pdp-info-font;
            font-size: 24px;
            line-height: 1;
            font-weight: 700;
            color: $main-foreground;
        }

        .price-compare {
            font-size: var(--k-text-lead);
            opacity: .5;
        }

        .product-labels-price {
            justify-content: flex-start;
            text-align: left;
            margin-top: 0;
        }
    }

    .pdp-price-without-taxes {
        margin-top: 4px;
        font-size: 11px;
        line-height: 14px;
        color: rgba($main-foreground, .55);
    }

    .pdp-installments {
        margin-top: 12px;
        font-size: var(--k-text-base);
        line-height: 16px;
        color: rgba($main-foreground, .6);
    }

    .product-user-description {
        float: none;
        width: 100%;
        margin: 0 0 16px !important;
        padding: 0 !important;

        .user-content,
        .user-content * {
            font-family: $pdp-info-font !important;
            font-size: var(--k-text-base) !important;
            line-height: 17px !important;
        }

        .user-content p { margin: 0; }
    }

    {# Talle: label a la izquierda (sin el valor elegido), guía a la derecha #}
    .js-product-form {
        float: none;
    }

    .product-size-qty-row {
        position: relative;
        display: block !important;
        margin-bottom: 0;

        &::after { content: ""; display: table; clear: both; }
    }

    .product-variants {
        float: none;
        width: 100%;
        margin-bottom: 0;
    }

    .variant-label {
        margin: 0 0 10px;
        font-size: var(--k-text-base);
        line-height: 16px;
        font-weight: 400;
        text-transform: uppercase;
        white-space: nowrap;

        .js-insta-variation-label { display: none; }
    }

    span.variant-label { display: block; }

    .size-guide-link {
        position: absolute;
        top: 0;
        right: 0;
        margin: 0;
    }

    .js-product-form > .row.m-top {
        margin-top: 12px !important;
    }

    .add-to-cart.m-bottom {
        margin-top: 0 !important;
    }

    .pdp-info {
        padding-top: 20px;

        .pdp-info-summary {
            padding: 10px 0;
            font-size: var(--k-text-base);
            line-height: 16px;
        }
    }
}

@media (max-width: 767px) {
    .product-form-container.pdp-form-col {
        padding-left: 15px !important;

        .pdp-title {
            margin-top: 16px;
            font-size: 20px;
        }
    }
}

{# El layout limita los modales escapados a <html> a 420px; la guía de talles necesita más ancho para leerse. #}
html > .size-guide-modal.js-modal-viewport-fixed .modal-dialog.size-guide-dialog,
html > .size-guide-modal.js-modal-viewport-fixed .size-guide-content {
    width: 100% !important;
    max-width: 640px !important;
}

{#/*============================================================================
  #Header unificado con la landing (dic 2026)
  Paleta pre-invert: #070707 = fondo gris claro, #fff = texto negro.
==============================================================================*/#}

{# Sin scroll horizontal: el badge de reCAPTCHA queda fuera del viewport porque el invert del html rompe position:fixed #}
html {
    overflow-x: hidden;
}

body {
    overflow-x: clip;
}

.locations-bar {
    display: none !important;
}

.kh-header.nav-main {
    min-height: 0;
    margin: 0;
    padding: 0 !important;
    border: 0;
    background: var(--k-paper);
    color: var(--k-ink);
}

.kh-bar {
    position: relative;
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    width: 100%;
    min-height: 64px;
    padding: 0 16px;
    background: var(--k-paper);
    color: var(--k-ink);
}

.kh-left,
.kh-right {
    flex: 1 1 0;
    display: flex;
    align-items: center;
    min-width: 0;
}

.kh-right {
    justify-content: flex-end;
    gap: 24px;
}

.kh-logo {
    line-height: 0;

    a {
        display: block;
        line-height: 0;
    }

    svg {
        display: block;
        width: 125px;
        height: auto;
    }
}

.kh-link,
.kh-link:visited {
    display: inline-flex;
    align-items: center;
    padding: 0;
    border: 0;
    background: none;
    font-family: inherit;
    font-size: var(--k-text-nav);
    font-weight: 700;
    line-height: 1.2;
    letter-spacing: 0;
    text-transform: uppercase;
    text-decoration: none;
    white-space: nowrap;
    color: var(--k-ink);
    cursor: pointer;
}

.kh-link:hover,
.kh-link:focus {
    color: rgba(var(--k-ink-rgb), 0.6);
    text-decoration: none;
    outline: 0;
}

.kh-nav {
    flex: 0 0 auto;
}

.kh-nav-list {
    display: flex;
    align-items: center;
    gap: 28px;
    margin: 0;
    padding: 0;
    list-style: none;
}

.kh-nav-item {
    position: relative;
    padding: 26px 0;

    &.selected > .kh-nav-link {
        text-decoration: underline;
        text-underline-offset: 3px;
    }
}

.kh-dropdown {
    display: none;
    position: absolute;
    top: 100%;
    z-index: 1000;
    min-width: 160px;
    padding: 12px 16px;
    border: 1px solid #1a1a1a;
    background: var(--k-paper);
    text-align: left;

    ul {
        margin: 0;
        padding: 0;
        list-style: none;
    }
}

.kh-nav-dropdown {
    left: 50%;
    transform: translateX(-50%);
}

.kh-has-dropdown:hover > .kh-nav-dropdown,
.kh-has-dropdown:focus-within > .kh-nav-dropdown {
    display: block;
}

.kh-dropdown-link,
.kh-dropdown-link:visited {
    display: block;
    padding: 3px 0;
    font-size: var(--k-text-nav);
    font-weight: 400;
    line-height: 1.4;
    text-transform: uppercase;
    text-decoration: none;
    white-space: nowrap;
    color: var(--k-ink);

    &:hover,
    &:focus {
        color: rgba(var(--k-ink-rgb), 0.6);
        text-decoration: none;
    }

    &.selected {
        font-weight: 700;
    }
}

.kh-country {
    position: relative;
}

.kh-chevron {
    margin-left: 4px;
    transition: transform 0.2s ease;
}

.kh-country.open .kh-chevron {
    transform: rotate(180deg);
}

.kh-country-dropdown {
    right: 0;
    top: calc(100% + 14px);
    width: 180px;
}

.kh-country.open .kh-country-dropdown {
    display: block;
}

.kh-country-group {
    margin: 12px 0 2px;
    font-size: var(--k-text-micro);
    font-weight: 700;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    color: rgba(var(--k-ink-rgb), 0.4);

    &:first-child {
        margin-top: 0;
    }
}

.kh-country-link,
.kh-country-link:visited {
    padding: 4px 0;
    font-weight: 700;
    letter-spacing: 0.05em;
    color: rgba(var(--k-ink-rgb), 0.45);

    &.selected {
        color: var(--k-ink);
    }
}

.kh-icons {
    display: flex;
    align-items: center;
    gap: 24px;
}

.kh-cart-count {
    position: static !important;
    padding: 0 !important;
    border-radius: 0 !important;
    background: none !important;
}

.kh-search-icon svg {
    width: 16px;
    height: 16px;
    fill: var(--k-ink);
}

.kh-search-row {
    flex: 0 0 100%;
    padding: 0 0 12px;

    .search-input {
        border: 0;
        border-bottom: 1px solid var(--k-ink);
        border-radius: 0;
        background: transparent;
        box-shadow: none;
        font-size: var(--k-text-base);
    }
}

.kh-burger {
    display: none;
}


{# Selector de país dentro del menú mobile #}
.kh-mobile-countries {
    padding: 24px 20px;

    ul {
        display: flex;
        flex-wrap: wrap;
        gap: 4px 14px;
        margin: 6px 0 0;
        padding: 0;
        list-style: none;
    }

    .kh-country-link {
        display: inline-block;
        font-size: 11px;
        text-decoration: none;
    }
}

@media (max-width: 767px) {
    .kh-bar {
        min-height: 56px;
        padding: 0 12px;
    }

    .kh-burger.visible-xs {
        display: inline-flex !important;
        flex-direction: column;
        justify-content: center;
        gap: 5px;
        width: 44px;
        height: 44px;
        margin-left: -10px;
        padding: 0 10px;

        span {
            display: block;
            width: 22px;
            height: 1px;
            background: var(--k-ink);
        }
    }

    .kh-logo {
        position: absolute;
        top: 28px;
        left: 50%;
        transform: translate(-50%, -50%);
    }

    .kh-right,
    .kh-icons {
        gap: 8px;
    }

    .kh-search {
        width: 32px;
        height: 44px;
        justify-content: center;
    }

    .kh-search-row {
        padding: 0 0 10px;
    }
}


{# Carrito (página): el título flotado dejaba el encabezado con ancho 0 al costado; mismas columnas fijas para encabezado y filas, y Precio con su propia área #}
.cart-page-form {
    clear: both;
}

@media (min-width: 768px) {
    .cart-page-form,
    #shoppingCartPage {
        .cart-item-grid-page,
        .cart-item-grid-header-page {
            grid-template-columns: 80px minmax(0, 1fr) 112px 110px 110px 28px;
        }

        .cart-item-grid-header-page {
            grid-template-areas: "product product qty price subtotal delete";

            .cart-item-grid-header-price {
                grid-area: price;
            }
        }
    }
}

{#/*============================================================================
  #Header: ajuste fino para que sea idéntico a la landing (tipografía, alto, marquee)
==============================================================================*/#}

@font-face {
    font-family: "HelveticaNeueLTPro";
    src: url("data:font/woff2;base64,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") format("woff2");
    font-weight: 400;
    font-style: normal;
    font-display: swap;
}

@font-face {
    font-family: "HelveticaNeueLTPro";
    src: url("data:font/woff2;base64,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") format("woff2");
    font-weight: 700;
    font-style: normal;
    font-display: swap;
}

.kh-header,
.kh-header button,
.kh-header input,
.landing-promo-marquee,
.nav-hamburger,
.kh-mobile-countries {
    font-family: var(--k-font);
}

.landing-promo-marquee {
    border-bottom: 0.5px solid rgba(var(--k-ink-rgb), 0.2);
    line-height: 10.5px;
}

@media (min-width: 768px) {
    .kh-bar {
        min-height: 45px;
        padding: 0 16px;
    }

    .kh-nav-item {
        display: flex;
        align-items: center;
        padding: 16px 0;
    }

    .kh-country-dropdown {
        top: calc(100% + 16px);
    }
}

{# La fila de búsqueda (oculta hasta tocar BUSCAR) no tiene que sumar alto al header #}
.kh-search-row {
    padding-bottom: 0 !important;

    .js-search-form {
        margin-bottom: 12px;
    }
}

.kh-nav-item.selected > .kh-nav-link,
.kh-link,
.kh-link:hover {
    text-decoration: none !important;
}

{#/*============================================================================
  #Animaciones de la landing (framer-motion → CSS)
  Página: fade de 0 a 1 en 0.5s. Desplegables: opacity + y -6px + scaleY .95 en 0.18s.
==============================================================================*/#}

@keyframes kh-page-in {
    from { opacity: 0; }
    to { opacity: 1; }
}

@keyframes kh-dropdown-in {
    from { opacity: 0; transform: translateY(-6px) scaleY(0.95); }
    to { opacity: 1; transform: translateY(0) scaleY(1); }
}

@keyframes kh-nav-dropdown-in {
    from { opacity: 0; transform: translateX(-50%) translateY(-6px) scaleY(0.95); }
    to { opacity: 1; transform: translateX(-50%) translateY(0) scaleY(1); }
}

{# fill-mode backwards: al terminar no deja opacity aplicada (no crea stacking context que afecte modales) #}
.js-page-wrapper {
    animation: kh-page-in 0.5s cubic-bezier(0.25, 0.1, 0.25, 1) backwards;
}

.kh-country.open .kh-country-dropdown {
    transform-origin: top;
    animation: kh-dropdown-in 0.18s cubic-bezier(0.25, 0.1, 0.25, 1) backwards;
}

.kh-has-dropdown:hover > .kh-nav-dropdown,
.kh-has-dropdown:focus-within > .kh-nav-dropdown {
    transform-origin: top;
    animation: kh-nav-dropdown-in 0.18s cubic-bezier(0.25, 0.1, 0.25, 1) backwards;
}

@media (prefers-reduced-motion: reduce) {
    .js-page-wrapper,
    .kh-country-dropdown,
    .kh-nav-dropdown {
        animation: none !important;
    }
}

{#/*============================================================================
  #Header mobile: igual a la landing (alto 70px, burger de 2 líneas finas, logo centrado)
  Fix: con flex-basis 0 la fila de búsqueda entraba en la misma línea y dejaba
  izquierda/derecha con ancho 0 (el "(2)" del carrito se montaba sobre el burger).
==============================================================================*/#}

@media (max-width: 767px) {
    .kh-bar {
        min-height: 70px;
        padding: 0 16px;
    }

    .kh-left,
    .kh-right {
        flex: 1 1 50%;
        min-height: 70px;
    }

    .kh-burger.visible-xs {
        gap: 8px;
        width: 40px;
        margin-left: -10px;
        padding: 0 10px;

        span {
            width: 20px;
            height: 0.5px;
        }

        span:nth-child(3) {
            display: none;
        }
    }

    {# Algún estilo viejo del theme anula el transform: centrado con márgenes #}
    .kh-header .kh-logo {
        top: 35px;
        left: 50%;
        z-index: 1;
        margin: -7px 0 0 -62.5px;
        transform: none !important;
    }

    .kh-right,
    .kh-icons {
        position: relative;
        z-index: 2;
    }
}

{# Marquee infinito a la velocidad de la landing (react-fast-marquee speed 50 = 50px/s; media pista = 2560px) #}
.landing-promo-marquee-track {
    animation-duration: 51.2s;
    will-change: transform;
}

.landing-promo-marquee:hover .landing-promo-marquee-track {
    animation-play-state: paused;
}

{# Mobile: lupa centrada en vertical con burger, logo y carrito (estaba 2px más arriba) #}
@media (max-width: 767px) {
    .kh-search {
        align-items: center;

        svg {
            display: block;
        }
    }
}

{#/*============================================================================
  #Páginas de contenido (Preguntas frecuentes, etc.) — grilla suiza a todo el ancho
  Margen de 16px (el del header), título enorme alineado a la izquierda, filas con
  número / pregunta / respuesta sobre 12 columnas, filetes finos.
  Paleta pre-invert: #fff = negro, rgba(255,255,255,x) = gris sobre fondo claro.
==============================================================================*/#}

.kh-page:before,
.kh-page:after {
    display: none !important;
    content: none !important;
}

.kh-page {
    width: 100%;
    max-width: none;
    margin: 0;
    padding: 40px 16px 120px;
    box-sizing: border-box;
    font-family: $body-font;
    color: var(--k-ink);
}

.kh-page-head {
    margin: 0 0 48px;
}

.kh-page-title {
    margin: 0;
    padding: 0;
    font-family: var(--k-font);
    font-size: clamp(22px, 2.6vw, 38px);
    line-height: .95;
    font-weight: 700;
    letter-spacing: -0.01em;
    text-transform: uppercase;
    color: var(--k-ink);
    word-break: normal;
    overflow-wrap: normal;
    hyphens: none;
}

.kh-page-body {
    width: 100%;
    max-width: none;
    float: none;
    counter-reset: kh-faq;

    &,
    * {
        font-family: $body-font;
        font-size: var(--k-text-base);
        line-height: 1.6;
    }

    p {
        margin: 0 0 14px;
        padding: 0;
        color: rgba(var(--k-ink-rgb), .8);
    }

    strong {
        font-weight: 700;
        color: var(--k-ink);
    }

    ul {
        margin: 0 0 14px;
        padding: 0;
        list-style: none;
    }

    li {
        position: relative;
        margin: 0;
        padding: 0 0 5px 18px;
        color: rgba(var(--k-ink-rgb), .8);

        &:before {
            content: "—";
            position: absolute;
            left: 0;
            top: 0;
            color: rgba(var(--k-ink-rgb), .4);
        }
    }

    a {
        color: var(--k-ink);
        text-decoration: underline;
        text-underline-offset: 3px;

        &:hover {
            color: rgba(var(--k-ink-rgb), .6);
        }
    }

    p:last-child,
    ul:last-child {
        margin-bottom: 0;
    }
}

.kh-faq-item {
    display: grid;
    grid-template-columns: repeat(12, minmax(0, 1fr));
    column-gap: 16px;
    padding: 20px 0 32px;
    border-top: 1px solid rgba(var(--k-ink-rgb), .14);
}

.kh-page-body .kh-faq-q {
    grid-column: 1 / span 5;
    margin: 0;
    padding: 0 16px 0 0;
    font-size: 11px;
    font-weight: 700;
    line-height: 1.45;
    letter-spacing: .06em;
    text-transform: uppercase;
    color: var(--k-ink);
}

.kh-faq-a {
    grid-column: 7 / span 5;
}

@media (max-width: 991px) {
    .kh-page-body .kh-faq-q {
        grid-column: 1 / -1;
        margin-bottom: 12px;
    }

    .kh-faq-a {
        grid-column: 1 / -1;
    }
}

@media (max-width: 767px) {
    .kh-page {
        padding: 28px 16px 80px;
    }

    .kh-page-head {
        margin-bottom: 40px;
    }

    .kh-faq-item {
        padding-bottom: 24px;
    }
}

/* Listado: "Mostrar más productos" equidistante entre la última fila y el footer.
   La ficha deja ~8px bajo el precio, por eso arriba 32px y abajo 40px (≈40px visuales en desktop). */
.load-more-container {
    margin-top: 0 !important;
    margin-bottom: 0 !important;
}
.load-more-container .js-load-more-btn {
    margin-top: 32px !important;
    margin-bottom: 40px !important;
}
@media (max-width: 767px) {
    /* En mobile la ficha deja ~4px bajo el precio */
    .load-more-container .js-load-more-btn {
        margin-top: 36px !important;
    }
}

{#/*============================================================================
  #Buscador (12/12): la fila de búsqueda tapa la barra del header (sin que asome el país),
  con CERRAR a la derecha; las sugerencias caen debajo del header y no tapan el campo.
  Paleta pre-invert: #fff = negro.
==============================================================================*/#}

.kh-header.search-visible {
    .kh-bar {
        position: relative;
    }

    .kh-country {
        display: none !important;
    }

    .kh-search-row {
        position: absolute;
        top: 0;
        right: 16px;
        bottom: 0;
        left: 16px;
        z-index: 3;
        display: flex;
        align-items: center;
        padding: 0 !important;
    }

    .js-search-form {
        display: flex !important;
        align-items: center;
        width: 100%;
        margin: 0 !important;
    }

    .search-input {
        order: 1;
        flex: 1 1 auto;
        width: 100%;
        height: 28px;
        padding: 0;
        border: 0 !important;
        border-bottom: 1px solid var(--k-ink) !important;
        border-radius: 0 !important;
        background: transparent !important;
        box-shadow: none !important;
        font-size: var(--k-text-nav);
        letter-spacing: 0.02em;
    }

    .input-group-btn {
        order: 2;
        position: static !important;
        float: none !important;
        display: flex;
        align-items: center;
        width: auto;
        gap: 16px;
        padding-left: 16px;
    }

    .search-submit {
        display: none !important;
    }

    .js-delete-search {
        display: none !important;
    }
}

.kh-search-close,
.kh-search-close:visited,
.kh-search-close:hover,
.kh-search-close:focus {
    padding: 0 !important;
    border: 0 !important;
    background: none !important;
    font-size: var(--k-text-nav);
    font-weight: 700;
    line-height: 1;
    text-transform: uppercase;
    text-decoration: none !important;
    white-space: nowrap;
    color: var(--k-ink) !important;
}

{# Las sugerencias arrancan justo debajo del header. Las dos medidas fijas son para las páginas en caché
   con las sugerencias afuera del header (2/1/2027); adentro alcanza con top: 100% #}
.js-search-suggest.search-suggest {
    position: absolute !important;
    top: 64px;
    right: 0;
    left: 0;
    width: auto !important;
    height: auto !important;
    max-height: 70vh;
    margin: 0 !important;
    padding: 0 16px !important;
    overflow-y: auto;
    border-bottom: 1px solid rgba(var(--k-ink-rgb), 0.12);
    box-shadow: none;
}

@media (max-width: 767px) {
    .kh-header.search-visible .kh-search-row {
        right: 12px;
        left: 12px;
    }

    .js-search-suggest.search-suggest {
        top: 89px;
        max-height: calc(100vh - 90px);
        padding: 0 12px !important;
    }
}

.kh-header .js-search-suggest.search-suggest {
    top: 100%;
}

{#/*============================================================================
  #Menú mobile (12/12, v2) — referencia: menú mobile de la landing.
  Todo sobre el margen de 16px: cruz + logo, filas con filete, categorías en 2 columnas,
  país como una fila más (despliega 3 columnas por región), cuenta abajo.
  Entra deslizando desde la izquierda con los items en cascada; sale al revés (store.js).
  Paleta pre-invert: #fff = negro, rgba(255,255,255,x) = grises.
==============================================================================*/#}

$kh-mnav-ease: cubic-bezier(0.16, 0.68, 0.43, 0.99);
$kh-mnav-line: 1px solid rgba(255, 255, 255, 0.12);

{# El layout fuerza translateZ(0) !important en #nav-hamburger (fix Safari): más especificidad para animar #}
html body #nav-hamburger.new-modal.modal-left {
    left: 0 !important;
    width: 100%;
    visibility: hidden;
    -webkit-transform: translate3d(-100%, 0, 0) !important;
    transform: translate3d(-100%, 0, 0) !important;
    transition: transform 0.42s $kh-mnav-ease, visibility 0s linear 0.42s !important;
}

html body #nav-hamburger.new-modal.modal-left.modal-show {
    visibility: visible;
    -webkit-transform: translate3d(0, 0, 0) !important;
    transform: translate3d(0, 0, 0) !important;
    transition: transform 0.42s $kh-mnav-ease, visibility 0s !important;
}

@keyframes kh-mnav-in {
    from { opacity: 0; transform: translate3d(-8px, 0, 0); }
    to { opacity: 1; transform: none; }
}

.kh-mnav {
    font-family: var(--k-font);
    color: var(--k-ink);
}

#nav-hamburger.modal-show {
    .kh-mnav-top,
    .kh-mnav-item,
    .kh-mnav-sub li,
    .kh-mnav-country {
        animation: kh-mnav-in 0.45s $kh-mnav-ease both;
    }

    .kh-mnav-top { animation-delay: 0.08s; }
    .kh-mnav-item:nth-child(1) { animation-delay: 0.12s; }
    .kh-mnav-item:nth-child(2) { animation-delay: 0.16s; }
    .kh-mnav-item:nth-child(3) { animation-delay: 0.2s; }
    .kh-mnav-country { animation-delay: 0.3s; }

    @for $i from 1 through 18 {
        .kh-mnav-sub li:nth-child(#{$i}) {
            animation-delay: #{0.18 + $i * 0.015}s;
        }
    }
}

.kh-mnav-top {
    position: relative;
    display: flex;
    align-items: center;
    height: 56px;
    margin: 0 16px;
    border-bottom: $kh-mnav-line;
}

.kh-mnav-close,
.kh-mnav-close:visited {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 44px;
    height: 44px;
    margin-left: -15px;
    color: var(--k-ink);

    svg {
        width: 14px;
        height: 14px;
    }
}

.kh-mnav-logo {
    position: absolute;
    top: 50%;
    left: 50%;
    line-height: 0;
    transform: translate(-50%, -50%);

    svg {
        display: block;
        width: 125px;
        height: auto;
    }
}

.kh-mnav-list {
    margin: 0 16px;
    padding: 0;
    list-style: none;
}

.kh-mnav-item {
    border-bottom: $kh-mnav-line;
}

.kh-mnav-row,
.kh-mnav-row:visited {
    display: flex;
    align-items: center;
    justify-content: space-between;
    width: 100%;
    min-height: 52px;
    margin: 0;
    padding: 0;
    border: 0;
    background: none;
    font-family: inherit;
    font-size: var(--k-text-nav);
    font-weight: 700;
    line-height: 1.15;
    letter-spacing: 0.04em;
    text-align: left;
    text-transform: uppercase;
    text-decoration: none;
    color: var(--k-ink);
    -webkit-tap-highlight-color: transparent;

    &:hover,
    &:focus {
        color: var(--k-ink);
        text-decoration: none;
        outline: none;
    }
}

.kh-mnav-arrow,
.kh-mnav-chevron {
    flex: 0 0 auto;
    transition: transform 0.25s $kh-mnav-ease;
}

{# Categorías: 2 columnas, todo entra en una pantalla #}
.kh-mnav-sub {
    display: grid;
    grid-template-columns: 1fr 1fr;
    column-gap: 16px;
    margin: -8px 0 0;
    padding: 0 0 20px;
    list-style: none;
}

.kh-mnav-sublink,
.kh-mnav-sublink:visited {
    display: block;
    padding: 7px 0;
    font-size: var(--k-text-nav);
    font-weight: 400;
    line-height: 1.2;
    letter-spacing: 0.02em;
    text-transform: uppercase;
    text-decoration: none;
    color: rgba(var(--k-ink-rgb), 0.72);

    &:hover,
    &:focus {
        color: var(--k-ink);
        text-decoration: none;
    }

    &.selected {
        font-weight: 700;
        color: var(--k-ink);
    }
}

.kh-mnav-sub .kh-mnav-sublink-all {
    font-weight: 700;
    color: var(--k-ink);
}

.kh-mnav-label {
    font-size: var(--k-text-micro);
    font-weight: 700;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    color: rgba(var(--k-ink-rgb), 0.45);
}

{# "PAÍS" va al mismo tamaño que el resto de las filas (antes 8px, como los títulos de las columnas) #}
.kh-mnav-country-row .kh-mnav-label {
    font-size: var(--k-text-nav);
    letter-spacing: 0.04em;
}

{# País: una fila más del menú #}
.kh-mnav-country {
    margin: 0 16px;
    border-bottom: $kh-mnav-line;
}

.kh-mnav-country-current {
    display: inline-flex;
    align-items: center;
    gap: 6px;
}

.kh-mnav-countries {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    column-gap: 16px;
    max-height: 0;
    overflow: hidden;
    opacity: 0;
    transition: max-height 0.4s $kh-mnav-ease, opacity 0.25s ease, padding 0.4s $kh-mnav-ease;

    ul {
        margin: 8px 0 0;
        padding: 0;
        list-style: none;
    }
}

.kh-mnav-country.open {
    .kh-mnav-countries {
        max-height: 360px;
        padding: 4px 0 20px;
        opacity: 1;
    }

    .kh-mnav-chevron {
        transform: rotate(180deg);
    }
}

.kh-mnav-country-link,
.kh-mnav-country-link:visited {
    display: block;
    padding: 5px 0;
    font-size: var(--k-text-nav);
    font-weight: 400;
    line-height: 1.2;
    text-transform: uppercase;
    text-decoration: none;
    color: rgba(var(--k-ink-rgb), 0.72);

    &.selected {
        font-weight: 700;
        color: var(--k-ink);
    }
}

{# Cuenta: dos mitades al pie, mismo cuerpo que el menú #}
#nav-hamburger .hamburger-panel-first-row {
    background: none !important;
}

#nav-hamburger .mobile-accounts {
    border-top: $kh-mnav-line !important;
}

#nav-hamburger .mobile-accounts-item + .mobile-accounts-item {
    border-left: $kh-mnav-line !important;
}

#nav-hamburger .mobile-accounts-item a {
    min-height: 52px;
    padding: 0 8px !important;
    font-family: var(--k-font) !important;
    font-size: var(--k-text-nav) !important;
    letter-spacing: 0.04em !important;
    color: var(--k-ink) !important;
}

{#/*============================================================================
  #PDP desktop (12/12): la columna de info acompaña el scroll de la galería.
==============================================================================*/#}

@media (min-width: 768px) {
    .product-form-container.pdp-form-col {
        position: -webkit-sticky;
        position: sticky;
        top: calc(24px + var(--kh-header-h, 0px)); {# header-scroll.js.tpl #}
        transition: top var(--k-duration-panel) var(--k-ease);
    }
}

{#/*============================================================================
  #Carrito (12/12): animación de apertura y cierre.
  Desktop: el panel entra desde la derecha y el fondo aparece con fade (clases kh-cart-* desde store.js).
  Mobile: misma curva y duración para entrar y salir (antes salía en 1.5s).
==============================================================================*/#}

@media (min-width: 768px) {
    .js-ajax-cart-panel.kh-cart-anim {
        -webkit-transform: translate3d(100%, 0, 0) !important;
        transform: translate3d(100%, 0, 0) !important;
        transition: transform 0.38s cubic-bezier(0.16, 0.68, 0.43, 0.99) !important;
    }

    .js-ajax-cart-panel.kh-cart-anim.kh-cart-visible {
        -webkit-transform: translate3d(0, 0, 0) !important;
        transform: translate3d(0, 0, 0) !important;
    }

    .js-ajax-backdrop.kh-cart-anim {
        opacity: 0;
        transition: opacity 0.3s ease;
    }

    .js-ajax-backdrop.kh-cart-anim.kh-cart-visible {
        opacity: 1;
    }
}

{# Carrito en desktop (19/12): con el body invertido, el fondo de 140% de alto
   estiraba el body y la página podía scrollear a un espacio vacío. Además el panel
   blanco terminaba debajo del contenido y el borde izquierdo se veía negro. #}
@media (min-width: 768px) {
    .js-ajax-backdrop {
        height: 100% !important;
    }
}

@media (max-width: 767px) {
    .ajax-cart-container.modal-xs-right-in,
    .ajax-cart-container.modal-xs-right-out {
        transition: transform 0.38s cubic-bezier(0.16, 0.68, 0.43, 0.99) !important;
    }

    .ajax-cart-container.modal-xs-right-out {
        -webkit-transform: translate3d(100%, 0, 0) !important;
        transform: translate3d(100%, 0, 0) !important;
    }
}

{# PDP: sin viudas. El título se balancea entre líneas (ej. "CAMISA SATELLITE / GRIS CLARO")
   y la descripción evita que la última línea de cada párrafo quede con una sola palabra.
   Navegadores sin soporte lo ignoran y quedan como antes. #}
.product-detail .pdp-title {
    text-wrap: balance;
}
.product-detail .product-user-description,
.product-detail .product-user-description .user-content * {
    text-wrap: pretty;
}

{#/*============================================================================
  #Header que reaparece al subir. Lo maneja js/header-scroll.js.tpl
==============================================================================*/#}

.kh-header.nav-main.kh-header-sticky {
    position: -webkit-sticky;
    position: sticky;
    top: 0;
    z-index: 1000;
    transition: transform var(--k-duration-panel) var(--k-ease);

    &.kh-header-away {
        transform: translate3d(0, -100%, 0);
    }
}

{# El menú del celular cuelga del body: se ubica a la altura de la página, sin achicar el body #}
@media (max-width: 767px) {
    body.modal-active:has(.kh-header-sticky) {
        height: auto;
    }

    body:has(.kh-header-sticky) #nav-hamburger.new-modal.modal-left {
        top: var(--kh-scroll-y, 0px);
        height: 100vh;
        height: 100dvh;
    }
}

{#/*============================================================================
  #PDP celular: barra de compra fija (product/buy-bar.tpl)
==============================================================================*/#}

.pdp-buy-bar {
    display: none;
}

@media (max-width: 767px) {
    .pdp-buy-bar:not([hidden]) {
        position: -webkit-sticky;
        position: sticky;
        bottom: 0;
        z-index: 100;
        display: flex;
        gap: var(--k-space-2);
        padding: var(--k-space-3) var(--k-space-4);
        padding-bottom: calc(var(--k-space-3) + env(safe-area-inset-bottom, 0px));
        border-top: var(--k-border-w) solid var(--k-line);
        background: var(--k-paper);
    }

    .pdp-buy-bar-size {
        flex: none;

        &[hidden] {
            display: none;
        }
    }

    .has-buy-bar .js-buy-source {
        display: none;
    }
}

{#/*============================================================================
  #Filtros del listado (product-grid/size-stock-filter.tpl)
==============================================================================*/#}

.sort-by-container {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    gap: var(--k-space-6);
}

@media (min-width: 768px) {
    .category-title-row .category-controls {
        width: auto;
    }
}

.sort-by-field {
    position: relative;
    margin-left: auto;

    .sort-by {
        width: auto;
        margin: 0;
        field-sizing: content; {# tan ancho como la opción elegida #}
    }
}

.kh-filter-toggle {
    display: none;
    height: 24px;
    padding: 0;
    border: 0;
    background: none;
    color: var(--k-ink);
    font-size: var(--k-text-nav);
    font-weight: 700;
    line-height: 24px;
    text-transform: uppercase;

    &.is-ready {
        display: block;
    }

    &[aria-expanded="true"] {
        text-decoration: underline;
        text-underline-offset: 3px;
    }
}

.kh-filter:not([hidden]) {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: var(--k-space-3) var(--k-space-6);
    padding: 0 15px var(--k-space-4);
}

.kh-filter-body:not([hidden]) {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: var(--k-space-2) var(--k-space-6);
}

.kh-filter-options {
    display: flex;
    flex-wrap: wrap;
    gap: var(--k-space-2);

    .btn-variant {
        margin: 0;
    }
}

.kh-filter-clear {
    border: 0;
    background: none;
}

.kh-filter-status {
    order: 1;
    margin: 0;
    font-size: var(--k-text-nav);
    text-transform: uppercase;
}

.is-filtering {
    > .category-products-grid:not(.kh-filter-results),
    > .load-more-container,
    > .pagination-container {
        display: none;
    }
}

.kh-filter-results .product-row {
    display: flex;
    flex-wrap: wrap;
}

{#/*============================================================================
  #Tarjeta: el precio siempre en una línea; si no entra, se acorta el nombre
==============================================================================*/#}

.item-info-container .item-price,
.item-info-container .item-price-compare {
    white-space: nowrap;
}

.item-info-container .item-name {
    min-width: 0;
    padding-right: var(--k-space-2);
}

{#/*============================================================================
  #Sugerencias del buscador en celular: foto, nombre y precio
==============================================================================*/#}

@media (max-width: 767px) {
    .search-suggest-link {
        display: flex;
        align-items: center;
        gap: var(--k-space-3);
    }

    .search-suggest-image-container {
        flex: none;
        width: 48px;
        margin: 0;
        padding: 0;
    }

    .search-suggest-image {
        display: block;
        width: 100%;
        max-height: none;
        aspect-ratio: 2 / 3;
        object-fit: cover;
    }

    .search-suggest-text {
        flex: 1 1 auto;
        min-width: 0;
    }
}

{#/*============================================================================
  #Aviso de producto agregado (notification.tpl). Cuelga del header, debajo de "Carrito"
==============================================================================*/#}

.cart-added {
    position: absolute;
    top: 100%;
    right: var(--k-space-4);
    width: 320px;
    padding: var(--k-space-4);
    border: var(--k-border-w) solid var(--k-line);
    background: var(--k-raised);
    color: var(--k-ink);
    transition: opacity var(--k-duration) var(--k-ease), transform var(--k-duration) var(--k-ease);

    &.notification-hidden {
        opacity: 0;
        transform: translateY(calc(var(--k-space-2) * -1));
    }

    &.notification-visible {
        opacity: 1;
        transform: none;
    }
}

.cart-added-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    color: var(--k-muted);
    font-size: var(--k-text-base);
}

.cart-added-close {
    display: flex;
    align-items: center;
    justify-content: center;
    width: var(--k-control-h-sm);
    height: var(--k-control-h-sm);
    margin: calc(var(--k-space-2) * -1);
    padding: 0;
    border: 0;
    background: none;
    color: var(--k-ink);
}

.cart-added-item {
    display: flex;
    gap: var(--k-space-4);
    margin: var(--k-space-3) 0 var(--k-space-4);
}

.cart-added-thumb {
    flex: none;
    width: 96px;

    img {
        display: block;
        width: 100%;
        aspect-ratio: 2 / 3;
        object-fit: cover;
    }
}

.cart-added-data {
    flex: 1 1 auto;
    min-width: 0;
}

.cart-added-name {
    font-size: var(--k-text-lead);
    font-weight: 700;
    line-height: 1.25;
    text-transform: uppercase;
    overflow-wrap: break-word;
}

.cart-added-meta {
    margin-top: var(--k-space-2);
    color: var(--k-muted);
    font-size: var(--k-text-base);
    text-transform: uppercase;
}

.cart-added-price {
    margin-top: var(--k-space-4);
    font-size: var(--k-text-lead);
}

@media (max-width: 767px) {
    .cart-added {
        right: 0;
        left: 0;
        width: auto;
        border-width: var(--k-border-w) 0;
    }
}
