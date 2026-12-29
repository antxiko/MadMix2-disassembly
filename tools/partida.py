"""El juego en el emulador: los creditos, el menu, y cada nivel en su salida."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

BASE = {}
VUELTA = 0x3886                                                                            # la vuelta de la partida
VIDAS, PUNTOS, PRIMERO, NIVEL, COMIDAS, TOTAL = 0x3E78, 0x3E87, 0x3E89, 0x3E8A, 0x3E8B, 0x3E8D
X, Y, PODER, VENENO, DE_PRISA = 0x3E93, 0x3E95, 0x3FA5, 0x3FB4, 0x3FA7
DIRECCION, ALTURA, SALTO, GOLPE, MUERTE = 0x3F92, 0x3F93, 0x3FA1, 0x3FAC, 0x3FAD
SIN_GASTAR = 0x1002                                                                        # lo que deja puesto la clave


def cuadros(g, n, *pcs):
    for _ in range(n):
        p = g.un_cuadro(*pcs)
        if p is not None and p in pcs:
            return p
    return None


def toca(g, *t, n=12, luego=30):
    g.pulsa(*t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, luego)


def pon(k):
    g = BASE["g"].vuelve(BASE[k][0])
    g.cinta, g.bloque, g.leidos = BASE[k][1:]
    g.pulsa()
    return g


def guarda(g, k):
    BASE["g"] = g
    BASE[k] = g.guarda(), g.cinta, g.bloque, g.leidos


def creditos():
    if "creditos" not in BASE:
        g = Maquina().carga(0x1060)
        g.hasta_pc(0x16E4)
        guarda(g, "creditos")
    return pon("creditos")


def menu():
    if "menu" not in BASE:
        g = creditos()
        for _ in range(12):
            g.pulsa("espacio")
            if cuadros(g, 15, 0x1728) == 0x1728:
                break
            g.pulsa()
            if cuadros(g, 15, 0x1728) == 0x1728:
                break
        g.pulsa()
        cuadros(g, 60)
        guarda(g, "menu")
    return pon("menu")


def juego():
    """El juego recien cargado: PRESS FIRE TO START"""
    if "juego" not in BASE:
        g = menu()
        g.pulsa("0")
        g.hasta_pc(0x178C)
        g.pulsa()
        g.sigue(0x37E3)
        cuadros(g, 90)
        guarda(g, "juego")
    return pon("juego")


def w(g, a, v=None):
    if v is None:
        return g.mem[a] | g.mem[a + 1] << 8
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8


def partida(n=1):
    """El nivel n, en su salida; para el 2 y siguientes se escribe en la memoria por cual se empieza"""
    if ("p", n) not in BASE:
        g = juego()
        g.mem[PRIMERO] = n - 1
        t = 0x66F6 + 9 * ((n - 1) // 3)
        g.mem[0x67C2:0x67CB] = g.mem[t:t + 9]                 # el conjunto de losetas, bloques y niveles, como lo pone 0x66DE
        toca(g, "espacio", n=10, luego=60)                    # STAGE n
        g.mem[PRIMERO] = 0                                    # como si se hubiera llegado jugando
        g.pulsa("espacio")
        cuadros(g, 10)
        g.pulsa()
        cuadros(g, 200)                                       # READY
        g.pulsa("espacio")
        cuadros(g, 10)
        g.pulsa()
        g.hasta_pc(VUELTA)
        guarda(g, ("p", n))
    return pon(("p", n))


def vueltas(g, n=1):
    for _ in range(n):
        g.hasta_pc(VUELTA)
    return g
