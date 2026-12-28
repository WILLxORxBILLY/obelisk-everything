tracker #226

# Adversary, second look: interface closure

**Role.** Independent mathematical adversary (starscream), the same reviewer as the first round. I am
not the owner and wrote none of the reviewed files. **Commit reviewed:** `8b1659b4` on branch
`claude/obelisk-breakthrough-ff14e7`; the first round reviewed `221af3cd`. I read the changes with
`git diff 221af3cd 8b1659b4`. Scratch code and outputs for this round are in `reviews/adversary/second/`;
the first-round files are unchanged. Agent-written, 2026-11-14.

REVIEW: pass with changes (5 findings)

The three additions hold up.
- **I8 (a)**, the "if and only if": the proof is correct line by line, and my own random systems show no
  counterexample in either direction.
- **I8 (c)**, the five-cell example: everything in it recomputes.
- **I9 (e)**: the examples at n = 4, 5, 6 and 7 verify exactly with my own board code.

The eleven first-round corrections are all made correctly. I found nothing false among the Proved
statements. Four findings are wording; one is checker coverage. The most useful new fact concerns the
question the files leave open: a floating-point search finds laws the same all along the surface that
reach 2D + 3 at n = 8, 9 and 10, so the files' "a search … found none" points the wrong way.

## Findings, most severe first

