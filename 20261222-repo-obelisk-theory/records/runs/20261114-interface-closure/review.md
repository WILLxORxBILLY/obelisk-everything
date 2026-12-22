# Review record: the interface closure problem

**tracker #226** (continued). Agent-written, 2026-11-14, by the owner of the run (the worker
session), recording the review and what was done about each finding. The reviewer's own reports
are in `reviews/`; they are the authority on what it found.

One independent mathematical adversary was used, as the mission asked (the `starscream` agent on
Opus 5.5). It did not write any of the reviewed files. It reviewed twice: the first version
(commit `221af3cd`), and then the corrections and additions made after that (section 3).

## 1. First review (commit `221af3cd`)

Report: `reviews/adversary.md`; its code and outputs: `reviews/adversary/`.

**REVIEW: pass with changes (11 findings).** In its words: none of the statements tagged Proved
or Lean turned out false; four sentences said more than is true, each with an exact
counterexample; the rest was wording and checker coverage.

What it confirmed with code of its own, written from the statement sheet without the owner's
helpers: I4 (a), (b), I4b and the basis of I8 on 7,453 irreducible random systems (no violation;
equality in 3,621, the basis exact in every one); I5 and I6 with rates set to zero wherever the
hypotheses allow; I3 and its count; I4 (d) (74,759 groupings, exactly 8); I2 (c); I9 (a) for
n = 3..40, I9 (b) for n = 3..8, I9 (c) and the proof in I9 (d). It rebuilt the Lean file (exit 0,
ten lines, standard axioms only) and found the statement of `interface_lower_bound` to match
I4 (a), with the levels and the pattern at rest as hypotheses.

## 2. What was done about each finding

| # | Finding | What was done |
|---|---|---|
| 1 | I9 (e) and RESULTS §6 said paired-move laws the same all along the surface "still" need 2n − 1. False: at n = 4 such a law reaches 2D + 3 = 5 (`reviews/adversary/cex_depth_uniform.py`, case C) | Reproduced with the owner's code. I9 (e) rewritten: such laws can reach 2D + 3; exact examples at n = 4 (the reviewer's), 5 (by hand) and 6 to 11 (found by a numerical search, made exact, verified exactly on the board; 8 to 11 were added after the second look), all in `VERIFICATION/paired_depth_examples.py` and checked by `check_minimal_state.py`; with rates drawn at random 2n − 1; open for every n. The mechanism is in DERIVATION §6 (e). "Built for the purpose" is now said only of the laws of I9 (b). REMAINING item 2 poses the open question |
| 2 | I4b's computed sentence and RESULTS §1 said laws the same along the surface need all 2n − 1 for the outside's mass alone. False at n = 3 (4 suffice) | Reproduced. Both sentences now say "with rates drawn at random", and record that n + 1 is reached at n = 3. The reviewer's law is a check in `check_lower_bound.py` |
| 3 | I4b's board sentence lacked "links alone"; with the laws of I9 the numbers are smaller | Added "for a law of links alone" in STATEMENTS, DERIVATION and RESULTS; the laws of I9 at n = 5, 7 are a check that the words are needed |
| 4 | I6's gloss "it determines the amount on every inside cell" is false; RESULTS §4 repeated it | Replaced by what full rank does say (no two patterns that differ only on the inside give the same readings), with the reviewer's three-band example stated and checked (`check_band_resolved.py`) |
| 5 | Headline wording dropped hypotheses ("no rate straight across"; "whatever the law"; "every law"; "over all laws") | All four places corrected in RESULTS and STATEMENTS |
| 6 | The prior-art sentence had the eigenvalue bound the wrong way round; nearby prior art not named | Sentence corrected. The line of work the reviewer names from memory (distance partitions and controllable subspaces of networked systems) is recorded as unchecked, to be searched before any novelty wording; no literature search was made in this part (the brief excludes outside services) |
| 7 | I1: "the least addition is unique as a space" | Now "the least closed observation containing Λ is unique" |
| 8 | I6's last sentence was outside (H) and said "any" for "least" | Reworded as a remark outside (H) about the least closed observation |
| 9 | RESULTS §1 understated what the Lean theorem assumes | RESULTS now names both hypotheses (the levels, the pattern at rest) |
| 10 | Checker coverage: a wrong tally weight not noticed; `is_closed` and `irreducible` thinly guarded; "closed" printed without a check for n ≥ 10; DERIVATION said n = 3..12 | The tally's definition is checked directly and the entry matrix is tied to it; negative controls added for both tests in each checker that uses them; closure of the level numbers is checked for every n by equal totals; `run_all.py` always runs that checker to 12 bands and the texts say so |
| 11 | The n = 3 part of the I9 (d) search proves nothing | Said so in STATEMENTS; the reviewer's exhaustive search at n = 5 (1,038 groupings, none closed) repeated in `check_minimal_state.py` and cited |

