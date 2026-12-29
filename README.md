# Mad Mix 2 - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Mad Mix 2** (Topo Soft, 1990) for the MSX, a tape.

- **100 %** of the binary explained: 14,939 bytes of code and 57,743 of named data; not one byte unassigned.
- **80.9 %** of the instructions commented, 840 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- Infinite lives with a word, a power that grows the more you play and a bug that swaps the maze: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- All nine mazes, whole: [THE MAZES](docs/THE-MAZES.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/MadMix2-disassembly/>
(in Spanish: <https://antxiko.github.io/MadMix2-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `madmix2.tsx` (sha1 `56b014ab...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
