# Results: the interface closure problem

**tracker #226** (continued). Agent-written, 2026-11-14. Candidate mathematics about the records'
encoding (amounts on the cells of the whole board, whose second half is the mirror image of the
places; the approved text says that mirror "gives the inside no meaning"). Nothing is adopted, no
law is chosen, and nothing here says what boundary law holds. Statement numbers are those of
`STATEMENTS.md`; proofs are in `DERIVATION.md`.

## The answer

**Yes: real exchange through the boundary and a law of the observer's own can coexist without the
observer knowing everything. But not with a fixed number of extra readings. What the observer
must keep grows in step with the number of bands, and the least it can keep is now known
exactly.**

With the records' single moves, an observer who keeps the amounts of the two sides apart, and
wants them to obey a law of its own, must keep at least 2n − 1 numbers on a board with n bands
(whose full pattern has n² numbers), and 2n − 1 is enough for a large family of laws: those that
treat the cells of each diagonal alike. If both cast points may also move at once, and nothing
goes straight across the surface row, the least is about half of that: n numbers when n is odd,
n + 1 when it is even. In both cases the count is the same formula: one number for the surface
row, and on each side one number for every step an amount at the far corner needs before it can
reach a cell that leaves its side, plus one. ("Least" is over laws with rates that are not
negative in which every cell can reach every other.)

| bands n | cells n² | least, single moves | least, single and paired moves, nothing straight across |
|---|---|---|---|
| 3 | 9 | 5 | 3 |
| 4 | 16 | 7 | 5 |
| 5 | 25 | 9 | 5 |
| 6 | 36 | 11 | 7 |
| 10 | 100 | 19 | 11 |
| 20 | 400 | 39 | 21 |

## A picture

The board for four bands. Each cell is marked with its depth: how many diagonals it is from the
surface row, positive on one side, negative on the other.

                 column  0    1    2    3
        row 0            0   −1   −2   −3
        row 1            1    0   −1   −2
        row 2            2    1    0   −1
        row 3            3    2    1    0

*Before* (first part of this item). An observer keeps a tally for each side, band by band. Then
nothing can pass from one side to the other. Lump the two tallies and amounts pass, but the
observer can no longer say which side an amount is on.

*After.* Let the observer instead keep one number for each diagonal: how much sits at each depth.
That is 7 numbers here, not 16. If the law treats all the cells of a diagonal alike in the total
rate at which they move one diagonal up and one diagonal down (single rates may differ from cell
to cell, and the two sides may differ in every rate), these 7 numbers obey a law of their own,
amounts pass both ways through the surface row, and the observer always knows how much is on each
side. And no observer who knows how much is on each side can keep fewer than 7, for any law of
single moves with rates that are not negative in which every cell can reach every other.

## 1. The decisive result

**Theorem (I4, with I3 and I9).** Take any finite set of cells split into two sides and a middle
set, with no move straight from one side to the other, and any law that keeps the total, has
rates that are not negative, and lets every cell reach every other. Let D_O be the number of
moves the worst-placed amount on the first side needs to reach a cell that can leave that side,
and D_I the same for the second. Then every set of readings that contains the two sides' amounts
and obeys a law of its own has at least

        D_O + D_I + 3   numbers.

On the board with single moves this is 2n − 1, and it is attained exactly by every such law that
treats the cells of each diagonal alike in how they change depth (I3 says these are exactly the
laws for which the depth numbers obey a law of their own). With single and paired moves and no
rate straight across it is 2⌊(n−2)/2⌋ + 3, and it is attained for every n by an explicit family of
laws (I9).

So a number of extra readings that does not depend on n can never restore a law of the observer's
own. The growth is linear in n, not quadratic: the observer needs a profile across the depth of
each side, not the pattern.

The lower bound is proved for every finite system and compiled in Lean
(`VERIFICATION/InterfaceClosureLemmas.lean`, `interface_lower_bound`). Two things enter the Lean
theorem as hypotheses: the levels of each side (the distances of the statement, entered as
functions with the three properties the proof uses), and one standard fact (a pattern at rest
that is positive everywhere, which every law of this kind has). The arithmetic behind the
paired-move family is compiled in Lean for every n.

**When the least number is reached (I8).** Exactly when the (D_O + 2)-th rate of change of the
first side's amount and the (D_I + 2)-th of the second's are combinations of the lower rates of
change of the two amounts. What the observer keeps is then one side's amount with that many of
its successive rates of change and of the other's.

