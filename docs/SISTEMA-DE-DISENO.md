# Sistema de diseño de Kostüme

Guía corta para tocar tipografía, colores y botones sin que se desarmen. Los valores son los mismos en el eshop (este repo) y en la landing (`kostume-2`).

## Dónde vive cada cosa

| Qué | Archivo |
|---|---|
| Todos los valores (colores, letra, alturas, espacios) y el tema | `design/tokens.json` |
| Los mismos valores como variables `--k-*`, generadas | eshop: `snipplets/css/critical-css.tpl`, bloque `TOKENS`; landing: `app/tokens.css` |
| Componente botón | `static/css/custom-styles.scss.tpl`, bloque `COMPONENTE BOTÓN` |
| Control automático | `scripts/check_design.py` |

## Cambiar un valor

Se edita `design/tokens.json` y se corre:

```
python3 scripts/tokens.py --landing ../kostume-2/app/tokens.css
```

Eso reescribe los dos sitios. Los archivos generados no se editan a mano. Cada repo se publica por separado.

## Tema claro y tema oscuro

El theme del eshop es oscuro de origen. El tema claro de hoy sale de invertirlo con un filtro (`--k-invert`) en el `<body>`. Por eso:

- **En el eshop los colores se escriben en oscuro.** `--k-ink` vale `#ffffff` y se ve negro. Conviene pensar en el nombre (tinta, papel, filete) y no en el valor. Cada variable tiene al lado cómo se ve.
- **La landing no usa filtro:** recibe directo los colores del tema elegido.
- **Cada color es un par** oscuro/claro, y uno es el inverso exacto del otro. `tokens.py` falla si no coinciden.
- **Fuera del filtro** quedan el fondo de la ventana, la barra de desplazamiento y el velo de los modales. Usan `--k-page` o un valor fijo.

Para volver al oscuro: en `tokens.json`, `"tema": "oscuro"`, y correr el comando de arriba.

## Tipografía

Los dos sitios usan Helvetica Neue (`--k-font`), pesos 400 y 700. En el eshop ya no cuentan las fuentes elegidas en el panel de Tiendanube.

| Variable | Tamaño | Para |
|---|---|---|
| `--k-text-legal` | 7 px | marquesina, legales |
| `--k-text-micro` | 8 px | rótulos mínimos |
| `--k-text-nav` | 10 px | menú, pie |
| `--k-text-base` | 12 px | texto, botones |
| `--k-text-lead` | 16 px | destacados |
| `--k-text-title` | 20 a 38 px | título de producto |

Los tamaños de 7 y 8 px son una decisión estética.

## Botones

| Para | Clase |
|---|---|
| La acción principal (agregar, iniciar sesión, enviar) | `btn btn-primary` |
| Una acción de menor peso (mostrar más, redes) | `btn btn-secondary` |
| Un link de acción (seguir comprando, guía de talles) | `btn-link` |

Se combinan con `btn-small` (32 px en vez de 44), `btn-block` (ancho completo) y `btn-icon` (cuadrado, solo ícono; lleva `aria-label`). `btn-icon-plain` es un ícono sin caja. El talle elegido (`btn-variant btn-variant-custom selected`) se ve como el primario y los demás como el secundario.

`btn-default` y `btn-circle` son nombres de Tiendanube y se ven igual que `btn-secondary` y `btn-icon`. En código nuevo, usar estos últimos.

```twig
<button type="submit" class="btn btn-primary btn-block">{{ 'Enviar' | translate }}</button>
<a href="{{ url }}" class="btn btn-secondary btn-icon" aria-label="Instagram">{% include "snipplets/svg/instagram.tpl" %}</a>
```

`.btn` pone `position: relative`. Un botón flotante (volver arriba, flechas de la galería) va sin `btn`: `btn-primary btn-icon`.

Hover, foco de teclado y deshabilitado ya vienen resueltos. Deshabilitado es gris (`--k-disabled-bg`, `--k-disabled-fg`), sin tachar. En un talle sin stock se pone con la clase `disabled` (lo hace `snipplets/js/product-sizes.js.tpl`).

