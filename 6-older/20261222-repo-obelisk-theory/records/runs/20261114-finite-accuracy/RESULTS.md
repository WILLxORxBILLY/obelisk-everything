# Results: what the interface costs when forecasts only have to be nearly right

**tracker #226** (third part). Agent-written, 2026-11-14, by the worker session on branch
`claude/obelisk-breakthrough-ff14e7`. Candidate mathematics about the records' encoding. Nothing
is adopted, no law is chosen, nothing here says which boundary law holds, and nothing gives a
meaning to any word of Will's. Statements: `STATEMENTS.md`. Proofs: `DERIVATION.md`. Checks:
`VERIFICATION/`. Prior art: `PRIOR_ART.md`. Audit of the paired-move results: `PAIRED_AUDIT.md`.
Review: `review.md`.

## The question

The second part showed that an observer who wants to follow *exactly* how much sits on the
outside and on the inside must carry about two numbers for every band of the board: 2n − 1 on a
board with n bands when amounts move one cell at a time, about half of that with paired moves.
The question put for this part: does that cost stay large when the forecast only has to be right
to within a small error, over a fixed stretch of time?

## The answer

It depends on what is held fixed while bands are added, and on what the observer is required to
be. There are three cases.

**1. The board gets deeper: more bands at the same rates, the same time allowed.** Then the cost
stops growing. What matters is how many moves an amount can make in the time allowed, not how
many bands there are. This is proved for every law, on any set of cells. For laws that are the
same all along the surface, and for the level laws, the observer can even be a law of the same
kind on a smaller board.

**2. The same depth is cut into finer bands, the time allowed is fixed, amounts are carried
toward the surface at a steady speed, and every rate is raised in the same proportion as the
number of bands.** A fixed share of the bands then arrives within the time allowed, and the
front in which they arrive becomes sharper as the bands get finer. (In the tables this is the
same thing as keeping the rates and lengthening the time allowed in step with the board.) Then
the cost keeps growing, but at very different rates for three kinds of observer, which must not
be confused:

- a **forecast table** (a few numbers read once, and a table computed beforehand that turns them
  into forecasts) is cheap: 6, 7, 8, 10 numbers on boards of 17, 33, 65, 129 bands at 5 per cent,
  where the exact observer needs 33 to 257. It is proved that its cost grows at most like a power
  of the logarithm of the number of bands;
- a **state that runs by itself and may oscillate** needs about twice the square root of the
  number of bands in the computations (9, 12, 16, 22 on the same boards). It is proved that on
  very large boards such a state, too, can be had for a power of the logarithm, provided the
  surface row keeps a fixed share of the amount at rest;
- a **state that runs by itself without oscillating** costs far more. A law of amounts of the
  same kind on a coarser board, the best one found, needs 23, 39, 71, 123 numbers on those
  boards: 70 down to 48 per cent of the exact number. It is proved that any state without
  oscillation needs at least of the order of the square root.

It is also proved that no observer of any kind gets by with a fixed number of numbers in this
case, for laws whose surface row keeps nearly all of what reaches it: the cost grows at least
like the logarithm.

If the bands are cut finer while the spread of the front is held fixed instead, the front does
not sharpen, neither lower bound grows, and the computed counts grow more slowly (the reviewer's
computation: 12, 15, 18, 22 numbers for the mean-square-best table where case 2 has 11, 15, 20,
28). Nothing is proved for that way of cutting.

**3. The same depth is cut into finer bands and there is no net transport** (amounts only
spread), or the transport is away from the surface. Then the computations show no growth to
speak of: a forecast table needs 5 or 6 numbers on the boards tried. Nothing is proved for this
case beyond the bound for forecast tables of case 2, which holds for every law that moves
amounts one band at a time. The bound for states that oscillate is of no use here, because the
surface row's share at rest shrinks as bands are added.

So the exact cost is not an artefact of asking for exactness, and it is not the price of
information either. For forecasting, the information needed is small. What the proofs and the
computations single out as expensive is a state that does not oscillate, and the laws of
amounts of the same kind are of that sort, because they move amounts one band at a time. A state
that runs by itself and may oscillate comes out about twice the size of a forecast table in the
computations; nothing proves that it must be larger. A law of amounts of another kind can
oscillate (three places in a ring do), and nothing is proved about those.