## 3. Added after the first review, and the second look

Added by the owner after the first review, so not seen in it:

- **I8 (a)**: a necessary and sufficient condition for the least number of I4 (a) to be reached
  (proof in DERIVATION §4; `check_equality.py`).
- **I8 (c)**: the five-cell example in which the least number is reached by an observation that
  is not a grouping.
- **I9 (e)**: the examples at n = 5, 6, 7 and the paragraph on the mechanism.
- The corrected sentences of section 2.

These were given to the same adversary for a second look (commit `8b1659b4`). Report:
`reviews/adversary_second_look.md`; its code and outputs: `reviews/adversary/second/`.

**REVIEW: pass with changes (5 findings), all low or low-medium.** In its words: the three
additions hold up; the eleven first-round corrections are all made correctly; nothing false among
the Proved statements.

What it confirmed: the proof of I8 (a) line by line, and the equivalence on 5,453 irreducible
random systems of its own (3,597 with both sides true, 1,856 with both false; in 57 one half of
the criterion held without the other, so both halves are needed); the five-cell example
recomputed from the rates typed by hand; the examples of I9 (e) at n = 4, 5, 6, 7 on its own
board code; the corrected sentences of I1, I4 (c), I4b, I6 (the new wording is exactly equivalent
to full rank on the inside) and I9 (d); the suite (206 checks, 17 planted errors caught at that
commit); its own planted errors against the new suite (the wrong tally weight now caught by 5
checks, a closure test that always says yes by 4).

| # | Finding | What was done |
|---|---|---|
| 1 | "A search at n = 8, 9, 10 … found none" points the wrong way: its floating-point search finds such laws there | Settled by exact examples: the owner's search, with a better way of making the solutions exact, gives laws at n = 8, 9, 10 and 11, verified exactly on the board (`check_minimal_state.py`). The sentence is gone; I9 (e) now says "every n from 4 to 11", and the question for every n stays open |
| 2 | REMAINING item 1 dropped "irreducible" | Added |
| 3 | DERIVATION §6 (e): "a space of such patterns" should be a space of zero-total patterns carried into itself; REMAINING item 2 asked for positive rates, more than the class requires | Both reworded. REMAINING item 2 now asks for rates that are not negative with every depth reachable, and notes that all the examples have every rate positive |
| 4 | I8 (c): "every rate positive" (only 6 of the 10 pairs of cells are joined), and only 2 of the 10 groupings keep the sectors apart | Reworded in STATEMENTS, DERIVATION, RESULTS and the checker's printed line |
| 5 | A broken irreducibility test was caught by a crash, not by a check, in two checkers | Each of the two now begins with a check that the test says no on a law that is not irreducible and yes on one that is |

The corrections of this table and the examples at n = 8 to 11 were made after the second look and
have been checked by the owner only (the suite: 212 checks, 17 planted errors caught).

## 4. What no reviewer checked

- I2 (c) at n = 5, 6, I2 (d) and I7: computed by the owner's checkers only.
- Lemma B of the first part was read, not re-derived.
- The literature.
- Anything about what the statements mean for the theory. None of them says what the two sides
  are or what law the boundary obeys.
