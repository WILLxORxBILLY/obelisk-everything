# Recheck of track5 (05_PREDICTIVE_SUFFICIENCY_DT.md and its scripts)

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory.

Recheck by a fresh reviewer who wrote none of it; only what changed after review is rechecked. Nothing in FIN was edited.

**Verdict: residual fixes needed.** The revision is sound on the arithmetic. The final script reproduces the pasted output line for line, and so do the sweeps. Every new number I tested is right. Every planted error, the three the first reviewer reported as not caught and three new ones aimed at the new checks, is now caught. One wording problem carries weight. The first screen says that the brief's sentence does not fail on location for the lit-to-dark switch under Shadow, because the largest disagreement is "usually before the jump and close to the threshold". That count of 18 of 28 includes the 8 fast sweeps, and the document itself shows (T5-3e, P3-START) that at the fast sweeps the largest value is a start-up transient. Leaving them out, it comes before the jump in 10 of 20 settings and after it in 10. The rest are minor.

## 1. Runs (from OUT/checks)

| run | exit | runtime | summary |
|---|---|---|---|
| `PY FIN/track5_verify.py` | 0 | 714.5 s (six mutants running at the same time; the document gives 282.6 s) | `SUMMARY T5: 57/57 checks passed`; output identical to the pasted block apart from timing lines (`recheck_track5_run.out`) |
| `PY FIN/track5_sweeps.py 11 full` | 0 | 325 s | identical to the pasted sweeps block once timings and warnings are removed. The pasted warnings cite `track5_exp.py` lines 374 to 377, the final file line 391, so the pasted sweeps were run before a later edit of that file; the numbers are unchanged (`recheck_track5_sweeps11.out`) |
| `recheck_track5_independent.py` | 0 | a few s | D definition CONFIRMED; section recount below |

## 2. What changed since review, and what I found

