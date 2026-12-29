# Secrets and bugs

## SPABILAO

On the **credits**, before the menu, type **S P A B I L A O**, letter by letter. With each right letter the border of the screen blinks blue, and at the end, red. From then on **lives never run out**. The word is slang for "wide awake", "smart one".

*Checked: with the word they are not lost, and with one letter changed, they are.*

## AQUI PILLIN

Anyone who wanted to cheat would look in memory for the lives counter. The authors knew it, and right after it they left written:

> `<=AQUI PILLIN`

That is "**here, you rascal**". The arrow points at the byte before, which is **the lives counter** (0x3E78). *The text and its place are on the tape. That it is a wink at cheaters is what we believe.*

## The wrong maze

Lose your last life on stage 4, 5 or 6 and start another game. It says **STAGE 1**, but you are **in the maze of stage 4**. If you die on 7, 8 or 9, you come out on 7.

![the wrong maze](imagenes/nivel_equivocado.gif)

*It was started on stage 5, with no spare lives and a ghost at his side that walks straight.*

The program sets the stage number back to one, but forgets to put the set of drawings and mazes back. What follows is swapped too: STAGE 2 is 5 and STAGE 3 is 6. On STAGE 4 it sorts itself out.

It is the trace of something left half done: the program checks for a 1 at 0x1001, and if it is there it lets you **carry on from 4 or 7**, with the right number. Nothing ever puts it there. *Tried by putting it there ourselves.*

## The more you lose, the more it helps

The game counts your games. **From the third on, the power lasts a little longer each time**, nearly a second. And on the 22nd it leaps: **more than three times** as long as at the start.

| Game | The power lasts |
|---|---|
| 1 and 2 | 210 turns, about 22 seconds |
| 3 | 218 |
| 10 | 274 |
| 21 | 362 |
| 22 onwards | 690, over a minute |

*Measured by playing 23 in a row on the first stage.* The count goes back to zero when you reach stage 4.

## Lost creatures

On stages 6, 8 and 9 there are a ghost, a vampire, a skull and a mummy that **start where there is no floor**. We followed them for 700 turns: they wander lost outside, and now and then cross the maze straight through the walls.

## Leftovers

- The credits file has two pieces **of the game** stuck to it, 690 and 234 bytes, in the exact place they take up there: it is what was in the memory of the authors' computer.
- A routine that turned Mad Mix round when he stepped on a tile (at 0x4117). They put a "return" in front of it and it is never reached.
- Stage 1 has one extra row that is never built.