## A picture

Case 1. Within the time allowed an amount can make only so many moves. Bands farther from the
surface than that cannot send anything across, so they may as well be one band.

```
 far end of the outside                              surface row
 | n-1 |  ...  | L+2 | L+1 ||  L  |  ...  |  2  |  1  |  0  | inside ...
 '-- too far to reach the --'  '-- near enough to matter --'
     surface in the time            keep these L bands
     allowed: treat as one
```

Before: 2n − 1 numbers. After: the board cut at depth L, with 2L + 1 numbers, where L depends on
the time allowed and on the accuracy and not on n. For the law of the tables, over a time in
which an amount makes about 12 moves, the cut board needs 27 numbers for 1 per cent (computed on
129 bands; the proof guarantees that 45 are enough on every board). A forecast table needs
fewer still: 8 (computed on 17, 33 and 65 bands).

Case 2 is what happens when the time allowed is long enough for the far bands to arrive: L is
then a fixed share of n, and the cut saves nothing.

## 1. Over a fixed stretch of time the cost stops growing (proved, F1)

Write R for the fastest rate at which an amount leaves a cell and T for the time allowed, so that
RT is about the number of moves an amount can make. Then:

- **Any law, any set of cells.** The two amounts can be forecast to within ε by a state of
  2k + 2 numbers that runs by itself, as soon as k + 1 ≥ e·RT + ln(1/ε). The number of cells does
  not enter.
- **Laws that are the same all along the surface.** The board cut at depth L, with everything
  deeper put on depth L, is a law of the same kind on a board with L + 1 bands. Its two amounts
  differ from the true ones by at most the chance that a Poisson number of mean RT reaches L
  (reaches L/2 when paired moves are allowed, since they cover two depths at once).
- **Singular values.** The observability operator over [0, T] has at most 2⌈e·RT + ln(2.2/ε)⌉ + 1
  singular values above ε, whatever n. Computed at T = 4: the numbers above 0.1, 0.01 and 0.001
  are 5, 10 and 12 for 33, 65, 129 and 257 bands alike.

The one assumption that carries this is that RT stays fixed while bands are added (case 1). When
the same depth is cut finer and the rates are raised so that crossing it takes the same time, RT
grows with n and this section gives nothing.

## 2. When the far bands have time to arrive (case 2)

**What is proved.**

- *A state without oscillation cannot fall sharply late (F2).* With steady transport toward the
  surface, an amount that starts m bands away stays on its side for about m moves and then
  leaves within about √m moves. A state that runs by itself with only real rates, with r
  numbers, cannot produce a fall that sharp that late unless r is of the order of √m. The proof
  uses a published inequality for sums of real exponentials (Borwein and Erdélyi, 1996). Its
  constant is small: computed on the actual amounts it gives two numbers at 513 bands. What it
  establishes is that the cost of such a state grows without limit.
- *A forecast table costs at most a power of log n (F3 (a), (b)).* When amounts move one cell at
  a time they never overtake one another. So everything the two amounts will ever do is a mixture
  of the cumulative amounts ("how much sits at this depth or deeper"), and a table of cumulative
  amounts can be stored approximately in few numbers. One set of readings then serves every
  horizon and every law of this kind.
- *So does a state that runs by itself, if it may oscillate and the surface row keeps a fixed
  share at rest (F3 (e)).* The two amounts are also mixtures of damped oscillations, and a sample
  of those is a small state whose rates do not grow. This is proved for any finite horizon. The
  bound worsens as the surface row's share at rest shrinks.
- *No scheme has a bounded cost (F3 (c)).* For laws with steady transport toward a surface row
  that keeps at least 95 per cent of what reaches it, the forecasts at the times between
  crossings tell the starting depths apart, and that cannot be done for ever more depths with a
  fixed number of numbers. The bound grows like the logarithm.

The three bounds of F3 are statements about the rate of growth, not about boards one could
build. The two constructions are worse than the exact observer until the board has more than
about 4·10^10 bands (at 5 per cent; for the state, with the surface row holding 0.3 at rest);
the lower bound gives 4 numbers at 20,021 bands.

