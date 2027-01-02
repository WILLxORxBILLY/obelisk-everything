if ($ARGV =~ /README/) {
  s/### All layers together/### Edge links and face links

The framework session passed on step 334: on the net an edge link has rings of four and a face link rings of six, and one past holds far more rings of six. If each ring is a piece, then what is least is the sum of squared gaps over the number of pieces, and face links get nearly all of the bend. Two questions were asked.

**Does it do harm? Yes.** [Program: `edgeface.log`, three waves]

| Rings of six for each ring of four | Squared gaps, in times the least | On face links |
|---|---|---|
| The least-gap way itself | 1 | 71 to 78 % |
| 1: no act counts twice | 1.18 to 1.23 | 40 to 47 % |
| 51: each ring counts, depth 20 | 1.35 to 1.51 | 99 % |
| 3,694: each ring counts, depth 35 | 1.51 to 1.78 | 100 % |

**Is there another count that treats both alike? Yes, and it is the one of this run.** If no act counts twice, a link has at most as many rings as there are copies of each act, whatever the length of the ring. [Lean: `at_most_copies`] And that many can be had. [Lean: `copies_give`] On real pasts:

| Copies of each act, about | Rings of six for each ring of four, as sets | If no act counts twice |
|---|---|---|
| 17 | 173 | 0.76 |
| 69 | 3,849 | 0.97 |

[Program: `kinds.log`, three linked pairs, 20 things for each row] So no new line is needed, and no gap has to be measured in units of its own size.

**What stays is the 1.18 to 1.23 of run 82.** It comes from two other things: two edge links in line share one ring, and the pieces are of length × gap.

### All layers together/ or die 1;
  s/11 theorems \|/13 theorems |/ or die 2;
  s/\| `count\.lean`, `where\.log`, `gap\.log` \| Real pasts: where the readers are, and the three counts \|/| `count.lean`, `where.log`, `gap.log`, `kinds.log` | Real pasts: where the readers are, the three counts, rings of four and six |\n| `edgeface.lean`, `edgeface.log` | The cut net with more pieces for face links |/ or die 3;
} elsif ($ARGV =~ /SHARED/) {
  s/(- \*\*Layers combine for orders\*\* \(asked by the framework session\))/- **Rings of four and rings of six** (step 334, asked by the framework session). If each ring counts, face links take 99 to 100 % of the bend, with 1.35 to 1.78 times the least squared gaps (`edgeface.lean`). If no act counts twice, both have at most as many rings as there are copies of each act (`at_most_copies`, `copies_give`): 0.97 to 1 on real pasts, against 3,849 to 1 as sets. So no new line is needed. The 1.18 to 1.23 of run 82 stays.\n$1/ or die 4;
} elsif ($ARGV =~ /replay/) {
  s/\.\/count\.bin gap 14 > g2 & wait; \}\) &/.\/count.bin gap 14 > g2 & .\/count.bin kinds 8 10 12 > kinds.log & wait; }) &\n  (lean -c edgeface.c edgeface.lean > \/dev\/null < \/dev\/null && leanc -O3 edgeface.c -o edgeface.bin && { for k in 0 1 2; do .\/edgeface.bin \$k > e\$k & done; wait; cat e0 e1 e2 > edgeface.log; }) &/ or die 5;
  s/cp count\.lean Reader\.lean "\$T\/"/cp count.lean edgeface.lean Reader.lean "\$T\/"/ or die 6;
  s/for f in where gap; do/for f in where gap kinds edgeface; do/ or die 7;
} elsif ($ARGV =~ /weigh2/) {
  s/def main : IO Unit := do\n  let pi := 3\.141592653589793\n  for \(N, A, seed\) in \((.*?) : List \(P × Array Int × Int\)\) do/def main (args : List String) : IO Unit := do\n  let pi := 3.141592653589793; let only := (args.head?.bind String.toNat?).getD 9\n  for ((N, A, seed), k) in (($1 : List (P × Array Int × Int)).zip [0, 1, 2]) do if only == 9 || only == k then/s or die 8;
  s/edgeface\.bin : how far/edgeface.bin [0 | 1 | 2] : how far/ or die 9;
}
