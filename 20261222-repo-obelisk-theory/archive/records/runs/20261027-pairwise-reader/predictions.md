# Predictions for pairwise_sim.py (tracker #50), to be committed before it runs

Written by quintus-prime on 2026-10-27, before `pairwise_sim.py` was written. To be committed by the
head in its own commit before the script runs. The script prints this file's sha256, the HEAD commit
and the commit that last touched this file. Nothing in `pairwise_sim.py` has produced a blur figure
when this was written (its self-test and one timing task, run after this file was written, print no
error figure; see "Disclosed" at the end).

All error figures are in **scale units** (the unit scale [0, 1] on which the simulated passages sit),
unless marked "cone". The cone figure applies the declared conversion of DESIGN.md §6: one scale
unit = 0.9 of the cone's height (the scale's ends taken as the present reader's height scores 0 and 9,
mapped by the reader protocol's declared h = score/10). So **a hundredth of the cone = 0.0111 scale
units.** The conversion is declared for this simulation, not adopted.

## What follows from the equations alone (stated, not predicted, and not a finding)

- **E0. Matched noise.** A comparator that orders two passages correctly with probability Φ(Δ/s) is
  what a continuous rater with per-call noise s/√2 would give if its two ratings were compared. At an
  equal number of calls per passage, the pairwise reader is never more precise than that rater: by the
  Fisher information of one comparison (at most (2/π)/s² per call, shared by two passages), its error
  is at least about 1.25 times the rater's under ideal pairing and about 1/√(1.81·s) times it under
  random pairing (3.3 times at s = 0.05). Any advantage of a pairwise reader therefore has to come from
  comparing being sharper than rating (a smaller s than √2 times the rater's noise) or from avoiding a
  rater's rounding and drift. That is an empirical property of a real reader, which this simulation
  assumes through s and cannot test.
- **E1. Random pairing, many comparisons.** With partners drawn at random, only partners within about
  2s of a passage are informative. The Fisher planning figure is sd ≈ √(s / (1.81 m)): it falls as
  √s, not as s, and as 1/√m. With m = 32: 0.029 (s = 0.05), 0.042 (0.1), 0.059 (0.2), before partner
  uncertainty and the slow drift of the whole scale. **Reaching 0.0111 by random pairing needs about
  m ≈ s / (1.81 × 0.0111²): about 220, 450 and 900 comparisons per passage** at s = 0.05, 0.1, 0.2, or
  more once drift is added. The simulation's random arm at large m mostly confirms this arithmetic.
- **E2. A bias carried by a passage in every comparison** (the comparator always sees it a little
  higher than it is) shifts its recovered position by that bias whatever m is. Repeating the same
  reader cannot see it. A second reader with its own, independent bias sees it; a bias both readers
  share is invisible to every comparison-based measurement.

**The estimands are therefore reworded** to what the equations do not settle:
(a) the error of the finite-sample fit at small m, where the Fisher figure is not valid;
(b) how the adaptive arm's error splits into a **local part** (the error in the difference between
passages near each other on the scale) and a **slow drift** of the recovered scale, which the
adaptive design is expected to accumulate like a random walk along a chain of local comparisons;
(c) whether a measurement that needs no truth (two independent runs) recovers the truth-based error;
(d) whether that measurement misses a per-passage bias (the adversary).

**What the simulation cannot answer:** the value of s for a real reader. Everything below is
conditional on the declared comparator (Thurstone case V, independent comparisons, constant s along
the scale, no position bias, no ties).

## Metrics (as defined in pairwise_sim.py)

- **E_T**: sd over passages of (recovered − true), after removing the run's mean error (translation).
  The primary figure.
