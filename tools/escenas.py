#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En casi todas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from imagenes import LISTA, LX, LY, bicho, casilla, sienta, solo  # noqa: E402

TOCADO = {}


def lista(g):
    """Que se vaya de la pantalla lo que habia antes"""
    P.vueltas(g, 3)
    P.cuadros(g, 2)
    return g


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0, portada=False):
        """El GIF cuenta en centesimas y un cuadro son dos. Con portada, la ultima imagen va tambien delante, un segundo"""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        d = [10 * (b - a) for a, b in zip(t, t[1:])]
        if portada:
            ims, d = [ims[-1]] + ims, [1000] + d
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=d, loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


def pasos(c, *p):
    """[(teclas, cuadros)]"""
    for t, n in p:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    g = P.Maquina().carga(0x0123)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0x0126)
    c.guarda(r, portada=True)
    P.BASE.clear()


@graba("creditos")
def creditos(r):
    g = P.creditos()
    c = Camara(g, cada=2)
    c.cuadros(700, 0x1728)
    c.guarda(r, portada=True)


@graba("menu")
def menu(r):
    c = Camara(P.menu(), cada=2)
    pasos(c, ((), 30), (("1",), 12), ((), 60), (("1",), 12), ((), 50), (("2",), 12), ((), 90))
    c.guarda(r)


# ---------------------------------------------------------------- un piloto: va a la bola mas cercana, solo con las teclas
PASO = {"Q": (-1, -1), "A": (1, 1), "O": (-1, 1), "P": (1, -1)}


def clase(g, x, y):
    return g.mem[0x3AEC + g.mem[0xA900 + (y % 56) * 64 + (x & 63)]] if 0 <= y < 2 * g.mem[0x3E90] else 0


def ruta(g, quiere=(2,)):
    """La tecla hacia la casilla de esa clase mas cercana"""
    x, y = P.w(g, P.X), P.w(g, P.Y)
    if x % 16 != 8 or y % 16 != 8:
        return None
    s = x >> 4, y >> 4
    va, visto = [(s, None)], {s}
    malos = set()
    for a, n in ((0x3E9C, 8), (0x3EBD, 8), (0x3F18, 9)):
        for k in range(g.mem[a]):
            q = a + 1 + n * k
            if not g.mem[q + 7]:
                u, v = P.w(g, q) >> 4, P.w(g, q + 2) >> 4
                malos |= {(u + i, v + j) for i in (-1, 0, 1) for j in (-1, 0, 1)}
    while va:
        (u, v), t = va.pop(0)
        if t and clase(g, u, v) in quiere:
            return t
        for q, (i, j) in PASO.items():
            z = u + i, v + j
            if z not in visto and clase(g, *z) in (1, 2, 3) and z not in malos:
                visto.add(z)
                va.append((z, t or q))
    return None


def pilota(c, cuadros, quiere=(2,)):
    t, fin, ve, k = "Q", c.k + cuadros, None, 0
    while c.k < fin:
        t = ruta(c.g, quiere) or t
        sitio = P.w(c.g, P.X), P.w(c.g, P.Y)
        k = k + 1 if sitio == ve else 0
        ve = sitio
        if k > 20:                                             # contra una pared: otra tecla
            t, k = "QPAO"["QPAO".index(t) - 1], 0
        c.g.pulsa(t)
        c.cuadros(1)
    c.g.pulsa()


def despeja(g, d, n=5):
    """Suelo sin nada en una linea que pasa por LX, LY"""
    for i in range(-n, n + 1):
        for x, y in ((LX + 16 * i, LY + 16 * i), (LX + 16 * i, LY - 16 * i)):
            if d == 2 or (d == 1) == (y > LY - 1):
                g.mem[casilla(x, y)] = 0
    return g


def pista(n=5, dx=0, dy=0):
    """El nivel 1 sin bichos, con dos pasillos despejados, y Mad Mix en uno"""
    g = solo(P.partida(1))
    sienta(g, LX + dx, LY + dy)
    return despeja(g, 2, n)


@graba("jugando")
def jugando(r):
    g = P.partida(1)
    c = Camara(lista(g), cada=2)
    pilota(c, 900)
    c.guarda(r)


@graba("poder", "se puso la bola gorda al lado y dos fantasmas en su camino")
def poder(r):
    g = pista(dx=-48, dy=-48)
    g.mem[casilla(LX - 16, LY - 16)] = 0x20
    bicho(g, "fantasma", LX + 40, LY + 40, 8), bicho(g, "fantasma", LX + 70, LY + 70, 8, 1)
    c = Camara(lista(g), cada=2)
    pasos(c, (("A",), 330), ((), 60))
    c.guarda(r)


@graba("asoma", "se pusieron cinco bolas enterradas")
def asoma(r):
    g = pista(dx=-40, dy=-40)
    for i in range(0, 5):
        g.mem[casilla(LX + 16 * i - 16, LY + 16 * i - 16)] = 0x22
    c = Camara(lista(g), cada=1)
    pasos(c, (("A",), 30), (("A", "espacio"), 12), (("A",), 120), (("A", "espacio"), 12), (("A",), 150))
    c.guarda(r)


