#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Mad Mix 2'
EDITOR = 'Topo Soft'
ANIO = 1990
REPOSITORIO = 'https://github.com/antxiko/MadMix2-disassembly'
SHA1 = '56b014ab7f3f00e948d914f0d2473b1f503227cc'
TAM = 72682
CODIGO = 14939
DATOS = 57743
RUTINAS = 840
INSTRUCCIONES = 8403
COMENTARIOS = 6794


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Mad Mix 2</em> es un juego de Topo Soft de 1990 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Mad Mix 2</em> is a 1990 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Mad Mix 2 - desensamblado comentado',
        'claim': 'El comecocos de Topo Soft, ahora en tres dimensiones y con salto. Con <b>los nueve laberintos enteros</b>, '
                 '<b>la palabra que da vidas infinitas</b>, un mensaje escondido de los autores y un fallo que <b>te cambia de '
                 'laberinto</b>.',
        'ficha': ['Topo Soft - <b>1990</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>56b014ab...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Mad Mix 2 - commented disassembly',
        'claim': "Topo Soft's maze muncher, now in 3D and with a jump. With <b>all nine mazes whole</b>, <b>the word that gives "
                 'infinite lives</b>, a hidden message from its authors and a bug that <b>puts you in the wrong maze</b>.',
        'ficha': ['Topo Soft - <b>1990</b>', '<b>one</b> player', '<b>tape</b>', '<b>MSX</b>, 64 KB', 'Dump <b>56b014ab...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, balls and lives', 'teclas, bolas y vidas'),
  ('THE-MAZES.html', 'LOS-LABERINTOS.html', 'The mazes', 'Los laberintos', 'all nine, whole', 'los nueve, enteros'),
  ('THE-PIECES.html',
   'LAS-PIEZAS.html',
   'The pieces',
   'Las piezas',
   'what you push and what you step on',
   'lo que se empuja y lo que se pisa'),
  ('THE-CREATURES.html',
   'LOS-BICHOS.html',
   'The creatures',
   'Los bichos',
   'five, and only three kill',
   'cinco, y solo tres matan'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'a tune and thirteen effects',
   'una m&uacute;sica y trece efectos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the word, the message and the wrong maze',
   'la palabra, el mensaje y el laberinto equivocado')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'mientras_carga.png'
