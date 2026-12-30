#!/usr/bin/env python3
"""Los formatos del disco: pantallas de SCREEN 5 (.DAT con cabecera FE), trozos de COPY (MAP.DAT, COM.DAT, OMAG.OBJ), mapas y monstruos."""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402

PROGRAMA_COLOR = {"juego": ("TITLE.BAS", 1720, 1), "titulo": ("TITLE.BAS", 1710, 2), "final": ("END.BAS", 500, 1)}
MAPAS = {"campo": ("LAND.BIN", 50, 0), "cueva1": ("CAVE1.BIN", 25, 1), "cueva2": ("CAVE2.BIN", 25, 1), "cueva3": ("CAVE3.BIN", 25, 1), "castillo": ("CASTLE.BIN", 25, 2)}
# donde estan los datos de los monstruos, y en que fichero sus dibujos
MONSTRUOS = [("LAND.BAS", 4290, "MONSTER1.DAT", "campo 1"), ("LAND.BAS", 4300, "MONSTER1.DAT", "campo 2"), ("LAND.BAS", 4310, "MONSTER1.DAT", "campo 3"),
             ("LAND.BAS", 4320, "MONSTER1.DAT", "campo 4"), ("LAND.BAS", 4330, "MONSTER1.DAT", "campo 5"), ("LAND.BAS", 4340, "MONSTER1.DAT", "campo 6"),
             ("CAVE1.BAS", 4040, "MONSTER2.DAT", "cueva1"), ("CAVE2.BAS", 4270, "MONSTER3.DAT", "cueva2"), ("CAVE2.BAS", 4280, "MONSTER3.DAT", "cueva2"),
             ("CAVE3.BAS", 4410, "MONSTER4.DAT", "cueva3"), ("CAVE3.BAS", 4420, "MONSTER4.DAT", "cueva3"), ("CASTLE.BAS", 5040, "MONSTER5.DAT", "castillo"), ("CASTLE.BAS", 5050, "MONSTER5.DAT", "castillo")]


def linea(p, n):
    return next(B.texto(b) for _, k, b in B.lineas(B.leido(p))[0] if k == n)


def paleta(cual="juego"):
    """Los dieciseis colores, en RGB: los del programa y el 15, blanco."""
    p, n, desde = PROGRAMA_COLOR[cual]
    v = [int(x) for x in linea(p, n)[4:].split(",")]
    c = [(0, 0, 0)] * 16
    c[15] = (255, 255, 255)
    for i in range(len(v) // 3):
        c[desde + i] = tuple(x * 255 // 7 for x in v[3 * i:3 * i + 3])
    return c


def pantalla(f):
    """Los puntos (uno por byte) de un fichero de BLOAD ,S: 256 de ancho, desde la direccion 0."""
    b = D.lee(f)
    assert b[0] == 0xFE and b[1:3] == b"\0\0"
    n = (b[3] | b[4] << 8) + 1
    b = b[7:7 + n]
    return bytes(x for q in b for x in (q >> 4, q & 15)), 256, len(b) // 128


def trozo(f):
    """Un fichero de COPY: ancho, alto y los puntos seguidos, dos por byte."""
    b = D.lee(f)
    w, h = b[0] | b[1] << 8, b[2] | b[3] << 8
    return bytes(x for q in b[4:] for x in (q >> 4, q & 15))[:w * h], w, h


def mapa(m):
    """(casillas, ancho, plantas)"""
    f, w, _ = MAPAS[m]
    b = D.lee(f)[7:]
    return b, w, 1 if w == 50 else len(b) // 625


def junta(t):
    return B.junta(t.strip())


def monstruos():
    """[dict] con todo lo que dicen los DATA: zona, X, Y, chico, nombre, y los nueve numeros."""
    r = []
    for p, n, f, zona in MONSTRUOS:
        v = linea(p, n)[4:].split(",")
        for i in range(len(v) // 13):
            x = v[13 * i:13 * i + 13]
            r.append(dict(zona=zona, fichero=f, x=int(x[0]), y=int(x[1]), chico=int(x[2]), nombre=junta(x[3]),
                          **{k: int(q) for k, q in zip(("hp", "ataque", "defensa", "rapidez", "huye", "aguanta", "hechizo", "dinero", "experiencia"), x[4:])}))
    return r


def sprites():
    """Los cinco dibujos de TITLE.BAS (1730 a 1770), 32 bytes cada uno, y los colores por linea de los tres ultimos."""
    h = [int(x, 16) for n in range(1730, 1780, 10) for x in linea("TITLE.BAS", n)[4:].split(",")]
    c = [int(x) for n in (1780, 1790, 1800) for x in linea("TITLE.BAS", n)[4:].split(",")]
    return [h[32 * i:32 * i + 32] for i in range(5)], [c[16 * i:16 * i + 16] for i in range(3)]


def niveles():
    """Lo que sube en cada nivel, del 2 al 30: HP, MP, fuerza, rapidez y hechizo."""
    v = [int(x) for n in (4350, 4360, 4370) for x in re.findall(r"\d+", linea("LAND.BAS", n))]
    return [v[5 * i:5 * i + 5] for i in range(len(v) // 5)]


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    for m in monstruos():
        print(m)
    print(len(monstruos()), len(niveles()))
