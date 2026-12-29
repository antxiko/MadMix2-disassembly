"""Los niveles, las losetas y los dibujos, leidos de los ficheros de la cinta (work/juego.raw)."""
import os
import sys

try:
    import numpy as np
except ImportError:                                         # tests/test_listado.py se apania sin el
    np = None

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
RAIZ = os.path.dirname(AQUI)
ORG = 0x1060


def _mem():
    m = bytearray(65536)
    with open(os.path.join(RAIZ, "work", "juego.raw"), "rb") as f:
        d = f.read()
    m[ORG:ORG + len(d)] = d
    return bytes(m)


M = _mem()
CONJUNTOS, FICHA, FILA_FICHA = 0x66F6, 0x3E8F, 0xFD
CLASES, COLORES, FIGURAS = 0x3AEC, 0x6300, 0x653A
# en la ficha: donde empieza cada lista, y lo que mide cada uno
BICHOS = {"fantasma": (0x3E9C, 8), "planta": (0x3EBD, 8), "calavera": (0x3EDE, 8), "rayado": (0x3EFF, 8), "monstruo": (0x3F18, 9)}


def w(a):
    return M[a] | M[a + 1] << 8


def descomprime(a):
    """Los bytes tal cual; un cero y N son N ceros; dos ceros, el final. (los bloques, donde acaba)"""
    o = bytearray()
    while True:
        c = M[a]
        a += 1
        if c:
            o.append(c)
            continue
        n = M[a]
        a += 1
        if not n:
            return bytes(o), a
        o += bytes(n)


class Nivel:
    def __init__(self, n):
        self.n = n
        t = CONJUNTOS + 9 * ((n - 1) // 3)
        self.ficha = w(t) + FILA_FICHA * ((n - 1) % 3)
        self.bloques, self.losetas = w(t + 2), w(t + 4)
        self.color, self.filas, self.mapa = M[self.ficha], M[self.ficha + 1], w(self.ficha + 2)
        self.sale = self.punto(0x3E93)
        self.poder, self.vuelve, self.azar = (self.v(a) for a in (0x3E99, 0x3E9A, 0x3E9B))
        b, self.fin = descomprime(self.mapa)
        b = (b + bytes(self.filas * 32))[:self.filas * 32]
        c = np.zeros((self.filas * 2, 64), np.uint8)
        for k, v in enumerate(b):
            y, x = k // 32 * 2, k % 32 * 2
            c[y:y + 2, x:x + 2] = np.frombuffer(M[self.bloques + 4 * v:self.bloques + 4 * v + 4], np.uint8).reshape(2, 2)
        self.casillas = c
        self.clases = np.frombuffer(M[CLASES:CLASES + 54], np.uint8)[np.minimum(c, 53)]

    def v(self, a):
        return M[self.ficha + a - FICHA]

    def punto(self, a):
        return self.v(a) | self.v(a + 1) << 8, self.v(a + 2) | self.v(a + 3) << 8

    def lista(self, a, largo):
        return [(self.punto(a + 1 + largo * k), [self.v(a + 1 + largo * k + j) for j in range(4, largo)]) for k in range(self.v(a))]

    def bolas(self):
        return int(np.isin(self.clases, (2, 5)).sum())

    def bichos(self):
        return {k: self.lista(a, n) for k, (a, n) in BICHOS.items()}


def loseta(ti, n):
    return np.unpackbits(np.frombuffer(M[ti + 64 * n:ti + 64 * n + 64], np.uint8)).reshape(16, 32)


def figura(n):
    """(mascara, dibujo) de alto por 24; en la mascara, 1 es que se ve el fondo"""
    h, a = M[FIGURAS + 4 * n], w(FIGURAS + 4 * n + 2)
    d = np.frombuffer(M[a:a + 6 * h], np.uint8).reshape(h, 3, 2)
    return np.unpackbits(d[:, :, 0], axis=1), np.unpackbits(d[:, :, 1], axis=1)


def color(c):
    """Los dos colores del MSX: la tinta y el papel"""
    v = M[COLORES + (c & 127)]
    return v >> 4, v & 15


class Lienzo:
    def __init__(self, n):
        self.nivel = n
        c = n.casillas
        self.p = np.zeros((c.shape[0] * 16, c.shape[1] * 32), np.uint8)
        T = {v: loseta(n.losetas, int(v)) for v in np.unique(c)}
        for (y, x), v in np.ndenumerate(c):
            self.p[16 * y:16 * y + 16, 32 * x:32 * x + 32] = T[v]
        self.solo = self.p.copy()

    def pon(self, f, x, y, espejo=False, dx=0, dy=0):
        """Una figura con el pie en ese punto del mundo: su centro, 2 * X, y su linea 16, Y"""
        m, d = figura(f)
        if espejo:
            m, d = m[:, ::-1], d[:, ::-1]
        X, Y = 2 * x - 12 + dx, y - 16 + dy
        z = self.p[Y:Y + len(m), X:X + 24]
        z[:] = z & m | d

    def recorta(self):
        """Sin lo negro de alrededor"""
        hay = self.solo == 0
        f, c = np.where(hay.any(1))[0], np.where(hay.any(0))[0]
        self.x0, self.y0 = max(0, c[0] - 8), max(0, f[0] - 8)
        return self.p[self.y0:f[-1] + 9, self.x0:c[-1] + 9]

    def pinta(self, r=None):
        t, p = color(self.nivel.color)
        r = self.recorta() if r is None else r
        return np.where(r, t, p).astype(np.uint8)
