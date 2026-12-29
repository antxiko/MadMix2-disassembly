# Under the hood

## The figures

| | |
|---|---|
| Dump | sha1 `56b014ab7f3f00e948d914f0d2473b1f503227cc` |
| Bytes in the listings | 72,682 |
| Code | 14,939 bytes |
| Data, all of it named | 57,743 bytes |
| Instructions | 8,403, 6,794 commented: 80.9% |

Reassembled, the six listings give **the whole tape, byte for byte**.

The names of the routines, the variables and the data are written by hand, and so are about a hundred and twenty comments. The rest of the comments are written by a program of ours from those names.

## The listings

| | |
|---|---|
| `cargador.asm`, `lector.asm` | find the RAM and read the tape |
| `fad.asm` | the advert against drugs |
| `topo.asm` | the Topo Soft logo |
| `previo.asm` | the credits, the menu and the code word |
| `juego.asm` | everything else |

![the logo](imagenes/presentacion.gif)

The logo is the very same program as in *La Espada Sagrada*, also by Topo.

## Three dimensions out of flat tiles

The maze is not worked out in perspective. It is an ordinary grid of 32 by 16 pixel tiles, **already drawn at an angle**. The whole castle takes 56 of them, and the mountain another 56.

## The window that moves

Mad Mix is always in the centre and it is the maze that moves, four pixels at a time, about nine times a second. As the MSX cannot scroll the screen, the program **paints it all again each time** in memory and then sends it. To go faster it keeps a second copy of the tiles, already shifted four pixels.

## Who hides whom

Each figure goes into a list sorted by how far away it is. Those behind are painted first, then Mad Mix, then those in front. That is why you can walk behind a ghost.

## The jump

It is a list of heights: 12, 20, 24, 26, 27, and down again, with two bounces. The same list says, line by line, how much the shadow shrinks, when it sounds and **how far the buried balls pop up**.

| In `previo.asm` | |
|---|---|
| `mira_la_clave` (0x1392) | the code word on the credits |

| In `juego.asm` | |
|---|---|
| `partida_nueva` (0x37EF) | new game: the power gets longer |
| `una_vuelta_de_la_partida` (0x3886) | one turn of the game |
| `mueve_a_mad_mix` (0x38E4) | moving Mad Mix |
| `sigue_el_salto` (0x39BF) | the jump, line by line |
| `pisa_la_casilla` (0x3E08) | what he is standing on |
| `come_la_enterrada` (0x40B6) | eating a buried ball |
| `mueve_un_bicho` (0x49DF) | moving a creature |
| `elige_rumbo_de_bicho` (0x4E1F) | which way it goes |
| `se_acaba_la_partida` (0x54AA) | GAME OVER, and the wrong maze bug |
| `pinta_el_laberinto` (0x5C7D) | painting the maze |
| `apunta_una_figura` (0x6471) | sorting the figures back to front |
| `descomprime_el_laberinto` (0x650B) | unpacking a maze |
| `toca_la_musica` (0x9E23) | the music |


## The copies

The tape sold on its own and the one in the *Top by Topo 2* compilation are identical. In the `.cas` copy going around, the routine that reads the tape is changed; the game is the same.

## Checked

- The lives word, with a control; how long the power lasts over 23 games; the wrong maze; and that after 9 comes 1.
- Which creature kills, what each is worth and what each piece does, with it and without it.
- The tiles and the balls of all nine mazes, compared with the ones the game builds.
- Where the music loops, voice by voice.

**Not checked:** we have not tried it on a real MSX, nor with a joystick. We have not played a whole game: the stages and nearly all the scenes are reached by changing memory. The seconds were measured on our emulator, at 50 frames per second. And nobody has listened to these sounds next to the originals.

## Rebuilding it

Put your tape in the root as `madmix2.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
