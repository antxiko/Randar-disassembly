"""El juego ejecutado (tools/pruebas.py) y los dibujos contra la VRAM. Necesita PIL, numpy, gcc y las ROM de un MSX2 japones: si faltan, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import jugador as J  # noqa: E402
import pruebas as T  # noqa: E402


class Secretos(unittest.TestCase):
    def test_esc_al_entrar(self):
        self.assertEqual([T.atajo(x) for x in (T.CUEVA1, T.CUEVA2, T.CUEVA3_E, T.CASTILLO)], [0xD436, 0xD0C4, 0xD05F, 0xD953])

    def test_con_los_cursores_no_vale(self):
        self.assertEqual(T.atajo(T.CASTILLO, mando=False), 0xD232)

    def test_por_el_oeste_hacen_falta_dos(self):
        self.assertEqual([T.atajo(T.CUEVA3_O), T.atajo(T.CUEVA3_O, veces=2)], [0xD05B, 0xD067])

    def test_esc_y_p_al_arrancar(self):
        a, e, p, ppp = T.arranque(None), T.arranque("esc"), T.arranque("p"), T.arranque("p", 3)
        self.assertGreater(a[0], 100)
        self.assertEqual(e, (0, 0))
        self.assertEqual(a, p)
        self.assertEqual(ppp[0], 0)
        self.assertGreater(ppp[1], 100)


class Fallos(unittest.TestCase):
    def test_en_la_cueva_oscura_todo_cuesta_tres(self):
        self.assertEqual([T.hechizo(None, 6, 1080), T.hechizo(T.CUEVA3_E, 6, 1180), T.hechizo(T.CUEVA3_E, 7, 830)], [16, 3, 3])

    def test_el_dinero_del_castillo(self):
        (o, e), oro, ex = T.mata(T.CASTILLO, 1)
        self.assertEqual((o, e, ex), (102, 71, 71))
        self.assertIn(oro, [102 * k for k in range(10, 15)])
        (o, e), oro, ex = T.mata(None, 2)
        self.assertIn(oro, [int(o * k / 10) for k in range(10, 15)])

    def test_dos_espejos(self):
        self.assertEqual(T.espejos(), (1960, [7, 1, 7, 0]))

    def test_en_el_castillo_cuesta_mas_subir(self):
        self.assertEqual([T.nivel(None), T.nivel(T.CASTILLO)], [(69, True), (69, False)])


class Reglas(unittest.TestCase):
    def test_los_pebeteros_abren_la_puerta(self):
        self.assertEqual(T.pebeteros(), (([8] * 4, 13), [9, 10, 11, 12], [13, 13, 13, 1]))

    def test_el_emblema_abre_el_paso(self):
        self.assertEqual(T.paso_cerrado(), ([2, 2, 2], [1, 1, 1]))

    def test_sin_excalibur_no_se_entra(self):
        self.assertEqual(T.sin_luz(), 0xD1DD)

    def test_el_espejo_y_nesty_ruba(self):
        a, b, huye = T.nesty()
        self.assertEqual((a[:4], b[:4], huye), ([800, 88, 68, 45], [800, 86, 39, 33], 3460))

    def test_morir(self):
        self.assertEqual(T.muere(), ("MATI1.BAS", 50, 36, 36, 26))

    def test_los_cofres_se_vuelven_a_llenar(self):
        c, oro = T.cofre_otra_vez()
        self.assertEqual(c, [4, 1, 4])
        self.assertTrue(100 <= oro <= 138)

    def test_guardar(self):
        otros, b = T.guarda()
        self.assertEqual(otros, [1, 0, 0, 0])
        self.assertEqual(b, J.partida(nivel=5, dinero=500, pueblo=2, bolsa=[1, 2])[:-1])

    def test_el_nombre_se_queda_en_cinco(self):
        self.assertEqual(T.nombre("abcdefgh"), (b"abcde", b"abcdefgh"))


class Dibujos(unittest.TestCase):
    def casillas(self, m, i, w):
        """Las 7 x 7 casillas que tocan en la casilla i, puestas con los datos del disco."""
        b, _, _ = F.mapa(m)
        q, an, _ = F.trozo("MAP.DAT")
        fila = F.MAPAS[m][2]
        o = [bytearray(112) for _ in range(112)]
        for dy in range(7):
            for dx in range(7):
                c = b[i + (dy - 3) * w + dx - 3]
                for y in range(16):
                    p = (fila * 16 + y) * an + c * 16
                    o[dy * 16 + y][dx * 16:dx * 16 + 16] = q[p:p + 16]
        return b"".join(o)

    def test_la_ventana_es_la_del_mapa(self):
        """La ventana del juego (VRAM, pagina 0) contra lo montado con el mapa y las casillas del disco: 0 puntos distintos."""
        j = J.Juego(mando=True, nivel=5)
        j.sigue()
        j.sale()
        n = 0
        j.m.fija("UY", 1)
        for t in ("izquierda", "izquierda", "arriba", "arriba", "arriba", "derecha", "abajo"):
            j.anda(t)
            j.quieto()
            self.assertEqual(j.m.puntos(26, 26, 112, 112), self.casillas("campo", T.xy(j) - 0xD000, 50))
            n += 1
        for sitio, m in ((T.CUEVA1, "cueva1"), (T.CUEVA2, "cueva2"), (T.CUEVA3_E, "cueva3"), (T.CASTILLO, "castillo")):
            j, _ = T.en(sitio)
            b = bytearray(self.casillas(m, T.xy(j) - 0xD000, 25))
            a = j.m.puntos(26, 26, 112, 112)
            malos = sum(1 for x, y in zip(a, b) if x != y)
            self.assertEqual(malos, 0, m)
            n += 1
        self.assertEqual(n, 11)

    def test_un_monstruo_de_cada_sitio(self):
        """El dibujo de la pelea contra el del fichero."""
        for sitio, k, zona in ((T.CUEVA1, 2, "cueva1"), (T.CUEVA2, 4, "cueva2"), (T.CUEVA3_E, 3, "cueva3"), (T.CASTILLO, 2, "castillo")):
            j, _ = T.en(sitio)
            j.pelea(k)
            m = [x for x in F.monstruos() if x["zona"] == zona][k - 1]
            q, an, _ = F.pantalla(m["fichero"])
            al, y0 = (26, 68) if m["chico"] else (52, 55)
            d = b"".join(q[(m["y"] + y) * an + m["x"]:(m["y"] + y) * an + m["x"] + 48] for y in range(al))
            self.assertEqual(j.m.puntos(57, y0, 48, al)[48 * 8:], d[48 * 8:], m["nombre"])


if __name__ == "__main__":
    unittest.main()
