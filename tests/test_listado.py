"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"cargador": 0xC350, "lector": 0x0100, "fad": 0x88B8, "topo": 0x88B8, "previo": 0x1000, "juego": 0x1060}
CODIGO = list(ORG)


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in CODIGO:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in CODIGO[1:]:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; MAD MIX 2 - MSX \(Topo Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def fichas(self):
        for g in range(3):
            t = F.CONJUNTOS + 9 * g
            for k in range(3):
                yield 3 * g + k + 1, F.w(t) + F.FILA_FICHA * k, F.w(t + 2)

    def test_los_laberintos(self):
        """Las bolas de cada uno, contadas en sus bloques"""
        sale = []
        for _n, a, bl in self.fichas():
            b, _fin = F.descomprime(F.w(a + 2))
            self.assertIn(len(b) - 32 * F.M[a + 1], range(-300, 33))                      # el nivel 1 trae una fila de mas
            b = b[:32 * F.M[a + 1]]
            sale.append(sum(F.M[F.CLASES + F.M[bl + 4 * v + k]] in (2, 5) for v in b for k in range(4) if F.M[bl + 4 * v + k] < 54))
        self.assertEqual(sale, [199, 285, 270, 151, 195, 204, 240, 214, 171])

    def test_los_bichos(self):
        sale = [[F.M[a + x - F.FICHA] for x, _n in F.BICHOS.values()] for _k, a, _b in self.fichas()]
        self.assertEqual(sale, [[3, 0, 2, 2, 0], [4, 1, 2, 3, 0], [2, 0, 1, 2, 1], [1, 1, 1, 2, 1], [2, 2, 2, 0, 2], [4, 0, 2, 3, 0], [3, 2, 1, 2, 1], [3, 4, 4, 0, 0], [4, 2, 2, 3, 2]])

    def test_el_mensaje_escondido(self):
        self.assertEqual(F.M[0x3E79:0x3E87], b"<=AQUI PILLIN ")

    def test_la_clave(self):
        p = crudo("previo")[0x3D9:0x3E9]
        t = ""
        for f, b in zip(p[::2], p[1::2]):
            t += "ABCDEFGHIJKLMNOPQRSTUVWXYZ"[(f - 0xF2) * 8 + [1, 2, 4, 8, 16, 32, 64, 128].index(b) - 6]
        self.assertEqual(t, "SPABILAO")

    def test_los_restos_del_juego_en_el_menu(self):
        p, j = crudo("previo"), crudo("juego")
        self.assertEqual(p[0x371E:0x39D0], j[0x371E - 0x60:0x39D0 - 0x60])
        self.assertEqual(p[0x516:0x600], j[0x4B6:0x5A0])

    def test_nadie_pone_el_1001(self):
        t = lee("src", "juego.asm") + lee("src", "previo.asm") + lee("src", "lector.asm")
        self.assertEqual(re.findall(r"ld \(01001h\)", t), [])


if __name__ == "__main__":
    unittest.main()