| change | verdict | how |
|---|---|---|
| T5-3A counts: 18 before / 10 after of 28; median 0.040 below the fold, half within 0.045; D above 2x baseline at -4 leads 2/28 (variance 16/28); Kendall > 0.3 0/28 (16/28); timing from 254 t before to 10 t after; [-127, +5] leads | confirmed as numbers; **narrower than worded** in the lead (R1) | my own parser of the pasted sweeps block, every setting line, recomputed (`recheck_track5_parse.py`) |
| T5-3B: after in 22/26; 11/24 vs 16/24; 8/26 vs 20/26; profile 0.66, 3.8, 29, 66 | confirmed | recount and the printed group lines |
| T5-3C: 10/14 before, +0.017; 3/14 (8/14); 4/14 (7/14) | confirmed | printed group lines, reproduced by my sweeps rerun |
| T5-3b pooled: 16/71, 42/71, 13/74, 45/74; 33/74 strictly before; +0.037; 11/74 on the end; seed 2027 7/42, 24/42, 7/43, 24/43; the subset 9/41, 25/41, 7/43, 24/43 | confirmed (my threshold > 2 on the 2-digit profiles gives 15/71 for D, a rounding effect of the printed profile) | recount; P3-SW-POOL |
| T5-3e / P3-START: offsets -0.210, +0.475, +1.368; 9.2, 5.5, 2.6 t after the start; jump at 2.3758, 2.3683, 2.3683 | confirmed; (margin - offset)/rate gives 9.2, 5.5, 2.6 | arithmetic from the printed values |
| P3-D-DEF, the new exact-rational check of D | confirmed | my own exact implementation written from the document's words, over four (k, lead, window) choices: worst relative difference 8.7e-16. Also checked: D >= 0; changing outcomes not yet known at t leaves D(t) exactly unchanged (no look-ahead); a common shift of all forecasts leaves D unchanged |
| T5-1f, fast places restricted to positive sendings or drive, irreducible landing, away from the Perron-one surface | statement confirmed as a restriction; the zero-sending counterexample follows directly (at e = 0, f = 0 the place law gives de/dt = 0, so that state stays dark while the stores decay); the named theorems were not rederived and are not checked here | reading; P1-FAST-NEG 0.714 at every rate; P1-FAST-SMALL passes, but by under 1% (R5) |
| T5-0a, P0-SIL-GAINS: values -tau and -lambda at every gain | confirmed | proof read line by line: at silence the reply's derivatives vanish and the Jacobian is block lower-triangular with -tau I and -lambda I on the diagonal |
| P0-PIN-IND values | confirmed | equal to the reviewer's `t5_independent.log` (2.943289, 2.921087, 4.92661, 2.89502) and `t5_independent_b.log` (7 and 13 turning points, log coordinates) |
| T5-4 and the minimality wording | the table row is right and is the premise review's correction word for word; the lead's sentence is ambiguous (R4) | reading |
| Quotes of Will (W-097 "Yes, it adds them"; W-100's sentence from CURRENT-POSITION.md line 269; the 2026-11-10 shadow what-if; the state paragraph) | exact | compared with the repository (read only) |
| First screen: which part of the brief's sentence fails | it says plainly that invariance and warning power fail for every transition and that location also fails for the faint-to-lit switch; its statement that location holds for lit to dark is the overstatement in R1 | reading |

**Review findings and their dispositions.** F1, F3, F5, F6, F7a to F7d, F8, premise M6, N2, N3, m4 and m5 are fixed as recorded: I searched the whole document and the script for the old wording ("follows the jump", "never enough" except where the refuted phrase is quoted, "on every count", "trace", "how full", "[-20, +5]", "80% of settings", "Lipschitz drift") and found none left. F2 is fixed in its counts, but the start-up finding it produced was not carried back into the location statement (R1). F4 is fixed in P3 and in the table, not in the lead, which the review asked for (R2).

## 3. Planted errors (copies under OUT/checks, FIN first on sys.path; helper changes by redefining one function with one line changed)

| K | planted error | caught by |
|---|---|---|
| 1 | reviewer's M3: expected exponent 2/3 -> 0.6 | P0-PASS-down-0.00, P0-PASS-up-0.01, P0-PASS-down-0.01 (54/57, exit 1) |
| 2 | reviewer's M4: loss 0.75 -> 0.76 | P0-PIN-IND, P0-PIN-REG, P0-TWO-24, P0-TWO-48, P1-FAST-SMALL, P3-SW-POOL (51/57) |
| 3 | reviewer's M5: D replaced by one forecaster's squared prediction | P3-D-DEF, P3-D-RATE, P3-VAR, P3-SW-A-WHERE, P3-SW-A-NOTINV, P3-SW-B, P3-SW-POOL (50/57) |
| 4 | new: look-ahead leak in D's weights (one outcome not yet known used) | P3-D-DEF only (56/57) |
| 5 | new: make_spec ignores the start margin | P3-START (56/57) |
| 6 | new: rising-trend threshold 0.3 -> 0.25 in the group statistics | P3-SW-POOL only (56/57) |

None still passes. The finaliser's table for M3, M4 and M5 matches mine check for check.

## 4. Residual findings, most severe first

**R1 (major). Location for the lit-to-dark switch is claimed more strongly than the sweeps allow, and this contradicts T5-3e.** Section A: 18 of 28 settings have D's largest value before the jump. 8 of those 18 are the rate-5e-2 sweeps (all 8 of them are "before"). There, by the document's own P3-START, the largest value sits 2.6 to 9.2 time units after the start of the sweep, wherever the start is. Two more are about 250 time units before the jump. Leaving out the fast sweeps: before 10, after 10 of 20 (at n = 24: 6 and 6 of 12). The closeness in gain (median 0.045) is real, but at slow sweeps it holds because the jump itself is 0.036 from the fold, as the P3 text says. The refutation of invariance and warning power is unaffected.

- Lead, passage: `it does not fail on where the largest disagreement sits: that is usually before the jump and close to the threshold.`
  Replacement: `it is not refuted on where the largest disagreement sits, measured in gain: that is close to the threshold, but partly because slow sweeps jump close to the threshold and because at fast sweeps the largest value is a start-up transient; leaving the fast sweeps out, it comes before the jump in half the settings and after it in the other half.`
- Claims table T5-3A, passage: `D's largest value comes before the jump in 18, after in 10;`
  Replacement: `D's largest value comes before the jump in 18, after in 10 (8 of the 18 are the fast sweeps, where it is a start-up transient, T5-3e; without them 10 before, 10 after);`
- P3, T5-3A first bullet, passage: `So, measured this way, the largest disagreement is near the threshold; location is not what refutes the sentence here`
  Replacement: `So, measured in gain, the largest disagreement is near the threshold; location is not what refutes the sentence here. But 8 of the 18 settings counted as before the jump are the fast sweeps, where the largest value is a start-up transient (P3-START); without them it comes before the jump in 10 of 20 settings and after it in 10`
- Script, check P3-SW-A-WHERE: drop "location is NOT what refutes the brief's sentence for this transition" from its label. Print before/after also without the rate-5e-2 settings (6/6 of 12 at n = 24). Assert only what holds in both splits: median |gain offset| < 0.1, and before >= 1 and after >= 1. Keep "before > after" only for the split that includes the fast sweeps, labelled as such.

**R2 (minor). The lead omits the curvature caveat on the variance (review F4, recorded as fixed); the sentence is also ungrammatical.** Passage: `It fails because the disagreement does not rise beforehand the way a warning must, much less often than the plain spread of the total sending does, and because`
Replacement: `It fails because the disagreement rises beforehand, the way a warning must, much less often than the plain spread of the total sending does (at weak shaking much of that spread's rise is the bending of the slow path itself inside the window, not fluctuation), and because`

**R3 (minor). The faint-to-lit statement in the lead drops its count (22 of 26).** Passage: `For the faint-to-lit switch with drive, the largest disagreement comes after the jump.`
Replacement: `For the faint-to-lit switch with drive, the largest disagreement comes after the jump in most settings.`

**R4 (minor). The minimality sentence in the lead is ambiguous.** Coming right after the equal-pace result, it reads as "nothing smaller than the two lists was found". For equal paces only the two totals were tried (T5-1g), and with fast places the stores alone come close (T5-1f). The table's T5-4 is right. Passage: `No smaller summary was found, but none was proved impossible.`
Replacement: `With places at different paces no summary smaller than the whole state was found; with equal paces the only smaller one tried, the two totals, is not enough in general. Neither search was exhaustive, and a smaller summary is not ruled out.`

**R5 (minor, script). P1-FAST-SMALL passes by less than 1%.** At tau = 160 the separation is 7.09e-02 against a threshold of 0.1 x 0.714 = 7.14e-02. Its "decreasing" test compares 0.714 with 0.714 beyond the printed digits. A 1% change of the loss (K = 2) trips it. Change: test `szs[2] < 0.2 * sz0[2]` and `szs[0] >= szs[1] > szs[2]`, and print the separations to 4 significant digits. Alternatively add tau = 320 and require the 1/tau-like decrease there.

**R6 (minor). The rate-dependence statement uses the start-up value as if rate alone moved it.** P3, passage: `and changing only the sweep rate moves it by 0.11 in gain (P3-D-RATE).`
Replacement: `and changing only the sweep rate moves it by 0.11 in gain (P3-D-RATE), though at the fast rate its place is set by the start of the sweep (P3-START).`

## 5. Internal consistency of numbers

The plain-words section quotes no numbers. Every number in the claims table and in P0 to P3 that I compared (sections A, B, C, pooled, F, seed 2027, P1-FAST*, P0-PIN, P0-PASS, P2) appears in the pasted output or follows from it. None is missing. The only conflict is the reading in R1.

## 6. Not checked

- The Krasnoselskii and Tikhonov hypotheses of T5-1f. They were not rederived by the author, the first reviewer or me. That includes whether positive stores are also needed for irreducibility of the fast map's linearisation.
- P2 numbers (replica and Tikhonov), beyond reproduction by the rerun.
- Seed 2027 (not rerun); n = 48 and sections D to F beyond the identical rerun of seed 11.
- Whether the start-up transient also affects the rate-5e-3 settings (their search window starts 0.15 in gain above the fold).
