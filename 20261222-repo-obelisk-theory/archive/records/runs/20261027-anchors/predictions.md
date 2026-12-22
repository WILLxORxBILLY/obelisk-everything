# Predictions: anchors and a per-reader calibration against a shared squeeze (tracker #77)

```text
tracker: #77   owner: quintus-prime   reviewer: to be named by the head (never the owner)
written: 2026-10-27, worktree obelisk-head-handover-a8d468 at HEAD 33c82f9, before any Monte Carlo statistic existed
status: declared synthetic system. Nothing is adopted. The reader protocol is not edited. The drawing rule stays
  unselected (#8). This study does not run the population decision; it reads #73's tables where it needs them.
script: anchors77.py (this folder); design: DESIGN.md (this folder); checker: check77.py (this folder, written before
  the run, applies this file's criteria to results77.json)
```

**What was run before these predictions were written (disclosed).**
- `anchors77.py closed` (closed-output.txt): equations only, no random draw except the gates. It prints the
  placements' summary, the anchors' spreads, the first-order closed forms used below, the step readers' expected
  readings (exact sums over the steps), the curved case at zero noise, and the exact power of the anchors' slope and
  straightness tests (noncentral t and F by numerical integration; these tests are exact under Gaussian noise). Its
  first version failed gate G-s only because it used another quantile convention than #73's plan (4th-decimal
  differences at q50 and q90); the convention was changed to the plan's own (v[min(n − 1, int(pn))]) and the gate
  passes. Its second version used a normal approximation for the slope test's power, which is poor at 4 degrees of
  freedom; it was replaced by the exact integral before any prediction below was written. No other change followed.
- `anchors77.py timing`: 500 replicates of three cells under other noise keys (timing77); it prints wall times only.
- A wiring test (`AN77_SMOKE=1`: 20 replicates per cell, noise keys smoke77, output in the scratchpad), twice. I read
  only its gate and stage lines; it prints no per-cell statistic. check77.py was run once on the smoke output with its
  output discarded (exit status 0 only), to test the wiring. The smoke run's wall time (about 1 s for 20 replicates of
  every cell) is the basis of P10.
- Before any statistic existed, the step readers' criteria in P4 and P5 were changed from medians to exact means
  (and the script was made to record the means of b̂_d, b̂_h, ρ, e_d, e_h), because the median of few-valued readings
  does not follow from the first moment: worked by hand for I(0.5) at the 1787 anchor with k = 3, all three reads are 0
  in 60% of replicates, so the median shift is −0.072 while the mean is −0.088.

## 0. Frozen design

As in anchors77.py's docstring, which is part of this freeze. In short:
- **Placements:** the first looks of #73's 2,000 default-pool stands (keys rm64), from shared73.py's `stand_start`
  copied verbatim, no package call. Mean height 0.6233, mean departure 0.7206 (departure q10/50/90 0.29/0.72/1.15).
  Later looks, which lie lower and nearer the surface, need the package flow and are not used.
