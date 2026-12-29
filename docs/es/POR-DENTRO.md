# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `56b014ab7f3f00e948d914f0d2473b1f503227cc` |
| Bytes en los listados | 72.682 |
| Código | 14.939 bytes |
| Datos, todos con nombre | 57.743 bytes |
| Instrucciones | 8.403, comentadas 6.794: el 80,9 % |

Reensamblados, los seis listados dan **la cinta entera, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos, y unos ciento veinte comentarios. El resto de los comentarios los escribe un programa nuestro a partir de esos nombres.

## Los listados

| | |
|---|---|
| `cargador.asm`, `lector.asm` | buscan la RAM y leen la cinta |
| `fad.asm` | el anuncio contra la droga |
| `topo.asm` | la presentación de Topo Soft |
| `previo.asm` | los créditos, el menú y la clave |
| `juego.asm` | todo lo demás |

![la presentación](../imagenes/presentacion.gif)

La presentación es exactamente el mismo programa que en *La Espada Sagrada*, también de Topo.

## Tres dimensiones de losetas planas

El laberinto no se calcula en perspectiva. Es una rejilla normal de losetas de 32 por 16 puntos, **ya dibujadas en diagonal**. Con 56 se hace todo el castillo, y con otras 56 la montaña.

## La ventana que se mueve

Mad Mix está siempre en el centro y lo que se mueve es el laberinto, de cuatro en cuatro puntos, unas nueve veces por segundo. Como el MSX no sabe correr la pantalla, el programa **la pinta entera cada vez** en la memoria y luego la manda. Para ir más deprisa guarda una segunda copia de las losetas, ya corrida cuatro puntos.

## Quién tapa a quién

Cada figura se apunta en una lista ordenada por lo lejos que está. Se pintan primero las de detrás, luego Mad Mix y después las de delante. Por eso puedes pasar por detrás de un fantasma.

## El salto

Es una lista de alturas: 12, 20, 24, 26, 27, y para abajo, con dos rebotes. La misma lista dice, línea a línea, cuánto encoge la sombra, cuándo suena y **cuánto asoman las bolas enterradas**.

| En `previo.asm` | |
|---|---|
| `mira_la_clave` (0x1392) | la clave de los créditos |

| En `juego.asm` | |
|---|---|
| `partida_nueva` (0x37EF) | partida nueva: el poder se alarga |
| `una_vuelta_de_la_partida` (0x3886) | una vuelta de la partida |
| `mueve_a_mad_mix` (0x38E4) | mover a Mad Mix |
| `sigue_el_salto` (0x39BF) | el salto, línea a línea |
| `pisa_la_casilla` (0x3E08) | qué está pisando |
| `come_la_enterrada` (0x40B6) | comer una bola enterrada |
| `mueve_un_bicho` (0x49DF) | mover un bicho |
| `elige_rumbo_de_bicho` (0x4E1F) | por dónde tira |
| `se_acaba_la_partida` (0x54AA) | GAME OVER, y el fallo del laberinto |
| `pinta_el_laberinto` (0x5C7D) | pintar el laberinto |
| `apunta_una_figura` (0x6471) | ordenar las figuras de atrás adelante |
| `descomprime_el_laberinto` (0x650B) | descomprimir un laberinto |
| `toca_la_musica` (0x9E23) | la música |


## Las copias

La cinta suelta y la que venía en la recopilación *Top by Topo 2* son idénticas. En la copia que circula en `.cas` cambia la rutina que lee la cinta; el juego es el mismo.

## Comprobado

- La palabra de las vidas, con control; lo que dura el poder en 23 partidas; el laberinto equivocado; y que tras el 9 vuelve el 1.
- Qué bicho mata, qué da cada uno y qué hace cada pieza, con y sin ella.
- Las casillas y las bolas de los nueve laberintos, comparadas con las que monta el juego.
- La vuelta de la música, voz por voz.

**Sin comprobar:** no lo hemos probado en un MSX de verdad, ni con joystick. No hemos jugado una partida entera: a los niveles y a casi todas las escenas se llega cambiando la memoria. Los segundos están medidos en nuestro emulador, a 50 imágenes por segundo. Y nadie ha oído estos sonidos al lado de los originales.

## Rehacerlo

Pon tu cinta en la raíz como `madmix2.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
