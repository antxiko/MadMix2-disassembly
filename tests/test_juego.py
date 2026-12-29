"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
import sonidos as S  # noqa: E402
from imagenes import LX, LY, bicho, casilla, sienta, solo  # noqa: E402

MUERTE, DE_QUE = 0x3FAD, 0x3FAE


def corre(g, n, *t):
    """n vueltas con esas teclas, o hasta que muera; dice si ha muerto"""
    g.pulsa(*t)
    for _ in range(n):
        P.vueltas(g)
        if g.mem[MUERTE] > 1:
            g.pulsa()
            return True
    g.pulsa()
    return False


def espera(g):
    """Hasta que el juego pida que se pulse algo"""
    for _ in range(1500):
        P.cuadros(g, 1)
        if 0x5800 <= g.pc < 0x580E:
            return
    raise AssertionError("no pide nada")


def pulsa(g):
    g.pulsa("espacio")
    P.cuadros(g, 8)
    g.pulsa()
    P.cuadros(g, 8)


def acaba_la_partida(g):
    """Muere con la ultima vida, y empieza otra"""
    solo(g)
    g.mem[P.VIDAS] = 0
    P.vueltas(g)
    bicho(g, "fantasma", P.w(g, P.X), P.w(g, P.Y), 1)
    for _ in range(4):                                       # GAME OVER, PRESS FIRE, STAGE y READY
        espera(g)
        pulsa(g)
    g.hasta_pc(P.VUELTA)


def acaba_el_nivel(g):
    solo(g)
    P.w(g, P.COMIDAS, P.w(g, P.TOTAL))
    for _ in range(3):
        espera(g)
        pulsa(g)
    g.hasta_pc(P.VUELTA)


def laberinto(g):
    return next(k for k in range(1, 10) if F.Nivel(k).mapa == P.w(g, 0x3E91))


class Niveles(unittest.TestCase):
    def test_las_bolas(self):
        for n in range(1, 10):
            self.assertEqual(P.w(P.partida(n), P.TOTAL), F.Nivel(n).bolas(), n)

    def test_el_dibujo_del_laberinto_es_el_del_juego(self):
        """Las casillas que monta el juego en la memoria, y las nuestras"""
        for n in range(1, 10):
            v, g = F.Nivel(n), P.partida(n)
            self.assertEqual(bytes(g.mem[0xA900:0xA900 + v.casillas.size]), v.casillas.tobytes(), n)

    def test_tras_el_nueve_el_uno(self):
        g, sale = P.partida(8), []
        for _ in range(3):
            acaba_el_nivel(g)
            sale.append((g.mem[P.NIVEL] + 1, laberinto(g)))
        self.assertEqual(sale, [(9, 9), (1, 1), (2, 2)])

    def test_el_nivel_equivocado(self):
        for n, sale in ((3, 1), (5, 4), (8, 7)):
            g = P.partida(n)
            acaba_la_partida(g)
            self.assertEqual((g.mem[P.NIVEL] + 1, laberinto(g)), (1, sale), n)

    def test_con_un_uno_en_1001_se_sigue(self):
        for v in (0, 1):
            g = P.partida(3)
            g.mem[0x1001] = v
            acaba_el_nivel(g)
            acaba_la_partida(g)
            self.assertEqual((g.mem[P.NIVEL] + 1, laberinto(g)), (4, 4) if v else (1, 4))


class Trucos(unittest.TestCase):
    def test_la_clave(self):
        for t, sale in (("SPABILAO", 0x56), ("SPABILAE", 0)):
            g = P.creditos()
            P.cuadros(g, 20)
            for k in t:
                g.pulsa(k)
                P.cuadros(g, 8)
                g.pulsa()
                P.cuadros(g, 8)
            P.cuadros(g, 60)
            self.assertEqual(g.mem[P.SIN_GASTAR], sale, t)

    def test_no_gasta_vidas(self):
        for v, sale in ((0, 2), (0x56, 3)):
            g = solo(P.partida(1))
            g.mem[P.SIN_GASTAR] = v
            bicho(g, "fantasma", P.w(g, P.X), P.w(g, P.Y), 1)
            espera(g)
            self.assertEqual(g.mem[P.VIDAS], sale)

    def test_cuanto_mas_juegas_mas_dura_el_poder(self):
        g, sale = P.partida(1), []
        for k in range(23):
            solo(g)
            sienta(g, LX, LY)
            g.mem[casilla(LX, LY)] = 0x20
            P.vueltas(g, 2)
            sale.append(P.w(g, P.PODER) + 1)
            P.w(g, P.PODER, 0)
            acaba_la_partida(g)
        self.assertEqual(sale, [210] + [210 + 8 * k for k in range(20)] + [690, 690])

    def test_la_cuenta_vuelve_a_cero_en_el_4(self):
        for n, sale in ((2, 5), (3, 0)):
            g = P.partida(n)
            g.mem[0x67CA] = 5
            acaba_el_nivel(g)
            self.assertEqual((g.mem[P.NIVEL] + 1, g.mem[0x67CA]), (n + 1, sale))

    def test_la_v_quita_la_musica(self):
        g = P.partida(1)
        for sale in (1, 0):
            P.toca(g, "V", n=10, luego=40)
            self.assertEqual(g.mem[0xA790], sale)


