# The disk

## Who made it

The game itself says so, at start-up, on the title and in the credits:

| | |
|---|---|
| Game design and scenario | KEMSX |
| Program | K. Hira |
| Monster design | D. Wakamiya |
| Music | Y. Simogouchi |
| Special thanks | H. Kunikubo, I. Furumitu, H. Komatu |
| Presented by | KEMSX, 1989 |

**The name Compile does not appear anywhere on the disk.** We do not know who these people are.

## The magazine

The game is usually filed under Compile, and the reason is that it came with one of their disk magazines. The dump of the **second disk of *Disc Station Special* number 1** holds exactly the same game: the eleven programs, the driver, the maps and the drawings are the same byte for byte.

Only two things differ: the saved games and the start-up file, **AUTOEXEC.BAS**. The magazine's shows this menu, which is still on our disk (it is OMAG.OBJ) but nothing loads any more:

![the magazine's menu](imagenes/menu_revista.png)

*"Randar no Bouken" and, as an "extra", two sprite editors and a disassembler.*

In our dump, AUTOEXEC.BAS is a single line that starts the game straight away.

The date: the title screen says 1989, and almost all the game's programs were saved on **25 February 1989**. Some files have impossible dates, such as 1999 or 2004: they are the same in both dumps, so they were already like that on the magazine's disk.

## The three extras

They work. We started them on the emulator by changing the program name in AUTOEXEC.BAS.

**SPEM1.BAS**, a sprite editor for the first MSX, and **SPEM2.BAS**, the same for the MSX2, with one colour per line and a palette:

![the editor](imagenes/regalo_spem1.png) ![the MSX2 one](imagenes/regalo_spem2.png)

*With MAMI3, the sample drawings on the disk.*

Both keep their machine code in a separate file, and the two files differ in only 23 bytes.

**DISASM.BAS**, a "simple disassembler, version 2.0", dated 15 February 1988 and signed by **M. Miyamoto**. It lists any part of memory, in other slots too:

![the disassembler](imagenes/regalo_disasm.png)

## The English translation

There is a disk translated by **Sargon** in 2003, who signs it at start-up and in the credits. It changes the texts of the eleven programs, adds a label in English to the title, redraws the menu frames (COM.DAT) and splits in two the messages that did not fit. The maps, the drawings and the music are the same.

**The bugs are still there**: the missing `NEXT`, the castle's gold and the mirror's chest are just as in the original.

The translation on this site is ours, made from the Japanese.
