# Review: blur bias of the gap (tracker #65)

```text
reviewer: starscream          owner: ratchet          tracker: #65          date: 2026-10-27
reviewed: predictions, script, brief at 48c7ea2; results at 504c33d (last commit touching this folder;
          folder, package/src/obelisk/ and lik.py unchanged from 504c33d to HEAD 874ab12)
ran from: an empty scratch directory, /usr/bin/python3 3.9.6, at most 2 workers
verdict:  PASS WITH CHANGES (8 findings: 2 medium, 6 low)
```

## What I reproduced

1. **Order and provenance.** predictions.md at HEAD has sha256 36116f2c...cc36, the same as at 48c7ea2 and as printed by the run; predictions.md and brief.md have no diff from 48c7ea2 to 504c33d. The run's header names HEAD 48c7ea2 and every pin equal to HEAD. Commit 48c7ea2 is at 16:49:42; the run started at 16:49:52. The `dry` mode prints only timings (code read).
2. **The post-run script change is confined to the printer.** `git diff 48c7ea2 504c33d -- blurbias.py` touches `fmt` only (`v / scale` becomes `v * scale`, plus a comment). I re-ran `blurbias.py analyse` on a copy of `out/rows.json.gz` in scratch: the output is byte-identical to `analysis-output.txt`, and the regenerated `part1.tsv` is byte-identical to the committed one. Against `run-output.txt`, which the run printed from its in-memory rows, the only differing lines are the 72 "units of 1e-5" table rows (plus diff alignment). So the saved rows give every non-`fmt` number the run printed. This is strong evidence that the rows are what the run wrote, though it is not proof.
3. **Part 1 subset, independent Monte Carlo.** I wrote my own code: iid draws (no antithetic pairs, no shared random numbers), my own copy of the projection, 4,000 draws, σ = 0.03, at two places, (0.10, h 0.9, level 1) and (0.25, h 0.4, level 3), for all three drawings, against `gap_one_cell`. True gaps match to all printed digits. All six biases agree with the reported ones within 1 combined SE (diff/SE −0.94 to −0.38). The antithetic SEs are 3 to 10 times smaller than my iid ones, as they should be for a nearly linear function.
4. **Antithetic pairs and shared random numbers.** −e has the law of e and the projection is applied to each draw, so the mean of the pair means is unbiased for E[gap(P(x+e))]. The pair means are iid, so their SE is valid. Shared random numbers across drawings and σ only correlate the estimates; Part 4 correctly takes the SE of the paired differences. No bias.
5. **Flip fraction, independent noise (my RNG, 300 draws per pair).** Sector at σ 0.03: 4.31% (reported 4.39%). Tent at σ 0.05: 5.03% (reported 5.15%). Both agree within about 1 to 1.5 binomial SE, which is an underestimate because draws cluster by pair. Rounding flips and zeros recomputed from the rows: 0/9, 27/39, 0/3, as reported.
6. **Rounding model.** Same rule as `probe_blur.py` lines 80–82 (`round_d0.25`).
7. **Adversarial: the sector's dip just beyond √2.** The dip is real, not a seam between the two methods.
   - At departure 0.75, stepping h across s = √2: below √2 the quadrature (`sector_rule`) equals the closed form to ≤ 6e-16. So the switch in `gap_one_cell` is seamless in value.
   - Beyond √2 the closed form's extension departs from the quadrature with quadratic onset: 1.1e-4 at s − √2 = 0.011, 1.3e-3 at 0.037, 1.1e-2 at 0.116.
   - An independent integration, `gap_by_reach` at 180×180, agrees with the quadrature beyond √2 to 4e-5 to 1.5e-4, against the closed form's 3.7e-3 to 1.1e-2.
   - The gap's second derivative in r falls from +1.19 just inside √2 to −0.46 just outside; its Laplacian falls from 1.93 to about 0. Then σ²/2 × Laplacian gives 1.1e-5 at (0.25, h 0.4, level 3) and 9.6e-5 at h 0.5, against the reported 0.91e-5 and 9.19e-5.
   - So the dip is the sector gap's own loss of curvature past √2 (C¹ but not C² there), as the package computes it.