class Bichos(unittest.TestCase):
    def test_quien_mata(self):
        for q, mata in (("fantasma", True), ("vampiro", True), ("calavera", False), ("momia", False), ("monstruo", True)):
            g = E.pista()
            bicho(g, q, LX + 30, LY + 30, 8)
            g.mem[0x4E1F] = 0xC9
            self.assertEqual(corre(g, 40), mata, q)

    def test_entre_dos_momias(self):
        g = E.pista()
        bicho(g, "momia", LX - 30, LY - 30, 4), bicho(g, "momia", LX + 30, LY + 30, 8, 1)
        g.mem[0x4E1F] = 0xC9
        self.assertTrue(corre(g, 40))

    def test_con_poder(self):
        """Los puntos salen al reventar; al monstruo no le hace nada"""
        for q, puntos in (("fantasma", 0), ("vampiro", 4), ("calavera", 8), ("momia", 8), ("monstruo", 0)):
            g = E.pista()
            P.w(g, P.PODER, 300)
            bicho(g, q, LX + 30, LY + 30, 8)
            g.mem[0x4E1F] = 0xC9
            self.assertFalse(corre(g, 45), q)
            self.assertEqual(P.w(g, P.PUNTOS), puntos, q)
            self.assertEqual(P.w(g, {"fantasma": 0x3E9D, "vampiro": 0x3EBE, "calavera": 0x3EDF, "momia": 0x3F00, "monstruo": 0x3F19}[q]) != 544, q == "monstruo", q)

    def test_la_bola_de_piedra(self):
        for q, puntos in (("fantasma", 10), ("vampiro", 8), ("calavera", 5), ("momia", 10), ("monstruo", 0)):
            g = E.pista(dx=-60, dy=-60)
            E.piedra(g, LX, LY)
            g.mem[0x3F4D] = 4
            P.w(g, 0x3F4B, 0x4EDF)
            bicho(g, q, LX + 30, LY + 30, 8)
            corre(g, 30)
            self.assertEqual(P.w(g, P.PUNTOS), puntos, q)
        for rueda in (0, 8):                                                                # y a ti
            g = E.pista()
            E.piedra(g, LX + 30, LY + 30)
            g.mem[0x3F4D] = rueda
            P.w(g, 0x3F4B, 0x4EDF)
            self.assertEqual(corre(g, 30), rueda > 0)

    def test_la_maceta_tapa_el_pozo(self):
        for hay in (0, 1):
            g = solo(P.partida(1))
            x, y = P.w(g, 0x3F33), P.w(g, 0x3F35)
            g.mem[0x3F67] = hay
            P.w(g, 0x3F68, x), P.w(g, 0x3F6A, y)
            g.mem[0x3F6C:0x3F70] = bytes(4)
            bicho(g, "fantasma", x, y, 8)
            g.mem[0x3EA4] = 60
            P.vueltas(g, 70)
            self.assertEqual(g.mem[0x3EA4] > 0, hay == 1)

    def test_el_rodillo(self):
        """Mad Mix pasa; un fantasma, no; el monstruo, saltando"""
        g = solo(P.partida(3))
        g.mem[0x3F3B] = 2
        x, y = P.w(g, 0x3F3C), P.w(g, 0x3F3E)
        sienta(g, x + 24, y + 24)
        corre(g, 24, "Q")
        self.assertLess(P.w(g, P.X), x)
        for q, a, pasa in (("fantasma", 0x3E9D, False), ("monstruo", 0x3F19, True)):
            g = solo(P.partida(3))
            g.mem[0x3F3B] = 2
            sienta(g, x + 100, y + 100)
            bicho(g, q, x + 34, y + 34, 8)
            v = []
            for _ in range(40):
                P.vueltas(g)
                v.append(P.w(g, a))
            self.assertEqual(min(v) < x, pasa, q)

    def test_bichos_que_nacen_fuera(self):
        """Los que empiezan donde no hay suelo: niveles 6, 8 y 9"""
        sale = []
        for n in range(1, 10):
            v = F.Nivel(n)
            for q, L in v.bichos().items():
                for (x, y), _r in L:
                    if not any(v.clases[(y + d >> 4) % len(v.clases), x + e >> 4 & 63] for d, e in ((0, 0), (8, 8), (-1, -1), (-1, 0), (0, -1))):
                        sale.append((n, q))
        self.assertEqual(sale, [(1, "rayado"), (6, "fantasma"), (8, "planta"), (9, "calavera"), (9, "rayado")])


