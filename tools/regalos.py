#!/usr/bin/env python3
"""Las pantallas de los tres regalos del disco (dos editores de sprites y un desensamblador), ejecutados con el disco cambiado para que arranque
con ellos en vez de con el juego.

    regalos.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import maquina as M  # noqa: E402


def con(programa):
    b = bytearray(D.abre().b)
    p = b.index(b'\x8a"RANDAR.BAS"\0')
    t = b'\x8a"' + programa.encode() + b'"'
    b[p:p + 14] = t + b":" * (13 - len(t)) + b"\0"
    m = M.Maquina(bytes(b))
    return m


def teclea(m, t, espera=12):
    for c in t:
        m.tecla(*{"\r": ("return",), "_": ()}.get(c, (c,)))
        m.corre(5)
        m.tecla()
        m.corre(espera)


def main():
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    for n in ("SPEM1.BAS", "SPEM2.BAS"):
        m = con(n)
        m.linea(n, 300, tope=20000)
        m.corre(30)
        teclea(m, "6")
        if n == "SPEM1.BAS":
            teclea(m, "d")
        teclea(m, "l")
        teclea(m, "mami3\r")
        m.corre(200)
        teclea(m, "y")
        m.corre(500)
        m.foto().resize((512, 424), 0).save(os.path.join(c, "regalo_%s.png" % n[:5].lower()))
    m = con("DISASM.BAS")
    m.corre(1500)
    teclea(m, "4000\r", 30)
    m.corre(1500)
    m.foto().resize((512, 424), 0).save(os.path.join(c, "regalo_disasm.png"))


if __name__ == "__main__":
    main()
