# Review record: the cost of the interface at finite accuracy

**tracker #226** (third part). Agent-written, 2026-11-14, by the owner (the worker session on
branch `claude/obelisk-breakthrough-ff14e7`). The mission asked for one adversarial review. One
independent adversary (the `starscream` agent, on Opus) reviewed the work at commit `f6d0df17`
and then looked a second time at what was changed and added. The reviewer is not the owner and
wrote only inside `reviews/`.

- First review: `reviews/adversary.md`, with its scripts and their outputs in
  `reviews/adversary/`. **Verdict: pass with changes, 15 findings** (1 wrong, 2 unproved,
  5 overstated, 7 other). The three theorems (F1, F2, F3 (a) to (c)) stand; every index,
  inequality and constant was checked. The one wrong claim was computed, not proved.
- Second look: `reviews/adversary_second_look.md` (below, section 3).

## 1. The findings and what was done

| # | Kind | Finding | Done |
|---|---|---|---|
| 1 | WRONG | "A coarser board of the same kind needs nearly all the numbers of the exact state" was true only of the one family of coarser boards I tried. A calibrated coarser board needs 42 to 55 per cent; a weighted projection 21 of 33 and 39 of 65 | Accepted in full. The sentence is gone from F4 (a), from the results page (the answer, the table of section 2, the comparison of section 4) and from the derivation. The reviewer's two families are rebuilt in `VERIFICATION/states_without_oscillation.py` and reported next to mine: 23, 39, 71, 123, 215 numbers at 5 per cent; 31, 57, 111, 209 at 1 per cent. The sentence about Aldous and Shepp now says "consistent with", not "why a coarser board cannot do better" |
| 2 | OVERSTATED | The results page stated the lower bounds without their hypotheses | "The answer" is rewritten around three cases (a deeper board; finer bands with steady transport; finer bands without net transport), and every bound carries its condition where it is stated |
| 3 | OVERSTATED | "A forecast good to 1 per cent needs 27 numbers": 27 is the cut board's number | Reworded: the cut board needs 27 (computed on 129 bands; 45 guaranteed); a forecast table needs 8 |
| 4 | UNPROVED | "By F3 the mean-square-best encoding is not the least for boards large enough" needed a lower bound that is not proved | The claim is dropped. In its place a computed fact: a forecast table fitted for the worst case needs 6, 7, 8, 10 numbers where the mean-square-best one needs 11, 15, 20, 28 (`worst_case_table.py`) |
| 5 | UNPROVED | F1 (b) for paired moves: realisability on the smaller board was shown for links only; "stays on that side until depth 0" is false with moves straight across | Both written into the proof, with the reviewer's three reasons; the statement now says "with or without moves straight across" |
| 6 | UNCLEAR | Order fails as soon as the paired rate exceeds the single rate, not only when it is "much faster"; the law of F4 (d) is on the edge | F3 (d), the results page and the derivation say so; `check_encoding.py` checks 1.0 against 1.05 |
| 7 | OVERSTATED | "The rates that are zero are exactly those such a law cannot have" left out the moves straight across, and the check is of totals | Restored in F5, the results page and the audit page |
| 8 | OVERSTATED | "Not sharp" for laws with rates straight across | "Not known to be sharp", on the results page and the audit page |
| 9 | OVERSTATED | "Every decisive source opened twice"; "every source below was opened by a scout" | Both corrected: Alon's paper was opened once, by the owner; some sources are secondary or from memory, as the tables already said |
| 10 | UNCLEAR | F2 (c): "computed exactly" (it is floating point), the horizon not named, 0.97 shown as 1.0 | F2 (c) gives 0.97, 1.20, 1.51 on two crossing times and 1.96 on 2.4, "in floating point on the true amounts" |
| 11 | UNCLEAR | n meant both the number of bands and the size of the table in F3 (c); which branch gives the 4 | The table size is now p throughout; the two branches are named, with what each gives at 20,021 bands (4 and 0.38) |
| 12 | UNCLEAR | Level laws in F1 (b) and F4 (f) | F1 (b): the error bound holds, and the cut chain is the level chain of a level law on a board with 2L bands. The remark moved to F3 (f), with the parts named and "nothing was computed for level laws" |
| 13 | UNCLEAR | Table D used other r than table A; some projected states have a rate that grows | Table D now runs at the r of table A (4.3 to 4.9 and 0.8 to 1.0 per cent on twelve crossing times); F4 (g) and the results page say such states are not good for all later times as they stand |
| 14 | UNCLEAR | b = 0 contradicts "irreducible" | a > b > 0 in F2 (b); the remark "(zero if b = 0)" removed |
| 15 | CHECK-GAP | Lemma A examples too loose; the Hoeffding constant; the last step of F3 (c); the F1 (c) limit check vacuous; the docstring of `check_delay.py`; the README's time grid | Lemma A is now checked where it is attained (the regular simplex) with a planted cube; the union bound is checked at the stated count and at half of it; both consequences of F3 (c) are checked for every table size up to 2000, with a planted "r > p/2"; the constants 2.2 and 3.1 are checked with planted 2.1 and 3.0; η₀ is computed and checked in `check_delay.py`; the README states the grid of each script and `tables.txt` has a table of grid sensitivity (G). 74 checks and 12 planted errors now, against 64 and 8 |

