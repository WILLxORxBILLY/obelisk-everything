# Recheck of the trunk deliverable (06_TRUNK_REBUILD_BOTH_LANDINGS.md, trunk_rebuild_verify.py)

Rechecker's files, all in `/tmp/obelisk-foundations-onslaught-20261114/checks/`:
`recheck_trunk_run.out` (the final script, run from this folder), `recheck_trunk_independent.py` and `.out` (my own rebuild, imports nothing from FIN), `recheck_trunk_orch.out` (the orchestrator's mini rebuild, rerun), `recheck_trunk_make_mutants.py`, `recheck_trunk_mutant_1..5.py` and `.out`.

## Verdict: residual fixes needed (all minor)

The revision is sound in substance. Every new number and every changed status I checked is right. Every major review finding is fixed, with no leftover of the old wording in the claims table, the results or the pasted output. What remains is wording (two inaccurate sentences about W-099, three lead sentences that leave out their scope), one leftover phrase in the module's docstring, and two checks that print numbers the document states without pinning them.

## 1. The final script

`PY -B FIN/trunk_rebuild_verify.py`, run from `OUT/checks`: exit 0, 375 s (with six other jobs on the machine; the document reports 177 s alone). `SUMMARY trunk: 66/66 checks passed`. Every check line matches the pasted output character for character.

## 2. What changed since review, and 3. independent verification

| change | my check | result |
|---|---|---|
| R9b: records' half-place weight gives feeds smaller by exactly 1/(12n³) per band | exact Fractions: ∫ r(r − k/n) dr over band k = (k + ⅔)/(2n³); records' ½·mid(k)/n² = (k + ½)/(2n³); difference 1/(12n³) for every k, n tried; off-diagonal cells agree exactly. Own cell-average tables (12×12 points): (continuum − records' feed)·12n³ ∈ [0.999998, 1.000002] on every band, n = 24, 96 | confirmed |
| R9b: relative size 0.7% / 3% / 0.9% next to A on 24 bands | own: len 0.0067, area 0.0327 on band 0, which is the largest over bands; at 96 bands 0.0017 and 0.0240 | confirmed; the lead's "3%" omits "on 24 bands" (finding 3) |
| R5b: lattice values differ up to 0.040 at 12 bands | own: inclusive area 3.031829 against cell average 2.992148, gap 0.0397 | confirmed |
| R5b: limits within 1e-4 (centre) and 5e-4 (inclusive) | own first-order extrapolation 2.94139, 2.98216 (gaps 2.0e-4, 2.5e-4); a three-term fit L + a/n + b/n² gives 2.94125, 2.98193 (gaps 5.8e-5, 2.3e-5); centre len n = 48: 2.941737 | confirmed, robust to the extrapolation used |
| R5b: orders (cell average and centre second, inclusive first) | own ratios 1.86, 1.90 and 1.81, 1.90 for inclusive | confirmed |
| R8: crest 0.822 / 0.804, band next to A 0.812 | own: len crest 0.8222 at 0.177, band 0 0.8117, spread on [0, 0.2] 0.0105; area crest 0.8037 at 0.448, spread 0.4469; largest sending 3.187 at r = D = 0.156 and 3.219 at 0.427 | confirmed |
| R8b: 0.814 under cell centre | own 0.8137, crest 0.8222 at 0.177; the orchestrator's rebuild also prints 0.814 | confirmed |
| R8b: area band next to A 0.579, 0.450, 0.316, 0.200 | own 0.5793, 0.4497, 0.3158, 0.1997; crest 0.8038, 0.8037, 0.8037, 0.8037 | confirmed |
| R8b: inclusive crest on band next to A, counting factor 1.90 | own band 0 0.8896, crest at 0.010, c0 1.897 | confirmed |
| R3 counterexamples 1.7596, 1.7565, 1.7563 and 1.2585, 1.2576, 1.2575 | own two-point solver (dark side by R4's certificate): 1.75958, 1.75646, 1.75626 and 1.25850, 1.25758, 1.25752; upper ends 1.8944 and 1.3000 | confirmed |
| R3 restricted to κ = 1, λ = 0.75; bound min(2, 1 + 2√(2λ/κ)) | both upper bounds are proved (R2 for all parameters, C-079 item 4); the min follows | confirmed |
| R0b confirmation 1 (blind rebuild) | values in `checks/f0_blind_trunk.log`, `f0_blind_trunk_96.log` and `f0_independent.log` (angle-even) | confirmed: every transcribed value is in those files |
| R0b confirmation 2 (orchestrator) | `work/orchestrator/orch_trunk_check.py` stores no output; rerun (2.5 s) prints 3.0236, 2.9784, 2.7026; 2.9495, 2.9434, 2.9418; 2.9934, 2.9850, 2.9828 | confirmed; values are printed by the script, not held in any file (finding 8) |
| R0b confirmation 3 | `REPO/records/runs/20261113-reply-conservation/least_gain.log` line 5 reads "least gain 3.340895"; `RESULTS.md` line 86 holds the nine four-decimal values | confirmed |
| R4 rewording, R2 informative from 6 bands, B3 measures | read; B4b and B3 lines agree | confirmed |
| R19, the two readings of W-099 | the quoted sentence is an exact substring of W-099's verbatim; the row's binding leaves what "L1" denotes undecided | quote exact; two sentences inaccurate (findings 1, 2) |

## 4. Major findings of the reviews: dispositions

- F1 (range "refuted"): fixed. "refuted" and "fails narrowly" appear nowhere in the document; R6, C3, C3b, C4 and the lead agree.
- F2 ("heading for 2" without parameters): fixed in the lead, R3, the results and B5-NEG.
- Premise 2 (two models of "the switch"): fixed in R18, items 2 and 3.
- Premise 5 (angle-even hypothesis): withdrawn in the document; one leftover in the module docstring (finding 7).
- Premise 8 (Shadow's reading and its departure from W-100 and W-098): fixed in the "Shadow" paragraph.

## 5. Planted errors

| # | change | result |
|---|---|---|
| 1 | Richardson step d/3 → d/1 (reviewer: NOT CAUGHT) | caught: C5-len, C5-area, C5-angle, X1 (62/66, exit 1) |
| 2 | run() ignores the place rates (patched wrapper forcing τ = 1) (reviewer: NOT CAUGHT) | caught: G7 (65/66, exit 1) |
| 3 | c_len integrand × (1 + 0.001t) (reviewer: NOT CAUGHT) | caught: E9, E9c (64/66, exit 1) |
| 4 | D6 run at 1.3 g* instead of 1.5 g* (my own, aimed at R8b) | NOT CAUGHT (66/66): band 0 becomes 0.517, 0.384, 0.257, 0.154, and the line still says "1.5 x g*" |
| 5 | records' feed offset by half the 1/(12n³) term before the relative sizes are computed (my own, aimed at R9b) | NOT CAUGHT (66/66): the printed relative sizes halve (3.3e-02 → 1.6e-02) |

## 6–7. Lead, wording and numbers

Every number in "In plain words" appears in the pasted output or follows from it: 2.941, 2.982, 2.919 (C3); "a thousandth" (C3b 0.00116); 0.89 (D2); 0.04 (X1 0.0397); 3% (E9 3.3e-02). The lead does not soften a negative result: the failed claims have their own list. No sentence says more than the evidence, apart from the missing scopes below.

## Residual findings, most severe first (all minor)

1. **W-099 is not quoted in full.** Passage: `W-099 is quoted in full in the section on the top point.` The section quotes one sentence of the row and leaves out its first sentence ("On #2 (The top point): Do NOT truncate the cone into a frustum with a gap.") and its last ("Record that exact distinction."). No section is called "the top point". Replacement: `W-099's sentence on the surface and the top point is quoted, as pasted, in the section on arrivals per unit of surface and W-099.`

2. **Reading 2 does not read L1 as distance.** Passage: `The two readings below take "L1 approaching 0" as distance to A along the surface, which is the agents' reading, and neither reading is his.` Reading 2 ("Per unit of surface, the landing fades to nothing approaching A") reads the positive quantity that tends to 0 as how thickly the surface is landed on, not as distance. Replacement: `Reading 1 takes "L1 > 0 approaching 0" as distance to A along the surface. Reading 2 takes it as how thickly the surface is landed on per unit of surface near A. Both are the agents' readings, and neither is his.`

3. **The lead's 3% has no cut.** Passage: `That amount is visible near A: 3% on the band next to A under area-even.` The share depends on the cut: 3.3% on 24 bands and 2.4% on 96 (own check). Replacement: `That amount is visible near A: 3% on the band next to A under area-even on 24 bands, 2.4% on 96.`

4. **"least gain" is not defined at first use, and a run log is called a rebuild.** Passage: `Three independent rebuilds agree with it: the reviewer's blind rebuild, the orchestrator's small rebuild, and the records' own run log, which has the same least gain on four bands to six decimals.` Replacement: `Two independent rebuilds agree with it, the reviewer's blind rebuild and the orchestrator's small rebuild, and so does the records' own run log, which has the same least gain (the smallest gain at which something can rest lit rather than silent) on four bands to six decimals.`

5. **The crest positions have no gain level.** Passage: `Where the lit state's stores crest depends on the profile: about a sixth of the way down for length-even, a third for angle-even, and close to halfway for area-even.` At the fold the crests sit at 0.135, 0.281 and 0.427 (D table). Replacement: `Where the lit state's stores crest depends on the profile: at one and a half times the least gain on 48 bands, about a sixth of the way down for length-even, a third for angle-even, and close to halfway for area-even.`

6. **Script: D6 and E9 print numbers the document states but do not pin them** (mutants 4 and 5 pass).
   - D6: add `and all(abs(b0area[k][0] - v) < 0.0015 for k, v in enumerate((0.579, 0.450, 0.316, 0.200)))` to the condition.
   - E9: record, for n = 24, the relative records-weight shortfall on band 0 for each profile, and require it to be within 5e-4 of 0.0067 (len), 0.0327 (area), 0.0094 (angle), and to be the largest over all bands.

7. **Module docstring keeps the withdrawn reading of the 90°.** Passage in `FIN/trunk_model.py`: `shadow_angle : density proportional to 1/(s^2 + (1-s)^2) (even in angle inside the place's` / `90 degree cone in the meridian half-plane)`. Replacement for the parenthesis: `(even in planar angle between the place's two arms, in the meridian half-plane; a free choice)`. This is a comment only. Behaviour is unchanged.

8. **Orchestrator values are not stored.** Passage: `2. *The orchestrator's mini rebuild* (`work/orchestrator/orch_trunk_check.py`, cell-centre stretches, bisection to 2·10⁻⁴). It gives` Replacement: `2. *The orchestrator's mini rebuild* (`work/orchestrator/orch_trunk_check.py`, cell-centre stretches, bisection to 2·10⁻⁴; the values are printed when it runs, about 3 s, and no log of them is kept). It gives`

## Not checked

R11 to R17 and R20 beyond the mutants (unchanged since review except for the pictures); the angle-even profile in my own rebuild (I rebuilt length-even and area-even only); C0c; G5; the T1 side of premise finding 2.
