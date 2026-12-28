# Verification

**tracker #226** (interface closure). Agent-written, 2026-11-14. Exact checkers for the statements
in `../STATEMENTS.md`, each with planted errors that must make its check fail, and one Lean file.
Checked numbers show the arithmetic is right; they do not show that any model here is Will's
theory.

## Run

    cd records/runs/20261114-interface-closure/VERIFICATION
    /Users/will/Developer/obelisk/package/.venv/bin/python -B run_all.py [nmax]
    sh leanc.sh

`nmax` (default 7) is the largest number of bands in the exact checks on the board; the whole
suite takes about ten seconds at 7. `check_minimal_state.py` is always run up to 12 bands at
least, whatever `nmax` is. Only the Python standard library is used: exact work is in
`fractions.Fraction` with the Gaussian elimination of `exact.py`. `-B` keeps Python from writing
cache files. The exit code is 0 only if every check passes and every planted error is caught.

**Ranks modulo a prime.** On larger boards some ranks are computed modulo the prime 2⁶¹ − 1. A
rank modulo a prime never exceeds the true rank, so every "at least" read off such a computation
is rigorous. "Exactly d" is claimed only where d is also an upper bound established otherwise:
the whole space, or the dimension of a closed observation in hand that contains the readings
(its closure is checked in exact fractions, or follows from equal totals group by group).

## What each file checks

| File | Statements | How | Result at nmax = 7 |
|---|---|---|---|
| `check_obstruction.py` | I2 | Links and paired moves, counts D, E, F, n = 5, 6, 7. The closing space (all "laws", rates of either sign, for which the count is closed) is computed exactly. The relations of Lemma B and the positive relation of Lemma C are worked out from the count alone and tested on every closing law; at n = 7 they cover every cell next to the surface. The relations between a rate straight across and the rates onto the surface row; that closing "laws" which cross exist for D and F and none for E; the lumped tally closes with every rate positive | 20 checks, 3 planted errors caught |
| `check_depth.py` | I3, I8 | The solution space of "the depth numbers are closed" against the stated family, for links (n = 2..6), links with the exchange straight across (n = 2..5) and links with all paired moves (n = 2..5); the chain on depths entry by entry; the three-band example; the memory basis of I8 (n = 3..6) | 34 checks, 3 planted errors caught |
| `check_lower_bound.py` | I1, I4, I4b | The board with links, n = 3..7: four kinds of law (the least observation is at least D_O + D_I + 3 and at least 2n − 1; recorded: the whole pattern) and laws the same all along the surface (exactly 2n − 1); exact fractions at n = 3, 4, 5; 65 random layered chains in exact fractions; one side's observer, with the reviewer's three-band law that reaches n + 1 and the laws of I9 that go below it (so "links alone" is needed); what each hypothesis does (direct exchange, a middle cell that only receives, two paths joined at one end, exchange at any range); paired moves with one random law the same along the surface for each n | 69 checks, 3 planted errors caught |
| `check_band_resolved.py` | I5, I6, I7 | Reading each surface cell (n = 2..7; laws unchanged by exchanging the indices give exactly n(n+1)/2); the path-weight matrices; the outside's band tally restricted to the inside (n = 3..7); the entry matrix, tied to the tally's own definition; the degenerate case; the reviewer's example in which full rank on the inside does not let one cell be read; the tally's weights checked against the stated definition; both tallies, five kinds of law (computed) | 55 checks, 3 planted errors caught |
| `check_minimal_state.py` | I9, I4 (d) | The level of a cell, n = 3..60, by inspection of every cell; for n = 3..12 an exact law built from the levels: rates not negative, irreducible, nothing straight across, both ways through the surface row, sides different, the 2D + 3 level numbers closed (equal totals group by group for every n, and the kernel test for n ≤ 9), the least observation exactly 2D + 3; laws with rates straight across, n = 4, 6, 8, 10; negative controls for the closure and irreducibility tests; I9 (e): exact laws the same all along the surface that reach 2D + 3 at every n from 4 to 11 (`paired_depth_examples.py`); exhaustive search over groupings of the cells (links: fewest 2n − 1 at n = 3, 4, with 8 groupings of 7 groups at n = 4; with paired moves and rates straight across allowed: none below 2D + 3 at n = 4 and n = 5) | 26 checks, 3 planted errors caught |
| `check_equality.py` | I8 | The criterion of I8 (a) against the least observation computed directly: 65 random chains; 40 chains with equal totals level by level and the same 40 with one rate changed; three kinds of law on the board (n = 3, 4, 5); the basis of I8 (b); the five-cell example of I8 (c), with all 10 groupings into four groups tested | 8 checks, 2 planted errors caught |

Total at nmax = 7: **212 checks, 17 planted errors caught.**

`board.py` (the board, moves, laws as matrices, the closing-space solver, the least closed
observation exactly and modulo a prime, the readings) and `laws.py` (families of laws) are the
shared helpers; `exact.py` is copied from the first part; `paired_depth_examples.py` holds the
exact rates of the eight examples of I9 (e).

The reviewer planted errors of its own in a scratch copy (`../reviews/adversary/plant_errors.py`).
Two of them were not caught at the time (a wrong weight in the band tally; a closure test that
always says yes was caught by one checker only). The tally's definition is now checked directly,
and each checker that relies on the closure test or on the irreducibility test has a case in
which the test must say no. In its second look the reviewer found the wrong weight caught by 5
checks and the closure test by 4; the irreducibility test was then given a first check of its own
in the two checkers where a wrong one had only made the script stop.

## Lean

`InterfaceClosureLemmas.lean`, compiled by `sh leanc.sh` against the main checkout's prebuilt
Mathlib (it reads that checkout, writes nothing there, runs no `lake` command, downloads
nothing). It is not part of the repository's Lean build and is not run by `run_all.py`. Ten
theorems:

- `interface_lower_bound`: I4 (a) for any finite set of cells. Hypotheses: a law (rates off the
  diagonal not negative, columns summing to zero); each sector graded by levels with the three
  properties of the derivation's section 4; no rate straight between the sectors; a pattern at
  rest, positive everywhere (**a hypothesis**: its existence for an irreducible law is standard
  and not formalised).
- `own_sector`, `other_sector`: Lemmas 1 and 2 of the derivation.
- `level_le`, `level_attained`, `level_zero_depth`, `level_down`, `level_up`, `level_surface`,
  `level_surface_last`: I9 (a) for every n.

The build of 2026-11-14 printed ten lines, each `depends on axioms:` followed by a subset of
`[propext, Classical.choice, Quot.sound]`, with no warning and exit code 0; sha256 of the file
`d566d9cabd177e1c107041e30acf9c4cbc8ee9655411ba5a32290bd6cd11a9c7`.

## What is not checked here

- The proofs for general n are in `../DERIVATION.md`; the scripts confirm them at the sizes run.
- I7, and the parts of I2, I4b, I5 and I9 marked "Computed" on the statement sheet, are
  computations at the sizes named and nothing more.
- The exhaustive searches cover groupings of cells only, not observations that weigh cells.
- The examples of I9 (e) at n = 6 to 11 were found by a numerical search outside this folder and
  are only verified here.
- Nothing here tests any statement against the approved text, or against nature.
