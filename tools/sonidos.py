#!/usr/bin/env python3
"""La musica y los sonidos: se ejecuta el motor de sonido del juego (0x9E23), se apunta lo que escribe en el PSG y se sintetiza a su ritmo: una vez por
interrupcion, 50 por segundo.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

HZ = 50
MUSICA = [(0, 0xA6D2), (1, 0xA701), (2, 0xA730)]              # la misma que en el menu
TABLA = 0xA7B0
EFECTOS = {"come_una_bola": 1, "cepo_y_pisoton": 2, "maceta_en_el_pozo": 3, "bola_gorda": 4, "coge_la_pompa": 5, "sale_el_de_la_prisa": 6, "revienta": 8, "salto": 9, "guante": 10, "empujon": 11, "bola_de_piedra": 12,
           "sin_usar_0": 0, "sin_usar_14": 14}
FICHAS, VUELTAS, FIN, PON, TOCA = 0xA301, 0xA399, 0xA3A2, 0x9E04, 0x9E23


def musica(voces, tope=50 * 900, una_vez=False, corta=None):
    """([escrituras de cada paso], por cual vuelve a empezar)"""
    g = P.partida(1)
    g.z.iff = 0
    for v in range(3):
        g.llama(PON, a=v, de=0)
    for v, a in voces:
        g.llama(PON, a=v, de=a)
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        # por donde va cada voz y lo que le queda de nota; las envolventes van a la deriva y no cuentan para saber si se repite
        e = b"".join(bytes(g.mem[FICHAS + 46 * v + 2:FICHAS + 46 * v + 6]) for v in range(3)) + bytes(g.mem[VUELTAS:FIN])
        if e in vistos:
            return out, vistos[e]
        vistos[e] = k
        if k == corta:
            return out, None
        if una_vez and k and not any(g.w(FICHAS + 46 * v + 2) or g.w(FICHAS + 46 * v + 4) for v in range(3)):
            return out, None
        g.llama(TOCA)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    raise RuntimeError("no se repite")


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v, fin=None):
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fin or fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, maximo %d" % (n, len(cu) / HZ, v, abs(w).max()))
    pon("musica", *musica(MUSICA), fin=4.0)
    import formatos as F
    for n, k in EFECTOS.items():
        a = TABLA + 3 * k
        pon(n, *musica([(F.M[a], F.w(a + 1))], una_vez=True))


if __name__ == "__main__":
    main(sys.argv[1])
