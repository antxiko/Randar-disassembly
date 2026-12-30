#!/usr/bin/env python3
"""Los dibujos y los mapas de la web, sacados de los ficheros del disco (tools/formatos.py), sin emulador.

    imagenes.py CARPETA
"""
import os
import re
import sys

from PIL import Image, ImageDraw, ImageFont

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

LETRA = ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf", 22)
CHICA = ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf", 15)


def imagen(q, w, h, pal):
    im = Image.new("P", (w, h))
    im.putdata(list(q))
    im.putpalette([x for c in F.paleta(pal) for x in c] + [0] * 720)
    return im


def por(im, n):
    return im.convert("RGB").resize((im.width * n, im.height * n), Image.NEAREST)


class Hoja:
    def __init__(self, carpeta):
        self.c = carpeta
        os.makedirs(carpeta, exist_ok=True)

    def guarda(self, im, n):
        im.save(os.path.join(self.c, n + ".png"), optimize=True)

    def con_peq(self, im, n, ancho=460):
        self.guarda(im, n)
        self.guarda(im.resize((ancho, im.height * ancho // im.width), Image.LANCZOS).quantize(128), n + "_peq")


def cartel(d, x, y, t, f=LETRA, fondo=(0, 0, 0), tinta=(255, 255, 255), limites=None):
    """Un rotulo centrado en x, y."""
    a, b, c, e = d.textbbox((0, 0), t, font=f)
    w, h = c - a + 8, e - b + 8
    x0, y0 = x - w // 2, y - h // 2
    if limites:
        x0, y0 = max(2, min(x0, limites[0] - w - 2)), max(2, min(y0, limites[1] - h - 2))
    d.rectangle((x0, y0, x0 + w, y0 + h), fill=fondo, outline=tinta)
    d.text((x0 + 4 - a, y0 + 4 - b), t, font=f, fill=tinta)


CASILLAS = None


def casilla(fila, n):
    global CASILLAS
    if CASILLAS is None:
        CASILLAS = imagen(*F.trozo("MAP.DAT"), "juego").convert("RGB")
    return CASILLAS.crop((n * 16, fila * 16, n * 16 + 16, fila * 16 + 16))


def pinta_mapa(m):
    b, w, k = F.mapa(m)
    r = []
    for p in range(k):
        t = b[p * 625:p * 625 + 625] if w == 25 else b
        im = Image.new("RGB", (w * 16, w * 16))
        for i, c in enumerate(t):
            im.paste(casilla(F.MAPAS[m][2], c), (i % w * 16, i // w * 16))
        r.append(im)
    return r


CAMPO = {"es": [(42, 42, "Pueblo 1"), (24, 22, "Pueblo 2"), (9, 16, "Pueblo 3"), (6, 41, "Cueva del suroeste"), (40, 7, "Cueva del desierto"), (19, 9, "Cueva oscura (O)"),
                (27, 9, "Cueva oscura (E)"), (11, 7, "Castillo")],
         "en": [(42, 42, "Town 1"), (24, 22, "Town 2"), (9, 16, "Town 3"), (6, 41, "South-west cave"), (40, 7, "Desert cave"), (19, 9, "Dark cave (W)"),
                (27, 9, "Dark cave (E)"), (11, 7, "Castle")]}
COFRES = {"cueva1": {(13, 9, 0): None, (17, 5, 1): None, (3, 19, 1): ("orbe mágico", "magic orb")},
          "cueva2": {(21, 8, 0): ("Jason", "Jason"), (3, 18, 0): ("$", "$"), (6, 15, 1): ("$", "$"), (12, 8, 2): ("$", "$")},
          "cueva3": {(3, 17, 1): ("$", "$"), (9, 3, 3): ("$", "$"), (18, 15, 3): ("$", "$"), (5, 17, 3): ("$", "$")},
          "castillo": {(21, 20, 1): ("espejo", "mirror")}}


def campo(h):
    for q in ("es", "en"):
        im = pinta_mapa("campo")[0]
        d = ImageDraw.Draw(im)
        for x in range(0, 800, 12):                                      # las seis zonas de monstruos: dos columnas y tres franjas (LAND 2470 a 2500)
            d.line((x, 18 * 16, x + 5, 18 * 16), fill=(255, 0, 0), width=2)
            d.line((x, 32 * 16, x + 5, 32 * 16), fill=(255, 0, 0), width=2)
            d.line((24 * 16, x, 24 * 16, x + 5), fill=(255, 0, 0), width=2)
        for n, (x, y) in enumerate(((46, 47), (20, 47), (46, 30), (3, 30), (46, 16), (21, 1)), 1):
            cartel(d, x * 16, y * 16, ("Zona %d" if q == "es" else "Zone %d") % n, CHICA, (160, 0, 0), limites=im.size)
        for x, y, t in CAMPO[q]:
            cartel(d, x * 16 + (-60 if x == 19 else 60 if x == 27 else 8), y * 16 + (34 if x == 19 else -12), t, LETRA, limites=im.size)
        h.con_peq(im, "mapa_campo" + ("_en" if q == "en" else ""), 520)


def plantas(h, m):
    b, _, k = F.mapa(m)
    baja, sube, cofre = (4, 5, 2) if m == "castillo" else (6, 5, 4)
    for q in ("es", "en"):
        ims = pinta_mapa(m)
        cols = 2
        o = Image.new("RGB", (cols * 408 - 8, (k + 1) // 2 * 436 - 8), (255, 255, 255))
        letra, nombres = iter("ABCDEFGHIJKLMNOP"), {}
        for p, im in enumerate(ims):
            d = ImageDraw.Draw(im)
            for i in range(625):
                c, x, y = b[p * 625 + i], i % 25, i // 25
                if c in (baja, sube):
                    otra = p + (1 if (c == sube) == (m == "castillo") else -1)
                    if 0 <= otra < k:
                        clave = (x, y, min(p, otra))
                        if clave not in nombres:
                            nombres[clave] = next(letra)
                        cartel(d, x * 16 + 24, y * 16 - 2, nombres[clave], CHICA, (0, 0, 160))
                    else:
                        t = {"cueva3": {3: ("este", "east"), 16: ("oeste", "west")}}.get(m, {}).get(x, ("salida", "way out") if m != "castillo" else ("Nesty Ruba", "Nesty Ruba"))
                        cartel(d, x * 16 + 8, y * 16 - 12, t[q == "en"], CHICA, (150, 0, 0), limites=(400, 400))
                if c == cofre:
                    t = COFRES[m].get((x, y, p), "?")
                    assert t != "?", (m, x, y, p)
                    cartel(d, x * 16 + 8, y * 16 - 14, t[q == "en"] if t else ("vacío", "empty")[q == "en"], CHICA, (120, 80, 0), limites=(400, 400))
                if m == "castillo" and c == 0:
                    cartel(d, x * 16 - 34, y * 16 + 6, ("agujero", "pit")[q == "en"], CHICA, (90, 90, 90), limites=(400, 400))
            X, Y = p % 2 * 408, p // 2 * 436
            o.paste(im, (X, Y + 28))
            e = ImageDraw.Draw(o)
            e.text((X + 6, Y + 1), ("Planta %d" if q == "es" else "Floor %d") % (p + 1), font=LETRA, fill=(0, 0, 0))
        h.con_peq(o, "mapa_" + m + ("_en" if q == "en" else ""), 560)


def monstruo(m):
    q, w, _ = F.pantalla(m["fichero"])
    im = imagen(q, 256, len(q) // 256, "juego").convert("RGB")
    return im.crop((m["x"], m["y"], m["x"] + 48, m["y"] + (26 if m["chico"] else 52)))


def ficha(n):
    return re.sub(r"[^a-z0-9]+", "_", n.lower()).strip("_")


def bestiario(h):
    import textos
    tr = textos.traducciones()
    r = []
    for m in F.monstruos():
        im = Image.new("RGB", (48, 52))
        es, en = tr[m["nombre"]]
        if m["nombre"] == "ネスティ・ルバ":
            q, _, _ = F.pantalla("RUBA.DAT")
            g = imagen(q, 256, 100, "juego")
            p = g.getpalette()
            for i, c in ((13, (7, 4, 7)), (7, (5, 7, 7))):              # CASTLE 3160: cambia dos colores
                p[3 * i:3 * i + 3] = [x * 255 // 7 for x in c]
            g.putpalette(p)
            g = g.convert("RGB")
            h.guarda(por(g.crop((0, 0, 64, 100)), 2), "m_nesty_ruba")
            h.guarda(por(g.crop((64, 0, 128, 100)), 2), "m_nesty_ruba_2")
            continue
        s = monstruo(m)
        im.paste(s, (0, 52 - s.height if m["chico"] else 0))
        h.guarda(por(im, 2), "m_" + ficha(en))
        r.append((ficha(en), es))
    return r


def gente(h):
    q, _, alto = F.pantalla("MATI.DAT")
    im = imagen(q, 256, alto, "juego")
    p = im.getpalette()
    p[27:30] = [x * 255 // 7 for x in (7, 6, 3)]                          # MATI1 110: en los pueblos el color 9 es el de la piel
    im.putpalette(p)
    for n, (x, y, w, z) in {"calle": (0, 0, 55, 67), "muralla": (56, 0, 111, 67), "tendero": (112, 0, 167, 67), "posadera": (168, 0, 223, 67),
                            "anciano": (0, 68, 55, 135), "vecino": (56, 68, 111, 135), "bruja": (112, 68, 167, 135), "vecina": (168, 68, 223, 135)}.items():
        h.guarda(por(im.crop((x, y, w + 1, z + 1)), 3), "g_" + n)


def heroe(h):
    q, _, alto = F.pantalla("RANDER.DAT") if F.D.lee("RANDER.DAT")[2] == 0 else (None, 0, 0)
    im = imagen(q, 256, alto, "juego").convert("RGB")
    for i, n in enumerate(("quieto", "ataca", "herido", "hechizo", "dormido")):
        h.guarda(por(im.crop((i * 48, 0, i * 48 + 48, 52)), 3), "h_" + n)


def otros(h):
    h.guarda(por(imagen(*F.trozo("MAP.DAT"), "juego"), 3), "casillas")
    q, w, z = F.trozo("OMAG.OBJ")
    im = imagen(q, w, z, "juego")
    h.guarda(por(im, 3), "menu_revista")
    h.guarda(por(im.crop((0, 0, 155, 17)), 3), "logotipo")
    q, _, z = F.pantalla("TITLE.DAT")
    h.guarda(por(imagen(q, 256, z, "titulo"), 2), "dibujo_titulo")
    q, _, z = F.pantalla("END.DAT")
    h.guarda(por(imagen(q, 256, z, "final").crop((64, 16, 192, 104)), 4), "dibujo_final")
    q, _, z = F.pantalla("MONSTER5.DAT")
    h.guarda(por(imagen(q, 256, z, "juego").crop((0, 53, 112, 165)), 3), "circulo")


def main():
    h = Hoja(sys.argv[1])
    campo(h)
    for m in ("cueva1", "cueva2", "cueva3", "castillo"):
        plantas(h, m)
    print(bestiario(h))
    gente(h)
    heroe(h)
    otros(h)
    print(len(os.listdir(h.c)), "imagenes")


if __name__ == "__main__":
    main()
