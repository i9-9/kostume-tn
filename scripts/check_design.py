#!/usr/bin/env python3
"""Control del sistema de diseño del eshop. Guía: docs/SISTEMA-DE-DISENO.md

    python3 scripts/check_design.py            controla
    python3 scripts/check_design.py --update   guarda el nuevo piso (solo si bajó)

Hace dos controles:

1. Botones: fuera del bloque "COMPONENTE BOTÓN" ninguna regla puede cambiar cómo
   se ve un botón (color, alto, letra, borde). Ubicarlo (margin, position) sí.
2. Valores sueltos: cuenta colores, tamaños de letra, tracking y !important
   escritos a mano en cada hoja. El número puede bajar, nunca subir.

No necesita instalar nada: solo Python 3.
"""

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BASELINE = ROOT / "scripts" / "design-baseline.json"

STYLES = [
    "snipplets/css/critical-css.tpl",
    "static/css/style.scss.tpl",
    "static/css/custom-styles.scss.tpl",
]
TEMPLATE_DIRS = ["layouts", "snipplets", "templates"]

BLOCK_START = "COMPONENTE BOTÓN (inicio)"
BLOCK_END = "COMPONENTE BOTÓN (fin)"

BUTTON = re.compile(
    r"\.btn(-(primary|secondary|default|link|icon|icon-plain|circle|circle-small|small|variant|variant-custom))?(?![\w-])"
)
APPEARANCE = re.compile(
    r"^(background(-color)?|color|fill|border(-(color|width|style|radius|top|right|bottom|left))?"
    r"|(min-|max-)?height|padding(-\w+)?|font(-(size|weight|family))?|letter-spacing|line-height"
    r"|text-transform|box-shadow|--btn-[\w-]+)$"
)

# Excepciones a propósito. Agregar una acá es una decisión de diseño: anotar el motivo.
EXCEPTIONS = {
    ".player-container .btn-primary": "botón de play redondo sobre el video de la home",
    ".player-container .btn-primary.btn-small": "ídem, tamaño chico",
}

LOOSE = {
    "colores": re.compile(r":[^;{}]*?(#[0-9a-fA-F]{3,8}\b|rgba?\(\s*\d)"),
    "font-size": re.compile(r"(?<![\w-])font-size:\s*[\d.]+(px|em|rem)"),
    "letter-spacing": re.compile(r"(?<![\w-])letter-spacing:\s*-?[\d.]+(px|em|rem)"),
    "important": re.compile(r"!important"),
}


def blank(match):
    """Borra el texto pero conserva los saltos, para no perder el número de línea."""
    return re.sub(r"[^\n]", " ", match.group(0))


def read_style(path):
    text = (ROOT / path).read_text(encoding="utf-8").replace("\r\n", "\n")
    # El componente es el único lugar con permiso
    text = re.sub(
        r"\{#[^#]*?" + re.escape(BLOCK_START) + r".*?" + re.escape(BLOCK_END) + r"[^#]*?#\}",
        blank, text, flags=re.S,
    )
    # Las variables, que son la fuente de los valores
    text = re.sub(r"--k-[\w-]+:[^;]*;", blank, text)
    text = re.sub(r"\{#.*?#\}", blank, text, flags=re.S)
    text = re.sub(r"/\*.*?\*/", blank, text, flags=re.S)
    text = re.sub(r"\{%.*?%\}", blank, text, flags=re.S)
    text = re.sub(r"\{\{.*?\}\}", lambda m: "x" + " " * (len(m.group(0)) - 1), text, flags=re.S)
    # Librerías minificadas (Bootstrap, Swiper): una sola línea larguísima
    return "\n".join("" if len(line) > 1000 else line for line in text.split("\n"))


def subjects(selector):
    """Último elemento de cada selector: a quién se le aplica la regla."""
    for part in selector.split(","):
        part = re.sub(r":not\([^)]*\)", "", part).strip()
        if part:
            yield re.split(r"[\s>+~]+", part)[-1], part


def join(parent, child):
    if not parent or child.startswith("@"):
        return parent if child.startswith("@") else child
    out = []
    for p in parent.split(","):
        for c in child.split(","):
            p, c = p.strip(), c.strip()
            out.append(c.replace("&", p) if "&" in c else f"{p} {c}")
    return ", ".join(out)


def check_buttons(path, text):
    errors = []
    stack = [""]
    token = ""
    line = token_line = 1
    for char in text:
        if char == "\n":
            line += 1
        if not token.strip():
            token_line = line
        if char == "{":
            stack.append(join(stack[-1], " ".join(token.split())))
            token = ""
        elif char in ";}":
            prop = token.split(":")[0].strip()
            if ":" in token and APPEARANCE.match(prop):
                for subject, full in subjects(stack[-1]):
                    if BUTTON.search(subject) and full not in EXCEPTIONS:
                        errors.append((path, token_line, f"{full} cambia '{prop}'"))
                        break
            token = ""
            if char == "}" and len(stack) > 1:
                stack.pop()
        else:
            token += char
    return errors


def check_templates():
    errors = []
    tag = re.compile(r"<(?:a|button|input|div)\b[^>]*>", re.S)
    for folder in TEMPLATE_DIRS:
        for file in sorted((ROOT / folder).rglob("*.tpl")):
            if "(1)" in file.name or "css" in file.parts:
                continue
            text = file.read_text(encoding="utf-8", errors="replace")
            for match in tag.finditer(text):
                css = re.search(r"""\bclass=(["'])(.*?)\1""", match.group(0), re.S)
                inline = re.search(r"""\bstyle=(["'])(.*?)\1""", match.group(0), re.S)
                if not css or not inline:
                    continue
                if not re.search(r"(?<![\w-])btn(-primary|-secondary|-link|-icon)?(?![\w-])", css.group(2)):
                    continue
                for declaration in inline.group(2).split(";"):
                    prop = declaration.split(":")[0].strip()
                    if APPEARANCE.match(prop):
                        line = text.count("\n", 0, match.start()) + 1
                        errors.append((str(file.relative_to(ROOT)), line, f"botón con style=\"{prop}\" en la plantilla"))
    return errors


def main():
    texts = {path: read_style(path) for path in STYLES}
    errors = [e for path, text in texts.items() for e in check_buttons(path, text)]
    errors += check_templates()
    counts = {p: {k: len(rx.findall(t)) for k, rx in LOOSE.items()} for p, t in texts.items()}
    old = json.loads(BASELINE.read_text(encoding="utf-8")) if BASELINE.exists() else counts

    raised, lowered = [], []
    for path, kinds in counts.items():
        for kind, now in kinds.items():
            before = old.get(path, {}).get(kind, now)
            if now > before:
                raised.append((path, 1, f"{kind}: había {before} valores a mano y ahora hay {now}"))
            elif now < before:
                lowered.append(f"  {path} · {kind}: {before} → {now}")

    for path, line, message in errors + raised:
        print(f"::error file={path},line={line}::{message}")
    if lowered:
        print("Bajaron los valores sueltos. Guardá el nuevo piso con --update:")
        print("\n".join(lowered))

    if errors or raised:
        print("\nUsá una variable --k-* o una clase de botón. Guía: docs/SISTEMA-DE-DISENO.md")
        return 1
    if "--update" in sys.argv or not BASELINE.exists():
        BASELINE.write_text(json.dumps(counts, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print("Piso guardado en scripts/design-baseline.json")
    print("Sistema de diseño: OK")
    return 0


if __name__ == "__main__":
    sys.exit(main())
