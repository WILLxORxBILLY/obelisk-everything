# Recheck of track 2 (FIN/02_COUPLED_CONE_INTERFACE.md, FIN/track2_verify.py)

Agent-written scratch, 2026-11-14. An independent recheck of what changed after review. I did not write the work, and I edited none of it. Checked numbers show the arithmetic is right; they do not show that any model is Will's theory.

**Verdict: residual fixes needed.** The new mathematics holds. I confirmed it independently: the Gamma-function form for a lossy inside, the reduction to sinh², the factor-of-two explanation read against the Lean files, the fold gains, Loop-9's numbers, and the involution identity. One major problem is in the wording. The plain-words section says a steady light "always" gives one resting state, and its own next list (route (b)) contradicts that. Eight minor residuals follow, all with exact replacements.

## 1. Final script run

`cd OUT/checks && PY FIN/track2_verify.py` gives exit 0, `SUMMARY Track 2: 97/97 checks passed`, runner wall time 271.4 s. The document says 171 s; the machine was loaded, so this is not a finding. Every check line and every printed number matches the pasted output character for character (`recheck_track2_run.out`).

## 2. What changed, and what I verified (`recheck_track2_independent.py`, `.out`)

| change | my verification | result |
|---|---|---|
| E3c: Gamma-function \|r\|² for Im k_in > 0, standing "checked" | my own fixed-step RK4 from the right on a 1e-3 grid, 7 cases (4 new: k_in² = 0.36+0.2i, 9+3i, 1+0.05i, and k_out = 2) | confirmed: worst relative deviation 2.9e-11. The standing "checked, not rederived" is accurate. |
| E1: Gamma form reduces to sinh² for real k (proved) | read line by line (y1, y2, \|Γ(iy)\|², \|Γ(1+iy)\|²); 300 random real cases | confirmed: max difference 1.2e-15 |
| E6a2: factor of two from the half-weighted surface place, at every split | read `ConeSwitch.lean:79` (tri = 1/2 on the diagonal), `RoundTheAxis.lean:141,144,541,543`, `ReplyConservation.lean:118,907,915`; the docstring of `dens_one_sharp` itself says "the cell's store counts half of what arrives, so the system is the one-place family with uptake κ/2". Fractions: least gain 2, 5/3, 9/5 | confirmed; κ/2 versus 2κ is now stated correctly in both directions |
| E7-g: N = (1+η)/√2 satisfies the fusion rule for any involution | algebra: N² = (1+2η+η²)/2 = 1+η, ηN = N | confirmed (proved trivially); "carries no information about the cone" follows |
| E7d: "not supported by either encoding" | read against W-103 item 4 ("This gives the inside no meaning") | the standing is right; one wording residual (R8) |
| Loop-6c fold gains 70.58 / 51.22 | my own frequency-domain solve (RK45, outgoing at x = 40, no sponge) and my own steady-state gain derived from the stated model | confirmed: 70.5824 at 4.6046, 51.2206 at 6.7772; rests at g = 60 are 4.2005 / 5.5047 / 7.8075 |
| Loop-3 / Loop-9a fixed-drive rests | same solver | confirmed: 3.8404 and 4.4906 |
| Loop-9b window 33.48 to 34.69 | same solver, feed 1 − R | confirmed: 34.6931 at 5.7651, 33.4789 at 6.9213; rests at 34.086 are 5.4452 / 6.2912 / 7.4290 |
| Loop-9c two states in full simulation | their simulation class run three times longer (`recheck_track2_settle.py`) | confirmed as two states, but the lower one was not yet settled at 9000 units: 5.5012 → 5.5179 (R6) |
| "about a fifth" passes through (21% at φ0 = 5; 32% and 15% at 3 and 7) | same solver | confirmed: 0.211, 0.316, 0.153 |
| Loop-6d: "two states for S above about 2", "at least 2" | bisection on the saturation level (`recheck_track2_sthreshold.py`) | wrong: two folds already at S = 1.8 and 1.9; the threshold is S ≈ 1.566 (R3) |
| Loop-8 / Loop-9d maxima 61.58 at 4.50, 28.62 at 5.50 | fine grid of 561 points | grid values on spacing 0.5; finer gives 61.66 at 4.45 and 28.82 at 5.35 (R5) |

