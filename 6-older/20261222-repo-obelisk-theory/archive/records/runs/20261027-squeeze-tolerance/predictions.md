# Predictions: squeeze tolerance of the pooled decision (tracker #75)

Owner ratchet. Written before the run, 2026-10-27, at HEAD 90b49ed. To be committed by the head before
`squeeze75.py run`; the run prints this file's sha256 and its last commit. Synthetic, declared system only.
Nothing here is adopted.

## 0. Frozen design (repeats the docstring of `squeeze75.py`)

- **Machinery.** `records/runs/20261027-shared-bias/shared73.py` (git blob 7856356a…) imported unchanged. One
  function replaced at import, exactly as the reviewer's probe `review-probe-rev73.py` did: `g_map`, so that a
  squeeze carrying a centre c0 maps x → c0 + f (x − c0). Decision: v2.1's stand-by-stand family (PS) at the check
  blur × 1.25, condition (a) **off**, as #73 ran; the dated (timed) answer governs, the path-alone (route-only)
  answer is computed beside it. No detection arm.
- **Stands.** #64's default pool on #64's keys (prefix rm64): the same 2,000 stands, paces, noise-free records and
  blur draws (0.01 in height and in departure) as #64 and #73. Four looks, three windows per stand. Every
  condition sees the same stands and the same blur draws (common random numbers), so differences between
  conditions are due to the squeeze, not to new noise.
- **Groups.** N ∈ {10, 20, 40, 80}. Group t of size N is stands tN … tN+N−1: 200, 100, 50, 25 groups per truth.
  **How 80 is drawn:** group t of 80 is groups 2t and 2t+1 of 40 put together. No new stand, no resampling, no
  overlap between groups of one size. **Resolution, stated now:** with 25 groups the counting rule passes a truth
  only when it is named in at least 23 of 25 groups and never wrong (0 wrong of 22 already has a Clopper-Pearson
  upper bound of 15.4% > 15%; 1 wrong of 25 has 20.4%). A single wrong group of 80 fails the rule.
- **Factors.** f ∈ {0.97, 1.03, 0.95, 1.05, 0.93, 1.07} on departure (distance from the surface) and on height.
  **Anchored** (#73's family d): x → f x, about departure 0 (the surface) or height 0 (the floor). **Centred** (the
  reviewer's probe): x → c0 + f (x − c0), c0 = 0.54 in departure, 0.511 in height (both from #73's
  plan-output.txt: "window starts, all truths: mean h 0.511, mean d 0.540", noise-free, undistorted, keys
  plan73). A centred squeeze equals the anchored squeeze plus a shift of c0 (1 − f): +0.016, +0.027, +0.038 in
  departure for f = 0.97, 0.95, 0.93 (away from the surface), and the mirror for f > 1.
