# Under the hood

## Rebuilding the disk

The disk is not distributed. With yours in the root as `randar.dsk` (737,280 bytes, sha1 `f01ea5b68a82ec06435520055c2f57562b66f053`):

    make comprueba    # the sha256 of the dump
    make              # the listings, the disk rebuilt byte for byte and the checks
    make test         # the tests (the game ones need gcc and the ROMs of a Japanese MSX2)
    make web          # the pages, with Jekyll

The dump carries four games saved by somebody. One of them has a typed-in name that is not part of the game: it is not published.

## How eleven programs pass the game along

The game's BASIC does not all fit in memory at once. It is **eleven programs** that load one another: the logo, the title, three towns, the land, three caves, the castle and the ending.

Each one erases the last, so the game in progress travels on a **disk in memory**: the MSX2 can use a piece of its RAM as if it were a diskette (`MEM:`). Before loading the next one, each program writes there the name, the hero's 14 numbers, the 10 items and the tile; and the next one reads them as it starts. Two more values go through fixed addresses: where you come from (0xDA00) and how many jewels you have (0xDA0A).

A saved game is that same text on the diskette, with the jewels at the end. You can read it as it is.

The three caves and the castle are almost the same program as the land, copied and touched up. That is why a bug can be in one and not in the others.

## The map

It is a strip of numbers from 0xD000, one per tile. The hero's position is simply a memory address: going up is subtracting 50 (25 in the caves) and changing floors, adding or subtracting 625.

A step does not redraw the whole window: it is copied, shifted, inside video memory, on a page you do not see, and only the new row or column is added.

## The figures

For the machine code, the music and the maps:

| | |
|---|---|
| bytes | 29,020 |
| of them, code | 8,505 |
| and data, with a name | 20,515 |
| unidentified bytes | 0 |
| instructions | 4,498 |
| commented instructions | 1,893 (42.1%) |
| routines and labels | 598 |

Where those comments come from:

| Listing | Instructions | By hand | Copied | Automatic | Commented |
|---|---|---|---|---|---|
| `arranque.asm`, the boot sector | 45 | 23 | 0 | 6 | 64.4% |
| `intro.asm`, the logo | 77 | 30 | 0 | 21 | 66.2% |
| `instala.asm`, the music installer | 124 | 38 | 0 | 14 | 41.9% |
| `musica.asm`, the sound driver | 2,410 | 65 | 342 | 604 | 42.0% |
| `editor1.asm`, the first sprite editor's code | 921 | 131 | 0 | 244 | 40.7% |
| `editor2.asm`, the second one's | 921 | 131 | 0 | 244 | 40.7% |
| **Total** | **4,498** | **418** | **342** | **1,133** | |

**Copied** ones belong to the sound driver: it is the same one as in other cartridges already disassembled in this series, and where the code is the same we brought the names and comments over. **Automatic** ones are written by a tool: which routine is called or which variable is touched. The two editors share their notes, because the code is the same.

For the BASIC: **3,820 lines** in fifteen programs, with 1,454 notes; 741 written for that line and 713 repeated where one program copies another.

## The machine code

- `instala`, 0x9700: finds a slot with memory and copies the driver there.
- `orden_call`, 0x401A: handles the new BASIC commands, `_SOUT`, `_MGSND`, `_PSGINT` and `_CLRSD`.
- `cuadro_vivo`, 0x49DD: what plays the music on every interrupt.
- `mgsnd_letras`, 0x4189: the driver also carries the game's lettering, and this command turns it on.
- `intro`, 0xA000: the logo.

## The checks

- Every listing reassembles into its bytes, and with them the whole disk is rebuilt.
- The map window, in eleven places, against what we build from the disk's data: 0 pixels of difference.
- One monster from each cave and one from the castle, against their files: 0 pixels of difference.
- The secrets, the bugs and the rules in the walkthrough, made to happen in the game one by one.

**What is not checked:** nobody has played it from start to finish. The walkthrough was checked step by step, preparing the situation for each one. The disk drive is not emulated in detail, so loading times are approximate.

## The files

| File | What it is |
|---|---|
| AUTOEXEC.BAS | starts RANDAR.BAS |
| RANDAR, TITLE, MATI1 to MATI3, LAND, CAVE1 to CAVE3, CASTLE, END (.BAS) | the game |
| BSRAND.OBJ | the sound driver, the music and the lettering |
| SIN.BIN, SIN.DAT | the logo |
| LAND, CAVE1 to CAVE3, CASTLE (.BIN) | the maps |
| MAP.DAT | the tiles |
| TITLE.DAT, END.DAT | the title and ending drawings |
| MATI.DAT | the towns |
| MONSTER1 to MONSTER5, RUBA, RANDER (.DAT) | the monsters, Nesty Ruba and the shadow |
| COM.DAT | the menu frames |
| RPG1 to RPG4 (.DAT) | the saved games |
| OMAG.OBJ | the magazine's menu |
| SPEM1, SPEM2 (.BAS and .OBJ), MOVING.TAB, MAMI3 (.SPR and .ATR) | the sprite editors and their sample drawings |
| DISASM.BAS | the disassembler |

Behind the end of many files there are leftovers of others, from whatever was last in memory when they were written: 28,474 bytes in all. The rest of the disk is unused.