## 3. Major review findings: are the dispositions true?

- **A-F1 / O (route (a) with the wave closure mixes pictures).** Fixed. 10.047 appears only in E6f and E6-f, labelled a plain number outside any model.
- **B-1 (fold gains in an undisclosed window).** Fixed and disclosed (Loop-6d, the 2c model paragraph). The one wrong number in the disclosure is R3.
- **B-2 (fold numbers unverified).** Fixed. Loop-6c, and my independent solve agrees to 4 decimals. Loop-6c's "second computation" shares the gain formula with the first: a formula error planted in both (my M5) makes no check fail; the script crashes instead.
- **P-2 (pictures mixed in 2c).** Fixed. The section is named a composite, and the two-field claim is removed.
- **P-3 ("absorbs").** Fixed. The departure is stated, Loop-9 is done, and its numbers are confirmed.
- **P-5 (E7d "true by construction").** Fixed everywhere; no leftover.
- **P-6 ("not picked by hand").** Fixed. The phrase survives only in the list of earlier wordings that failed.
- **P-7 (L1 to L8).** Fixed in the document and in the output. The doc keeps "B-3: L3" in the review log as history, which is fine.
- **P-9 / B-11 ("the boundary forms itself").** Fixed in the document text. The script still prints "self-formed interface" and "SELF-FORMED", and both are pasted into the document (R7).

## 4. Planted errors (`recheck_track2_make_mutants.py`; copies with FIN first on sys.path)

| K | planted in a copy | result |
|---|---|---|
| 1 | E3-c: ν = +iLk_in/2 (sign of ν) | caught: E3-c fails (52/53, exit 1) |
| 2 | E3-c: Γ(1+ν−μ) → Γ(1+ν+μ) | caught: E3-c fails (52/53, exit 1) |
| 3 | E7-g: η not an involution (−1.001 eigenvalues; the assert removed) | caught: E7-g fails (52/53, exit 1) |
| 4 | Loop-9: the variant's reduced model with c 3% too large | Loop-9b still PASSES with wrong window numbers (32.08 to 31.25). Caught only indirectly: Loop-9c fails because the full simulation no longer shows two states (16/17, exit 1) |
| 5 | heard power without the incident level, y = gR, in both reduced computations | no check fails: Loop-6c's second computation shares the formula. The script exits 1 only because no folds remain and `max()` crashes |
| 6 | restructuring work booked at 0.45 instead of 0.5 | caught: Loop-1w fails (16/17, exit 1) |

The Part B mutants ran `part_2c` only, which is the part they mutate. Every plant ended in exit 1, so none survives. Plant 4 shows that the variant's window numbers are not asserted (R9).

## 5. Residual findings, ranked

### R1 (major). The lead says one resting state "always"; route (b), in the same section, gives three

The E5 theorem needs reflection that does not fall as the inside fills. E6b has the same store law, a steady light and three rests, and the plain-words section itself lists it ("an inside that becomes more open as it fills").

- Passage: `When the inside's structure is fed by what it takes in and sheds a fixed fraction of it, a steady light always gives one resting state.`
  Replacement: `When the inside's structure is fed by what it takes in and sheds a fixed fraction of it, and its reflection does not fall as it fills, a steady light gives one resting state.`
- Passage: `With a steady light there is exactly one state.`
  Replacement: `With a steady light, and reflection that rises as the inside fills, there is exactly one state.`

### R2 (minor). "The two fixtures" names three, and the amount walk confirms nothing about the wave share

A5-NEG shows the opposite: the amount walk's share does not depend on thickness.

- Passage: `The two fixtures confirm these pieces in working simulations. One is a walk of amounts. The other is a walk that keeps the sum of squares. The third is a wave meeting a structure that grows from what it absorbs.`
  Replacement: `Three working simulations bear on these pieces. A walk of amounts spreads like heat over long times, and its long-run returned share does not depend on the surface's thickness, unlike a wave's. A walk that keeps the sum of squares reaches the exact smooth-step share once its turning angle is corrected. A wave meeting a structure that grows from what it absorbs settles, under a steady light, to the one resting state.`

