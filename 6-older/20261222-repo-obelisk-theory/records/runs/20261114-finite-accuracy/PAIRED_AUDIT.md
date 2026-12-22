# Audit of the paired-move results of the second part

**tracker #226** (third part). Agent-written, 2026-11-14. An audit of statement I9 of
`records/runs/20261114-interface-closure/STATEMENTS.md` ("with paired moves the least is about
half"), asked for before its bounds are treated as final. Candidate mathematics about the
records' encoding; nothing is adopted and no law is chosen.

## 1. What was at stake

I9 says: on a board with n bands, with D = ⌊(n−2)/2⌋, every irreducible law of links and paired
moves with no rate straight across needs at least 2D + 3 numbers, and some laws need no more; so
the least is exactly 2D + 3 (n for odd n, n + 1 for even n), against 2n − 1 for links alone.

Its sentence (e), about laws that are the same all along the surface, was wrong when first
written ("still 2n − 1") and was corrected after the reviewer's counterexample at n = 4. The
exact examples at n = 8, 9, 10 and 11 were added after the reviewer's second look. No reviewer
had seen those four before this audit.

## 2. How it was audited

`VERIFICATION/audit_paired.py`: new code that shares nothing with the second part's (its own
exact elimination, closure, board, law builder and level finder). From the second part it reads
one thing only, as data: the table of depth totals of the eight examples. The totals are split
among the moves in equal shares, not the random shares the second part used. Rational arithmetic
throughout, except where "floats" is said.

For each law it checks, literally, every hypothesis of the Lean theorem `interface_lower_bound`,
taking as the level of a cell the least number of moves of positive rate, staying in its half,
to a cell that can leave the half:

- the rates are not negative and every column sums to zero;
- nothing goes straight between the two halves;
- a cell of level 0 has a rate out of its half; a cell of positive level moves only inside its
  half, never down by more than one level, and has a move down exactly one level;
- every level from 0 to D occurs in each half;
- a pattern at rest, positive everywhere (computed exactly for n ≤ 6; for larger n the law is
  shown irreducible exactly, which gives such a pattern by the standard fact, and the pattern is
  also computed in floats).

That gives "at least 2D + 3" for the law. Then it computes the least closed observation that
contains the two amounts (the two amounts and their successive rates of change, until nothing new
appears) and counts its numbers. By I1 that count is the least for the law, so it confirms the
bound a second way and shows it is reached.

## 3. Results (35 checks pass; 2 planted errors caught; 1.7 seconds)

1. **The step from the Lean theorem to every law.** For n = 3 to 40, with every link and every
   paired move allowed and nothing straight across, the farthest cell of a half is exactly D
   moves from a cell that can leave the half. A law with fewer moves can only make that longer.
   So the hypothesis "levels 0..D occur" holds, with D or more, for every law I9 (c) speaks of.
2. **The level laws of I9 (b), n = 3 to 12**, rebuilt from the formula level = min(d − 1, D − u):
   every hypothesis holds, every link has a positive rate, and the least closed observation has
   exactly 2D + 3 numbers (3, 5, 5, 7, 7, 9, 9, 11, 11, 13).
3. **The eight laws of I9 (e), n = 4 to 11**: every hypothesis holds; every link has a positive
   rate; the totals are the same along every layer; the two halves have different rates; the
   least closed observation has exactly 2D + 3 numbers (5, 5, 7, 7, 9, 9, 11, 11, against
   2n − 1 = 7, 9, 11, 13, 15, 17, 19, 21).
4. **The mechanism.** On one half by itself (amounts that leave are lost), the total amount and
   its successive rates of change span exactly ⌈(n−1)/2⌉ = D + 1 readings out of the n − 1 depth
   numbers, with every rate of the chain positive.
5. **The zero rates of those eight laws are forced, not chosen.** A law that is the same all
   along a layer can send a positive total by a given change of depth only if every cell of the
   layer has such a move. The two end cells of a layer have no paired move away from the surface
   row, and the two end cells of the surface row have no paired move off it. Of the totals
   (a layer, a change of depth by one or two), the eight laws have every one positive that such a
   law can have without a move straight across (16, 22, 28, 34, 40, 46, 52, 58 of them), and the
   others zero. (Two of the others at every n are the totals straight across, from depth 1 to
   depth −1 and back: a law of this kind could have those, and they are zero because I9 excludes
   them. The check is of totals, not of single rates.) This was not said in the second part and
   makes (e) a little stronger.
6. **The tests can fail.** A level law with one rate changed needs 36 numbers at n = 6, not 7;
   the law of (e) at n = 5 with one total changed by a fifth needs 7, not 5.

The Lean file was compiled again (`sh leanc.sh` in the second part's `VERIFICATION/`, 71
seconds): ten theorems, each depending only on the standard axioms; sha256 of the file
`d566d9cabd177e1c107041e30acf9c4cbc8ee9655411ba5a32290bd6cd11a9c7`, unchanged.

**No error was found in I9 as it stands after its corrections.**

## 4. What the bound rests on, and what may be treated as final

| Part of I9 | Rests on | Status after this audit |
|---|---|---|
| At least 2D + 3 for every irreducible law of links and paired moves with nothing straight across | the Lean theorem (levels and the pattern at rest are hypotheses); the step of item 1 (paper, and checked to n = 40); that an irreducible law has a positive pattern at rest (standard, not formalised) | Proved. Two short steps are on paper, not in Lean |
| At most 2D + 3, for every n ≥ 3 | the arithmetic of the level in Lean for every n (I9 (a)); the passage to a law (I9 (b)) on paper; exact checks n = 3 to 12 by two independent codes | Proved, with the passage to a law on paper |
| Laws the same all along the surface reach 2D + 3 | exact examples, n = 4 to 11, now checked by two independent codes | Established at those eight sizes only. Open for every other n; at n = 12 the search found none, which says nothing either way |
| With rates straight across | the proved bound is D + 2; 2D + 3 for laws unchanged by exchanging the two indices; groupings exhausted at n = 4 and n = 5 only | Not known to be sharp. Between D + 2 and 2D + 3 nothing is known for laws that are not mirror images of themselves |

So the sentence "the least is exactly 2D + 3" may be treated as proved for the family it names
(nothing straight across), with the two paper steps above as the only parts not machine-checked.
It is not a statement about laws with rates straight across, and (e) is not a statement about
every n.

The reviewer of this part read this audit against the Lean file and its structure `Graded`
(`reviews/adversary.md`, verdict on F5): the script checks every hypothesis of the theorem, and
"no error was found" is justified within the scope of section 5. Two wordings were corrected on
that review's findings 7 and 8.

## 5. What this audit did not redo

- The exhaustive searches over groupings in I9 (d) (n = 4 and n = 5).
- The sentence of I9 (e) that laws of this kind with rates drawn at random need 2n − 1 numbers
  (one law for each n = 4 to 7).
- The search that produced the examples; only its results were checked.
