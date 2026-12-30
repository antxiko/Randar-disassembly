#!/usr/bin/env python3
"""Los GIF: el juego ejecutado en tools/maquina.c, al ritmo del MSX. A cada escena se llega con una partida hecha a medida (jugador.py) y, donde se
dice en la web, cambiando la memoria; lo que se ve lo pinta el juego. Lo unico que se acorta son los ratos en que no se mueve nada.

    escenas.py CARPETA [nombre ...]
"""
import os
import sys

import numpy as np
from PIL import Image

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402
import jugador as J  # noqa: E402
import maquina as M  # noqa: E402
from pruebas import CASTILLO, CUEVA1, CUEVA2, CUEVA3_E, FUERTE, en  # noqa: E402

HZ = 3579545.0 / M.CUADRO
TOPE = 90                                                              # cuadros que se deja como mucho una imagen quieta


class Camara:
    def __init__(self, m, caja=None, tope=TOPE):
        self.m, self.caja, self.tope, self.f = m, caja, tope, []
        m._ciega.value = 0
        m.corre(2)
        m.cada = self.cuadro
        self.cuadro(m)

    def cuadro(self, m):
        a = np.ctypeslib.as_array(m.px).reshape(212, 512)[:, ::2].copy()
        h = m.vr[18] & 15
        h = -h if h < 8 else 16 - h
        if h:
            a = np.roll(a, h, 1)
        if self.f and (self.f[-1][0] == a).all():
            self.f[-1][1] += 1
        else:
            self.f.append([a, 1])

    def corta(self):
        self.m.cada = None
        self.m._ciega.value = 1

    def guarda(self, ruta, escala=2, cola=90):
        self.corta()
        x0, y0, x1, y1 = self.caja or (0, 0, 256, 212)
        ims, durs, hecho, acum = [], [], 0, 0.0
        self.f[-1][1] += cola
        for a, n in self.f:
            a = a[y0:y1, x0:x1]
            v, q = np.unique(a, return_inverse=True)
            assert len(v) <= 256
            im = Image.fromarray(q.reshape(a.shape).astype(np.uint8), "P")
            im.putpalette([int(x) for c in v for x in ((c >> 3 & 7) * 255 // 7, (c >> 6 & 7) * 255 // 7, (c & 7) * 255 // 7)])
            acum += min(n, self.tope) * 100 / HZ
            d = round(acum) - hecho
            if d < 2:                                                  # el GIF no baja de dos centesimas: el cuadro suelto se junta con el siguiente
                continue
            hecho += d
            ims.append(im.resize((im.width * escala, im.height * escala), Image.NEAREST))
            durs.append(d * 10)
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=durs, loop=0, disposal=1)
        return len(ims), hecho / 100, os.path.getsize(ruta)


def pueblo(n=1, **k):
    j = J.Juego(mando=True, pueblo=n, **k)
    j.sigue()
    return j


def espera_y_sigue(j, p, linea, veces=1, antes=50, tope=8000):
    """En las lineas que esperan una tecla: un rato quieto y el boton."""
    for _ in range(veces):
        j.m.linea(p, linea, tope=tope)
        j.m.corre(antes)
        j.m.tecla("espacio"), j.m.corre(6), j.m.tecla(), j.m.corre(2)


# ------------------------------------------------------------------ cada escena devuelve su camara
def logotipo():
    m = M.Maquina(J.con_partida(None))
    m.linea("RANDAR.BAS", 160, tope=6000)
    c = Camara(m, tope=60)
    m.linea("RANDAR.BAS", 290, tope=4000)
    return c


def titulo():
    j = J.Juego()
    c = Camara(j.m)
    j.m.corre(150)
    j.pulsa("espacio", 10)
    j.m.linea("TITLE.BAS", 420), j.m.corre(50)
    j.pulsa("abajo", 5), j.m.corre(40), j.pulsa("espacio", 8)
    j.m.linea("TITLE.BAS", 910), j.m.corre(70)
    return c


def nueva():
    j = J.Juego()
    m = j.m
    j.aprieta("espacio", "TITLE.BAS", 370)
    m.linea("TITLE.BAS", 420)
    j.aprieta("espacio", "TITLE.BAS", 870)
    m.linea("TITLE.BAS", 910)
    j.pulsa("abajo", 4)
    m.linea("TITLE.BAS", 910)
    j.pulsa("espacio", 6)
    m.linea("TITLE.BAS", 560, tope=4000)
    c = Camara(m)
    for t in "randa":
        j.pulsa(t, 5, 15)
    m.corre(30)
    j.pulsa("return", 6)
    m.linea("MATI1.BAS", 210, tope=20000)
    m.corre(40)
    return c


def hablar():
    j = pueblo(1)
    c = Camara(j.m)
    j.m.corre(30)
    j.elige(2, "MATI1.BAS")
    j.m.linea("MATI1.BAS", 520), j.m.corre(40)
    j.pulsa("espacio", 6)
    espera_y_sigue(j, "MATI1.BAS", 440, antes=80)
    j.m.linea("MATI1.BAS", 520), j.m.corre(20), j.pulsa("abajo", 4), j.m.corre(30), j.pulsa("espacio", 6)
    espera_y_sigue(j, "MATI1.BAS", 440, antes=80)
    return c


def posada():
    j = pueblo(1, dinero=30, nivel=3)
    j.m.fija("HP", 1, 5)
    c = Camara(j.m)
    j.elige(1, "MATI1.BAS")
    j.m.linea("MATI1.BAS", 1730, tope=8000), j.m.corre(50), j.pulsa("espacio", 6)
    j.m.linea("MATI1.BAS", 430, tope=20000), j.m.corre(60)
    return c


def tienda():
    j = pueblo(1, dinero=30)
    c = Camara(j.m)
    j.elige(3, "MATI1.BAS")
    j.m.linea("MATI1.BAS", 1730, tope=8000), j.m.corre(30), j.pulsa("espacio", 6)
    j.m.linea("MATI1.BAS", 810, tope=8000), j.m.corre(80), j.pulsa("espacio", 6)
    j.m.linea("MATI1.BAS", 1730, tope=8000), j.m.corre(60)
    return c


def anciano():
    j = pueblo(2, nivel=20, espada=3, armadura=2, escudo=2, bolsa=[6, 1])
    c = Camara(j.m)
    j.elige(2, "MATI2.BAS")
    j.m.linea("MATI2.BAS", 520), j.m.corre(20), j.pulsa("abajo", 4), j.m.corre(20), j.pulsa("espacio", 6)
    espera_y_sigue(j, "MATI2.BAS", 2010, antes=70)
    j.m.linea("MATI2.BAS", 440, tope=8000), j.m.corre(80)
    return c


def andar():
    j = pueblo(1)
    j.sale()
    j.m.fija("UY", 1)
    c = Camara(j.m)
    for t, n in (("izquierda", 5), ("arriba", 4), ("derecha", 3), ("abajo", 3)):
        j.anda(t, n)
    j.quieto()
    return c


def libre(zona):
    """Una casilla de llano de esa zona de monstruos con otra a su derecha, lejos del borde y de las demas."""
    import formatos
    b = formatos.mapa("campo")[0]
    x0, x1, y0, y1 = {1: (28, 45, 36, 44), 3: (28, 45, 20, 28), 5: (28, 45, 8, 14), 6: (4, 21, 4, 14)}[zona]
    for y in range(y0, y1):
        for x in range(x0, x1):
            if all(b[(y + dy) * 50 + x + dx] in (0, 1, 3) for dx in (-1, 0, 1, 2) for dy in (-1, 0, 1)) and b[y * 50 + x + 1] == 0:
                return 0xD000 + y * 50 + x
    raise ValueError(zona)


def pelea():
    j = pueblo(1, nivel=4, espada=1, armadura=1, escudo=1)
    j.sale(libre(1))
    m = j.m
    c = Camara(m)
    p = j.pelea(1)
    m.fija("A", 1, 9), m.fija("A", 5, 0)
    for i in range(6):
        m.corre(25)
        j.orden(1)
        if m.linea(p, 3330, J.PELEA[p], tope=8000) == 3330:
            break
    m.corre(90)
    return c


def nivel():
    j = pueblo(1, nivel=5, espada=1)
    j.sale(libre(1))
    m = j.m
    p = j.pelea(1)
    m.fija("HP", 10, J.faltan(5) - 1)
    c = Camara(m)
    for i in range(20):
        m.fija("A", 1, 1), m.fija("A", 5, 0), m.fija("HP", 1, 36)
        j.orden(1)
        if m.linea(p, 3350, J.PELEA[p], tope=8000) == 3350:
            break
    while m.linea(p, 2270, 3330, tope=8000) == 2270:
        m.corre(45), m.tecla("espacio"), m.corre(5), m.tecla(), m.corre(3)
    m.corre(50)
    return c


def hechizo():
    j = pueblo(1, **FUERTE)
    j.sale(libre(6))
    m = j.m
    p = j.pelea(2)
    m.fija("A", 5, 0), m.fija("A", 6, 0)
    c = Camara(m)
    m.corre(20)
    j.orden(2)
    m.linea(p, 860), m.corre(20)
    j._baja(7, 860)
    m.linea(p, 3600, tope=8000), m.linea(p, J.PELEA[p], tope=8000)
    return c


def muerte():
    j = pueblo(1, nivel=5, dinero=101)
    j.sale(libre(6))
    m = j.m
    p = j.pelea(4)
    m.fija("A", 5, 0), m.fija("A", 7, 0)
    c = Camara(m)
    for _ in range(20):
        m.fija("HP", 1, 1)
        j.orden(1)
        if m.linea(p, 3900, J.PELEA[p], tope=8000) == 3900:
            break
    m.corre(60), m.tecla("espacio"), m.linea("MATI1.BAS", 170, tope=20000), m.tecla(), m.corre(60)
    return c


def entrada():
    j = pueblo(1, nivel=8, espada=2)
    j.sale()
    m = j.m
    m.fija("XY", CUEVA1 + 50 - 0x10000), m.fija("N", 7), m.fija("M", 43)
    repinta(j, "LAND.BAS")
    m.fija("UY", 1)
    c = Camara(m)
    m.corre(20)
    m.tecla("arriba")
    m.linea("LAND.BAS", 1850, tope=4000)
    m.tecla()
    m.linea("CAVE1.BAS", 280, tope=20000)
    for t in "ss":
        j.paso("abajo")
    return c


def cofre(sitio, xy, menu, fin, **k):
    """Mirar al suelo encima de un cofre (se cambia la casilla del heroe y se le deja dar un paso para que el programa repinte)."""
    j, p = en(sitio, **{**FUERTE, **k})
    m = j.m
    m.fija("XY", xy - 0x10000)
    repinta(j, p)
    c = Camara(m)
    m.corre(20)
    m.tecla("espacio"), m.corre(5), m.tecla(), m.linea(p, menu), m.corre(20)
    j._baja(3, menu)
    m.linea(p, *fin, tope=8000)
    return j, p, c


def repinta(j, p):
    """El programa vuelve a pintar la ventana entera: se le hace pasar por la linea que pinta al llegar a una planta."""
    m = j.m
    linea = {"LAND.BAS": 180, "CAVE1.BAS": 170, "CAVE2.BAS": 170, "CAVE3.BAS": 270, "CASTLE.BAS": 170}[p]
    a = next(x for x, n, _ in J.B.lineas(J.B.leido(p))[0] if n == linea)
    j.quieto()
    q = m.w(0xF41C)
    assert q == J.QUIETO[p]
    h = m.z.h << 8 | m.z.l
    assert m.lee(h - 5, 2) == J.B.leido(p)[h - 5 - 0x8001:h - 3 - 0x8001], hex(h)     # en 0xFF43, HL apunta a lo que va a leer el BASIC
    m.z.h, m.z.l, m.z.a, m.z.f = (a + 4) >> 8, (a + 4) & 255, m.lee(a + 4), 0
    m.pon(0xF41C, linea & 255, linea >> 8)
    m.linea(p, J.QUIETO[p], tope=8000)


def orbe():
    j, p, c = cofre(CUEVA1, 0xD44F, 590, (650,))
    j.m.corre(80)
    return c


def jason():
    j, p, c = cofre(CUEVA2, 0xD0DD, 630, (2760,), bolsa=[1])
    m = j.m
    m.fija("A", 5, 0)
    for _ in range(20):
        m.fija("A", 1, 1)
        m.corre(20)
        j.orden(1)
        if m.linea(p, 1860, J.PELEA[p], tope=8000) == 1860:
            break
    while m.linea(p, 2330, 3310, tope=8000) == 2330:
        m.corre(50), m.tecla("espacio"), m.corre(5), m.tecla(), m.corre(3)
    m.corre(60)
    return c


def oscura():
    j = pueblo(1, nivel=8, espada=3)
    j.sale()
    j.entra(CUEVA3_E)
    c = Camara(j.m)
    j.m.linea("CAVE3.BAS", 190, tope=20000), j.m.corre(70), j.m.tecla("espacio"), j.m.linea("LAND.BAS", 380, tope=20000), j.m.tecla(), j.m.corre(30)
    return c


def luz():
    j = pueblo(1, nivel=8, espada=4)
    j.sale()
    j.entra(CUEVA3_E)
    j.m.tecla()
    c = Camara(j.m)
    j.m.linea("CAVE3.BAS", 370, tope=20000), j.m.corre(40)
    return c


def paso_abierto():
    j, p = en(CUEVA3_E, bolsa=[6])
    m = j.m
    m.fija("XY", 0xD05F - 0x10000)
    repinta(j, p)
    c = Camara(m)
    m.corre(20)
    m.tecla("espacio"), m.corre(5), m.tecla(), m.linea(p, 770), m.corre(20)
    j._baja(2, 770)
    m.linea(p, 1410), m.corre(20)
    j._baja(1, 1410)
    m.linea(p, 1840, tope=8000)
    j.quieto()
    j.camino("ooo")
    return c


def sombra():
    j = pueblo(3, nivel=20, espada=4, armadura=4, escudo=4)
    m, p = j.m, "MATI3.BAS"
    c = Camara(m, tope=60)
    j.elige(4, p)
    m.linea(p, 1770, tope=8000), m.corre(30), j.pulsa("abajo", 4), m.linea(p, 1770), m.corre(10), j.pulsa("espacio", 6)
    m.linea(p, 1770, tope=8000), m.corre(40), j.pulsa("espacio", 6)
    m.linea(p, 2520, tope=20000)
    for i in range(20):
        if i:
            m.fija("A", 1, 1)
        m.corre(15)
        j.orden(1)
        if m.linea(p, 2120, 2520, tope=8000) == 2120:
            break
    m.linea(p, 2040, tope=8000), m.corre(60)
    return c


def pebeteros():
    j, p = en(CASTILLO, joyas=4, bolsa=[6])
    m = j.m
    for a in (0xD198, 0xD1A0, 0xD102):
        m.pon(a, {0xD198: 9, 0xD1A0: 10, 0xD102: 11}[a])
    m.fija("XY", 0xD123 - 0x10000)
    repinta(j, p)
    c = Camara(m)
    m.corre(15)
    m.tecla("espacio"), m.corre(5), m.tecla(), m.linea(p, 700), m.corre(15)
    j._baja(2, 700)
    m.linea(p, 1370), m.corre(15)
    j._baja(1, 1370)
    m.linea(p, 760, tope=8000), m.corre(30), m.tecla("espacio"), m.corre(5), m.tecla()
    c.corta()
    j.quieto()
    m.fija("XY", 0xD0A2 + 50 - 0x10000)
    repinta(j, p)
    m._ciega.value, m.cada = 0, c.cuadro
    j.camino("nnnn")
    return c


def caida():
    j, p = en(CASTILLO)
    m = j.m
    m.fija("XY", 0xD000 + 1875 + 20 * 25 + 18 - 0x10000)
    repinta(j, p)
    c = Camara(m)
    m.corre(15)
    j.paso("derecha")
    m.tecla("derecha"), m.linea(p, 2570, tope=3000), m.tecla(), m.linea(p, 280, tope=8000), m.corre(40)
    return c


def puerta():
    j, p = en(CASTILLO)
    m = j.m
    m.fija("XY", 0xD000 + 1875 + 4 * 25 + 5 - 0x10000)
    repinta(j, p)
    c = Camara(m)
    m.corre(15)
    j.camino("sss")
    m.corre(40)
    return c


def nesty(hasta=False):
    j, p = en(CASTILLO, joyas=4, bolsa=[7, 1])
    m = j.m
    m.fija("XY", 0xD96C - 25 - 0x10000)
    repinta(j, p)
    m.tecla("abajo"), m.linea(p, 2650, tope=6000), m.tecla()
    return j, p


def llegada():
    j, p = nesty()
    c = Camara(j.m)
    j.m.linea(p, 3380, tope=20000), j.m.corre(60)
    return c


def espejo():
    j, p = nesty()
    m = j.m
    m.linea(p, 3380, tope=20000)
    c = Camara(m, tope=60)
    m.corre(15)
    j.orden(3)
    m.linea(p, 1370), m.corre(15)
    j._baja(1, 1370)
    m.linea(p, 1540, tope=20000), m.corre(40)
    return c


def victoria():
    j, p = nesty()
    m = j.m
    m.linea(p, 3380, tope=20000)
    c = Camara(m)
    for _ in range(20):
        m.fija("A", 1, 1), m.fija("HP", 1, 200), m.fija("WS", 0)
        m.corre(15)
        j.orden(1)
        if m.linea(p, 2840, J.PELEA[p], tope=9000) == 2840:
            break
    m.linea("END.BAS", 270, tope=30000)
    return c


def creditos():
    j, p = en(CASTILLO, joyas=4)
    m = j.m
    m.pon(0xDA00, 6)
    j.quieto()
    m.fija("XY", 0xD232 + 25 - 0x10000)
    m.tecla("abajo"), m.linea("END.BAS", 180, tope=20000), m.tecla(), m.linea("END.BAS", 290, tope=20000)
    c = Camara(m, tope=30)
    m.linea("END.BAS", 400, tope=60000)
    return c


ESCENAS = {f.__name__: f for f in (logotipo, titulo, nueva, hablar, posada, tienda, anciano, andar, pelea, nivel, hechizo, muerte, entrada, orbe, jason, oscura, luz, paso_abierto, sombra,
                                   pebeteros, caida, puerta, llegada, espejo, victoria, creditos)}


def main():
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    for n in sys.argv[2:] or ESCENAS:
        try:
            k = ESCENAS[n]()
            print("%-14s %4d imagenes, %5.1f s, %7d bytes" % (n, *k.guarda(os.path.join(c, "gif_%s.gif" % n))), flush=True)
        except Exception as x:
            import traceback
            print("%-14s ERROR %s" % (n, repr(x)[:180]), traceback.format_exc().split("\n")[-6:-3], flush=True)


if __name__ == "__main__":
    main()
