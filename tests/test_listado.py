"""Lo que se comprueba sin PIL ni numpy: el disco, los listados, las notas y lo que la web dice de los datos."""
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import flujo  # noqa: E402
import formatos as F  # noqa: E402
import monta as M  # noqa: E402
import programa as P  # noqa: E402
import textos as T  # noqa: E402


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class ElDisco(unittest.TestCase):
    def setUp(self):
        self.d = D.abre()

    def test_los_ficheros_van_seguidos(self):
        for n, largo, cad, _ in self.d.fichas:
            self.assertEqual(cad, list(range(cad[0], cad[0] + len(cad))), n)

    def test_cuarenta_y_cinco_ficheros_y_nada_borrado(self):
        self.assertEqual((len(self.d.fichas), self.d.borrados), (45, []))

    def test_lo_libre_esta_sin_usar(self):
        self.assertTrue(all(set(b) == {0xE5} for _, b in self.d.libres()))

    def test_las_dos_fat_son_iguales(self):
        self.assertEqual(self.d.b[0x200:0x800], self.d.b[0x800:0xE00])

    def test_no_nombra_a_compile(self):
        self.assertNotIn(b"COMPILE", self.d.b.upper())
        self.assertEqual(self.d.b.count(b"KEMSX"), 6)


class Basic(unittest.TestCase):
    def test_el_texto_vuelve_a_dar_los_bytes(self):
        for p, f in P.FICHERO.items():
            self.assertEqual(B.programa(lee("src", f + ".bas")), B.leido(p), p)

    def test_cada_linea_y_cada_variable_explicada(self):
        for p in B.PROGRAMAS:
            for _, n, _ in P.lineas(p):
                self.assertTrue(P.explica(p, n), (p, n))
            for v in P.usadas(p):
                self.assertTrue(P.variable(p, v), (p, v))

    def test_cada_salto_cae_en_una_linea(self):
        for p in B.PROGRAMAS:
            ls = P.lineas(p)
            ns = {n for _, n, _ in ls}
            for _, n, b in ls:
                for _, q in flujo.destinos(b):
                    self.assertTrue(q == 0 or q in ns, (p, n, q))

    def test_el_cofre_vacio_del_castillo_no_se_llega_a_decir(self):
        self.assertIn(1990, flujo.alcanza("CASTLE.BAS")[1])
        self.assertTrue(F.linea("CASTLE.BAS", 1940).endswith("THEN NEXT ELSE"))

    def test_a_la_cueva_oscura_le_falta_un_next(self):
        self.assertEqual(F.linea("CAVE3.BAS", 1090), "RESTORE 2600:FOR I=1 TO Q:READ A")
        self.assertEqual(F.linea("LAND.BAS", 990), "RESTORE 2380:FOR I=1 TO Q:READ A:NEXT")

    def test_en_el_castillo_no_se_divide_por_diez(self):
        self.assertEqual(F.linea("CASTLE.BAS", 3905), "A=INT(RND(1)*5+10):A(8)=INT(A(8)*A)")
        self.assertEqual(F.linea("LAND.BAS", 3245), "A=INT(RND(1)*5+10)/10:A(8)=INT(A(8)*A)")

    def test_la_cuenta_de_los_niveles(self):
        self.assertIn("I^2*1.2+1", F.linea("LAND.BAS", 3310))
        self.assertIn("I^2*1.2+1", F.linea("MATI1.BAS", 1420))
        self.assertIn("I^2*1.4+4", F.linea("CASTLE.BAS", 3980))

    def test_los_creditos(self):
        t = " ".join(F.linea("END.BAS", n) for n in range(510, 660, 10))
        for x in ("GAME DESIGN,KEMSX", "SCENARIO,KEMSX", "PROGRAM,K.HIRA", "MONSTER DESIGN,D.WAKAMIYA", "MUSIC,Y.SIMOGOUCHI"):
            self.assertIn(x, t)


class Datos(unittest.TestCase):
    def test_cuarenta_monstruos_y_veintinueve_subidas(self):
        self.assertEqual((len(F.monstruos()), len(F.niveles())), (40, 29))

    def test_los_mapas(self):
        self.assertEqual({m: (F.mapa(m)[1], F.mapa(m)[2]) for m in F.MAPAS}, {"campo": (50, 1), "cueva1": (25, 2), "cueva2": (25, 3), "cueva3": (25, 4), "castillo": (25, 4)})

    def test_los_sitios_del_campo(self):
        b = F.mapa("campo")[0]
        self.assertEqual([b[x - 0xD000] for x in (0xD85E, 0xD464, 0xD329, 0xD808, 0xD186, 0xD1D5, 0xD1DD, 0xD169)], [8, 8, 8, 7, 7, 7, 7, 9])

    def test_todos_los_textos_traducidos(self):
        t = {x[2] for x in T.textos()}
        self.assertEqual(t, set(T.traducciones()))
        self.assertEqual(len(t), 292)

    def test_las_musicas_y_los_ruidos_que_pide_el_juego(self):
        n = set()
        for p in B.JUEGO:
            for _, _, b in P.lineas(p):
                n |= {int(x) for x in re.findall(r"_SOUT\((\d+)\)", B.texto(b)) if not B.texto(b).startswith("'")}
        self.assertEqual(n, set(range(1, 9)) | set(range(16, 26)))


class Codigo(unittest.TestCase):
    def test_minimo_cuarenta_por_ciento_y_ninguna_floja(self):
        for m in M.CODIGO:
            s = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True).stdout
            self.assertGreaterEqual(float(re.search(r"([\d.]+) %\s*$", s)[1]), 40, m)
            self.assertIn(" 0 rutinas por debajo", s, m)

    def test_ninguna_partida_ajena_en_los_listados(self):
        """El nombre que alguien tecleo en RPG1.DAT no se publica."""
        x = D.lee("RPG1.DAT").split(b"\r")[0]
        nombre = B.letras(x)
        for c in ("src", "docs", "tools"):
            for r, _, fs in os.walk(os.path.join(RAIZ, c)):
                for f in fs:
                    if f.endswith((".asm", ".bas", ".md", ".html", ".py", ".tsv", ".notes")):
                        t = lee(r, f)
                        self.assertNotIn(nombre, t, f)
                        self.assertNotIn(B.junta(nombre), t, f)


if __name__ == "__main__":
    unittest.main()