**The same holds for an observer of one side only (I4b).** To forecast the amount on the outside
alone, under a law of single moves only with every move at a positive rate, the observer needs at
least n + 1 numbers, and among them at least one independent reading for every depth of the
*other* side. For laws that treat each diagonal alike with rates drawn at random it needs all
2n − 1 (one law at each of three to seven bands); at three bands there is such a law for which
n + 1 = 4 suffice (the reviewer's example). With paired moves fewer can do.

## 2. The smallest example and the smallest counterexamples

- **Smallest positive example (three bands, single moves; 5 numbers of 9).** Depth totals: from
  depth 2 down at 3; from depth 1 up at 1 and down at 2; from the surface row to the outside at ½
  and to the inside at 3/2; from depth −1 up at 1 and down at 2; from depth −2 up at 1/3. All 24
  rates are positive, single rates differ along a diagonal, the two sides differ, and the law is
  not its own mirror image. The five depth numbers obey a chain with those eight rates
  (`check_depth.py`).
- **Smallest case where paired moves help (three bands; 3 numbers of 9).** There every cell of a
  side can reach the surface row in one move. The three amounts (outside, surface row, inside)
  obey a law of their own as soon as the cells of each side move onto the surface row at one
  total rate, each surface cell feeds each side at one total rate, and nothing goes straight
  across.
- **Why "no move straight across" is in the theorem.** Two cells that exchange directly: 2
  numbers, where the formula would say 3. With moves straight across the proved bound is
  max(D_O, D_I) + 2, attained by two equal chains joined at one end.
- **Why "every cell can reach every other".** If the middle cell only receives, 2 numbers.
- **Why "moves reach only neighbours" matters.** If every cell of a side can jump to the other
  side at one total rate, the two amounts obey a law of their own by themselves: 2 numbers at any
  size. Locality is what makes the count grow.
- **The least number reached by readings that are not amounts of groups of cells.** Five cells,
  every listed rate positive, 4 numbers: the observer misses exactly one pattern, a mode of the law
  (I8 (c), `check_equality.py`).

## 3. Where the first part's obstruction comes from (I2)

The first part proved: with a tally for each side, nothing crosses. That rests on four things at
once, and exchange becomes possible when any one is given up.

1. Only cells at the edge of a side can leave it.
2. The tally adds, for a cell at the edge, only what it adds for cells deep in the side. It cannot
   tell "about to leave" from "far from leaving".
3. An amount that has left shows up where the side's own cells never show up.
4. Rates are not negative.

Give up 2 and keep the sides apart: the depth numbers (section 1). Give up 3: the lumped tally of
the first part, where amounts cross but the sides are not told apart. Give up 4: with paired
moves there are formal solutions that cross, every one with a negative rate (computed, five to
seven bands). Give up 1: the two-number case above.

**Paired moves do not rescue the tallies.** With single and paired moves, rates not negative and
seven bands or more, a tally for each side still lets nothing leave a side (two ways of counting
the surface cells) or nothing pass between the inside and the rest (the third way). Proved by a
positive form of the first part's lemma; computed at five and six bands.

## 4. Band-by-band information at the boundary is expensive (I5, I6, I7)

If the observer insists on reading the boundary band by band, the cost is of the order of a whole
side, cell by cell, not a profile:

- reading each surface cell: at least n(n+1)/2 numbers (single moves; exactly that for a law that
  is its own mirror image, the whole pattern for the other laws tried);
- reading one side's band tally while amounts are exchanged: what the observer keeps must tell
  apart any two patterns that differ only on the other side (for all laws but a thin exceptional
  set; at least (n−1)(n−2)/2 independent readings there in every case). That is not the same as
  reading each cell there: in a three-band example one cell's amount cannot be read;
- reading both sides' band tallies: the whole pattern, in every case computed (three to seven
  bands; no proof).

## 5. The four mechanisms the mission named

- **A boundary flux.** The net flow into a side is the first rate of change of its amount. Adding
  it is the first step; closure needs that rate of change, the rate of change of that, and so on,
  D + 1 of them on each side. A flux alone closes only where every cell can leave directly.
- **A small set of boundary variables.** None bounded independently of n (section 1); band-by-band
  ones cost a whole side (section 4).
- **A correlation.** This is the one that works. The depth of a cell is how far apart its two cast
  points are, so the depth numbers are the distribution of that separation; the two band tallies
  are only its two margins. No circulation reading was examined.
- **A finite memory.** Equivalent to the depth profile (I8): in the least case the observer's
  state is the amounts of the two sides together with D_O + 1 successive rates of change of one
  and D_I + 1 of the other.

## 6. What follows from what

- From keeping the total: one relation among the readings and their rates of change. No count.
- From what the observer reads: whether exchange is possible at all (section 3), and the cost of
  band-by-band readings (section 4).
- From how far a move reaches, a property of the class of laws: the least number (section 1).
- From a law assumed separately: that the least number is reached. With single moves the laws
  that treat each diagonal alike reach it, and some others do. With paired moves the laws of I9
  reach it for every n; they are built for the purpose (for instance most cells two diagonals
  from the surface must not use the paired move onto it). Laws that treat each diagonal alike
  also reach it with paired moves at every size from four to eleven bands, for particular rates
  (exact examples; the first was found by the reviewer); with rates drawn at random they need
  2n − 1; whether they can reach it at every size is open. Nothing here says the boundary obeys any of these laws.

## 7. Verification

    cd records/runs/20261114-interface-closure/VERIFICATION
    /Users/will/Developer/obelisk/package/.venv/bin/python -B run_all.py 7
    sh leanc.sh

- `run_all.py 7`: six checkers, **212 exact checks, 17 planted errors caught**, about ten
  seconds. Exact rational arithmetic; ranks on larger boards modulo a prime, used only where that
  is rigorous.
- `InterfaceClosureLemmas.lean`: ten theorems compiled against the main checkout's prebuilt
  Mathlib; standard axioms only.
- One independent adversary, which reviewed twice: `review.md`. It found no proved statement
  false. In the first review it found four sentences that said too much, each with an exact
  counterexample; all are corrected here. In the second it checked the corrections and the three
  statements added after the first, and found five small things, also corrected. No search of the
  literature was made in this part.

## 8. Where it stops

`REMAINING_OBSTRUCTION.md`. In one sentence: the least number is known, and a test for whether a
given law reaches it, but not a description of the laws that do, and nothing in the mathematics
picks a law.