- **"Squeeze side" and "stretch side".** f < 1 and f > 1 in the named coordinate. Departure squeezed and height
  stretched both turn the observed motion the same way (toward the cone-hanging drawing, "the sweep");
  departure stretched and height squeezed turn it the other way (#73 §1).
- **Gates.** G-a: base reproduces #64's `D|gauss|0.01|n3|x1.25|PS|all|N10/N20/N40` exactly. G-r: anchored
  departure × 0.95 and × 1.05 and the reviewer's centred departure × 0.9 reproduce `review-probe-rev73.json`
  (decision fields) at N10/20/40 exactly. A failed gate: everything printed, nothing interpreted.
- **Counting rule** (frozen, #64 §5; `shared73.counts`): every truth named in ≥ 80% of its groups, dated error
  ≤ 5% of named with Clopper-Pearson 95% upper bound ≤ 15%. "The tent's own part" = the same test on the tent row
  only.
- **Tolerance** (per axis, centre, side, N): the largest |1 − f| run such that base and every run factor on that
  side up to it count. "None" = 3% already fails. "≥ 7%" = everything run counts.
- **Order and budget.** Generate; base; the three G-r cells; then ring 3%, ring 5%, ring 7% (inside out). Dispatch
  cap 37 min from process start; a cut leaves the stage in progress and every later stage incomplete, so the
  outer factors go first. 4 workers.

**Disclosed before these predictions were written.** (1) I read #73's RESULTS.md, review.md and the reviewer's
output. The anchored departure × 0.95 and × 1.05 cells at N = 10, 20, 40 are therefore **known**, not predicted
(marked "known" below), and calibrate the rest. (2) `squeeze75.py precheck` was run at 19:29-19:33 CDT on these
keys: generation plus base, d_dx0.95, d_dx1.05 and dc_dx0.9, tallied at N = 10, 20, 40 only, printing only gate
match / mismatch (precheck-output.txt). All four gates matched. It computed no cell that #64, #73 or the reviewer
had not already published, and no N = 80 row.

## 1. How the numbers below were made (so a miss can be traced)

A one-line model, calibrated on #73's and the reviewer's published cells, not on any new run. For a truth, the
pooled dated answer is wrong in a group of N with probability about Φ(−Δ √N), where Δ is a per-stand margin in
units of its spread. Base: the tent's Δ ≈ 0.55 (3.9% wrong at N = 10, 1% at N = 20). A squeeze of size ε = |1 − f|
costs the margin L (ε / 0.1)^1.5, the exponent fitted on the anchored departure cells (× 0.9: Δ ≈ 0; × 0.95:
Δ ≈ 0.36). The centring shift costs about 0.13 per 0.05 of departure shift away from the surface (#73's b+0.05,
first order) and adds to the squeeze (checked on the reviewer's centred × 0.9: predicted −0.14, measured about
−0.15). Height shifts cost nothing measurable (#73 family a), so centred height ≈ anchored height. The path-alone
answer's margin falls about linearly in ε, faster than the dated one's.

## 2. The tent: the factor at which it falls below the counting rule

Smallest |1 − f| at which the tent's own part of the rule fails, per group size. "Not within 7%" = the tent's part
still holds at 0.93 / 1.07. "(lean)" = my probability of the stated outcome is between 50% and 70%.

| axis, centre, side | N = 10 | N = 20 | N = 40 | N = 80 |
|---|---|---|---|---|
| departure, anchored, squeeze | 3% | 5% (known) | 7% | not within 7% (lean) |
| departure, centred, squeeze | 3% | 5% | 7% (lean; 5% is the alternative) | 7% (lean) |
| departure, anchored, stretch | not within 7% | not within 7% | not within 7% | not within 7% |
| departure, centred, stretch | not within 7% | not within 7% | not within 7% | not within 7% |
| height, anchored, stretch | 3% (lean) | 7% (lean) | not within 7% | not within 7% |
| height, centred, stretch | 3% (lean) | 7% (lean) | not within 7% | not within 7% |
| height, anchored, squeeze | 5% (lean) | not within 7% | not within 7% | not within 7% |
| height, centred, squeeze | 5% (lean) | not within 7% | not within 7% | not within 7% |

Why N = 10 fails so early: the tent's base row is 7 wrong of 178 named; the rule allows at most 8. Two extra wrong
groups fail it. N = 10 tolerances are knife edges on every axis.

**Does 80 writers rescue 5%?** Yes, in all eight 5% cells (both axes, both centres, both sides): every truth
counts at N = 80. The cell most at risk is the centred departure squeeze × 0.95 (predicted 0.5% wrong per group of
80, so 0 of 25 with probability about 0.88). At 7% it rescues the anchored departure squeeze only as a lean (2% per
group; 0 of 25 with probability about 0.6) and **not** the centred departure squeeze × 0.93 (about 12% per group).

## 3. Tolerance, all truths

Largest |1 − f| such that every truth counts at it and at every smaller run factor on that side.

| axis, centre, side | N = 10 | N = 20 | N = 40 | N = 80 |
|---|---|---|---|---|
| departure, anchored, squeeze | none | 3% | 5% | 7% (lean) |
| departure, centred, squeeze | none | 3% | 5% (lean) | 5% |
| departure, anchored, stretch | ≥ 7% (lean; else 5%) | ≥ 7% | ≥ 7% | ≥ 7% |
| departure, centred, stretch | ≥ 7% (lean; else 5%) | ≥ 7% | ≥ 7% | ≥ 7% |
| height, anchored, stretch | none (lean) | 5% (lean) | ≥ 7% | ≥ 7% |
| height, centred, stretch | none (lean) | 5% (lean) | ≥ 7% | ≥ 7% |
| height, anchored, squeeze | 3% (lean) | ≥ 7% | ≥ 7% | ≥ 7% |
| height, centred, squeeze | 3% (lean) | ≥ 7% | ≥ 7% | ≥ 7% |

Read across: the binding direction is **departure squeezed against height** (and its twin, height stretched).
There the demand is about 3% for groups of 20, 5% for 40 and 5-7% for 80; nothing is safe at 10.

## 4. Point predictions (dated error % of named groups, N = 10 / 20 / 40 / 80)

The "victim" truth is the one the squeeze pushes wrong; the other truths stay at their base rows within the rule.

| setting | victim | dated error % | path-alone error % | wrong named as |
|---|---|---|---|---|
| departure anchored × 0.97 | tent | 7 / 2 / 0 / 0 | 25 / 17 / 9 / 3 | sweep |
| departure anchored × 0.95 | tent | 13.1 / 5.1 / 0 (known) / 0 | 42 / 33 / 30 (known) / 24 | sweep |
| departure anchored × 0.93 | tent | 24 / 15 / 8 / 2 | 64 / 69 / 75 / 84 | sweep |
| departure centred × 0.97 | tent | 9 / 3 / 0 / 0 | 21 / 12 / 5 / 1 | sweep |
| departure centred × 0.95 | tent | 18 / 10 / 4 / 0 | 34 / 27 / 20 / 11 | sweep |
| departure centred × 0.93 | tent | 34 / 28 / 21 / 12 | 49 / 48 / 47 / 46 | sweep |
| height (both centres) × 1.03 | tent | 6 / 1 / 0 / 0 | 21 / 12 / 5 / 1 | sweep |
| height (both centres) × 1.05 | tent | 9 / 3 / 0 / 0 | 34 / 27 / 20 / 11 | sweep |
| height (both centres) × 1.07 | tent | 14 / 6 / 2 / 0 | 49 / 48 / 47 / 46 | sweep |
| departure (both centres) × 1.03 | sweep | 0 / 0 / 0 / 0 | 3 / 0 / 0 / 0 | tent |
| departure (both centres) × 1.05 | sweep | 0 / 0 / 0 / 0 (anchored known to N40) | 31 / 5 / 0 / 0 | tent |
| departure (both centres) × 1.07 | sweep | 3 / 0 / 0 / 0 | 61 / 66 / 71 / 79 | tent |
| height (both centres) × 0.97 | tent; sweep | tent 4 / 1 / 0 / 0; sweep 0 | sweep 3 / 0 / 0 / 0 | tent: sweep and sector mixed |
| height (both centres) × 0.95 | tent; sweep | tent 5 / 2 / 0 / 0; sweep 1 / 0 / 0 / 0 | sweep 30 / 5 / 0 / 0 | tent: mostly sector |
| height (both centres) × 0.93 | tent; sweep | tent 6 / 2 / 0 / 0; sweep 3 / 0 / 0 / 0 | sweep 60 / 65 / 70 / 80 | tent: mostly sector; sweep: tent |

Under departure stretched the tent's dated error stays at or below its base row (≤ 4 / 1 / 0 / 0). The
own-distance drawing (the sector) is wrong in at most 2 groups in any cell.

**Disagreement of the two answers.** For the victim truth, nearly every disagreement is "dated right, path-alone
wrong", so the share of named groups in which the two differ is within 5 points of (path-alone error − dated
error) wherever the path-alone error is the larger. At 5% on the binding direction (departure squeezed, both
centres; height stretched, both centres) the two answers differ in ≥ 20% of the tent's named groups at N = 10, 20
and 40, and still in ≥ 10% at N = 80. So under #74's proposed "a disagreement counts as no answer", a 5% squeeze
still turns at least a tenth of honest tent groups into no answer at 80 writers.

Beside (gate cell, not part of the grid): the reviewer's centred departure × 0.9 at N = 80: the tent is called the
sweep in 80-95% of named groups.

## 5. How each prediction will be scored

- **P0** gates: all four pass.
- **P1** the tent table (§2): each of the 32 cells held or missed as stated; "(lean)" cells are scored the same
  way and counted separately.
- **P2** the tolerance table (§3): each of the 32 cells held or missed.
- **P3** "80 rescues 5%": held if every truth counts at N = 80 in all eight 5% cells.
- **P4** dated error (§4): a cell holds if within ±5 points at N = 10 and 20, ±4 at N = 40, ±8 at N = 80 (two
  groups of 25). Known cells are not scored.
- **P5** path-alone error (§4): within ±10 points at N = 10, 20, 40, ±16 at N = 80.
- **P6** wrong named as: ≥ 80% of the victim's wrong groups go to the stated drawing in every cell with ≥ 5 wrong
  groups; the sector wrong in ≤ 2 groups everywhere.
- **P7** disagreement: the "within 5 points" rule in every victim cell; the ≥ 20% / ≥ 10% statement at 5%.
- **P8** centred height within ±3 points of anchored height (dated error, every truth and N).
- **P9** runtime 14-20 min of process wall time, no stage cut.

tracker #75