## Foco de teclado

Un solo contorno para todo lo que se puede activar: 2 px de tinta (`--k-focus-w`), separado 2 px. Está en `custom-styles.scss.tpl`, bloque `FOCO`.

- Aparece solo al navegar con teclado (`:focus-visible`), nunca con mouse o dedo.
- Vale para links, botones, selectores, casillas, `summary` y todo lo que lleve `role="button"` o `tabindex="0"`. Un elemento nuevo no necesita nada más.
- Los campos de texto no lo llevan: ya muestran el cursor.
- No escribir `outline` en otro lado. Si algo se activa con un click y no es `<a href>` ni `<button>`, lleva `role="button"` y `tabindex="0"`.

## Header, avisos y barra de compra

El filtro del `<body>` rompe `position: fixed`. Lo que tiene que quedar a la vista usa `position: sticky`:

- **Header** (`js/header-scroll.js.tpl`): se esconde al bajar y reaparece al subir. Lo que tenga que verse a cualquier altura, como el buscador o el aviso de producto agregado (`.cart-added`), va adentro.
- **Barra de compra en celular** (`product/buy-bar.tpl`): es lo último de la PDP, por eso termina antes del footer.

## Página vacía

Para una colección sin productos ("Próximamente"): un mensaje y un link de acción, sin caja ni color propio. Los estilos están en `snipplets/css/critical-css.tpl`.

```twig
<div class="empty-state">
    <p class="empty-state-message">{{ 'Próximamente' | translate }}</p>
    <a href="{{ store.products_url }}" class="btn-link">{{ 'Ver todos los productos' | translate }}</a>
</div>
```

El footer llega solo al fondo de la ventana cuando hay poco contenido, siempre que quede fuera de `.js-main-content`. Si vuelve a subir, falta cerrar un `<div>` en el template.

## Reglas

1. Fuera del componente, un botón solo se **ubica**: `margin`, `max-width`, `position`. Nunca color, alto, letra ni borde.
2. Si falta una variante, se agrega en el componente y en esta guía.
3. Un valor que se repite es una variable `--k-*`.
4. Para cambiar todos los botones se cambia la variable. Por ejemplo, `--k-control-h` cambia el alto de botones, y de los campos que ya la usan.

## Control automático

```
python3 scripts/tokens.py --check
python3 scripts/check_design.py
```

El primero falla si las variables no coinciden con `tokens.json`. El segundo falla si una regla de afuera cambia cómo se ve un botón, o si aumentan los valores escritos a mano (`design-baseline.json` guarda el piso). Cuando bajan, `--update` guarda el piso nuevo. En GitHub corre en cada pull request como aviso: no frena el deploy.

Las excepciones están en `EXCEPTIONS`, con su motivo. Hoy: el botón de play redondo de los videos.

## Cómo funciona Tiendanube (lo que condiciona todo esto)

- **Orden de carga:** `critical-css.tpl` (inline en el `<head>`), `style.scss.tpl`, `custom-styles.scss.tpl`. El último gana, por eso el componente está ahí.
- **`critical-css.tpl` es CSS plano.** Está dentro de `{% raw %}`: no lee variables de Sass ni settings. Por eso los valores son variables CSS, que las leen los tres archivos.
- **Los `.scss.tpl` pasan por Twig y después por Sass** en el servidor. Un error ahí deja la hoja sin compilar.
- **No renombrar ni sacar clases `js-*` ni las de Tiendanube** (`btn-primary`, `js-addtocart`...): su JavaScript las busca.
- **Twig es una versión limitada:** `replace()` con un hash tiró abajo la tienda (6/12/2026).
- **El checkout es aparte:** solo lee `static/checkout.scss.tpl`, y todavía no usa este sistema.
- **No publicar otro theme desde el panel:** según la documentación de Tiendanube, eso cierra el acceso FTP y no se vuelve a abrir.