8. **Adversarial: the two-cell sector mechanism.** For the (h 0.7, d 0.5) pairs I moved the second cell radially by ±δ. The sector's second difference scales as δ, not δ²: 0.074 δ at 30°, 0.026 δ at 60°, 0.006 δ at 90°. That is a first-order kink at equal radii, the "max of equal values" mechanism. The tent's second difference scales as δ² (smooth).

## Findings (by severity)

**M1. "Tent guaranteed" overstates; under the declared projection it is observed, not guaranteed.** The commit message says "tent guaranteed". RESULTS §1 says "The theory said this must happen for the tent".
- Jensen applies to the unprojected blur only. The run applies `lik.onto_domain`.
- The surface part of the projection is harmless: `gap_one_cell` is 0 on and inside the cone, as is |conv(K ∪ {p})| − |K|.
- The height clip to [0, 0.999] is not harmless. At fixed r the tent gap rises with h toward the top, so capping h at 0.999 puts a concave corner into the composite function. That breaks convexity.
- #54 stated this caveat itself (PRIOR-ART.md line 67: "breaks the plain Jensen argument near the surface and the floor"), and the result drops it.
- The data show the effect. With clipping at h 0.9, bias(0.05)/bias(0.01) is 17.2 at (0.25, h 0.9, level 4) and 19.9 at (0.10, h 0.9, level 4); at h 0.1 it is 31.7 at (0.25, h 0.1, level 4). Elsewhere it is about 25.
- Positivity at the 17 clipped place-σ cells is measured (z ≥ 11.6), not guaranteed.
- Relatedly, §2.1 says the σ² scaling weakens "near the surface where the projection and the edge of the cone enter". The tent departures from σ² are at the height clips (h 0.1, 0.9), including the farthest departure level. The surface projection changes no values.
- Change: say the tent's positivity is guaranteed for unprojected blur. Under the declared projection, the height clip fired at 17 of 72 places at σ 0.05 (up to 2.8% of draws) and at 7 at σ 0.03, and positivity there is observed. Correct the §2.1 attribution.

**M2. Sector positivity "at all 72 places" is stated without its error, and one summary of it is wrong.** In RESULTS §1 ("at every one of the 72 grid places … also for the sector") and §7 ("Establishes … exceeds its true gap at all 72 … under all three drawings"), the claim is the sign of the point estimates. Three sector cells are within 3 SE:
- (0.10, h 0.2, level 4) at σ 0.01: z 0.85;
- (0.25, h 0.4, level 3) at σ 0.01: z 2.60;
- the same place at σ 0.03: z 2.60.

These are the √2-dip places, and the §2.1 table does disclose them. The claim summary in the head's brief ("positive at all 72 … each > 3 standard errors, growing as blur squared") is false for the sector on both counts: bias(0.05)/bias(0.01) for the sector ranges 19.9 to 146 (146 at the z 0.85 place). The commit message's "growing as blur squared" sits in a sentence about all three drawings; RESULTS restricts it correctly to tent and sweep.
- Change: §1 and §7 should say the sector's excess is beyond 3 SE at 70/72 (σ 0.01), 71/72 (σ 0.03) and 72/72 (σ 0.05). The head should not record "each > 3 SE" or "σ²" for the sector.

**L1. Record the √2 dip as resolved, not open.** RESULTS §2.1 and §7 leave open whether the dip is geometry or the method hand-over. The review evidence (item 7 above) settles it: it is the curvature of the sector's gap past √2 as the package computes it, confirmed by an independent integration to about 1e-4. The owner may cite this review. What stays open is whether the package's sector beyond √2 is the intended drawing, which is a theory question, not this run's.

