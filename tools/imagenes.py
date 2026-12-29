#!/usr/bin/env python3
"""Las imagenes quietas: los nueve laberintos, enteros y desde los datos; y las pantallas, los bichos y las piezas, pintados por el propio juego.
Uso: imagenes.py carpeta"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402

LISTA = {"fantasma": 0x3E9C, "vampiro": 0x3EBD, "calavera": 0x3EDE, "momia": 0x3EFF, "monstruo": 0x3F18}
TODAS = (0x3E9C, 0x3EBD, 0x3EDE, 0x3EFF, 0x3F18, 0x3F2B, 0x3F3B, 0x3F46, 0x3F67)
LX, LY = 552, 344                                            # el centro de una casilla del nivel 1


def solo(g):
    """Sin ningun bicho"""
    for a in TODAS:
        g.mem[a] = 0
    return g


def casilla(x, y):
    return 0xA900 + (y >> 4) * 64 + (x >> 4 & 63)


def sienta(g, x, y):
    P.w(g, P.X, x), P.w(g, P.Y, y)
    g.mem[0x3F8C] = 15


def bicho(g, q, x, y, d, k=0):
    """Uno de esos, ahi y andando hacia d; k, el segundo o el tercero de su lista"""
    a = LISTA[q]
    n = 9 if q == "monstruo" else 8
    g.mem[a] = max(g.mem[a], k + 1)
    a += 1 + n * k
    P.w(g, a, x), P.w(g, a + 2, y)
    g.mem[a + 4:a + n] = [0, 0, d, 0, 0][:n - 4]


def liso(g):
    """El suelo, en blanco: una loseta sin lineas en todas partes"""
    g.mem[0xA900:0xB700] = [0x2D] * 0xE00
    t = P.w(g, 0x67C6) + 64 * 0x2D
    g.mem[t:t + 64] = bytes(64)
    t = 0xCB39 + 80 * 0x2D
    g.mem[t:t + 80] = bytes(80)


def recorte(g, x0=33, y0=18, x1=223, y1=156):
    return g.indices()[y0:y1, x0:x1]


def aprieta(i, papel, margen=3):
    f, c = np.where((i != papel).any(1))[0], np.where((i != papel).any(0))[0]
    return i[max(0, f[0] - margen):f[-1] + margen + 1, max(0, c[0] - margen):c[-1] + margen + 1]


def tira(imgs, papel, hueco=6):
    h = max(len(i) for i in imgs)
    o = []
    for i in imgs:
        z = np.full((h, i.shape[1] + hueco), papel, np.uint8)
        z[h - len(i):, :i.shape[1]] = i
        o.append(z)
    return np.hstack(o)[:, :-hueco]


def guarda(d, nombre, i, escala=1):
    pantalla.a_imagen(i, escala).save(os.path.join(d, nombre + ".png"), optimize=True)


def pantallas(d):
    P.BASE.clear()
    g = P.Maquina().carga(0x0113)
    guarda(d, "anuncio", g.indices(), 2)
    P.BASE.clear()
    g = P.menu()
    g.pulsa("0")
    g.hasta_pc(0x178C)
    g.pulsa()
    g.sigue(0x17A1)
    P.cuadros(g, 2)
    guarda(d, "mientras_carga", g.indices(), 2)


def quieto(g, n=4):
    P.vueltas(g, n)
    P.cuadros(g, 1)
    return recorte(g)


def personajes(d):
    papel = 15
    for q in LISTA:
        o = []
        for dr in (4, 8, 1, 2):
            g = solo(P.partida(1))
            liso(g)
            sienta(g, LX - 200, LY)
            sx, sy = {1: (1, -1), 2: (-1, 1), 4: (1, 1), 8: (-1, -1)}[dr]
            bicho(g, q, LX - 200 + 30 * sx, LY + 30 * sy, dr)
            g.mem[0x4E1F] = 0xC9                                 # que no elija otro rumbo
            i = foto_de(g, q)
            o.append(i)
        guarda(d, q, tira(o, papel), 3)


def foto_de(g, q):
    """Se quita a Mad Mix del medio: su rutina de pintar, un ret"""
    g.mem[0x3B59] = 0xC9
    return aprieta(quieto(g, 6), 15)


def madmix(d):
    """Seis gestos y cuatro direcciones"""
    F_ = []
    for gesto in (0, 1, 4):
        fila = []
        for dr in (4, 2, 8, 1):
            g = solo(P.partida(1))
            liso(g)
            sienta(g, LX - 200, LY)
            if gesto == 1:
                P.w(g, P.PODER, 500)
            if gesto == 4:
                g.mem[P.VENENO] = 200
            g.pulsa({4: "A", 8: "Q", 1: "P", 2: "O"}[dr])
            i = quieto(g, 7)
            g.pulsa()
            fila.append(aprieta(i, 15))
        F_.append(fila)
    for n, fila in zip(("mad_mix", "con_poder", "envenenado"), F_):
        guarda(d, n, tira(fila, 15), 3)


def loseta(n, grupo=0x67CB, c=0x78):
    t, p = F.color(c)
    return np.where(F.loseta(grupo, n), t, p).astype(np.uint8)


PIEZAS = {"bola": 1, "bola_gorda": 0x20, "bola_mala": 0x21, "bola_enterrada": 0x22, "bola_que_asoma": 0x25, "rayas": 0x26, "cepo": 0x2A, "trampa": 0x35}


FIGURAS = {"bola_de_piedra": ((0x20, 0, 0),), "maceta": ((0x2E, 0, 0),), "pompa": ((0x21, 0, 0),), "rodillo": ((0x1B, 0, 0), (0x1C, 16, 0)), "el_de_la_prisa": ((0x28, 0, 0), (0x2B, 0, 8)), "el_guante": ((0x31, 0, 20), (0x30, 0, 0))}


def figura(partes):
    """Una figura de la cinta, o varias juntas, sobre blanco"""
    p = np.ones((60, 60), np.uint8) * 2
    for f, x, y in partes:
        m, d = F.figura(f)
        z = p[y + 4:y + 4 + len(m), x + 4:x + 28]
        z[:] = np.where(d, 1, np.where(m, z, 0))
    return aprieta(np.array([15, 1, 15], np.uint8)[p], 15)


def monta_mapa(n):
    v = F.Nivel(n)
    z = F.Lienzo(v)
    for (x, y), _r in v.lista(0x3F3B, 4):
        z.pon(0x1B, x - 4, y, dy=-2), z.pon(0x1C, x + 4, y, dy=-2)
    for (x, y), _r in v.lista(0x3F46, 8):
        z.pon(0x20, x, y, dy=6)
    for (x, y), _r in v.lista(0x3F67, 8):
        z.pon(0x2E, x, y)
    S = {"fantasma": ((0x3E, 0), (0x40, 16)), "planta": ((0x32, 16), (0x38, 0)), "calavera": ((0x4F, 4), (0x51, 12)), "rayado": ((0x67, 0),), "monstruo": ((0x59, -8),)}
    for q, L in v.bichos().items():
        for (x, y), r in L:
            if r[3] <= 1:
                for f, dy in S[q]:
                    z.pon(f, x, y, dy=dy)
    x, y = v.sale
    z.pon(0x02, x, y), z.pon(0x14, x, y, dy=20)
    if v.v(0x3F2B):
        x, y = v.punto(0x3F2C)
        z.pon(0x21, x, y)
    if n == 4:                                              # da la vuelta por los lados: se corta donde no hay nada
        z.p, z.solo = (np.roll(q, -10 * 32, axis=1) for q in (z.p, z.solo))
    return z


def mapas(d):
    from PIL import Image
    for n in range(1, 10):
        i = pantalla.a_imagen(monta_mapa(n).pinta())
        i.save(os.path.join(d, "nivel_%d.png" % n), optimize=True)
        w = 760
        i.convert("RGB").resize((w, i.height * w // i.width), Image.LANCZOS).quantize(48).save(os.path.join(d, "nivel_%d_peq.png" % n), optimize=True)


def main():
    d = sys.argv[1]
    os.makedirs(d, exist_ok=True)
    pantallas(d)
    mapas(d)
    personajes(d)
    madmix(d)
    for q, n in PIEZAS.items():
        guarda(d, q, loseta(n), 3)
    for q, p in FIGURAS.items():
        guarda(d, q, figura(p), 3)


if __name__ == "__main__":
    main()
