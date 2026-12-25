#!/usr/bin/env python3
"""Pasa design/tokens.json a CSS para el eshop y la landing.

    python3 scripts/tokens.py                                       eshop
    python3 scripts/tokens.py --landing ../kostume-2/app/tokens.css  eshop y landing
    python3 scripts/tokens.py --check                               solo avisa si falta correrlo

El theme del eshop es oscuro de origen y el tema claro sale de invertirlo con un
filtro. Por eso el eshop SIEMPRE escribe los colores del tema oscuro, y "tema"
prende o apaga la inversión. La landing no usa el filtro: escribe los del tema.
"""

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOKENS = ROOT / "design" / "tokens.json"
CRITICAL = ROOT / "snipplets" / "css" / "critical-css.tpl"
START = "/* ===== TOKENS (inicio) ===== */"
END = "/* ===== TOKENS (fin) ===== */"


def rgb(color):
    return [int(color[i:i + 2], 16) for i in (1, 3, 5)]


def load():
    data = json.loads(TOKENS.read_text(encoding="utf-8"))
    if data["tema"] not in ("claro", "oscuro"):
        sys.exit('tokens.json: "tema" tiene que ser "claro" u "oscuro"')
    for name, color in data["color"].items():
        if [255 - c for c in rgb(color["oscuro"])] != rgb(color["claro"]):
            sys.exit(f"tokens.json: {name}: el claro tiene que ser el oscuro invertido, porque el eshop lo invierte")
    return data


def common(data):
    lines = []
    for group, values in data["comun"].items():
        lines.append(f"\n\t/* {group} */")
        lines += [f"\t--k-{name}: {value};" for name, value in values.items()]
    return lines


def eshop(data):
    light = data["tema"] == "claro"
    lines = [
        START,
        "/* Sale de design/tokens.json con scripts/tokens.py: no editar acá.",
        "   Guía: docs/SISTEMA-DE-DISENO.md */",
        ":root {",
        "\t/* Tema: claro = el oscuro invertido por filtro; oscuro = sin filtro */",
        f"\t--k-invert: {'invert(1)' if light else 'none'};",
        f"\t--k-page: {data['color']['paper'][data['tema']]}; /* fondo de la ventana, que queda fuera del filtro */",
        "\n\t/* Color, siempre en oscuro. Al lado, cómo se ve con el tema claro */",
    ]
    for name, color in data["color"].items():
        lines.append(f"\t--k-{name}: {color['oscuro']}; /* {color['claro']} · {color['uso']} */")
    for name in ("ink", "paper"):
        channels = ", ".join(map(str, rgb(data["color"][name]["oscuro"])))
        lines.append(f"\t--k-{name}-rgb: {channels}; /* para transparencias: rgba(var(--k-{name}-rgb), 0.5) */")
    return "\n".join(lines + common(data) + ["}", END])


def landing(data):
    lines = [
        "/* Sale de design/tokens.json del repo kostume-tn, con scripts/tokens.py: no editar acá. */",
        ":root {",
        "\t/* Color: canales RGB, para que Tailwind pueda aplicarles transparencia */",
    ]
    # "landing" pisa los colores que ahí son distintos a propósito
    for name, color in {**data["color"], **data["landing"]}.items():
        value = color[data["tema"]]
        lines.append(f"\t--k-{name}: {' '.join(map(str, rgb(value)))}; /* {value} · {color['uso']} */")
    light = data["tema"] == "claro"
    lines.append(f"\t--k-invert: {'invert(1)' if light else 'none'}; /* para el logo, que está dibujado en blanco */")
    return "\n".join(lines + common(data) + ["}", ""])


def render_critical(data, text):
    """Reemplaza el bloque de tokens respetando los saltos de línea del archivo."""
    newline = "\r\n" if "\r\n" in text else "\n"
    before, rest = text.split(START, 1)
    after = rest.split(END, 1)[1]
    return before + eshop(data).replace("\n", newline) + after


def read(path):
    with open(path, encoding="utf-8", newline="") as file:
        return file.read()


def write(path, text):
    with open(path, "w", encoding="utf-8", newline="") as file:
        file.write(text)


def is_current():
    current = read(CRITICAL)
    return render_critical(load(), current) == current


def main():
    if "--check" in sys.argv:
        if not is_current():
            sys.exit("Los tokens del eshop no coinciden con design/tokens.json. Corré python3 scripts/tokens.py")
        print("Tokens: OK")
        return
    data = load()
    write(CRITICAL, render_critical(data, read(CRITICAL)))
    print("Eshop: snipplets/css/critical-css.tpl")
    if "--landing" in sys.argv:
        path = Path(sys.argv[sys.argv.index("--landing") + 1])
        write(path, landing(data))
        print(f"Landing: {path}")


if __name__ == "__main__":
    main()
