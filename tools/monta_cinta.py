#!/usr/bin/env python3
"""La cinta (TSX), en las dos direcciones.

  prepara   de los bloques a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              cargador.raw  0xC350  busca la RAM
              lector.raw    0x0100  viene detras, y se copia ahi: lee los cinco bloques
              fad.raw       0x88B8  el anuncio contra la droga, y lo que lo pinta
              topo.raw      0x88B8  la presentacion de Topo Soft
              previo.raw    0x1000  los creditos, el menu y la pantalla que se queda mientras entra el juego
              juego.raw     0x1060  el juego entero, que en la cinta va en dos bloques
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "1cc1cfe438a48648c1067eb94c26bd092e7a9a5b2bf4ec78fffd8f72bbba0075"
NOMBRES = {4: b"\xEA" * 10 + b"MMIX2 ", 6: b"\xD0" * 10 + b"LOAD  "}
BASIC = {5: "autoejecutable.bas"}
CAB, CORTE = struct.pack("<HHH", 0xC350, 0xC619, 0xC350), 0x181     # el cargador, y donde empieza el lector
CRUDOS = {8: ("fad", 0, None), 9: ("topo", 0, None), 10: ("previo", 0, None), 11: ("juego", 0, 20000), 12: ("juego", 20000, None)}
MARCA = {}


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in range(4, 13)}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    b, sale = bloques(), {}
    for n, x in NOMBRES.items():
        assert b[n] == x, n
    assert b[7][:6] == CAB
    sale["cargador"], sale["lector"] = b[7][6:6 + CORTE], b[7][6 + CORTE:]
    for n, (m, _a, _b) in CRUDOS.items():
        assert b[n] == cierra(MARCA.get(n, 0xFF), b[n][1:-1]), n
        sale[m] = sale.get(m, b"") + (b[n][1:-1])
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d):
    def r(m):
        return lee(d, m + ".bin")
    datos = dict(NOMBRES)
    datos[7] = CAB + r("cargador") + r("lector")
    for n, f in BASIC.items():
        with open(os.path.join(RAIZ, "src", f), encoding="ascii") as h:
            datos[n] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
    for n, (m, x, y) in CRUDOS.items():
        datos[n] = cierra(MARCA.get(n, 0xFF), r(m)[x:y])
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
