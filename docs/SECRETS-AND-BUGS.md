# Secrets and bugs

Everything on this page was read in the program **and made to happen in the running game**, except where it says otherwise.

## Five shortcuts on ESC

Every cave and the castle have a shortcut, probably there to test the game while it was being made. If ESC is the first thing in the keyboard queue as you go in, you do not appear at the door:

| Place | Where you appear | Line |
|---|---|---|
| South-west cave | floor 2, beside the chest with the orb | CAVE1, 150 |
| Desert cave | beside Jason's chest | CAVE2, 150 |
| Dark cave, from the east | in front of the closed passage | CAVE3, 210 |
| Dark cave, from the west | next to the east exit | CAVE3, 220 |
| Castle | floor 4, one step from Nesty Ruba's stairs | CASTLE, 150 |

**It has only worked for us when playing with a joystick.** With the cursor keys, their own presses reach the keyboard queue first and the program only looks at the first one. Press ESC while it loads.

The one in the dark cave from the west needs ESC **twice**: the first is eaten by the line above, which asks about the other entrance.

The castle one takes you to Nesty Ruba without lighting the braziers.

## No music, or music on the PSG

While the logo is on screen at start-up:

- **ESC**: the game has no music (`_MGSND(5)`).
- **P three times**: it plays on the PSG even if there is an FM chip. Once is not enough: the first letter is taken by the question about ESC, and the second by the one about a capital P.

## The cave where every spell costs 3 MP

In the dark cave, the line that looks up a spell's cost reads the prices with a loop that **is missing its end** (`NEXT`). So it always keeps the first one, Bozam's: 3 MP, or 1 with the orb.

Bozariam, which heals 70 to 85 HP, costs 16 on the land and **3** here. So does Geroriam.

## The castle pays ten times more

All through the game, what you get is the monster's gold times a number from 1.0 to 1.4. In the castle the division by ten is missing, and the number goes **from 10 to 14**.

The murderer is listed with 102 gold and paid us 1,224. Three or four fights are enough for the dragon armour.

## And levels cost more there

The castle works out experience differently. With 69 points you pass level 5 on the land; in the castle, with the same 69, **you do not**: it takes 95. Reaching level 30 takes 12,081 instead of 10,283.

The experience is not lost: it counts in the next fight you win outside the castle.

## The mirror that never runs out

The castle's chest should be empty if you already have the mirror. The program checks it, but the command was left half written (`THEN NEXT ELSE`, with nothing after it), and **it gives you another mirror every time**. When the bag is full, it goes on top of the last thing that can be used up.

The castle's message "But it was empty!" is written in the program and there is no way to see it.

## The chests refill

Each cave's map is loaded again when you go in. In the dark cave, opening a chest, leaving and going back in gives you 100 to 138 gold again.

## What was never finished

Read in the program:

- A **level-up tune**, number 9, commented out in five programs.
- An extra bit of damage depending on level, commented out in the land program (LAND, line 3150).
- A spell without a name, the eighth in the list for the castle's monsters. It has its place in the program and nobody uses it.
- A villager says you cannot enter the castle without "the five crests". You need none to get in: you need them to open the door inside, and they are the royal crest and the four jewels.
