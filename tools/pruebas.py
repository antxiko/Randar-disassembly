#!/usr/bin/env python3
"""Los fallos y los secretos que cuenta la web, provocados en el juego ejecutado. Cada funcion devuelve lo que ha pasado; los numeros esperados estan
en tests/test_juego.py. Las situaciones se fuerzan (partida hecha a medida, casilla cambiada, monstruo elegido) y luego manda el juego.

    pruebas.py          las ejecuta todas y las ensenia
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import jugador as J  # noqa: E402
import maquina as M  # noqa: E402

FUERTE = dict(nivel=30, espada=4, armadura=4, escudo=4)
CUEVA1, CUEVA2, CUEVA3_O, CUEVA3_E, CASTILLO = 0xD808, 0xD186, 0xD1D5, 0xD1DD, 0xD169


def en(sitio, esc=False, **k):
    j = J.Juego(mando=True, **{**FUERTE, **k})
    j.sigue()
    j.sale()
    p = j.entra(sitio, esc=esc)
    if p == "CAVE3.BAS" and k.get("espada", 4) != 4:
        return j, p
    j.m.linea(p, J.QUIETO[p], tope=20000)
    j.m.tecla()
    j.m.corre(4)
    return j, p


def xy(j):
    return j.m.valor("XY") & 0xFFFF


def atajo(sitio, mando=True, veces=1):
    """Entrar con ESC apretado (o pulsado varias veces mientras carga): donde se aparece."""
    j = J.Juego(mando=mando, joyas=4, **FUERTE)
    j.sigue()
    j.sale()
    p = j.entra(sitio, esc=True)
    for _ in range(veces - 1):
        j.m.corre(4), j.m.tecla(), j.m.corre(4), j.m.tecla("esc")
    j.m.linea(p, J.QUIETO[p], tope=20000)
    return xy(j)


def sin_luz():
    """La cueva oscura sin la Excalibur: echa al campo."""
    j, p = en(CUEVA3_E, espada=3)
    j.m.linea(p, 190, tope=20000)
    j.m.tecla("espacio")
    j.m.linea("LAND.BAS", 380, tope=20000)
    return xy(j)


def hechizo(sitio, q, linea):
    """Los MP que cuesta el hechizo q, lanzado desde el menu en la cueva (o en el campo, con None)."""
    if sitio is None:
        j = J.Juego(mando=True, **FUERTE)
        j.sigue()
        j.sale()
        p = "LAND.BAS"
    else:
        j, p = en(sitio)
    m = j.m
    antes = m.valor("HP", 2)
    ord_, lista = {"LAND.BAS": (680, 860), "CAVE3.BAS": (770, 950)}[p]
    m.fija("HP", 1, 1)
    j.quieto()
    m.tecla("espacio"), m.corre(4), m.tecla()
    j._baja(1, ord_)
    j._baja(q, lista)
    m.linea(p, linea, tope=2000)
    return antes - m.valor("HP", 2)


def mata(sitio, k, campos=True):
    """Pelea con el monstruo k y lo mata del primer golpe (se le deja 1 HP). Devuelve lo apuntado y lo cobrado: ((dinero, experiencia), dinero, experiencia)."""
    if sitio is None:
        j = J.Juego(mando=True, nivel=29, espada=4, armadura=4, escudo=4)
        j.sigue()
        j.sale(0xD85E - 100)
    else:
        j, p = en(sitio, nivel=29)
    m = j.m
    p = j.pelea(k)
    dicho = m.valor("A", 8), m.valor("A", 9)
    oro, ex = m.valor("HP", 9), m.valor("HP", 10)
    fin = {"LAND.BAS": 3290, "CASTLE.BAS": 3950, "CAVE1.BAS": 3050}[p]
    for _ in range(30):
        m.fija("A", 1, 1)
        j.orden(1)
        n = m.linea(p, fin, J.PELEA[p], tope=6000)
        if n == fin:
            break
    m.linea(p, {"LAND.BAS": 3310, "CASTLE.BAS": 3980, "CAVE1.BAS": 3090}[p], tope=3000)
    return dicho, m.valor("HP", 9) - oro, m.valor("HP", 10) - ex


def nivel(sitio):
    """Con la misma experiencia (la que en el pueblo dicen que basta para pasar del nivel 5), si se sube de nivel al ganar la pelea."""
    if sitio is None:
        j = J.Juego(mando=True, nivel=5)
        j.sigue()
        j.sale(0xD85E - 100)
        p = "LAND.BAS"
    else:
        j, p = en(sitio, nivel=5)
    m = j.m
    j.pelea(1)
    m.fija("HP", 10, J.faltan(5) - m.valor("A", 9))
    si, no = {"LAND.BAS": (3350, 3330), "CASTLE.BAS": (4010, 4000)}[p]
    for _ in range(30):
        m.fija("A", 1, 1), m.fija("HP", 1, 30)
        j.orden(1)
        n = m.linea(p, si, no, J.PELEA[p], tope=8000)
        if n in (si, no):
            return m.valor("HP", 10), n == si


def espejos():
    """El cofre del castillo con el espejo ya en la bolsa: cuantos espejos quedan y si dice que esta vacio."""
    j, p = en(CASTILLO, joyas=4, bolsa=[7, 1])
    m = j.m
    j.quieto()
    m.fija("XY", 0xD000 + 625 + 20 * 25 + 21 - 0x10000)                 # encima del cofre de la segunda planta
    assert m.lee(xy(j)) == 2
    m.tecla("espacio"), m.corre(4), m.tecla()
    j._baja(3, 700)
    n = m.linea(p, 1960, 1990, tope=3000)
    m.linea(p, 760, tope=3000)
    return n, [m.valor("IV", i) for i in range(4)]


def cofre_otra_vez():
    """Abrir un cofre de dinero de la cueva oscura, salir al campo y volver a entrar: lo que hay en su casilla en cada momento, y lo que da."""
    j, p = en(CUEVA3_E)
    m = j.m
    c = 0xD000 + 625 + 17 * 25 + 3
    r = [m.lee(c)]
    m.fija("XY", c - 0x10000)
    oro = m.valor("HP", 9)
    m.tecla("espacio"), m.corre(4), m.tecla()
    j._baja(3, 770)
    m.linea(p, 830, tope=4000)
    r.append(m.lee(c))
    oro = m.valor("HP", 9) - oro
    m.tecla("espacio"), m.corre(6), m.tecla()
    j.quieto()
    m.fija("XY", 0xD04E + 25 - 0x10000)
    m.tecla("arriba")
    m.linea("LAND.BAS", 380, tope=20000)
    m.tecla()
    j.entra(CUEVA3_E)
    m.linea(p, J.QUIETO[p], tope=20000)
    return r + [m.lee(c)], oro


def pebeteros():
    """El emblema delante de los cuatro pebeteros: se encienden y la puerta desaparece. Devuelve cada pebetero y la puerta, antes y despues."""
    j, p = en(CASTILLO, joyas=4, bolsa=[6])
    m = j.m
    sitios, fuego, r = (0xD17F, 0xD187, 0xD11B, 0xD123), (0xD198, 0xD1A0, 0xD102, 0xD10A), []
    antes = [m.lee(a) for a in fuego], m.lee(0xD0A2)
    for a in sitios:
        j.quieto()
        m.fija("XY", a - 0x10000)
        m.tecla("espacio"), m.corre(4), m.tecla()
        j._baja(2, 700)
        j._baja(1, 1370)
        m.linea(p, 760, tope=6000)
        m.tecla("espacio"), m.corre(6), m.tecla()
        r.append(m.lee(0xD0A2))
    return antes, [m.lee(a) for a in fuego], r


def paso_cerrado():
    """La cueva oscura por el este: el emblema en el agujero abre el paso."""
    j, p = en(CUEVA3_E, bolsa=[6])
    m = j.m
    m.fija("XY", 0xD05F - 0x10000)
    antes = [m.lee(a) for a in (0xD05C, 0xD05D, 0xD05E)]
    m.tecla("espacio"), m.corre(4), m.tecla()
    j._baja(2, 770)
    j._baja(1, 1410)
    m.linea(p, 350, tope=6000)
    return antes, [m.lee(a) for a in (0xD05C, 0xD05D, 0xD05E)]


def nesty():
    """Nesty Ruba: sus numeros antes y despues del espejo, y si se puede huir."""
    j, p = en(CASTILLO, joyas=4, bolsa=[7])
    m = j.m
    m.fija("XY", 0xD96C + 25 - 0x10000 if m.lee(0xD96C + 25) == 1 else 0xD96C - 25 - 0x10000)
    t = "arriba" if xy(j) > 0xD96C else "abajo"
    m.tecla(t)
    m.linea(p, 2650, tope=6000)
    m.tecla()
    m.linea(p, 3380, tope=20000)
    a = [m.valor("A", i) for i in range(1, 8)]
    j.orden(4)
    huye = m.linea(p, 3460, 3470, tope=2000)
    m.linea(p, 3330, tope=8000)
    j.orden(3)
    j._baja(1, 1370)
    m.linea(p, 1540, tope=20000)
    return a, [m.valor("A", i) for i in range(1, 8)], huye


def muere():
    """Morir: la mitad del dinero y al ultimo pueblo donde se guardo, aunque se haya pasado por otro."""
    j = J.Juego(mando=True, nivel=5, dinero=101, pueblo=1)
    j.sigue()
    j.sale(0xD464 + 150)
    m = j.m
    p = j.pelea(1)
    m.fija("HP", 1, 1)
    for _ in range(60):
        j.orden(1)
        n = m.linea(p, 3880, J.PELEA[p], tope=8000)
        if n == 3880:
            break
        m.fija("HP", 1, 1), m.fija("A", 1, 200)
    m.linea(p, 3900, tope=3000)
    m.tecla("espacio")
    m.linea(None, 210, tope=20000)
    m.tecla()
    return m.programa(), m.valor("HP", 9), m.valor("HP", 1), m.valor("HP", 7), m.valor("HP", 2)


def guarda():
    """Guardar en el pueblo 2 una partida del pueblo 1: el RPG1.DAT que queda en el disco."""
    j = J.Juego(mando=True, nivel=5, dinero=500, pueblo=2, bolsa=[1, 2])
    j.sigue()
    m = j.m
    j.elige(5, "MATI2.BAS")
    m.linea("MATI2.BAS", 1430, tope=8000)
    otro = [m.valor("MA", i) for i in range(1, 5)]
    m.corre(20)
    m.tecla("espacio"), m.linea("MATI2.BAS", 1490, tope=2000), m.tecla()
    m.linea("MATI2.BAS", 1510, tope=6000)
    m.corre(10)
    m.tecla("espacio"), m.linea("MATI2.BAS", 1530, tope=2000), m.tecla()
    m.linea("MATI2.BAS", 1610, tope=20000)
    return otro, D.Disco(m.imagen()).lee("RPG1.DAT").split(b"\x1a")[0]


def arranque(tecla, veces=1, fm=True):
    """ESC o P al arrancar, durante el logotipo: cuantas veces se escribe en el chip de FM y en los volumenes del PSG en un segundo del titulo."""
    m = M.Maquina(fm=fm)
    m.linea("RANDAR.BAS", 160, tope=6000)
    for _ in range(veces if tecla else 0):
        m.tecla(tecla), m.corre(4), m.tecla(), m.corre(4)
    m.linea("TITLE.BAS", 350, tope=12000)
    m.sonidos()
    m.corre(60)
    s = m.sonidos()
    return len([1 for _, r, v in s if r >= 0x100]), len([1 for _, r, v in s if r in (8, 9, 10) and v])


def nombre(t):
    """Lo que queda de un nombre tecleado de mas de cinco letras."""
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
    for c in t:
        j.pulsa(c, 5, 8)
    j.aprieta("return", "TITLE.BAS", 630)
    m.linea("TITLE.BAS", 660, tope=4000)
    return m.valor("NA$"), m.valor("MM$")


def final():
    """Los creditos acaban en un bucle: despues ya no pasa nada."""
    j, p = en(CASTILLO, joyas=4)
    m = j.m
    m.pon(0xDA00, 6)
    j.quieto()
    m.fija("XY", 0xD232 + 25 - 0x10000)
    m.tecla("abajo")
    m.linea("END.BAS", 180, tope=20000)
    m.tecla()
    m.linea("END.BAS", 400, tope=60000)
    c = m.cuadro
    m.corre(600)
    return m.programa(), m.w(0xF41C), c


TODAS = [("atajo a la cueva 1", lambda: "%04X" % atajo(CUEVA1)), ("a la cueva 2", lambda: "%04X" % atajo(CUEVA2)), ("a la cueva 3 por el este", lambda: "%04X" % atajo(CUEVA3_E)),
         ("por el oeste", lambda: "%04X" % atajo(CUEVA3_O)), ("al castillo", lambda: "%04X" % atajo(CASTILLO)), ("al castillo con los cursores", lambda: "%04X" % atajo(CASTILLO, False)),
         ("la cueva oscura sin Excalibur", lambda: "%04X" % sin_luz()), ("Bozariam en el campo", lambda: hechizo(None, 6, 1080)), ("Bozariam en la cueva oscura", lambda: hechizo(CUEVA3_E, 6, 1180)),
         ("Geroriam en la cueva oscura", lambda: hechizo(CUEVA3_E, 7, 830)),
         ("dinero en el campo", lambda: mata(None, 2)), ("dinero en el castillo", lambda: mata(CASTILLO, 1)), ("subir de nivel en el campo", lambda: nivel(None)), ("y en el castillo", lambda: nivel(CASTILLO)), ("dos espejos", espejos), ("el cofre, dos veces", cofre_otra_vez), ("los pebeteros", pebeteros), ("el paso cerrado", paso_cerrado),
         ("Nesty Ruba", nesty), ("morir", muere), ("guardar", guarda), ("arranque sin tocar nada", lambda: arranque(None)), ("arranque con ESC", lambda: arranque("esc")), ("arranque con P", lambda: arranque("p")), ("arranque con P tres veces", lambda: arranque("p", 3)), ("cueva 3 por el oeste, dos veces", lambda: "%04X" % atajo(CUEVA3_O, veces=2)),
         ("nombre largo", lambda: nombre("abcdefgh")), ("final", final)]

if __name__ == "__main__":
    import traceback
    for n, f in TODAS:
        if len(sys.argv) > 1 and not any(x in n for x in sys.argv[1:]):
            continue
        try:
            print("%-32s %s" % (n, f()), flush=True)
        except Exception as x:
            print("%-32s ERROR %s" % (n, repr(x)[:200]), traceback.format_exc().split("\n")[-4], flush=True)