**What the computations show (F4).** For the law "toward the surface 2, away 1" over two crossing
times, at 5 per cent, with the least number found for each kind of observer:

| Bands | Exact | Forecast table | State that oscillates | Law of amounts on a coarser board |
|---|---|---|---|---|
| 17 | 33 | 6 | 9 | 23 |
| 33 | 65 | 7 | 12 | 39 |
| 65 | 129 | 8 | 16 | 71 |
| 129 | 257 | 10 | 22 | 123 |
| 257 | 513 | (not run) | (not run) | 215 |

Each number is what one construction achieves, so each is an upper bound for its kind. The
forecast table is fitted for the worst case; the table with the best readings in the mean-square
sense needs 11, 15, 20, 28, 38. The state that oscillates keeps the law of the readings
restricted to those directions, with the way a pattern is turned into its numbers and the
reading of the forecasts fitted for the worst case; its rates are complex and it is not a law of
amounts. Left to run for twelve crossing times it keeps its accuracy, but several such states
have a rate that grows very slowly, so they are not good for all later times as they stand. The
law of amounts on a coarser board keeps the first few depths as they are and merges the deeper
ones with rates chosen to match both the speed and the spread; it is the reviewer's, and it
replaced a poorer family of mine that had led me to say a coarser board saves nothing.

At 1 per cent the same three kinds need 10, 13, 16, 21; 12, 17, 22 (to 65 bands); and 31, 57,
111, 209.

**The mean-square count asked for** (singular values of the observability operator above 0.1)
at two crossing times is 5, 7, 9, 12, 16 on boards of 17 to 257 bands: a factor of 1.3 to 1.4
each time the board doubles. It asks more than accuracy per unit amount of a pattern spread
thinly over many bands, which is why it grows faster than the forecast table. Its growth is
computed, not proved.

## 3. No net transport, or transport away (case 3)

With no net transport, over a time long enough for amounts to spread across the whole board, a
forecast table fitted for the worst case needs 5 numbers at 17 and at 33 bands (7 and 8 for
1 per cent), and the mean-square count stays at 3 or 4 from 17 to 129 bands. With transport away
from the surface the mean-square-best table needs 6 at every size from 17 to 129 bands (a fitted
one was not run). Computed on two to four board sizes; not proved.

## 4. The kinds of observer compared

| | Exact (second part) | Nearly right, fixed number of moves (case 1) | Nearly right, steady transport, time for the far bands to arrive (case 2) |
|---|---|---|---|
| **Forecast table** (numbers read once; the rule computed beforehand) | 2n − 1 | bounded (proved); 5 to 8 numbers in the computations | at most a power of log n (proved); at least log n when the surface keeps what it receives (proved); 6 to 10 numbers on 17 to 129 bands |
| **State that runs by itself, may oscillate** | 2n − 1 | bounded (proved) | at most a power of log n on any finite horizon when the surface row keeps a fixed share at rest (proved, useful only on enormous boards); at least log n (proved, same condition as the table); about 2·√n in the computations |
| **State that runs by itself without oscillation**, which includes every law of amounts of the same kind on a smaller or coarser board | 2n − 1 | bounded: the board cut at depth L (proved) | at least of the order of √n (proved, small constant); 42 to 70 per cent of the exact number for the best coarser board found |
| **State good for all later times** | 2n − 1, and it is one | not applicable | not known: the proofs for small states are for finite horizons |

A forecast table is not a state. Its numbers are read once and nothing says what they should be
later; it cannot be handed on and used again. In the computations the table is about half the
size of the best state found, and four to twelve times smaller than the best law of amounts of
the same kind.

## 5. Paired moves

At a fixed stretch of time paired moves do not change the conclusion. The proved limit is about
twice as large, because a paired move covers two depths; the computed count is no larger (5, 9,
12 against 5, 10, 12 at the same R). Over two crossing times the growth is the same, with about
three quarters as many numbers as single moves of the same speed (33 against 43 at 257 bands for
the mean-square-best table; 5, 6, 7 for the fitted table at 17, 33, 65 bands). One thing does
change: a paired move can carry a deeper amount past a shallower one, so the argument that
amounts keep their order holds only when the paired move toward the surface is no faster than
the single one. The law computed has the two equal and is exactly on that edge.