## 2. What was added after the first review

Two things, both mine, neither seen by the first review.

- **Fits for the worst case (F4).** While the review was running I found that the "encoding"
  column of my tables (best readings in the mean-square sense, least-squares rule) is far from
  the least forecast table: refitting the rule and the readings by linear programmes roughly
  halves the number at 17 bands and cuts it to a third at 129. The same idea applied to the
  projected state (its law kept, its encoding and reading refitted) saves about a fifth.
  Scripts `worst_case_table.py` and `fitted_state.py`.
- **F3 (e).** A state that runs by itself and may oscillate costs at most a power of log n on
  any finite horizon: the two amounts are mixtures of the damped oscillations of the uniformized
  chain, with a weight bounded through the variation of the amounts, and a sample of the mixture
  is a state. Proof in section 3 of the derivation; checks in `check_encoding.py`.

Together with finding 1 these change the comparison of the kinds of observer, which is why the
second look was asked for.

## 3. The second look

`reviews/adversary_second_look.md`, at commit `f0041139`, with scripts in
`reviews/adversary/second/`. **Verdict: pass with changes, 10 findings** (2 wrong, 2 overstated,
6 other). F3 (e) holds in substance; the fits are sound and were reproduced exactly at 17 and 33
bands; all 15 findings of the first round are repaired. The second look found errors in what I
had added and in what I had rewritten:

| # | Kind | Finding | Done |
|---|---|---|---|
| 1 | WRONG | In F3 (e) the formula for Γ is the integral only when J > V + 1; for short horizons it is too small or negative | Γ = J when J ≤ V + 1, in the statement, the proof and `check_encoding.py`, which now checks the value on seven pairs, short horizons included |
| 2 | OVERSTATED | "A state that may oscillate costs at most a power of log n" needs the surface row's share at rest to stay bounded below; with no net transport or transport away the bound exceeds the board at every size, so "the upper bounds of case 2 hold in case 3" was wrong for it | The condition is in the heading of F3, in F3 (e), in the results page (the answer, section 2, the comparison) and in "what is not claimed"; case 3 now claims only the bound for forecast tables; a check shows the guarantee growing faster than the board when the share shrinks |
| 3 | OVERSTATED | Case 2 ("finer bands, fixed time, steady transport") holds only if every rate is raised in the same proportion, so that the front sharpens; with the spread held fixed neither lower bound grows and the counts flatten | Case 2 states the scaling; the other way of cutting is reported with the reviewer's numbers (F4 (i), results page) and listed as not proved |
| 4 | WRONG | "does not oscillate, as a law of amounts cannot": a Markov state that is not reversible can oscillate; that a self-running state is expensive is computed only | The sentence is replaced: the laws of amounts of the same kind do not oscillate because they move one band at a time; others can, and nothing is proved about them; nothing proves a state must cost more than a table |
| 5 | CHECK-GAP | `worst_case_tables_128.txt` cited but not in the commit; the 129-band entries feed several sentences | The file is in the final commit; see section 4 for its 1 per cent entry |
| 6 | UNCLEAR | "About 10^11" should be about 4·10^10 depths; R₂ and R mixed | Corrected (first power of two where the bound falls below the number of depths: 2^35), with R₂T = 6K stated |
| 7 | UNCLEAR | F4 (h) said the fits are judged on a grid 4 times finer than the tables'; false for the fitted states | F4 (h) and the README state each script's grid |
| 8 | UNCLEAR | The "8" in the picture was not computed at 129 bands; case 1 claimed the smaller board for every law; "e^{−iiθ}" | All three corrected |
| 9 | CHECK-GAP | The checks of F3 (e) used only chains that settle fast; the bisection assumes success is monotone | Three slow chains added to the check of step 1; the bisection's assumption is stated in the script and the README |
| 10 | UNCLEAR | "What is not claimed" omitted four things | Added |

## 4. After the second look

Not seen by the reviewer: the repairs of the ten findings above, and the last entry of the
fitted forecast table (129 bands at 1 per cent). Its run ended after the second look and gave
21, not the 20 of an earlier run judged on a coarser grid; the statements and the results page
carry 21.

## 5. What was not reviewed

- The literature (the reviewer had no web access and judged the digest against the scouts'
  notes).
- The second part's exhaustive searches and the search that produced the eight paired examples.
- Level laws and laws whose totals vary with depth, numerically.