- **Readers:** G(σ), Gaussian noise per read, σ ∈ {0.01 (#73's blur), 0.03 (the relaxed bar), 0.05 and 0.10 (#50 v2's
  per-run placement error at about 32 and 8 comparisons per passage)}; I(j), #50 v2's present reader, whole steps of
  0.1 with Gaussian jitter j ∈ {0.5 (#50's own), 0.1} steps, height clamped to 0-9 steps, departure clamped at 0.
- **Squeezes (departure only):** S0 none; S1 × 0.9 and S2 × 1.1 about the surface; S3 × 0.9 and S4 × 1.1 about 0.54.
- **Anchors:** m ∈ {2, 3, 5}, evenly spaced: wide (d 0-1.2, h 0.1-0.9), narrow (d 0-0.4, h 0.4-0.8), wideoff
  (wide shifted by 0.05 off the step lattice; I readers only). m = 1: the 1787 anchor alone at d = 0. k ∈ {3, 5, 10}.
- **Calibration:** least squares per coordinate on known places; m = 1 shifts departure only.
- **Residuals at the stands:** ρ = (departure's leftover factor) / (height's leftover factor), averaged over stands;
  out3 = share of (stand, replicate) pairs with |ρ − 1| > 0.03; **under 3% means out3 ≤ 5%** (for S0-S4 the same as
  P95|ρ − 1| ≤ 0.03). e_d, e_h = the leftover shift, averaged over stands.
- **Arms:** main; m1; C1 (curved squeeze near the surface); C3 (targets from the same reader); C4 (anchors read
  without the squeeze); C5 (declared places 10% off).
- **Order and budget:** gates, main G, main I, m1, C arms; a 20-minute wall cap stops dispatch and makes the stage in
  progress and every later stage INCOMPLETE. 2 workers. R = 10,000 replicates per cell.
- **Gates:** G-s (the copied `stand_start` reproduces #73's plan quantiles) and G-c (with no noise every straight-line
  squeeze is removed exactly; m = 1 leaves ρ = f exactly). A failed gate: everything printed, nothing interpreted.

## 1. What follows from the equations alone

- **E-1. A straight-line squeeze, anchors at known places, Gaussian noise: the leftover is the calibration's
  precision, not the squeeze.** Least squares is unbiased. The leftover factor does not depend on the squeeze's
  centre, and with the same noise draws (common random numbers) S3 leaves exactly what S1 leaves, and S4 what S2
  leaves: every read moves by the same constant, which the fitted intercept takes up. **Reworded estimand:** not "how
  much of a 10% squeeze survives" but "how precisely k reads at m anchors fix the ratio of the two scales, for a reader
  of noise σ". The size of the squeeze enters only through f in the departure term.
- **E-2. Precision.** To first order sd(ρ − 1) = σ √(1/(f² k S_d) + 1/(k S_h)). With m evenly spaced anchors,
  S = L²/2 for m = 2 and m = 3 (the middle anchor adds no spread) and 5L²/8 for m = 5. So m = 3 is exactly as precise
  as m = 2 at the same k, for 1.5 times the calls; m = 5 is √(5/4) more precise for 2.5 times the calls. Per call,
  two anchors at the ends are best. Closed-form P95 = 1.96 × sd (closed-output.txt).
- **E-3. The 1787 anchor alone (m = 1).** It fixes departure's shift and no scale: ρ = f in every replicate, and the
  centred squeeze becomes the surface-anchored one (S3's leftover shift equals S1's, (f − 1) × mean departure =
  −0.0721; S4's equals S2's, +0.0721, for G readers).
- **E-4. A bias shared with the anchors passes through.** C3 (targets from the same squeezed reader): ρ ≈ 0.9. C4
  (anchors read without the squeeze): ρ ≈ 0.9. C5 (declared places 10% too large): ρ ≈ 1.1.
- **E-5. Leftover shift at the stands' mean placement.** For a straight-line calibration, the leftover shift averaged
  over stands is the fitted line's error at the stands' mean place, sd = σ √(1/(km) + (x̄_s − x̄_a)²/(k S)) / f
  (closed-output.txt).
- **E-6. Step readers, first moment.** Least squares is linear in the readings, so the mean slopes E[b̂_d], E[b̂_h]
  follow exactly from the expected readings, which are exact sums over the steps; the table in closed-output.txt ("I
  readers") is f·E[b̂_h]/E[b̂_d]. It is not the median or the mean of ρ: a step reader's readings take few values, so
  the median can sit a whole step's worth away from the mean. The 1787 anchor sits on the
  departure floor: a reader with half-step jitter reads it at +0.016 on average; S4 moves it to −0.054, below the floor,
  where it reads +0.002.
- **What the run adds:** the exact tail of 1/b̂ where the noise is large; the step readers' noise and bias together;
  the curved case's share of stands left outside 3%; the tests' rejection rates under the exact t and F; and a check
  that the implementation reproduces E-1 to E-5.

## 2. Predictions

**P0. Gates.** G-s and G-c pass (already seen in closed mode). *Held* if both pass in the run.

**P1. Precision of the G readers (main arm, S0-S4, m ≥ 2).**
- Where the closed-form sd ≤ 0.05: measured P95|ρ − 1| within ±10% of the closed form (f per distortion).
- Where 0.05 < sd ≤ 0.15: measured between 0.9 and 1.5 times the closed form. Above 0.15: measured ≥ 0.25 (no
  tighter claim; 1/b̂ is far from normal there).
- Median ρ within ±0.005 of 1 in every cell with sd ≤ 0.05, within ±0.03 elsewhere.
- Failed calibrations (b̂ ≤ 0.1) in at most 0.1% of replicates of any cell.

**P2. The centre does not matter after calibration (G readers, m ≥ 2).** Every statistic of S3 equals S1's, and S4's
equals S2's, to within 1e-9 (E-1).

**P3. Brought under 3% (all four of S1-S4, main arm, G readers).**

| reader | wide | narrow |
|---|---|---|
| G 0.01 | every (m, k); cheapest: m = 2, k = 3 (6 calls) | none, except m = 5, k = 10 (closed 0.0293: knife edge, no claim) |
| G 0.03 | none | none |
| G 0.05 | none | none |
| G 0.10 | none | none |

*Held* if the measured under-3% cells are exactly these (the knife-edge cell either way). Extrapolated from E-2, not
run: at m = 2 on the wide span, a reader of noise 0.03 needs about 19 reads per anchor (37 calls), 0.05 about 52 (103),
0.10 about 207 (413). The narrow span needs about 6 times more.

**P4. Step readers (main arm).**
- Mean b̂_d and mean b̂_h over replicates within 4 Monte Carlo standard errors (at least ±0.001) of the exact
  expected slopes (E-6), per (j, layout, m, k, distortion). This is an implementation check. The median ρ is reported
  without a claim.
- I(0.5): no cell under 3% in any layout; P95|ρ − 1| ≥ 0.05 everywhere (per-read sd about 0.058, like G 0.058, plus
  the floor bias).
- I(0.1): no cell under 3% except possibly wideoff with m = 2 or 3 (the only layouts whose first-moment ρ for S1-S4
  all lie within 0.025 of 1; no claim there). Where the first-moment |ρ − 1| ≥ 0.02, the bias does not shrink with
  reads: P95|ρ − 1| at k = 10 is at least 0.8 times that at k = 3.
- Narrow layouts are worse than wide for both jitters (the floor bias of the 1787 anchor is divided by a span of 0.4,
  not 1.2): I(0.5) narrow S4 first-moment ρ about 1.14. *Criterion:* P95|ρ − 1| narrow ≥ wide in at least 80% of
  the (j, m, k, distortion) pairs.

**P5. The 1787 anchor alone (m1).**
- ρ = f exactly in every replicate, every reader (1.0, 0.9, 1.1, 0.9, 1.1 for S0-S4); out3 = 1 for S1-S4; never under 3%.
- G readers: median e_d = −0.0721 for S1 and S3, +0.0721 for S2 and S4, ±0.002 (k = 3, σ = 0.10: ±0.005); S0: 0 ± 0.002.
- I readers: **mean** e_d within ±0.002 of the expected-read values (exact, E-6): I(0.5) S1 −0.088, S2 +0.056,
  S3 −0.074, S4 +0.016, S0 −0.016; I(0.1) S1 −0.072, S2 +0.072, S3 −0.084, S4 +0.018, S0 0. Medians reported, no
  claim. The point of the I(0.5) row: with the 1787 anchor alone, a reader that cannot score below 0 leaves a shift
  of about 0.016 even with no squeeze, and under S4 it cannot show the squeeze's shift at all (+0.016 left instead of
  +0.072 for a reader without a floor).

**P6. The curved squeeze (C1; local factor 0.8 at the surface, 1 far out).**
- σ = 0.01: out3 within ±0.05 of the zero-noise value (0.52 for m = 2 and 3, 0.10 for m = 5); σ = 0.05: out3 ≥ 0.4
  for every (m, k). Never under 3%.
- The leftover factor near the surface survives calibration: median ρ at d = 0.05 within ±0.01 of 0.873 (m = 2, 3)
  and 0.870 (m = 5), at every k and σ ∈ {0.01, 0.05}; at d = 0.75 within ±0.01 of 1.030 / 1.026.
- Lack of fit (departure): within ±0.03 of the exact power in closed-output.txt: σ = 0.01, m = 3: 0.25, 0.60, 0.96 at
  k = 3, 5, 10; m = 5: 0.32, 0.75, 0.995. σ = 0.05: 0.015-0.045. So more anchors show the curve for a fine reader with
  5-10 reads, not for a reader at #50's pairwise precision, and in neither case remove it.

**P7. A bias shared with the anchors (C3, C4, C5).**
- Median ρ: C3 0.900 ± 0.01; C4 0.900 ± 0.01; C5 1.100 ± 0.01; none under 3% in any cell.
- The anchors' own departure slope test: C4 rejects b = 1 in 0.5-2% of replicates (the anchors look clean). C3 in at
  most 8%: the targets' own noise (5 reads) is not in the test's error term, so it rejects somewhat above its nominal
  1% (about 1.14, 1.22 and 1.41 times the nominal standard error at k = 3, 5, 10 for m = 2). C5 within ±0.03 of the
  exact power in closed-output.txt (the reads disagree with the declared places, but the test cannot say which is
  wrong).

**P8. What the anchors themselves show (main arm, G readers, S1).** Departure slope test rejection rate within
±0.03 of the exact power in closed-output.txt, in every (σ, layout, m, k). Height slope test, every G cell (no height
squeeze): 0.5-2%. Departure slope test under S0: 0.5-2%. (The anchors would therefore flag a 10% squeeze in nearly
every replicate for a fine reader on the wide span, and in 24-91% of replicates at k = 3-5 for a reader of noise 0.05
on the wide span: they detect before they correct.)

**P9. Leftover shift at the stands (main arm, G readers, S1).** P95|e_d| within ±15% of 1.96 × the closed-form sd
(closed-output.txt) where that sd ≤ 0.05; median e_d within ±0.003 of 0 where sd ≤ 0.05. P95|e_h| likewise against
the height column.

**P10. Runtime.** 3-12 minutes on 2 workers; no stage cut.

## 3. What the line for Will is predicted to say (for the head, not a ruling)

If P1-P5 hold: anchors at known places remove a straight squeeze of departure against height whatever its size and
centre, to within the anchors' own precision, which depends on how noisy the reader is and how far apart the anchors
are, not on the squeeze. A reader as sharp as #73's blur needs two anchors at the ends of the writers' range read
three times each (6 calls per reader, session and topic); a reader at #50's pairwise precision needs fifty or more
reads per anchor. But only one anchor is known without a reader: the 1787 text, at distance 0 from the surface. It
fixes where distance starts, which turns a squeeze centred in the middle into one pulled toward the surface, and
nothing about scale. Every other anchor's place is a number we declare: it puts all readers on one scale, and cannot
show that this scale is the cone's.

tracker #77.