@graba("entierra", "se solto al monstruo, y anda siempre recto")
def entierra(r):
    g = solo(P.partida(1))
    despeja(g, 2)
    for i in range(-5, 6):
        g.mem[casilla(LX + 16 * i, LY + 16 * i)] = 1
    sienta(g, LX + 16, LY - 16)
    g.mem[0x4E1F] = 0xC9
    bicho(g, "monstruo", LX - 24, LY - 24, 4)
    g.mem[0x3E9B] = 0
    c = Camara(lista(g), cada=1)
    c.cuadros(800)
    c.guarda(r)


@graba("planta", "se solto al vampiro en un pasillo ya comido, y anda siempre recto")
def planta(r):
    g = pista(dx=16, dy=-16)
    g.mem[0x4E1F] = 0xC9
    bicho(g, "vampiro", LX - 24, LY - 24, 4)
    g.mem[0x3E9B] = 0
    c = Camara(lista(g), cada=1)
    c.cuadros(800)
    c.guarda(r)


@graba("veneno", "se puso una bola mala en un pasillo ya comido")
def veneno(r):
    g = pista(dx=-56, dy=-56)
    g.mem[casilla(LX - 32, LY - 32)] = 0x21
    P.w(g, P.COMIDAS, 20)
    c = Camara(lista(g), cada=1)
    pasos(c, (("A",), 190), (("A", "espacio"), 12), (("A",), 60), (("Q",), 150))
    c.guarda(r)


@graba("cepo", "se puso un cepo en el pasillo")
def cepo(r):
    g = pista(dx=-40, dy=-40)
    g.mem[casilla(LX, LY)] = 0x2A
    c = Camara(lista(g), cada=1)
    pasos(c, (("A",), 106), ((), 20), (("espacio",), 12), ((), 40), (("espacio",), 12), ((), 40), (("A",), 90), (("espacio",), 12), ((), 90))
    c.guarda(r)


@graba("guante", "se puso una trampa en el pasillo")
def guante(r):
    g = pista(dx=-56, dy=-56)
    g.mem[casilla(LX, LY)] = 0x35
    c = Camara(lista(g), cada=1)
    pasos(c, (("A",), 160), ((), 110))
    c.guarda(r)


@graba("salta_la_trampa", "se puso una trampa en el pasillo")
def salta_la_trampa(r):
    g = pista(dx=-56, dy=-56)
    g.mem[casilla(LX, LY)] = 0x35
    c = Camara(lista(g), cada=1)
    pasos(c, (("A",), 100), (("A", "espacio"), 12), (("A",), 160))
    c.guarda(r)


@graba("rayas", "se pusieron las rayas en el pasillo")
def rayas(r):
    g = pista(dx=40, dy=-40)
    g.mem[casilla(LX, LY)] = 0x26
    c = Camara(lista(g), cada=1)
    pasos(c, (("O",), 330))
    c.guarda(r)


@graba("rodillo", "se puso a Mad Mix delante del rodillo, y un fantasma detras")
def rodillo(r):
    g = P.partida(3)
    solo(g)
    g.mem[0x3F3B] = 2
    x, y = P.w(g, 0x3F3C), P.w(g, 0x3F3E)
    sienta(g, x + 40, y + 40)
    c = Camara(lista(g), cada=1)
    pasos(c, (("Q",), 260), ((), 20), (("A",), 260))
    c.guarda(r)


@graba("rodillo_fantasma", "se puso un fantasma delante del rodillo")
def rodillo_fantasma(r):
    g = P.partida(3)
    solo(g)
    g.mem[0x3F3B] = 2
    x, y = P.w(g, 0x3F3C), P.w(g, 0x3F3E)
    sienta(g, x - 24, y - 24)
    bicho(g, "fantasma", x + 40, y + 40, 8)
    c = Camara(lista(g), cada=1)
    c.cuadros(230)
    c.guarda(r)


def piedra(g, x, y):
    g.mem[0x3F46] = 1
    P.w(g, 0x3F47, x), P.w(g, 0x3F49, y)
    g.mem[0x3F4B:0x3F4F] = bytes(4)


@graba("bola_de_piedra", "se pusieron la bola de piedra y dos fantasmas")
def bola_de_piedra(r):
    g = pista(dx=-56, dy=-56)
    piedra(g, LX - 16, LY - 16)
    bicho(g, "fantasma", LX + 60, LY + 60, 8), bicho(g, "vampiro", LX + 76, LY + 76, 8)
    c = Camara(lista(g), cada=1)
    pasos(c, (("A",), 100), ((), 140))
    c.guarda(r)