**L2. "Flips sit almost entirely on starts close to the cone's surface" overstates.** The cut is the lowest third of start departure, which is ≤ 0.600 cone units. That is not "close to the surface" on a grid whose departures run 0.1–1.0. The lowest third's share of all flips is 85% / 55% for the tent (σ 0.03 / 0.05), 97% / 85% for the sector and 100% / 97% for the sweep, so for the tent at σ 0.05 almost half the flips are elsewhere. Change: say "concentrated in the lowest third of start departures (≤ 0.60): 55–100% of flips".

**L3. "Caused by scatter, not bias" is an inference, not a decomposition.** It rests on the mean (blurred − true) reading averaged over all 200 pairs. In the stratum where flips concentrate, the tent's mean reading bias at σ 0.05 is −1.9e-4, toward zero, because the later record is nearer the surface and is overstated more. That figure is within per-pair MC noise. The order of magnitude still supports the conclusion: |bias| ≤ about 1e-3 against a reading scatter of order 1e-2. Change: word it as a size comparison, and drop "pushes it away from zero" as a general statement for the tent.

**L4. The equivalent position shift needs its direction stated. It is defensible.** |∇gap| is the full 3-D gradient (`flow.gradient`, the closed form in (r, h) for a lone cell). So bias/|∇gap| is the shortest move that changes the gap by the bias, a move along the steepest direction. Under the gradient speed law that is the law's own direction of motion, which is what makes it comparable with the window change. Any other direction needs a longer move; for a lone cell, a move in azimuth changes nothing. It is a lower bound, a systematic shift set against a random-accuracy bar. Change: say "the shortest equivalent move (along the gradient, the law's direction)". Also, "up to about twice the bar for the sector" is 2.4× (0.0237).

**L5. The two-cell sector's growth is between linear and square, not "roughly linear".** The factors are 4.1 (0.01→0.03) and 8.6 (0.01→0.05), about σ^1.3. Linear would be 3 and 5; square 9 and 25. Item 8 supports a linear term from the kink at equal radii plus the σ² curvature term. The kink is also present at 90°, though small. Change the wording; the mechanism can cite this review's kink check while staying labelled a hypothesis for unequal distances.

**L6. The commit message misstates the flip ranges, and the RESULTS header has a stale note.** The 504c33d message gives "0.001-0.2% at 0.01, 0.7-4.4% at 0.03, 5.1-9.3% at 0.05". With the sweep the ranges are 0–0.2%, 0.12–4.4% and 0.71–9.3%. RESULTS §1 and §4 are correct. The head should record the correct ranges in the tracker comment, since the commit is not amended. The RESULTS header says blob 4573dfae is "uncommitted when written"; it was committed in 504c33d.

## Standing checks

- **Equation before endpoint.** Under the tent, the sign follows from convexity (stated in advance, B1), and the σ² scaling follows from a second-order expansion. The predictions stated both before the run, so this is not dressed up as a discovery; RESULTS §7 labels the tent part as matching #54. See M1 for the projection caveat.
- **"Original" per-seed data.** Part 3 uses the noise-free records from `20261025-ident-test-v4/state.json.gz`, with a provenance regeneration (10 seeds × 3, 1.4e-11). Nothing is called original.
- **Resource accounting.** The only resource claim is wall time. The clock starts before the header and the pool, and excludes interpreter import (sub-second). 26.9 min ≤ 30; B10 was scored as missed.
- **Adoption and leakage.** Nothing is presented as adopted. W-030's scope is quoted word for word, and the reading's definition is unchanged. The drawing signature is labelled a signature. Nothing is drawn from applications.
- **Predictions scoring.** I checked B1–B10 against the tables. The held and missed calls are honest, including the sector misses in B3/B4/B6/B7, the B8 partial misses and B9's tent–sector miss.

## What I did not check

- I did not do a full rerun (27 min) or reproduce any part-2 Monte Carlo. I checked part 2 only through the kink probe and the printed output.
- `flow.run` window changes (part 1 and part 2): I did not re-run them, so the "% of a window's change" denominators are taken from the rows.
- #54's convexity of the tent gap itself: I relied on it, and only probed it through the projection argument.
- The sector beyond √2: whether the package's quadrature is the intended drawing. That is a theory question. My independent check is accurate to about 1e-4 only.
- The flip fraction for other drawings and σ, and the per-pair flip counts.
- `python -m pytest package/tests`: there was no package change.
- Whether the owner saw any result values before 48c7ea2, beyond what the code's `dry` mode prints.

