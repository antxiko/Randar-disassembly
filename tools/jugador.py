#!/usr/bin/env python3
"""Lleva el juego hasta donde haga falta. Para no jugar horas, se le da un disco con una partida guardada hecha a medida (el fichero RPG1.DAT, con
el formato de siempre) y, si hace falta, se cambian las variables del BASIC antes de la escena. Donde se usa, se dice.

    j = Juego(nivel=20, pueblo=1, espada=4, bolsa=[5, 6])     en el menu del pueblo
    j.campo(42, 40)                                           en el campo, en esa columna y esa fila
    j.pelea(q=3)                                              con el tercer monstruo del renglon
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import maquina as M  # noqa: E402

PUEBLOS = {1: (0xD85E, "MATI1.BAS"), 2: (0xD464, "MATI2.BAS"), 3: (0xD329, "MATI3.BAS")}
MENU = {"MATI1.BAS": 210, "MATI2.BAS": 210, "MATI3.BAS": 270}
QUIETO = {"LAND.BAS": 380, "CAVE1.BAS": 280, "CAVE2.BAS": 280, "CAVE3.BAS": 370, "CASTLE.BAS": 280}
PELEA = {"LAND.BAS": 2810, "CAVE1.BAS": 2560, "CAVE2.BAS": 2760, "CAVE3.BAS": 2900, "CASTLE.BAS": 3380, "MATI3.BAS": 2520}
NOMBRE = "ランタ゛ー"


def sube(nivel):
    """Los numeros del heroe en un nivel, con la tabla del juego (LAND 4350 a 4370)."""
    v = []
    for _, n, b in B.lineas(B.leido("LAND.BAS"))[0]:
        if 4350 <= n <= 4370:
            v += [int(x) for x in B.texto(b)[5:].split(",")]
    h = [1, 16, 5, 7, 6]
    for i in range(nivel - 1):
        a = v[5 * i:5 * i + 5]
        h = [h[0] + 1, h[1] + a[0], h[2] + a[1], h[3] + a[2], h[4] + a[3]]
    return h


def faltan(nivel, por=1.2, mas=1):
    """La experiencia que hay que llegar a tener para pasar de ese nivel."""
    a = 0
    for i in range(1, nivel + 1):
        a = int(a + (i * i * por + mas))
    return a


SUMA = (0, 5, 14, 28, 49), (0, 4, 12, 21, 32), (0, 4, 9, 17, 26)


def partida(nivel=1, pueblo=1, espada=0, armadura=0, escudo=0, bolsa=(1,), dinero=20, joyas=0, nombre=NOMBRE):
    """Los bytes de un RPGn.DAT, como los escribe el juego."""
    n, hp, mp, f, r = sube(nivel)
    h = [n, hp, mp, f, r, f + SUMA[0][espada], r + SUMA[1][armadura] + SUMA[2][escudo], hp, mp, dinero, faltan(n - 1), espada, armadura, escudo]
    xy = PUEBLOS[pueblo][0] - 0x10000
    fila = lambda v: "".join(("%d " % x if x < 0 else " %d " % x) for x in v)      # noqa: E731
    t = "%s\r\n%s\r\n%s\r\n%s\r\n" % (nombre, fila(h), fila(list(bolsa) + [0] * (10 - len(bolsa))), fila([xy, xy, joyas]))
    return b"".join(B.bytes_de(c) if c > "\x7f" else c.encode() for c in t) + b"\x1a"


def con_partida(b, n=1, limpio=True):
    """El disco con ese RPGn.DAT cambiado (y, si se pide, sin los otros tres, como lo tendria quien lo estrena)."""
    d = D.abre()
    o = bytearray(d.b)
    for i in range(112):
        p = D.RAIZ_DIR + 32 * i
        k = bytes(o[p:p + 11])
        if k == b"RPG%d    DAT" % n and b is not None:
            assert len(b) <= D.TROZO
            q = D.DATOS + (int.from_bytes(o[p + 26:p + 28], "little") - 2) * D.TROZO
            o[q:q + len(b)] = b
            o[p + 28:p + 32] = len(b).to_bytes(4, "little")
        elif k[:3] == b"RPG" and limpio:
            o[p] = 0xE5
    return bytes(o)


class Juego:
    def __init__(self, disco=None, ciega=True, fm=False, titulo=True, mando=False, **k):
        self.m = M.Maquina(disco or con_partida(partida(**k)), ciega=ciega, fm=fm)
        self.m.con_mando = mando
        self.pueblo = k.get("pueblo", 1)
        if titulo:
            self.m.linea("RANDAR.BAS", 130, tope=6000)
            self.pulsa("espacio", 30)
            self.m.linea("TITLE.BAS", 350, tope=8000)

    # -------------------------------------------------------------- las teclas
    def pulsa(self, t, cuadros=6, luego=6):
        self.m.tecla(t)
        self.m.corre(cuadros)
        self.m.tecla()
        self.m.corre(luego)

    def aprieta(self, t, programa, *lineas, tope=4000):
        """Aprieta hasta que el programa llegue a esa linea, y suelta."""
        self.m.tecla(t)
        n = self.m.linea(programa, *lineas, tope=tope)
        self.m.tecla()
        return n

    # -------------------------------------------------------------- los sitios
    def sigue(self, n=1):
        """CONTINUE, y el fichero n: acaba en el menu del pueblo."""
        m = self.m
        self.aprieta("espacio", "TITLE.BAS", 370)
        m.linea("TITLE.BAS", 420)
        self.pulsa("abajo", 4)
        m.linea("TITLE.BAS", 420)
        self.aprieta("espacio", "TITLE.BAS", 870)
        m.linea("TITLE.BAS", 910)
        for _ in range(n - 1):
            self.pulsa("abajo", 4)
            m.linea("TITLE.BAS", 910)
        self.pulsa("espacio", 10)
        p = PUEBLOS[self.pueblo][1]
        m.linea(p, MENU[p], tope=20000)
        m.corre(20)
        return self

    def sale(self, xy=None, n=None, m_=None):
        """Del pueblo al campo; con xy, a esa casilla (cambiando XY, N y M antes de que LAND pinte)."""
        m = self.m
        p = PUEBLOS[self.pueblo][1]
        self.elige(4 if p != "MATI3.BAS" else 5, p)
        m.linea("LAND.BAS", 180, tope=20000)
        if xy is not None:
            m.fija("XY", xy - 0x10000)
            m.fija("N", (xy - 0xD000) % 50 + 1)
            m.fija("M", (xy - 0xD000) // 50 + 1)
        m.linea("LAND.BAS", 380, tope=8000)
        m.corre(10)
        return self

    def elige(self, q, p):
        """En el menu de un pueblo, la opcion q."""
        m = self.m
        if q > 3:
            self.pulsa("derecha", 4)
            m.linea(p, MENU[p])
            q -= 3
        for _ in range(q - 1):
            self.pulsa("abajo", 4)
            m.linea(p, MENU[p])
        m.corre(6)
        self.pulsa("espacio", 6)

    def anda(self, t, veces=1):
        """Pasos, hasta que vuelva a esperar o empiece otra cosa."""
        m = self.m
        for _ in range(veces):
            p = m.programa()
            x = m.valor("XY")
            m.tecla(t)
            for _ in range(200):
                m.corre(1)
                if m.programa() != p or m.valor("XY") != x:
                    break
            m.tecla()
            if m.programa() != p:
                return

    # -------------------------------------------------------------- pelear y entrar
    PASO = {"LAND.BAS": 580, "CAVE1.BAS": 510, "CAVE2.BAS": 550, "CAVE3.BAS": 660, "CASTLE.BAS": 620}      # donde se echa a suertes la pelea
    CUAL = {"LAND.BAS": 2540, "CAVE1.BAS": 2370, "CAVE2.BAS": 2570, "CAVE3.BAS": 2710, "CASTLE.BAS": 3150}  # y donde, que monstruo

    def quieto(self, tope=6000):
        """Hasta que el programa en marcha espere un movimiento en el mapa."""
        self.m.linea(None, *set(QUIETO.values()), tope=tope)
        while self.m.w(0xF41C) != QUIETO.get(self.m.programa()):
            self.m.linea(None, *set(QUIETO.values()), tope=tope)
        return self.m.programa()

    def paso(self, t):
        """Un paso sin pelea: si sale una, se vuelve atras y se cambia la semilla del azar del BASIC (RNDX, 0xF857)."""
        m = self.m
        self.quieto()
        for k in range(40):
            g = m.guarda()
            if k:
                m.pon(0xF857 + 3, 0x10 + k)
            m.tecla(t)
            p, x = m.programa(), m.valor("XY")
            for _ in range(200):
                m.corre(1)
                if m.programa() != p or m.valor("XY") != x:
                    break
            m.tecla()
            if m.programa() != p:
                return m.programa()
            n = m.linea(None, *QUIETO.values(), *self.CUAL.values(), 2580, tope=20000)
            if n in QUIETO.values():
                return m.programa()
            m.repon(g)
        raise RuntimeError("siempre pelea")

    def camino(self, t):
        """Pasos: una letra por cada uno (n, s, e, o)."""
        for c in t:
            self.paso({"n": "arriba", "s": "abajo", "e": "derecha", "o": "izquierda"}[c])

    def entra(self, xy, t="arriba", esc=False):
        """Desde el campo, a la cueva o al castillo que hay en xy: se pone al heroe en la casilla de al lado y se da el paso."""
        m = self.m
        lado = {"arriba": 50, "abajo": -50, "izquierda": 1, "derecha": -1}[t]
        m.fija("XY", xy + lado - 0x10000)
        m.fija("N", (xy + lado - 0xD000) % 50 + 1)
        m.fija("M", (xy + lado - 0xD000) // 50 + 1)
        m.fija("UY", 1)                               # el perfume: sin peleas hasta entrar
        m.tecla(t)
        m.linea("LAND.BAS", 1850)
        m.tecla(*(["esc"] if esc else []))
        p = {0xD85E: "MATI1.BAS", 0xD464: "MATI2.BAS", 0xD329: "MATI3.BAS", 0xD808: "CAVE1.BAS", 0xD186: "CAVE2.BAS", 0xD1D5: "CAVE3.BAS", 0xD1DD: "CAVE3.BAS", 0xD169: "CASTLE.BAS"}[xy]
        return p

    def pelea(self, k, t=None, hasta=True):
        """Un paso que acaba en pelea con el monstruo k del renglon (se fuerzan los dos numeros al azar)."""
        m = self.m
        p = self.quieto()
        if t is None:                                                   # hacia donde se pueda andar
            x, w = m.valor("XY") & 0xFFFF, 50 if p == "LAND.BAS" else 25
            t = next(q for q, d in (("derecha", 1), ("izquierda", -1), ("abajo", w), ("arriba", -w)) if m.lee(x + d) in {"LAND.BAS": (0, 1, 3, 6), "CASTLE.BAS": (1, 3)}.get(p, (1,)))
        m.tecla(t)
        n = m.linea(p, self.PASO[p])
        while n != self.CUAL[p]:
            try:
                m.fija("A", 5)
            except KeyError:
                pass
            n = m.linea(p, self.PASO[p], self.CUAL[p], tope=3000)
        m.tecla()
        m.fija("A", k)
        if hasta:
            m.linea(p, PELEA[p], tope=8000)
        return p

    def orden(self, q, p=None):
        """En el menu de pelea: 1 luchar, 2 hechizo, 3 objeto, 4 huir."""
        self._baja(q, PELEA[p or self.m.programa()])

    def _baja(self, q, linea):
        m = self.m
        for _ in range(q - 1):
            m.linea(None, linea)
            y = m.valor("Q")
            m.tecla("abajo")
            for _ in range(60):
                m.corre(1)
                if m.valor("Q") != y:
                    break
            m.tecla()
            m.corre(3)
        m.linea(None, linea)
        m.tecla("espacio")
        m.corre(5)
        m.tecla()