## 6. The audit of the paired-move results of the second part

Done before anything was built on them (`PAIRED_AUDIT.md`). New code that shares nothing with the
second part's rebuilt the eight exact examples (4 to 11 bands) and the level laws (3 to 12
bands), checked every hypothesis of the Lean theorem on each, and counted the numbers of the
least closed observation: exactly 2⌊(n−2)/2⌋ + 3 every time. 35 checks pass, two planted errors
are caught, and the Lean file compiles again with the standard axioms only. No error was found.
One thing was added: in the eight examples, the totals that are zero are exactly those a law the
same all along the surface cannot have without a move straight across. The bound is proved for
laws with nothing straight across; for laws with rates straight across it is not known to be
sharp, and the examples the same along the surface stop at 11 bands.

## 7. What is classical and what is specific to the interface

From the prior-art audit (`PRIOR_ART.md`; eight scouts for five literatures, the scouts'
decisive sources opened a second time; the sources for F3 were opened once, by me, afterwards):

- **Classical:** that the least closed observation is the span of the readings and their rates
  of change (Kalman; exact linear lumping); the criterion for depth numbers to be closed
  (lumpability of Markov chains, Kemeny and Snell); that a least closed observation need not be a
  grouping.
- **A known technique, here applied to something new:** the lower bound of the second part. Its
  mechanism (a power of the law vanishes below the distance and not at it) is published for the
  controllability of networks (Yazıcıoğlu, Abbas and Egerstedt, 2016; Zhang, Cao and Camlibel,
  2014), and half of the one-sided bound is a lemma of Godsil (2012) for undirected graphs. The
  statement with two sets, a separating middle set and the distance to a cell that can leave was
  not found.
- **Not found:** the statements about the board (2n − 1 exactly; the band-by-band costs; the
  paired-move results) and the obstruction lemma.
- **This part:** F1 is classical in its means (uniformization, truncation, the theorem of
  Schmidt, Eckart and Young). F2 applies a classical inequality; no source was found that links
  it to forecasting amounts. F3 puts textbook facts together (a chain that moves one step at a
  time keeps order; a table close to the identity has high rank, Alon 2009; a mixture can be
  replaced by a small sample of its terms); whether those combinations are in the literature was
  not searched.

"Not found" means not found in the searches made. None of it should be called new without a
wider search.

## 8. How it was checked

`VERIFICATION/run_all.py`: four checkers, 77 checks, 12 planted errors caught, about 15 seconds.
The core of F1 is checked in exact rational arithmetic; the rest in floating point on random and
named laws. Five scripts make the tables. One independent adversary reviewed the work at commit
`f6d0df17` (15 findings: one wrong computed claim, the coarser boards; two proof steps to
write out; sentences that dropped a hypothesis; checks that could not fail), and then looked a
second time at what was changed and added (10 findings: a formula of the new statement F3 (e)
that was wrong for short horizons; two conditions missing from this page; a wrong sentence about
laws of amounts). Both rounds are applied (`review.md`).

## 9. Where it stops

- The least number of numbers for a state good for all later times is not determined. The small
  states proved to exist are for finite horizons.
- For a state that oscillates, the computations need about 2·√n numbers and the proof says a
  power of log n is enough on enormous boards, when the surface row keeps a fixed share at rest.
  What the least is at ordinary sizes is not known, and nothing proves that a state must cost
  more than a forecast table.
- Laws of amounts that are not of the same kind as the board's (not reversible, able to
  oscillate) were not studied.
- Case 2 is one way of cutting the same depth finer. With the spread held fixed nothing is
  proved.
- For a law of amounts of the same kind, the best found needs 42 to 70 per cent of the exact
  number, the share falling slowly; only the square root is proved as a lower bound.
- The proved constants are far from the computed numbers in every case.
- The growth of the mean-square count at long horizons, and the absence of growth without net
  transport, are computed, not proved.
- The tables are for five laws with the same totals at every depth, on boards of up to 257
  bands; every number in them is what one construction achieves.
- None of this says which law the boundary has.