**1. "A search at n = 8, 9, 10 that is not exhaustive found none" points the wrong way (low-medium).**
The sentence appears in STATEMENTS I9 (e) and in REMAINING item 2 ("a search at eight to ten bands that
is not exhaustive found none"), and the docstring of `VERIFICATION/paired_depth_examples.py` says the
same.

In the form REMAINING item 2 poses, my floating-point least-squares search finds positive rates for
N = 7, 8 and 9 (n = 8, 9, 10). All rates lie in [0.2, 5], and the half's total then obeys an equation
of the target order ⌈N/2⌉. The singular values of the normalised Krylov matrix of the half's total
show a clean gap:

| N (n) | target order | singular value at the target order | next singular value |
|---|---|---|---|
| 7 (8) | 4 | 2.5e-1 | 2.7e-14 |
| 8 (9) | 4 | 4.3e-3 | 1.9e-15 |
| 9 (10) | 5 | 6.9e-2 | 2.7e-14 |

Scripts: `second/halfchain_float_check.py`, output in `halfchain_float_check.out`, which prints the
rates.

I did **not** make these exact. Rounding the invariant space and solving the linear conditions moves
off the feasible set; `halfchain_search.out` records that attempt. So this is strong numerical
evidence, not proof. Still, the files' sentence should not read as evidence that no such law exists.

*Replacement:* "No exact example has been found at n ≥ 8. A floating-point search (the reviewer's)
finds positive rates at n = 8, 9, 10 with a clear gap in the singular values, so the answer there is
very likely yes; it has not been made exact."

**2. REMAINING item 1 drops "irreducible" (low).** It says: "at four bands with single moves,
8 groupings of the cells into 7 groups are closed for some law". The zero law closes every grouping, so
this needs "for some irreducible law", as I4 (d) says.

**3. Two loose sentences on the I9 (e) mechanism (low).**
- DERIVATION §6 (e): "a half needs a space of such patterns of dimension N − D − 1, carried into itself
  by W_O". "Such patterns" refers back to eigenvectors, but the elements of an invariant space need not
  be eigenvectors: there can be complex or non-diagonalisable blocks. What is needed is a space of
  patterns with total zero that W_O carries into itself; each element then has zero outflow
  automatically.
- REMAINING item 2 asks for *positive* rates on the chain. The class in I9 (e) allows rates that are
  zero, as long as the law stays irreducible. So the posed question is sufficient for the open case but
  not equivalent to it. Either say "rates not negative, the law irreducible", or note that positive
  rates is the stronger form.
- Everything else in the paragraph is right. A zero-total mode of W_O has zero outflow. Each
  independent such pattern lowers the count by one: the annihilator of the least observation splits
  exactly into a part for the outside and a part for the inside, so the count is 1 + k_O + k_I. With
  links alone there is none. For a fixed space the conditions are linear in the rates. Order below
  ⌈N/2⌉ is impossible, and ⌈N/2⌉ = D + 1 when N = n − 1.

**4. I8 (c): "every rate positive" and "the 10 groupings" (low).** The sentences are in STATEMENTS
I8 (c), RESULTS §2 and the text printed by `check_equality.py`.
- Only 6 of the 10 pairs of cells have moves between them. o1 touches only o0, and i0 touches only s1
  and s2. Say "every listed rate is positive".
- Of the 10 groupings into four groups, only 2 keep each group inside one sector: merging o0 with o1,
  or s1 with s2. The other 8 cannot contain both masses anyway. The claim as written is true; my
  recomputation finds all 10 not closed. Saying "the two groupings that keep the sectors apart are not
  closed (nor are the other eight)" is more informative.
- The headline sentence, "the least number can be reached by an observation that is not a grouping of
  cells", is right as worded. The least observation is unique, and its single missed pattern is not a
  difference of two cells, so no grouping equals it.

**5. Checker coverage: a broken `irreducible` is caught by crashes, not checks (low).** I re-ran my
first-round planted errors against the new suite (`second/plant_errors_2.py`, nmax = 7):
- **Tally weight on the column index changed from ½ to ⅓:** now caught, by 5 failing checks in
  `check_band_resolved`. Last round nothing caught it.
- **`is_closed` always True:** caught by 4 failing checks, one each in `check_depth`,
  `check_lower_bound`, `check_minimal_state` and `check_equality`, plus 1 missed planted error. Last
  round it was a single check.
- **`irreducible` always True:** one failing check in `check_minimal_state`. In `check_lower_bound` and
  `check_equality` it shows up only as a crash, because `radius` returns None.
- The exit code is 1 in all three cases, so the suite does notice each. Still, review.md's "negative
  controls added for both tests in each checker that uses them" holds for `is_closed` but not quite
  for `irreducible`.

## Confirmed

- **I8 (a) proof.** I read it line by line.
  - *"Only if":* B is independent, and pairing with π makes the coefficient of χ_O zero.
  - *"If":* VQ ⊆ V follows directly from the hypothesis.
  - *The step the coordinator flagged:* Q maps V⊥ into V⊥. Irreducibility gives ker Q = span{π}, and
    that one fact is all that is needed. π is not in V⊥, because χ_O π > 0. So Q is one-to-one on V⊥,
    hence onto V⊥. Then χ_I v = (χ_I Q) v′ = g_1 v′ = 0, so χ_I lies in V.
  - The coefficient of χ_O is indeed zero, and the criterion as worded, which leaves χ_O out of the
    combinations, is the right one.
- **I8 (a) tested** (`second/test_I8a_iff.py`, 3 seeds, my own generator), on irreducible systems with
  nothing straight across:
  - 5,453 systems in all, and (least number reached) agreed with (criterion holds) in every one: 3,597
    with both true and 1,856 with both false.
  - In 57 systems one half of the criterion held without the other, so the criterion does need both
    halves.
- **I8 (c) recomputed** from the rates in DERIVATION, typed by hand (`second/check_five_cells.py`):
  irreducible; D_O = 1, D_I = 0; the least observation has 4 numbers; Qv = −5v exactly, with
  χ_O v = χ_I v = 0; none of the 10 groupings is closed.
- **I9 (e) examples** (`second/verify_I9e_examples.py`): the rates were read from
  `paired_depth_examples.py` as data only and run on my own board code. For each of n = 4, 5, 6, 7:
  - the depth numbers are closed and the law is irreducible;
  - all links are positive, no rate goes straight across, and the halves differ;
  - D_O = D_I = D, and the least observation has exactly 2D + 3 numbers.
- **REMAINING item 2 as posed.** The reduction from the board to the half chains is exact, as derived
  in finding 3. The "yes" for N = 3, 4, 5, 6 matches the verified examples.
- **Corrected sentences.**
  - I6: "no two patterns that differ only on the inside give the same readings" is exactly equivalent
    to rank n(n−1)/2 on the inside. Both say that no nonzero pattern supported on the inside is missed
    by every reading.
  - I6's remark outside (H) is correct.
  - I4b's new wording is right, including "of rank at most D + 1 on the inside" for the laws of I9: the
    readings lie in the level numbers, which have D + 1 on the inside.
  - Also correct: I1, I4 (c), I9 (d) (my count of 1,651 groupings at n = 4 agrees), the prior-art
    sentence, and the RESULTS headline, table, picture and §§1, 4, 6.
- **Owner's suite.** `run_all.py 7` passes: six checkers, 206 checks, 17 planted errors caught, about
  8 s. `check_equality.py` tests what it prints. Its criterion check, its 40 level-by-level chains with
  their perturbed twins, its board cases and its five-cell check each compute the stated quantities.

## What I ran

All under `reviews/adversary/second/`:
- `test_I8a_iff.py`
- `check_five_cells.py`
- `verify_I9e_examples.py`
- `halfchain_search.py`: float search plus an exactification attempt, which failed for N ≥ 5 and is
  recorded as such.
- `halfchain_float_check.py`
- `plant_errors_2.py`: worked in a scratch copy, deleted afterwards.

I also recounted the n = 4 groupings into at most 5 groups (1,651, matching the files).

## What I did not check

- I did not make the n = 8, 9, 10 solutions exact, and I did not run interval arithmetic on them. They
  are floating-point evidence only.
- I did not lift those half-chain solutions to the board and check them there, though the reduction is
  exact.
- I did not search observations that are not groupings when rates go straight across, beyond the first
  round.
- I did not rebuild the Lean file this round; it is unchanged since the first round, with the same
  sha256 as the README states.
- I made no literature search.
- I did not check I2 (c) at n = 5, 6, I2 (d), I7, or anything about meaning.
