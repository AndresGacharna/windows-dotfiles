# Genera el logo de AETHA (las dos flechas) como arte de bloques con degradado Catppuccin
# Uso: python make_aetha_logo.py <imagen.png> <salida.txt> [ancho_en_columnas] [braille|bloques]
#   braille (por defecto): 2x4 puntos por celda, más definido
#   bloques: medios bloques, 1x2 por celda, más pixelado
import sys
from PIL import Image

src, out = sys.argv[1], sys.argv[2]
cols = int(sys.argv[3]) if len(sys.argv) > 3 else 32
mode = sys.argv[4] if len(sys.argv) > 4 else "braille"

TOP = (0xC6, 0xA0, 0xF6)  # mauve
BOT = (0x8A, 0xAD, 0xF4)  # blue

im = Image.open(src).convert("RGBA")
im = im.crop(im.getbbox())
w, h = im.size

if mode == "braille":
    # cada celda = 2 px de ancho x 4 px de alto -> puntos casi cuadrados
    pw = cols * 2
    ph = round(h / w * pw)
    ph += (-ph) % 4
    big = im.resize((pw * 4, ph * 4), Image.LANCZOS)  # supermuestreo para bordes limpios
    small = big.resize((pw, ph), Image.BOX)
    px = small.load()
    BITS = [(0, 0, 0x01), (0, 1, 0x02), (0, 2, 0x04), (1, 0, 0x08),
            (1, 1, 0x10), (1, 2, 0x20), (0, 3, 0x40), (1, 3, 0x80)]
    lines = []
    for cy in range(0, ph, 4):
        t = cy / max(ph - 4, 1)
        r, g, b = (round(a + (c - a) * t) for a, c in zip(TOP, BOT))
        line = ""
        for cx in range(0, pw, 2):
            bits = 0
            for dx, dy, bit in BITS:
                if px[cx + dx, cy + dy][3] > 100:
                    bits |= bit
            line += chr(0x2800 + bits) if bits else " "
        lines.append(f"\x1b[38;2;{r};{g};{b}m" + line.rstrip() + "\x1b[0m")
    with open(out, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")
    print(f"{cols}x{len(lines)} braille")
    sys.exit(0)
# cada celda de texto = 1 px de ancho x 2 px de alto (medio bloque); las celdas miden ~1:2
rows_px = round(h / w * cols)
rows_px += rows_px % 2
im = im.resize((cols, rows_px), Image.LANCZOS)
px = im.load()

def on(x, y):
    return px[x, y][3] > 110

def color(y):
    t = y / max(rows_px - 1, 1)
    return tuple(round(a + (b - a) * t) for a, b in zip(TOP, BOT))

lines = []
for y in range(0, rows_px, 2):
    line = ""
    for x in range(cols):
        t, b = on(x, y), on(x, y + 1)
        if t and b:
            r, g, bl = color(y)
            line += f"\x1b[38;2;{r};{g};{bl}m█"
        elif t:
            r, g, bl = color(y)
            line += f"\x1b[38;2;{r};{g};{bl}m▀"
        elif b:
            r, g, bl = color(y + 1)
            line += f"\x1b[38;2;{r};{g};{bl}m▄"
        else:
            line += " "
    lines.append(line.rstrip() + "\x1b[0m")

with open(out, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(lines) + "\n")
print(f"{cols}x{len(lines)}")
