if ($ARGV =~ /place\/README/) {
  s/\| \*\*In one direction yes\. In three directions no:\*\* about one, at any depth \[Program\] \|/| **In one direction yes. In three directions not while the past is small beside the start:** then about one. In a closed start yes, as soon as the past has more steps than the start has things [Program] |/ or die 1;
  s/"Many rings come from depth" was true there only because their start has no room\./"Many rings come from depth" was true there because their start is so small. (Narrowed on the same evening. I first wrote "at any depth". The Pusey session found that this ends in a closed start, and my own count agrees.)/ or die 2;
  s/\*\*That hits run 81\.\*\* There I estimated.*?\[Mine\]\n/### If the start is closed

The grids above have no end. Let the grid close after some links in each direction. Then a past can not go on to new places for ever.

| Depth | Closed after 3 links, 81 start things | Closed after 8 links, 1,536 start things |
|---|---|---|
| 8 | 3.2 | 1.2 |
| 10 | 12 | 1.5 |
| 12 | 48 | 2.8 |
| 14 | 193 | 10 |
| 16 | | 41 |

[Program: `closed.log`; the Pusey session found 51 and 2.9 at depth 12] **From about the depth where the past has as many steps as the start has things, each step of depth doubles the pieces at each place.**

**What that means for run 81.** There I estimated that by Einstein's law each of the smallest gaps needs about 10¹²² pieces, or empty space weighs too much. The seen space has about 10¹⁸³ smallest cells. So a past must have about 10³⁰⁵ steps. That is a depth of about 1,000, and no more: two times as many steps for each round. [Mine] So with a closed start that number can be had. With an endless start it can not.\n/s or die 3;
  s/\| A gap is a count of ring signs \| The same\. But in three directions only for large regions are there many \|/| A gap is a count of ring signs | The same. Many for each place only if the start is closed and the past is deep beside it; else only for large regions |/ or die 4;
  s/\*\*Is the square an accident\?\*\*.*?(?=## 8\. How it was checked)/**How finely can a bend have a place?** With a closed start and a deep past there are pieces enough. But then the lowest layers hold both twins, and they have no bend (run 83). A bend is there only in the layers above them, and the things there are longer. So a bend in one past can not have a place finer than such a thing is long. I call that the **grain**.

A lead, and not a result: by hand the grain grows as the root of the depth. [Mine] If that holds, and if a round is one tick, it is a length that can be worked out and looked for. That is the question to force now.

/s or die 5;
  s/\| `rows\.lean`, `layers\.log`, `room\.log` \|/| `rows.lean`, `layers.log`, `room.log`, `closed.log` |/ or die 6;
} elsif ($ARGV =~ /SHARED/) {
  s/With room in three directions each place gets about one piece, at any depth\./With room in three directions each place gets about one piece, as long as the past is small beside the start./ or die 7;
  s/- \*\*In three directions a place gets no pieces from depth\.\*\*/- **If the start is closed, depth does bring pieces** (the Pusey session's check, and my own count, `closed.log`): from about the depth where a past has as many steps as the start has things, each round doubles the uses of each place. 1,536 start things: 1.2 uses at depth 8, 10 at 14, 41 at 16. The next lines hold for an endless start, or a past that is small beside the start.\n- **In three directions a place gets no pieces from depth.**/ or die 8;
  s/- \*\*That hits run 81's estimate\*\* of about 10\^122 pieces for each smallest gap under Einstein's law\. One must go:.*?\n/- **Run 81's estimate** of about 10^122 pieces for each smallest gap under Einstein's law can be met in a closed start, by a past about 1,000 rounds deep (by hand). In an endless start it can not.\n/ or die 9;
  s/\*\*Next:\*\* are the pieces of a region enough, if only what a region tells counts\?\n/**Next:** how finely can a bend have a place? The lowest layers hold both twins and have no bend, and things above them are longer.\n/ or die 10;
} elsif ($ARGV =~ /twins\/README/) {
  s/a past goes on to new places, and each place gets about one piece at any depth\./a past goes on to new places, and each place gets about one piece, as long as the past is small beside the start./ or die 11;
} elsif ($ARGV =~ /reader\/README/) {
  s/With room in three directions it does not \(run 85,/With room in three directions it does so only when the past is large beside the start (run 85,/ or die 12;
} elsif ($ARGV =~ /SHORT|short/) {
  s/But in three directions a place gets about one piece at any depth, and a region gets pieces as the square of its size\. So news is weak only for large regions\./But in three directions a place gets about one piece as long as the past is small beside the start, and a region gets pieces as the square of its size. In a closed start a deep past brings many to each place./ or die 13;
  s/\*\*The question to force now is: are the pieces of a region enough, if only what a region tells counts\?\*\*/**The question to force now is: how finely can a bend have a place?** The lowest layers hold both twins and have no bend, and the things above them are longer./ or die 14;
} elsif ($ARGV =~ /replay/) {
  s/do \.\/rows\.bin room \$d \$n 20; done > r\$d\) & done; wait; \}\) &/do .\/rows.bin room \$d \$n 20; done > r\$d) & done; (for n in 8 10 12 14; do .\/rows.bin closed 3 \$n 20 3; done; for n in 8 10 12 14 16; do .\/rows.bin closed 3 \$n 10 8; done) > closed.log & wait; }) &/ or die 15;
  s/for f in layers room sets; do/for f in layers room closed sets; do/ or die 16;
}
