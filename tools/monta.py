#!/usr/bin/env python3
"""Saca del disco cada trozo que tiene listado (codigo, mapas y programas en BASIC) y vuelve a montar el disco con lo reensamblado.

    monta.py extrae          work/partes/*.bin, y todos los ficheros a work/disco
    monta.py monta CARPETA   mete en el disco los .bin de esa carpeta y comprueba que sale byte a byte
    monta.py modulos         los listados de codigo y de mapas
    monta.py org MODULO / titulo MODULO
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402

# nombre: (fichero, o None para el sector 0; donde empieza dentro; largo o None; direccion; que es)
MODULOS = {
    "arranque": (None, 0, 512, 0xC000, "el sector 0, el arranque de un disco formateado"),
    "intro": ("SIN.BIN", 7, None, 0xA000, "SIN.BIN: el logotipo de KEMSX en espiral"),
    "intro_datos": ("SIN.DAT", 7, None, 0xD100, "SIN.DAT: el camino de los sprites y sus dibujos"),
    "instala": ("BSRAND.OBJ", 7, 0x100, 0x9700, "BSRAND.OBJ: el instalador de la musica"),
    "musica": ("BSRAND.OBJ", 0x107, None, 0x4000, "BSRAND.OBJ: las ordenes nuevas, el motor de sonido y las musicas"),
    "mapa_campo": ("LAND.BIN", 7, None, 0xD000, "LAND.BIN: el mapa del campo"),
    "mapa_cueva1": ("CAVE1.BIN", 7, None, 0xD000, "CAVE1.BIN: la cueva del suroeste"),
    "mapa_cueva2": ("CAVE2.BIN", 7, None, 0xD000, "CAVE2.BIN: la cueva del desierto"),
    "mapa_cueva3": ("CAVE3.BIN", 7, None, 0xD000, "CAVE3.BIN: la cueva oscura"),
    "mapa_castillo": ("CASTLE.BIN", 7, None, 0xD000, "CASTLE.BIN: el castillo"),
    "editor1": ("SPEM1.OBJ", 7, None, 0xD000, "SPEM1.OBJ: el codigo del editor de sprites de MSX1"),
    "editor2": ("SPEM2.OBJ", 7, None, 0xD000, "SPEM2.OBJ: el codigo del editor de sprites de MSX2"),
}
CODIGO = ("arranque", "intro", "instala", "musica", "editor1", "editor2")
BASICOS = [(p[:-4].lower(), p) for p in B.PROGRAMAS]


def trozo(d, m):
    f, a, n, _, _ = MODULOS[m]
    b = d.b[:512] if f is None else d.lee(f)
    return b[a:] if n is None else b[a:a + n]


def extrae():
    d = D.abre()
    for c in ("partes", "disco"):
        os.makedirs(os.path.join(RAIZ, "work", c), exist_ok=True)
    for m in MODULOS:
        with open(os.path.join(RAIZ, "work", "partes", m + ".bin"), "wb") as g:
            g.write(trozo(d, m))
    for n, f in BASICOS:
        with open(os.path.join(RAIZ, "work", "partes", n + "_bas.bin"), "wb") as g:
            g.write(d.lee(f))
    for n, _, _, _ in d.fichas:
        with open(os.path.join(RAIZ, "work", "disco", n), "wb") as g:
            g.write(d.lee(n))


def monta(c):
    d = D.abre()
    o = bytearray(d.b)
    puesto = 0
    for n, f, a, largo in [(m, x[0], x[1], x[2]) for m, x in MODULOS.items()] + [(n + "_bas", f, 0, None) for n, f in BASICOS]:
        with open(os.path.join(c, n + ".bin"), "rb") as g:
            b = g.read()
        if f is None:
            p, cabe = a, 512
        else:
            _, total, cad, _ = next(x for x in d.fichas if x[0] == f)
            p, cabe = D.DATOS + (cad[0] - 2) * D.TROZO + a, total - a       # los ficheros van seguidos: lo comprueba tests/test_listado.py
        assert len(b) == (largo or cabe), (n, len(b), largo, cabe)
        o[p:p + len(b)] = bytes(len(b))
        o[p:p + len(b)] = b
        puesto += len(b)
    igual = bytes(o) == d.b
    print("  randar.dsk: %d bytes, de ellos %d reensamblados y el resto copiado; %s" % (len(o), puesto, "igual que el original" if igual else "DISTINTO"))
    return 0 if igual else 1


if __name__ == "__main__":
    q = sys.argv[1]
    if q == "monta":
        sys.exit(monta(sys.argv[2]))
    if q == "extrae":
        extrae()
    elif q == "modulos":
        print(" ".join(MODULOS))
    elif q == "org":
        print("0x%04X" % MODULOS[sys.argv[2]][3])
    elif q == "titulo":
        print("RANDAR NO BOUKEN - MSX2 (KEMSX, 1989) - " + MODULOS[sys.argv[2]][4])
