# Randar no Bouken - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Randar no Bouken** (KEMSX, 1989) for the MSX, a disk with 3,820 lines of BASIC and 29,020 bytes of machine code, music and maps.

- **100 %** of the binary explained: 8,505 bytes of code and 20,515 of named data; not one byte unassigned.
- **42.1 %** of the instructions commented, 598 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The **3,820 lines of BASIC** in the disk's fifteen programs, explained piece by piece in `src/` (in Spanish).
- A walkthrough taken from the program itself: [THE WALKTHROUGH](docs/THE-WALKTHROUGH.md). The five maps, whole: [THE MAPS](docs/THE-MAPS.md).
- The forty monsters with their numbers: [THE MONSTERS](docs/THE-MONSTERS.md). All 292 texts, in Japanese and translated: [THE TEXTS](docs/THE-TEXTS.md).
- A cave where every spell costs the same, a castle that pays ten times too much and five hidden shortcuts: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the disk or running it on an MSX2 emulated by us.

The site: <https://antxiko.github.io/Randar-disassembly/>
(in Spanish: <https://antxiko.github.io/Randar-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `randar.dsk` (sha1 `f01ea5b6...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
