# Secretos y fallos

## SPABILAO

En los **créditos**, antes del menú, teclea **S P A B I L A O**, letra a letra. Con cada letra buena el borde de la pantalla parpadea en azul, y al acabar, en rojo. Desde ese momento **las vidas no se gastan**.

*Comprobado: con la palabra no se pierden, y con una letra cambiada, sí.*

## AQUI PILLIN

Quien quisiera hacer trampas buscaría en la memoria el contador de vidas. Los autores lo sabían, y justo detrás dejaron escrito:

> `<=AQUI PILLIN`

La flecha señala al byte de antes, que es **el contador de vidas** (0x3E78). *El texto y su sitio están en la cinta. Que sea un guiño a los tramposos es lo que creemos.*

## El laberinto equivocado

Muere del todo en el nivel 4, 5 o 6 y empieza otra partida. Pone **STAGE 1**, pero estás **en el laberinto del 4**. Si mueres en el 7, el 8 o el 9, sales en el 7.

![el laberinto equivocado](../imagenes/nivel_equivocado.gif)

*Se ha empezado en el nivel 5, sin vidas de repuesto y con un fantasma al lado que anda recto.*

El programa devuelve el número del nivel a uno, pero se olvida de volver a poner el juego de dibujos y laberintos. Lo que viene detrás también va cambiado: STAGE 2 es el 5 y STAGE 3 es el 6. En STAGE 4 se arregla solo.

Es el rastro de algo a medias: el programa mira si hay un 1 en 0x1001, y si lo hay te deja **seguir desde el 4 o el 7**, con su número. Nadie lo pone nunca. *Probado poniéndolo nosotros.*

## Cuanto más pierdes, más te ayuda

El juego cuenta las partidas. **Desde la tercera, el poder dura un poco más cada vez**, casi un segundo. Y desde la 22 da un salto: **más del triple** que al principio.

| Partida | El poder dura |
|---|---|
| 1 y 2 | 210 vueltas, unos 22 segundos |
| 3 | 218 |
| 10 | 274 |
| 21 | 362 |
| 22 en adelante | 690, más de un minuto |

*Medido jugando 23 seguidas en el primer nivel.* La cuenta vuelve a cero al llegar al nivel 4.

## Bichos perdidos

En los niveles 6, 8 y 9 hay un fantasma, un vampiro, una calavera y una momia que **empiezan donde no hay suelo**. Los hemos seguido 700 vueltas: andan perdidos por fuera, y de vez en cuando cruzan el laberinto atravesando las paredes.

## Restos

- El fichero de los créditos lleva pegados dos trozos **del juego**, 690 y 234 bytes, en el sitio exacto que ocupan allí: es lo que había en la memoria del ordenador de los autores.
- Una rutina que le daba la vuelta a Mad Mix al pisar una loseta (en 0x4117). Le pusieron un "vuelve" delante y ya no se llega.
- El nivel 1 trae una fila de más que nunca se monta.