- **E_A**: residual sd after the best affine map from recovered to true (removes the scale's span error).
- **E_L**: local error: RMS of (e_i − e_j)/√2 over all pairs of passages within 0.05 of each other on
  the true scale (e = recovered − true).
- **E_S**: sd of the difference between two independent runs on the same passages, divided by √2 (no
  truth used).
- **E_2**: as E_S, but between two readers with independent biases (bias arm only).

## Predictions

Values are point predictions with a band; a measured value inside the band counts as "as predicted".

### P1. The bar (primary)

**No (s, m ≤ 32, arm, N) cell reaches E_T ≤ 0.0111** (a hundredth of the cone, total error). The
smallest E_T in the grid is predicted at s = 0.05, m = 32: about 0.025–0.04, in either arm.

**E_L (local error only) reaches 0.0111 in at most one cell**: adaptive, s = 0.05, N = 200, m = 32,
predicted 0.013 (band 0.010–0.018), so a narrow miss is more likely than a hit (my odds: about one in
three for a hit). At N = 60 the adaptive arm cannot reach it: only about 4sN ≈ 12 distinct partners
lie within 2s of a passage, so new comparisons stop adding much after m ≈ 12–16 (predicted floor of
E_L ≈ 0.020–0.03 at s = 0.05, N = 60).

**The m at which a hundredth would be reached (extrapolated, not simulated):**
- random pairing, total error: about 250–500 (s = 0.05), 500–1,000 (0.1), 1,000–2,000 (0.2);
- adaptive pairing, local error only: at s = 0.05, about 40–64 comparisons, but only in a pool dense
  enough that that many distinct partners lie within about 2s: the planning band model puts the floor
  for N = 200 at about 0.012, just above the bar, so a hit needs N of roughly 250–300 or more; about
  150–250 at s = 0.1 with N ≥ 400; out of reach at s = 0.2 below m ≈ 600;
- adaptive pairing, total error: larger again because of drift (P5); not reached at any m ≤ 64 at
  N = 200.

At the relaxed bar (three hundredths = 0.033 scale units): E_T is predicted to meet it at s = 0.05,
m = 32 in the random arm (about 0.031) and possibly the adaptive arm; never at s ≥ 0.1 with m ≤ 32
for E_T. E_L meets it at s = 0.05 from m ≈ 16 (adaptive) and at s = 0.1 from m = 32 (adaptive, N = 200).

### P2. Random arm, E_T (scale units)

| s \ m | 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|
| 0.05 | 0.19 (0.14–0.24) | 0.12 (0.09–0.16) | 0.068 (0.05–0.09) | 0.047 (0.035–0.06) | 0.033 (0.025–0.042) |
| 0.1 | 0.20 (0.15–0.25) | 0.13 (0.10–0.17) | 0.088 (0.065–0.11) | 0.062 (0.047–0.08) | 0.044 (0.034–0.056) |
| 0.2 | 0.21 (0.16–0.26) | 0.17 (0.12–0.21) | 0.12 (0.09–0.15) | 0.085 (0.065–0.11) | 0.061 (0.047–0.078) |

N = 200 is predicted within 10% of N = 60 at every cell (the local part does not depend on N; the
drift part is smaller at N = 200). At m = 2 every cell sits near 0.2, limited by the prior and by the
true spread of the passages (sd 0.29). For m ≥ 8 and s ≥ 0.1, E_T falls about as 1/√m (log-log slope
between −0.4 and −0.6). At s = 0.05 the fall from m = 2 to m = 8 is steeper (slope −0.7 to −1.0),
because there a passage is mostly bracketed between partners that it beats and loses to with near
certainty, before the comparator's noise takes over.

### P3. Random arm, other metrics

- E_A within 0.9–1.0 of E_T; E_L within 0.85–1.05 of E_T (random pairing gives little drift: the
  drift part is 0.010 at N = 60, m = 32 by the planning figure).
- Passages within 0.1 of either end of the scale: E_T about 1.2–1.5 times the interior figure
  (partners on one side only).

### P4. Adaptive arm, E_T and E_L (scale units, N = 60 / N = 200)

- At m ≤ 4 the adaptive arm is within 20% of the random arm (round 1 is random and the estimates are
  still too coarse to pick near neighbours).
- At m = 32:

| s | E_L, N = 60 | E_L, N = 200 | E_T, N = 60 | E_T, N = 200 |
|---|---|---|---|---|
| 0.05 | 0.024 (0.018–0.032) | 0.013 (0.010–0.018) | 0.035 (0.022–0.065) | 0.030 (0.018–0.045) |
| 0.1 | 0.033 (0.025–0.045) | 0.024 (0.018–0.032) | 0.045 (0.03–0.07) | 0.045 (0.03–0.07) |
| 0.2 | 0.050 (0.038–0.065) | 0.045 (0.034–0.06) | 0.065 (0.045–0.095) | 0.065 (0.045–0.10) |

- E_L adaptive < E_L random at m = 32 for every s and N.
- E_T adaptive is **not** reliably below E_T random: predicted within ±30% of it, and above it at
  s = 0.05, N = 200 is as likely as below. Wide bands, because the drift depends on how many long
  links the early, noisy rounds leave behind, which the planning arithmetic does not capture.

### P5. Slow drift of the scale (adaptive arm)

At m = 32 and s = 0.05, E_T / E_L ≥ 1.5 at N = 200 (the planning band model, with no long links,
gives 3.2; long links from the early rounds pull it down). E_A / E_T between 0.5 and 0.9 there (part
of the drift is a change of the scale's span, which the affine map removes). In the random arm
E_T / E_L ≤ 1.2 everywhere.

### P6. Measurement without truth (no bias)

E_S within ±15% of E_T in every cell (pooled over replicates), in both arms. Reason: two independent
runs have independent local errors and independent drift.

### P7. The bias adversary (each reader carries its own per-passage bias, sd 0.01; N = 60)

- E_T² ≈ E_T0² + 0.01², where E_T0 is the no-bias figure of the same cell in the main grid.
- **E_S misses the bias**: E_S ≈ E_T0 (within ±15%), so E_S < E_T. The shortfall is clearest where E_T0
  is smallest (s = 0.05, m = 32, adaptive: E_T/E_S about 1.05–1.25).
- **E_2 (two readers) sees it**: E_2 within ±15% of E_T.
- So the measurement design that uses only one reader would understate the blur; this is the check
  that a one-reader blur study cannot pass a "good enough" verdict (BLUR-STUDY.md, step 4).

### P7b. Exploratory extension, N = 200 only, m = 64 and 128 (beyond the brief's grid)

Added after the timing check showed the run is cheap; predicted from `fisher_plan.py`'s formulas,
evaluated for m = 64 and 128 before the extension was run (the figures are in the "Disclosed" list).

| s | random E_T, m = 64 | random E_T, m = 128 | adaptive E_L, m = 64 | adaptive E_L, m = 128 |
|---|---|---|---|---|
| 0.05 | 0.023 (0.018–0.03) | 0.017 (0.013–0.022) | 0.012 (0.009–0.016) | 0.012 (0.009–0.016) |
| 0.1 | 0.032 (0.025–0.04) | 0.023 (0.018–0.03) | 0.019 (0.014–0.025) | 0.017 (0.013–0.023) |
| 0.2 | 0.045 (0.035–0.056) | 0.032 (0.025–0.04) | 0.033 (0.025–0.043) | 0.027 (0.02–0.035) |

- **Random pairing still misses a hundredth at m = 128** for every s (best: 0.017 at s = 0.05).
- **Adaptive local error stalls** at s = 0.05 between m = 32 and m = 128 (no new informative partners
  in a pool of 200; repeats are not used while a new partner remains): E_L(128) / E_L(32) ≥ 0.8.
- Adaptive E_T at m = 128 stays above 0.02 at every s (drift).
- So, at N = 200, **no cell of the extension reaches 0.0111 in E_T**; at most the adaptive E_L at
  s = 0.05 touches it (my odds about one in three).

### P8. Calls (arithmetic, not a prediction)

One run on one axis costs N·m/2 calls: N = 60: 60, 120, 240, 480, 960; N = 200: 200, 400, 800, 1,600,
3,200 for m = 2 … 32 (and 6,400 and 12,800 for the extension's m = 64 and 128). The adaptive arm needs m rounds in sequence.

### P9. Fit health

No Newton non-convergence and no CG iteration cap reached in any fit; repeat pairs in the adaptive arm
zero at N = 200 and at most a handful per run at N = 60, m = 32 (59 possible partners, 32 used).

## Disclosed

- Before writing this file, the owner ran `fisher_plan.py` (committed beside it; output in
  `fisher_plan_output.txt`): Fisher-information arithmetic only, no comparison simulated. The bands
  above lean on it and on judgement for the small-m and adaptive cases.
- After writing this file and the script, the owner ran `pairwise_sim.py --selftest` (checks of the
  probit functions, the gradient, the Hessian, the pairing, determinism and the prefix property; it
  prints no error figure) and `pairwise_sim.py --timing` (one task, wall time only; the metrics are
  computed but not printed). No other execution of the script.
- What those runs showed, and what was changed after them:
  - the self-test's pairing check, which keeps one fixed estimate for all 32 rounds at N = 60 (so the
    order never changes, unlike a real run), printed 65 repeat pairs over 32 rounds. P9 was written
    before this and is left unchanged;
  - the timing of the heaviest task was 3.7 s at m ≤ 32. The owner then raised the replicates (N = 60:
    20 → 100; N = 200: 10 → 20; bias arm: 20 → 100), added the exploratory extension (N = 200,
    m = 64 and 128) and wrote P7b, from the planning formulas evaluated at m = 64 and 128 (random,
    s = 0.05/0.1/0.2: 0.021/0.030/0.042 at m = 64 and 0.015/0.021/0.030 at m = 128, before partner
    uncertainty; adaptive band model local floor 0.012/0.017–0.018/0.026–0.033). The timing of the
    heaviest extended task was 23.4 s; the whole run is expected to take under 15 minutes on 8
    workers. No other prediction was edited after these runs.
