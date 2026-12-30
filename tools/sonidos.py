#!/usr/bin/env python3
"""Las ocho musicas y los diez ruidos, tocados por el propio motor del juego: se enciende la maquina, se deja el motor instalado y se le pide el
sonido con su rutina (0x589C, la de _SOUT). Lo que la interrupcion escribe en los chips lo convierte tools/fmsynth.c. Sin FM-PAC suena el PSG solo; con
el, el YM2413.

Uso: sonidos.py <carpeta> [psg|fm]
"""
import ctypes as ct
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import jugador as J  # noqa: E402
import maquina as M  # noqa: E402

SALIDA = 44100
EXE, FUENTE = os.path.join(RAIZ, "work", "fmsynth.exe"), os.path.join(AQUI, "fmsynth.c")
GANANCIA = {False: (1.43, 0.90), True: (0.75, 0.90)}                   # PSG solo; PSG y FM juntos
MUSICAS, RUIDOS = range(1, 9), range(16, 26)
NOMBRES = {1: "titulo", 2: "pueblo", 3: "campo", 4: "cuevas", 5: "castillo", 6: "peleas", 7: "final", 8: "nesty_ruba", 16: "golpe", 17: "hechizo", 18: "cofre", 19: "puerta", 20: "fallo", 21: "huir",
           22: "caida", 23: "golpe_al_heroe", 24: "ataca_el_heroe", 25: "ataca_el_monstruo"}
FICHAS, LARGO, VOCES = 0x7D5B, 0x26, 10
STUB = 0xF55E                                                          # el tampon de linea del BASIC, que aqui no se usa


def prepara(fm):
    m = J.Juego(fm=fm).m
    assert (m.lee(0x7D58) != 0) == fm, hex(m.lee(0x7D58))
    m._a8.value = 0xFC                                                 # la memoria del motor a la vista en 0x4000
    m._ff.value &= ~0x0C
    return m


def pide(m, n):
    """Calla y pide el sonido n desde un trozo de codigo que luego se queda dando vueltas."""
    m.pon(STUB, 0xF3, 0xCD, 0x67, 0x58, 0x3E, n, 0xCD, 0x9C, 0x58, 0xFB, 0x18, 0xFE)
    m.z.pc, m.z.sp, m.z.iff, m.z.halt = STUB, 0xC000, 0, 0


def estado(m):
    f = m.lee(FICHAS, LARGO * VOCES)
    return bytes(f[LARGO * i + k] if f[LARGO * i] else 0 for i in range(VOCES) for k in (0, 7, 8, 13, 14, 16, 17, 19, 4))


def toca(m, base, n, tope):
    """[(ciclo, registro, valor)], cuadros, y donde vuelve. La que da vueltas se corta al repetirse el estado entero de las voces."""
    m.repon(base)
    pide(m, 0)
    m.corre(3)
    m.sonidos()
    ini = m.reloj
    pide(m, n)
    ev, k, visto, vuelta, ant = [], 0, {}, None, None
    while k < tope:
        m.corre(1)
        k += 1
        ev += m.sonidos()
        e = estado(m)
        if k > 2 and not any(e[9 * i] for i in range(VOCES)):
            break
        if n < 9 and e != ant:
            if e in visto:
                vuelta = visto[e]
                break
            visto[e] = k
            ant = e
    return [(max(((c - ini) & 0xFFFFFFFF) if c >= ini & 0xFFFFFFFF else 0, 0), r, v) for c, r, v in ev], k, vuelta


def sintetiza(ev, cuadros, fm):
    import numpy as np
    if not os.path.exists(EXE) or os.path.getmtime(EXE) < os.path.getmtime(FUENTE):
        subprocess.check_call([M.GCC, "-O2", "-o", EXE, FUENTE, "-lm"], env=dict(os.environ, PATH=os.path.dirname(M.GCC) + os.pathsep + os.environ["PATH"]))
    ent, sal = os.path.join(RAIZ, "work", "fm_ev.bin"), os.path.join(RAIZ, "work", "fm_sal.raw")
    with open(ent, "wb") as f:
        for c, r, v in ev:
            if r < 0x100 and r > 13:
                continue
            f.write(struct.pack("<IBBBB", c // 72, r >> 8, r & 0xFF, v, 0))
    gp, gf = GANANCIA[fm]
    subprocess.check_call([EXE, ent, sal, str(int(cuadros * M.CUADRO / 72))], env=dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf)))
    return np.fromfile(sal, dtype=np.int16).astype(float)


def mp3(x, ruta):
    import lameenc
    import numpy as np
    pico = np.max(np.abs(x)) if len(x) else 0
    if pico > 32000:
        x = x * (32000 / pico)
    e = lameenc.Encoder()
    e.set_bit_rate(96), e.set_in_sample_rate(SALIDA), e.set_channels(1), e.set_quality(2)
    with open(ruta, "wb") as f:
        f.write(e.encode(x.astype(np.int16).tobytes()) + e.flush())
    return os.path.getsize(ruta), pico


def main(carpeta, fm, cuales=(*MUSICAS, *RUIDOS)):
    os.makedirs(carpeta, exist_ok=True)
    m = prepara(fm)
    base = m.guarda()
    for n in cuales:
        # la de las peleas, con FM, no llega a repetir el estado entero (las voces del FM dan vueltas de otro largo): se corta donde vuelve la del PSG
        ev, k, vuelta = toca(m, base, n, 2512 if fm and n == 6 else 60 * 300 if n < 9 else 60 * 6)
        notas = sum(1 for _, r, v in ev if 0x120 <= r < 0x129 and v & 16), sum(1 for _, r, v in ev if r in (8, 9, 10) and v)
        if fm and n > 9 and not notas[0]:
            print("%d no usa el FM" % n)
            continue
        nom = "%s_%d_%s%s.mp3" % ("musica" if n < 9 else "ruido", n, NOMBRES[n], "_fm" if fm else "_psg")
        b, pico = mp3(sintetiza(ev, k + 30, fm), os.path.join(carpeta, nom))
        print("%-32s %5.1f s, %s, notas FM y volumenes PSG %s, pico %d, %d bytes" % (nom, k / 59.92, "vuelve al cuadro %d" % vuelta if vuelta else "cortada" if n < 9 else "se acaba", notas, pico, b), flush=True)


if __name__ == "__main__":
    if len(sys.argv) > 2:
        main(sys.argv[1], sys.argv[2] == "fm", *([[int(x) for x in sys.argv[3:]]] if sys.argv[3:] else []))
    else:
        for q in ("psg", "fm"):                                        # una maquina por proceso
            subprocess.check_call([sys.executable, os.path.abspath(__file__), sys.argv[1], q])
