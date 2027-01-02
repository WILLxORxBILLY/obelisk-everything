if ($ARGV =~ /README/) {
  s/So a bend over a region of size b strays by about 1 \/ \(2b\)\./### The other kind of start

My cut nets start with places and not with links: one start thing for each place, other to the places next to it. Then a thing means a *set* of places, and not two ends. The framework session asked for the same count there.

| Directions | Depth | Uses of each start thing that is used | Uses within 2, 4, 8, 16 steps of one |
|---|---|---|---|
| One | 8 | 4.9 | 34, 57, 97, 148 |
| One, start of links (`room.log`) | 8 | 4.8 | 34, 57, 95, 143 |
| Two | 10 | 1.4 | 14, 41, 119, 325 |
| Three | 8 | 1.1 | 11, 39, 122, 224 |
| Three | 10 | 1.1 | 12, 45, 171, 525 |

[Program: `sets.log`, `sets10.log`; drawn from a finite pool, so nearly even and not exactly] In a row the two starts are the same thing, and the two programs agree. **In three directions it is the same as before:** one use for each place, and nearly four times as many for twice the size. So the bad news does not hang on the kind of start.

**How large must a region be?** A rough count. [Mine] The mean of all ways is off the least squares way by about 0.1 \/ N (by the framework session's count: 0.48 % with 20 pieces). For 1 % that asks for about 10 pieces, so a region of 2 or 3 links. But one single past strays by about 1 \/ √N. For 1 % that asks for 10,000 pieces, so a region of 50 to 100 links. This leaves out that a ring takes several pieces.

### What it means

So a bend over a region of size b strays by about 1 \/ (2b)./ or die 1;
  s/- Other starts\. I took links between points\. The cut nets of runs 75 to 82 start with places, next to each other or not, and their things are sets and not ways\. There the count may be another one\./- Other starts than these two: links between points, and places next to each other. Both are plain grids./ or die 2;
  s/\| `rows\.lean`, `layers\.log`, `room\.log` \| Sections 3 and 4 \|/| `rows.lean`, `layers.log`, `room.log` | Sections 3 and 4 |\n| `sets.lean`, `sets.log`, `sets10.log` | Section 4, the start of places |/ or die 3;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*That hits run 81's estimate\*\*)/- **The same for a start of places** (the cut nets' kind; asked by the framework session): 1.1 uses for each place in three directions, and 12, 45, 171, 525 uses within 2, 4, 8, 16 steps (`sets.lean`). In a row both programs agree.\n$1/ or die 4;
  s/\*\*Open:\*\* other starts \(the cut nets start with places, not with links\); the even places\. \*\*Next:\*\* are the pieces of a region enough/**Open:** the even places. **Next:** are the pieces of a region enough/ or die 5;
} elsif ($ARGV =~ /replay/) {
  s/cp rows\.lean Place\.lean "\$T\/"/cp rows.lean sets.lean Place.lean "\$T\/"/ or die 6;
  s/  wait; cat l1 l2 l3 > layers\.log; cat r1 r2 r3 > room\.log\n  for f in layers room; do/  (lean -c sets.c sets.lean > \/dev\/null < \/dev\/null && leanc -O3 sets.c -o sets.bin && { .\/sets.bin 1 10 > s1 & .\/sets.bin 2 8 > s2 & .\/sets.bin 3 8 > s3 & wait; }) &\n  wait; cat l1 l2 l3 > layers.log; cat r1 r2 r3 > room.log; cat s1 s2 s3 > sets.log\n  if [ -n "\${FULL:-}" ]; then .\/sets.bin 2 10 > f2 & .\/sets.bin 3 10 > f3 & wait; cat f2 f3 | grep "depth 10" > sets10.log; same sets10.log "\$D\/sets10.log" "sets10.log"; fi\n  for f in layers room sets; do/ or die 7;
  s/No Python\. About a minute\./No Python. About a minute; with FULL=1 (depth 10 of sets.lean too) about two./ or die 8;
}