class Suelo(unittest.TestCase):
    def test_las_enterradas(self):
        for salta in (0, 1):
            g = E.pista()
            g.mem[casilla(LX, LY)] = 0x22
            corre(g, 3)
            corre(g, 2, *(("espacio",) if salta else ()))
            corre(g, 30)
            self.assertEqual((P.w(g, P.COMIDAS), P.w(g, P.PUNTOS)), (1, 5) if salta else (0, 0))

    def test_la_bola_mala(self):
        for hay in (0, 1):
            g = E.pista(dx=-56, dy=-56)
            if hay:
                g.mem[casilla(LX - 32, LY - 32)] = 0x21
            P.w(g, P.COMIDAS, 20)
            corre(g, 50, "A")
            (self.assertLess if hay else self.assertEqual)(P.w(g, P.COMIDAS), 20)
            self.assertEqual(g.mem[P.VENENO] > 0, hay == 1)

    def test_el_cepo(self):
        alto = []
        for t in (0, 0x2A):
            g = E.pista()
            g.mem[casilla(LX, LY)] = t
            P.vueltas(g, 3)
            g.pulsa("espacio")
            v = []
            for _ in range(12):
                P.vueltas(g)
                v.append(-g.mem[P.ALTURA] & 255)
            alto.append(max(v))
        self.assertEqual(alto, [27, 4])

    def test_la_trampa(self):
        for salta in (0, 1):
            g = E.pista(dx=-32, dy=-32)
            g.mem[casilla(LX, LY)] = 0x35
            muere = corre(g, 6, "A") or corre(g, 2, *(("A", "espacio") if salta else ("A",))) or corre(g, 30, "A")
            self.assertEqual(muere, not salta)

    def test_las_rayas(self):
        """0x26 echa hacia arriba a la derecha y 0x29 hacia abajo a la izquierda"""
        for t, tecla, pasa in ((0x26, "O", False), (0x26, "P", True), (0x26, "Q", True), (0x26, "A", True), (0x29, "P", False), (0x29, "O", True), (0x29, "A", True)):
            i, j = E.PASO[tecla]
            g = E.pista(dx=-16 * i, dy=-16 * j)
            g.mem[casilla(LX, LY)] = t
            corre(g, 9, tecla)
            corre(g, 6, tecla)
            self.assertEqual((P.w(g, P.X) - LX) * i > 0, pasa, (t, tecla))

    def test_el_de_la_prisa(self):
        for comidas in (20, 29):
            g = solo(P.partida(1))
            P.w(g, P.COMIDAS, comidas)
            corre(g, 6, "A")
            self.assertEqual(g.mem[0x3FB5] > 0, comidas == 29)
        for prisa in (0, 100):
            g = E.pista(dx=-32, dy=-32)
            g.mem[P.DE_PRISA] = prisa
            corre(g, 6, "A")
            self.assertEqual(P.w(g, P.X) - LX + 32, 8 * 6 if prisa else 12)

    def test_la_vida_extra(self):
        """Con rozarla echa a correr; hay que ponerse justo encima"""
        for lejos, sale in ((8, (2, 2)), (0, (3, 0))):
            g = E.pista(9)
            g.mem[P.VIDAS] = 2
            g.mem[0x3F2B] = 1
            P.w(g, 0x3F2C, LX + lejos), P.w(g, 0x3F2E, LY + lejos), P.w(g, 0x3F30, 350)
            g.mem[P.DIRECCION] = 4
            P.vueltas(g, 4)
            self.assertEqual((g.mem[P.VIDAS], g.mem[0x3F2B]), sale)

    def test_no_mas_de_cuatro(self):
        for v in (3, 4):
            g = E.pista(9)
            g.mem[P.VIDAS] = v
            g.mem[0x3F2B] = 1
            P.w(g, 0x3F2C, LX), P.w(g, 0x3F2E, LY), P.w(g, 0x3F30, 350)
            P.vueltas(g, 4)
            self.assertEqual(g.mem[P.VIDAS], 4)


class Sonido(unittest.TestCase):
    def test_la_vuelta_de_cada_voz(self):
        for v in S.MUSICA:
            o, w = S.musica([v])
            self.assertEqual(len(o) - w, 7104)
        o, w = S.musica(S.MUSICA)
        self.assertEqual(len(o) - w, 7104)


if __name__ == "__main__":
    unittest.main()