### R3 (minor). The saturation threshold for two states is about 1.57, not "about 2" or "at least 2"

Recheck: none at S = 1.5; two folds at 1.8 and 1.9; the threshold is between 1.5657 and 1.5658.

- Passage: `So two states exist for S above about 2 at these other values.`
  Replacement: `So, with the other constants as chosen, two states exist for S above a threshold between 1.5 and 2 (the recheck's bisection puts it near 1.57).`
- Passage: `at least 2 at these constants (Loop-6d)`
  Replacement: `about 1.57 at these constants (between the grid's 1.5, with none, and 2, with two; recheck bisection)`
- Script, Loop-6d: add S = 1.6 and 1.8 to the list `(1.0, 1.5, 2.0, 2.5, 3.5, 5.0)` and assert two folds there.

### R4 (minor). The open item calls the main loop's two-state region a "narrow window"; across the constants tried, it is not

Two folds persist for S ≥ 1.57, γ = 0.03 to 0.08, and the end at 10 to 20. Only the variant's gain range is narrow.

- Passage: `What the two-state loop does outside the narrow window of chosen constants in which it appears.`
  Replacement: `What the two-state loop does at constants not tried. Here it needs the answer to saturate; the damping and the end of the measured system move its fold gains a lot; and when everything not reflected feeds the inside, its range of gain is narrow.`

### R5 (minor). The unsaturated maxima are grid values (spacing 0.5)

- Passage: `61.58 at φ0 = 4.50`
  Replacement: `61.58 at φ0 = 4.50 on a grid of spacing 0.5; about 61.66 at 4.45 on a finer grid`
- Passage: `The maximum gain is 28.62, at φ0 = 5.50.`
  Replacement: `The maximum gain on a grid of spacing 0.5 is 28.62, at φ0 = 5.50 (about 28.82 at 5.35 on a finer grid).`

### R6 (minor). Loop-9c's lower state was not settled at 9000 time units

Run three times longer, the states settle at 5.5179 and 7.5516.

- Passage: `The two starts end at 5.5012 and 7.5513.`
  Replacement: `After 9000 time units the two starts are at 5.5012 and 7.5513; in a recheck run three times longer they settle at 5.518 and 7.552.`
- Passage: `Their offsets from the reduced stable branches (5.447 and 7.427) are 1.0% and 1.7%`
  Replacement: `Their offsets from the reduced stable branches (5.447 and 7.427) are 1.0% and 1.7% at 9000 units, and about 1.3% and 1.7% once settled`

### R7 (minor). The old "self-formed" wording survives in the script and in the pasted output

- Script, `track2_partB_fixtures.py` line 676: `sent at the self-formed interface` → `sent at the relaxed interface (ends held at 0 and phi0)`.
- Script, line 707 (W3): `packet on the SELF-FORMED interface (relaxed from rough start)` → `packet on the RELAXED interface (relaxed from a rough start, ends held)`.
- Script, comments at lines 645 and 698: the same change. Then re-paste the output.

### R8 (minor). "Fails" is stronger than the evidence in the wave reading

In the wave reading the weak statement holds (one share is many-to-one, E7-f). The table says "not supported".

- Passage: `fails in both readings tried here`
  Replacement: `is not supported in either reading tried here`

### R9 (minor, script). Loop-9b does not assert the window numbers it prints

Plant 4 passed Loop-9b with a shifted window. Add a Loop-6c-style assertion: the grid extrema `ev` must agree with `refv` to 1e-3 relative, and the width `refv[0][1] − refv[1][1]` must be below 0.1 × (70.58 − 51.22).

### R10 (minor). A wrong claim id

The two-point landing is claim E7b (check E7-c), not E7c, which is the scattering encoding.

- Passage: `landing appears (Part A, E7c)`
  Replacement: `landing appears (Part A, E7b)`

## Not checked

- The reviewer's derivation of the Gamma form, step by step. I checked only the formula.
- The Part A and B checks unchanged since review, beyond the full run.
- The Loop-6 sweep-rate claims, except against the reviewer's outputs `t2b_loop_robust_a..e.out`. Those agree: at 3600 units the jumps bracket the folds; at 600 the up-jump is incomplete.
- The S window at γ or end values other than the defaults.