tracker #65

REVIEW (first pass): pass with changes (8 findings)

## Recheck (716e389, RESULTS.md only)

I checked only the wording and figures changed by 716e389, the last commit touching this folder. `git diff 504c33d 716e389` touches RESULTS.md only. I recomputed the figures from `out/rows.json.gz` and `out/part1.tsv`.

| finding | closed? | checked |
|---|---|---|
| M1 | yes | §1, §2.1 and §7 now limit the guarantee to blur without the cap. Cap counts match the rows: 7 places at σ 0.03 (h 0.1 and 0.9, at most 0.2% of draws) and 17 at σ 0.05 (h 0.1, 0.2 and 0.9, at most 2.8%). Tent z ≥ 11.6 at the capped places, and every tent scaling ratio outside 20–30 (17.2, 19.9, 30.8, 31.7) is at a capped h 0.1/0.9 place. Sweep 20.2–27.4. The surface projection is correctly called harmless. "(and the floor at 0)" rests on #54's statement; this review showed the break only at the top cap, which is fine as attributed. |
| M2 | yes | Sector beyond 3 SE at 70 / 71 / 72 of 72. The three exceptions are (0.10, h 0.2, lev 4) σ 0.01 z 0.85, and (0.25, h 0.4, lev 3) at σ 0.01 and σ 0.03, both z 2.60. Sector scaling 19.9 to 146, largest at the z 0.85 place. The B1 row and the §7 Establishes line agree. |
| L1 | yes | The dip is recorded as geometry with the review's figures. The open question is correctly moved to "is the package's sector beyond √2 the intended drawing". |
| L2 | yes, with one residual (R1) | The share wording is right, and tent 85 / 55 and sweep 100 / 97 match. Sector: see R1. |
| L3 | yes | Now an inference from sizes, with the low-third tent figure. See note N1. |
| L4 | yes | The 3-D gradient, the shortest move, the law's direction and the lower bound are all stated. 0.0237 is 2.4× the bar. |
| L5 | yes | Factors 4.07 and 8.62 (2.242e-3 / 5.505e-4 and 4.747e-3 / 5.505e-4), about σ^1.3. The kink evidence is cited and the mechanism stays a hypothesis for unequal distances. |
| L6 | yes | The 716e389 commit message carries the correct ranges (0–0.2%, 0.12–4.4%, 0.71–9.3%). The printer-fix note now names 504c33d. |

**R1 (low, residual from L2).** The sector's 96% / 84% against the review's 97% / 85% is not a cut-counting difference. I counted with the script's own cut (`dep0 <= deps[n//3]`, 67 starts in the low third) and got 96.7% and 84.7%. A ratio of the per-third rates, as my first pass did, gives the same numbers. So the owner's figures are truncated, not rounded; the sweep's 97.5% is likewise written as 97. On substance the figures are acceptable, since the difference is under a point. But RESULTS twice gives a cause that is wrong ("how starts at the cut are counted", in §1 and §4). Change: write 97% / 85% (and 98% or 97.5% for the sweep), or say the figures are truncated, and delete the stated cause.

**N1 (note, optional).** §4 says "for the tent the bias there adds slightly to the flips". The −1.9e-4 is within per-pair noise, so its sign is not established. "may add slightly" would match the evidence. Not required.

**N2 (note).** The RESULTS header says this revision is "uncommitted when written"; it is committed in 716e389. This is the same kind of stale note as L6 and needs no action beyond the tracker comment.

Not rechecked: anything outside the 716e389 diff.

tracker #65

REVIEW: pass with changes (1 finding: R1, low; 8 first-pass findings closed)
records/runs/20261027-blur-bias/review.md
