# Sistema de diseño del eshop

Guía corta para tocar botones y valores sin que se desarmen.

## Dónde vive cada cosa

| Qué | Archivo |
|---|---|
| Variables `--k-*` (colores, alturas, letra, espacios) | `snipplets/css/critical-css.tpl`, arriba de todo |
| Componente botón | `static/css/custom-styles.scss.tpl`, bloque `COMPONENTE BOTÓN` |
| Control automático | `scripts/check_design.py` |

**Los colores se escriben al revés.** El `<body>` lleva `filter: invert(1)`: `#ffffff` se ve negro. Cada variable tiene al lado el color que se ve.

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

Hover, foco de teclado y deshabilitado ya vienen resueltos.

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
python3 scripts/check_design.py
```

Falla si una regla de afuera cambia cómo se ve un botón, o si aumentan los valores escritos a mano (`design-baseline.json` guarda el piso). Cuando bajan, `--update` guarda el piso nuevo. En GitHub corre en cada pull request como aviso: no frena el deploy.

Las excepciones están en `EXCEPTIONS`, con su motivo. Hoy: el botón de play redondo de los videos.

## Cómo funciona Tiendanube (lo que condiciona todo esto)

- **Orden de carga:** `critical-css.tpl` (inline en el `<head>`), `style.scss.tpl`, `custom-styles.scss.tpl`. El último gana, por eso el componente está ahí.
- **`critical-css.tpl` es CSS plano.** Está dentro de `{% raw %}`: no lee variables de Sass ni settings. Por eso los valores son variables CSS, que las leen los tres archivos.
- **Los `.scss.tpl` pasan por Twig y después por Sass** en el servidor. Un error ahí deja la hoja sin compilar.
- **No renombrar ni sacar clases `js-*` ni las de Tiendanube** (`btn-primary`, `js-addtocart`...): su JavaScript las busca.
- **Twig es una versión limitada:** `replace()` con un hash tiró abajo la tienda (6/12/2026).
- **El checkout es aparte:** solo lee `static/checkout.scss.tpl`, y todavía no usa este sistema.
- **No publicar otro theme desde el panel:** según la documentación de Tiendanube, eso cierra el acceso FTP y no se vuelve a abrir.