@graba("maceta", "se pusieron a Mad Mix y una maceta junto al pozo")
def maceta(r):
    g = solo(P.partida(1))
    x, y = P.w(g, 0x3F33), P.w(g, 0x3F35)
    sienta(g, x - 56, y - 56)
    g.mem[0x3F67] = 1
    P.w(g, 0x3F68, x - 32), P.w(g, 0x3F6A, y - 32)
    g.mem[0x3F6C:0x3F70] = bytes(4)
    bicho(g, "fantasma", x, y, 8)
    g.mem[0x3EA4] = 90
    c = Camara(lista(g), cada=1)
    pasos(c, (("A",), 140), (("Q",), 60), ((), 150))
    c.guarda(r)


@graba("prisa", "se dejo la cuenta en 29 bolas comidas")
def prisa(r):
    g = solo(P.partida(1))
    P.w(g, P.COMIDAS, 29)
    c = Camara(lista(g), cada=1)
    pilota(c, 60)
    for _ in range(330):                                       # detras de el
        x, y, u, v = P.w(g, P.X), P.w(g, P.Y), P.w(g, 0x51A2), P.w(g, 0x51A4)
        g.pulsa(*(("P" if v < y else "A") if u > x else ("Q" if v < y else "O") if u < x else ("A",)))
        c.cuadros(1)
    pilota(c, 200)
    c.guarda(r)


@graba("vida_extra", "se puso la pompa mas cerca y, a mitad, la prisa")
def vida_extra(r):
    g = pista(9, dx=-56, dy=-56)
    g.mem[0x3F2B] = 1
    P.w(g, 0x3F2C, LX - 24), P.w(g, 0x3F2E, LY - 24)
    P.w(g, 0x3F30, 350)
    c = Camara(lista(g), cada=1)
    for k in range(500):
        if k == 200:
            g.mem[P.DE_PRISA] = 200
        g.pulsa("A")
        c.cuadros(1)
        if g.mem[P.VIDAS] == 4:
            break
    g.mem[P.DE_PRISA] = 0
    g.pulsa()
    c.cuadros(70)
    c.guarda(r)


@graba("calavera", "se solto la calavera, y anda siempre recta")
def calavera(r):
    g = pista(dx=20, dy=20)
    bicho(g, "calavera", LX - 60, LY - 60, 4)
    g.mem[0x4E1F] = 0xC9
    c = Camara(lista(g), cada=1)
    c.cuadros(330)
    c.guarda(r)


@graba("momias", "se soltaron dos momias, una por cada lado, y andan siempre rectas")
def momias(r):
    g = pista()
    bicho(g, "momia", LX - 40, LY - 40, 4), bicho(g, "momia", LX + 40, LY + 40, 8, 1)
    g.mem[0x4E1F] = 0xC9
    c = Camara(lista(g), cada=1)
    c.cuadros(330)
    c.guarda(r)


@graba("muere", "se solto un fantasma, y anda siempre recto")
def muere(r):
    g = pista()
    bicho(g, "fantasma", LX + 50, LY + 50, 8)
    g.mem[0x4E1F] = 0xC9
    c = Camara(lista(g), cada=1)
    c.cuadros(330)
    c.guarda(r)


@graba("aplastado", "se puso una bola de piedra rodando")
def aplastado(r):
    g = pista()
    piedra(g, LX - 50, LY - 50)
    g.mem[0x3F4D] = 4
    P.w(g, 0x3F4B, 0x4EDF)
    c = Camara(lista(g), cada=1)
    c.cuadros(260)
    c.guarda(r)


@graba("acaba", "se dieron por comidas todas las bolas menos dos")
def acaba(r):
    g = solo(P.partida(1))
    P.w(g, P.COMIDAS, P.w(g, P.TOTAL) - 2)
    c = Camara(lista(g), cada=2)
    pilota(c, 130)
    pasos(c, ((), 60), (("espacio",), 12), ((), 90), (("espacio",), 12), ((), 120))
    c.guarda(r)


@graba("nivel_equivocado", "se empezo en el nivel 5, sin vidas de repuesto y con un fantasma al lado, que anda recto")
def nivel_equivocado(r):
    g = P.partida(5)
    solo(g)
    g.mem[P.VIDAS] = 0
    x, y = P.w(g, P.X), P.w(g, P.Y)
    bicho(g, "fantasma", x + 30, y + 30, 8)
    g.mem[0x4E1F] = 0xC9
    c = Camara(lista(g), cada=2)
    c.cuadros(420)
    for n in (90, 90, 160):
        pasos(c, (("espacio",), 12), ((), n))
    g.mem[0x4E1F] = 0x06
    c.guarda(r)


def por_nivel(n, cuadros=700):
    @graba("nivel_%d_jugado" % n, "se empezo directamente en ese nivel" if n > 1 else None)
    def _(r):
        c = Camara(lista(P.partida(n)), cada=2)
        pilota(c, cuadros, (2, 3))
        c.guarda(r)


for _n in range(2, 8):
    por_nivel(_n)


def main():
    d = sys.argv[1]
    os.makedirs(d, exist_ok=True)
    for n in sys.argv[2:] or ESCENAS:
        ESCENAS[n](os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main()
