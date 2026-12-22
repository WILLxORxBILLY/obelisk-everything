# Results: blur bias of the gap (tracker #65)

```text
owner: ratchet          tracker: #65          reviewer: starscream (review.md: pass with changes, 8 findings; committed 7078c3e)
commits: 48c7ea2 (predictions, script, brief, before the run); 504c33d (run results and the printer fix); 7078c3e (review);
  this revision applies the review's M1, M2, L1-L6, committed at 716e389; recheck pass with one count note, applied by the head; changes are marked [M1]...[L6]
committed before the run: 48c7ea2 (predictions.md sha256 36116f2c..., blob e7f65d75db76; blurbias.py blob c47f27007939; brief.md)
run: 2026-10-27 16:49:52 to 17:16:48 -0500, HEAD 48c7ea2, /usr/bin/python3 3.9.6, 3 workers, exit 0
pins (printed and checked at start, run-output.txt): regions.py 6fff659ebe70, polar.py d218bc27c520, flow.py e95d53385ea6,
  geometry.py bfa15e79a747, lik.py c94086e7cf8a, _load.py c7c55fb3b956, blurbias.py c47f27007939 (all equal to HEAD)
after the run: one fix to the table printer in blurbias.py (blob now 4573dfaed777, committed in 504c33d) [L6]; see §8
system: the declared synthetic law only (W-030), speed law "gradient", activation ignored; nothing here is about real cells
```

## 1. In plain words

**A blurred position reads as a bigger gap under the tent.** Take one cell and jitter its recorded place by a small random amount in every direction, as #29 did. On average the gap read from the jittered place is larger than the true gap, at every one of the 72 grid places and at every blur tried.
- **Tent.** The theory guarantees this for blur on its own, because the tent's gap bends upward in every direction (#54). **[M1]** The run also does what #29 does: a jittered place that lands above the height cap of 0.999 (or below the floor) is pulled back, and that cap bends the gap the other way. At five hundredths the cap fired at 17 of the 72 places, on up to 2.8% of the draws; at three hundredths at 7 places. At those places the tent's excess is measured (at least 11.6 standard errors), not guaranteed. Pulling a place that falls inside the cone back onto its surface changes nothing, since the gap is zero there.
- **Sweep.** Positive at every place, well beyond Monte-Carlo error. Nothing guarantees it.
- **Sector.** **[M2]** The point estimate is positive at every place, but nothing guarantees it, and at three place-and-blur combinations it is within 3 standard errors of zero: z = 0.85 and 2.60 at a hundredth, 2.60 at three hundredths. These are places just beyond distance √2 from the top point, where the sector's gap loses its upward bend (§2.1, settled by the review). So the sector's excess is beyond 3 standard errors at 70 of 72 places at a hundredth, 71 at three hundredths and 72 at five hundredths. It also does not grow as blur squared: from a hundredth to five hundredths it grows 19.9 to 146 times, against about 25 for the tent and the sweep.

**How large.**
- At a hundredth of the cone's height (the W-032 bar), the overstatement is small. For the tent and the sweep it is at most about 1% of what the gap changes in one window of motion.
- At three hundredths it is up to about 10% of a window's change for the tent and the sweep.
- At five hundredths it is up to about 30%.
- It is largest for cells close to the cone's surface, and largest of all near the top point.
- Turned into a distance, at a hundredth the overstatement equals moving the cell by less than a tenth of the bar everywhere. At five hundredths it equals about the bar itself for the tent and the sweep, and up to 2.4 times the bar for the sector. **[L4]** This is the shortest move that would change the gap by the same amount: a move along the gap's steepest direction, which is also the direction the declared law moves a cell. A move in any other direction would have to be longer.

**The sector is the exception near the top point.** Close to the top point a sector cell has a tiny gap and moves very slowly. The blur's overstatement then exceeds the whole window's change:
- by 2.3 times at three hundredths;
- by 6.7 times at five hundredths;
- at a hundredth it is still a quarter of the change, at the highest grid place with the smallest departure.

**Readings mostly survive.** A reading compares the gap at two records. Under the tent both records are overstated by about the same amount, so the reading itself is hardly biased on average. Under the sector and the sweep the reading is overstated a little on average. **[L3]** Comparing sizes, the reading's average bias (at most about a thousandth) is far smaller than the scatter of a blurred reading (of order a hundredth at the blurs where flips occur), so the flips come mainly from scatter. That is an inference from sizes, not a decomposition. Among the starts where flips concentrate, the tent's reading bias at five hundredths is −1.9e-4, toward zero, because the later record is nearer the surface and is overstated more (the review's figure; within per-pair Monte-Carlo noise).

| blur | tent | sector | sweep |
|---|---|---|---|
| a hundredth | 1 in 100,000 | 0.2% | never |
| three hundredths | 0.7% | 4.4% | 0.1% |
| five hundredths | 5.1% | 9.3% | 0.7% |

The table gives the fraction of one-window readings from #29's default starts whose sign reverses. **[L2]** The flips are concentrated on the third of starts with the smallest departure (0.60 or less): 85% and 55% of tent flips at three and five hundredths, 97% and 85% of sector flips, 100% and 98% of sweep flips. So under the tent at five hundredths almost half the flips come from the other two thirds. (The first revision gave 96/84 and 97: the same counts truncated, not a different cut.)

**Rounding.**
- Reading heights to the nearest tenth and departures to the nearest quarter leaves every place on the quarter-step grid unchanged, so it adds nothing there.
- On the tenth-step grid it moves the gap a long way. A cell a tenth out from the surface is read as lying on it, so its whole gap is lost: that is as much as, or more than, a whole window's change. Cells at two, three and four tenths are read at a quarter, a quarter and a half. That over- or under-states the gap by 19% to 88% of a window's change under the tent and the sweep, and by up to 5.6 times under the sector.
- On #29's readings, rounding never reverses a tent or sweep reading. It freezes 4.5% of tent readings and 1.5% of sweep readings at zero (both records rounded to the same place).
- It reverses 13.5% of sector readings and freezes another 19.5%.

**Do the drawings differ in their bias?** Yes, well beyond Monte-Carlo error, at almost every place. This is a signature, nothing more:
- The sweep's overstatement is always the largest: 1.3 to 10 times the tent's.
- Tent and sector are the closest pair, and at about one place in eight they cannot be told apart.
- The gaps between the drawings are largest at the highest place with the smallest departure.

## 2. Part 1: one cell on the reader's grid

Bias = E[gap(blurred, projected)] − gap(true). The grid has heights 0.1 to 0.9 and departure levels 1 to 4, under conversions 0.10 and 0.25 (72 places). Each place gets 1,000 antithetic pairs (2,000 draws), with the same random numbers across drawings and blurs. Full per-place tables are in `analysis-output.txt`, and every row is in `out/part1.tsv`.

### 2.1 Sign and size (Gaussian blur, #29's model)

| σ | drawing | bias > 0 | bias < 0 | positive but within 3 SE | largest bias (place) | smallest bias (place) |
|---|---|---|---|---|---|---|
| 0.01 | tent | 72 | 0 | 0 | 1.88e-4 (0.10, h 0.9, lev 1) | 1.86e-5 (0.25, h 0.1, lev 4) |
| 0.01 | sector | 72 | 0 | 2 (z 0.85, 2.60) [M2] | 1.59e-4 (0.25, h 0.9, lev 4) | 2.70e-6 (0.10, h 0.2, lev 4) |
| 0.01 | sweep | 72 | 0 | 0 | 6.04e-4 (0.10, h 0.9, lev 1) | 7.54e-5 (0.10, h 0.1, lev 4) |
| 0.03 | tent | 72 | 0 | 0 | 1.75e-3 (0.10, h 0.9, lev 1) | 1.67e-4 (0.25, h 0.1, lev 4) |
| 0.03 | sector | 72 | 0 | 1 (z 2.60) [M2] | 1.42e-3 (0.25, h 0.9, lev 4) | 7.58e-5 (0.10, h 0.2, lev 4) |
| 0.03 | sweep | 72 | 0 | 0 | 5.58e-3 (0.10, h 0.9, lev 1) | 6.80e-4 (0.10, h 0.1, lev 4) |
| 0.05 | tent | 72 | 0 | 0 | 4.82e-3 (0.10, h 0.9, lev 1) | 5.15e-4 (0.25, h 0.2, lev 4) |
| 0.05 | sector | 72 | 0 | 0 | 3.71e-3 (0.25, h 0.9, lev 4) | 2.98e-4 (0.25, h 0.4, lev 3) |
| 0.05 | sweep | 72 | 0 | 0 | 1.52e-2 (0.10, h 0.9, lev 1) | 1.99e-3 (0.25, h 0.1, lev 1) |

- **Scaling.** Tent and sweep biases grow very nearly as σ²: from 0.01 to 0.03 the factor is about 9, and from 0.01 to 0.05 about 25. **[M1]** The tent's departures from that come from the height clips at h 0.1 and 0.9 (bias(0.05)/bias(0.01) from 17.2 to 31.7; sweep 20.2 to 27.4), including at the largest departure level, not from the surface projection, which changes no gap value.
- **Sector scaling.** **[M2]** The sector does not grow as σ²: bias(0.05)/bias(0.01) runs from 19.9 to 146, and is largest at the place with z 0.85.
- **Tent guarantee under the projection.** **[M1]** The convexity argument covers unprojected blur only. The height cap at 0.999 (and the floor at 0) breaks convexity, as #54 itself said. The cap fired at 7 of 72 places at σ 0.03 (h 0.1 and 0.9, at most 0.2% of draws) and at 17 at σ 0.05 (h 0.1, 0.2 and 0.9, at most 2.8% of draws). There the tent's positivity is measured (z ≥ 11.6), not guaranteed.
- **Sweep against tent.** The sweep is larger than the tent at all 72 places at every σ, by 1.3 to 9.9 times. The ratio is largest high up and far out.
- **Sector dips near distance √2.** The sector's bias dips sharply at places just farther from the top point than √2, the cone's own edge length. That is where `gap_one_cell` switches from the sector's closed form to its quadrature. Examples: conversion 0.25, level 3, the bias is 0.91e-5 at h 0.4 against 9.19e-5 at h 0.5; conversion 0.10, h 0.2, level 4, it is 0.27e-5. The two sector places within 3 SE, (0.10, 0.2, 4) and (0.25, 0.4, 3), are both just beyond √2. **[L1] Settled by the review (review.md item 7): this is geometry, not a seam between the two computations.** The two agree in value at √2. The sector gap's second derivative in r falls from +1.19 just inside √2 to −0.46 just outside, so the gap is smooth to first order there but its bend changes. The reviewer's independent integration matches the quadrature to about 1e-4 beyond √2, and σ²/2 times the curvature reproduces the dip (1.1e-5 and 9.6e-5 against the reported 0.91e-5 and 9.19e-5). Still open, as a theory question and not this run's: whether the package's sector beyond √2 is the intended drawing.

### 2.2 Against the window change and against the W-032 bar

The W-032 bar, as recorded (theory/APPROVALS.jsonl, W-032, Will: "Ok"): "positions known to a hundredth of the cone's height; three hundredths only with five looks in a row."

The window change is the gap at the end minus the gap at the start of `flow.run` over 0.25, at the default setting. The equivalent shift is bias / |∇gap|, with ∇gap the full 3-D gradient from `flow.gradient` at the true place (for a lone cell, the closed form differentiated in r and h). **[L4]** It is the shortest move that changes the gap by the bias: a move along the steepest direction, which under the gradient speed law is the law's own direction of motion. Any other direction needs a longer move; a move in azimuth changes a lone cell's gap not at all. It is therefore a lower bound, a systematic shift set beside a bar for random accuracy. It is a way of reporting, not a rule, and was accepted as such by the head. The sector's largest, 0.0237, is 2.4 times the bar.

| σ | drawing | largest \|bias\| / \|window change\| (place) | largest equivalent shift (place) | places with shift > 0.001 / > 0.01 (bar) |
|---|---|---|---|---|
| 0.01 | tent | 1.0% (0.10, h 0.1, lev 1) | 0.0004 (0.10, h 0.9, lev 1) | 0 / 0 |
| 0.01 | sector | **24.5%** (0.10, h 0.9, lev 1) | 0.0009 (0.10, h 0.9, lev 1) | 0 / 0 |
| 0.01 | sweep | 1.2% (0.10, h 0.1, lev 1) | 0.0005 (0.10, h 0.8, lev 1) | 0 / 0 |
| 0.03 | tent | 9.6% | 0.0039 | 39 / 0 |
| 0.03 | sector | **230%** (0.10, h 0.9, lev 1) | 0.0081 | 56 / 0 |
| 0.03 | sweep | 10.8% | 0.0044 | 65 / 0 |
| 0.05 | tent | 27.9% | 0.0111 | 71 / 8 |
| 0.05 | sector | **669%** (0.10, h 0.9, lev 1) | 0.0237 | 68 / 14 |
| 0.05 | sweep | 30.9% | 0.0125 | 72 / 9 |

- **The sector near the top point.** At (0.10, h 0.9, level 1) the sector's true gap is 6.1e-4 and its window change is −5.3e-5. The cell barely moves, so any blur bias swamps a reading there.
- **Smallest departure.** Under the tent and the sweep the ratio is largest at departure 0.10, at about 1%, 10% and 30% for the three blurs. At departure 1.0 it falls to about 0.04%, 0.3% and 1%.

### 2.3 Projection (draws put back into the domain as `lik.onto_domain` does)

| σ | largest share of draws projected (place) | of which a height clip / put onto the surface | places with any projection |
|---|---|---|---|
| 0.01 | 0 | 0 / 0 | 0 of 72 |
| 0.03 | 1.2% (0.10, h 0.1, lev 1) | 0.05% / 1.15% | 15 of 72 |
| 0.05 | 9.0% (0.10, h 0.1, lev 1) | 1.9% / 7.1% | 32 of 72 |

Inside the cone every drawing's one-cell gap is 0, so putting a draw onto the surface does not change its value. Only the height clip alters a value.

### 2.4 Rounding model (#52's `round_d0.25`, deterministic)

| conversion | drawing | sign of bias by level 1 / 2 / 3 / 4 (all 9 heights) | \|bias\| / \|window change\|, level 1 | levels 2–4 |
|---|---|---|---|---|
| 0.25 | all | 0 / 0 / 0 / 0 (\|bias\| ≤ 3e-16: the grid is its own rounding) | 0 | 0 |
| 0.10 | tent | − / + / − / + | 1.00–1.33 (the whole gap is lost) | 0.27–0.88 |
| 0.10 | sector | − / + / − / + | 1.41–11.5 | 0.45–5.63 |
| 0.10 | sweep | − / + / − / + | 1.00–1.24 | 0.19–0.69 |

Window runs: 216 of 216 ran. Under the sweep, 7 cells landed within the window, all others ran to the window's end. No step exhausted the move bound.

## 3. Part 2: two cells

Both cells have the same height and departure, with the second rotated by the stated angle. The gap is `drawing_gap` at its default quadrature. Each place gets 500 antithetic pairs (1,000 draws), each cell blurred independently. All four points form one wedge group.

"Ratio" is |bias| / |window change|. "/ lone sum" is the two-cell bias divided by twice the one-cell bias at the same h, d and σ from part 1 (conversion 0.25).

| point | drawing | true gap | window change | bias σ 0.01 / 0.03 / 0.05 | ratio σ 0.01 / 0.03 / 0.05 | / lone sum σ 0.01 / 0.03 / 0.05 |
|---|---|---|---|---|---|---|
| h 0.7 d 0.5, 30° | tent | 0.1938 | −0.0633 | 8.5e-5 / 7.7e-4 / 2.2e-3 | 0.14% / 1.2% / 3.4% | 0.92 / 0.92 / 0.93 |
| | sector | 0.0808 | −0.0195 | 5.5e-4 / 2.2e-3 / 4.7e-3 | 2.8% / 11% / 24% | **4.36** / 1.97 / 1.49 |
| | sweep | 0.4370 | −0.3089 | 3.7e-4 / 3.3e-3 / 9.3e-3 | 0.12% / 1.1% / 3.0% | 0.85 / 0.85 / 0.85 |
| h 0.7 d 0.5, 60° | tent | 0.2327 | −0.0848 | 6.7e-5 / 6.0e-4 / 1.7e-3 | 0.08% / 0.7% / 2.0% | 0.72 / 0.72 / 0.72 |
| | sector | 0.0955 | −0.0260 | 2.6e-4 / 1.5e-3 / 3.5e-3 | 1.0% / 5.6% / 14% | **2.07** / 1.27 / 1.12 |
| | sweep | 0.5239 | −0.4098 | 3.1e-4 / 2.8e-3 / 7.8e-3 | 0.08% / 0.7% / 1.9% | 0.71 / 0.72 / 0.72 |
| h 0.7 d 0.5, 90° | tent | 0.2513 | −0.1019 | 7.8e-5 / 7.0e-4 / 2.0e-3 | 0.08% / 0.7% / 1.9% | 0.84 / 0.84 / 0.84 |
| | sector | 0.1015 | −0.0297 | 1.6e-4 / 1.2e-3 / 3.3e-3 | 0.5% / 4.1% / 11% | 1.24 / 1.07 / 1.04 |
| | sweep | 0.5555 | −0.4537 | 4.1e-4 / 3.7e-3 / 1.0e-2 | 0.09% / 0.8% / 2.3% | 0.94 / 0.94 / 0.94 |
| h 0.5 d 0.25, 60° | tent | 0.0893 | −0.0505 | 1.0e-4 / 9.4e-4 / 2.7e-3 | 0.21% / 1.9% / 5.3% | 0.84 / 0.84 / 0.85 |
| | sector | 0.0377 | −0.0115 | 9.4e-5 / 7.5e-4 / 2.0e-3 | 0.8% / 6.5% / 18% | 1.08 / 0.95 / 0.92 |
| | sweep | 0.1579 | −0.1354 | 3.1e-4 / 2.8e-3 / 7.8e-3 | 0.23% / 2.1% / 5.7% | 0.90 / 0.90 / 0.90 |

- **Sign.** Every two-cell bias is positive, at 22 or more standard errors.
- **Tent and sweep.** The two-cell bias is 0.7 to 0.95 times the sum of the two lone biases, and it scales as σ².
- **Sector at h 0.7, d 0.5, 30° and 60°.** Here the sector's two-cell bias is 2 to 4 times the lone sum at σ = 0.01. **[L5]** It grows between linearly and as σ²: 5.5e-4, 2.2e-3, 4.7e-3, factors 4.1 (0.01 to 0.03) and 8.6 (0.01 to 0.05), about σ^1.3. Linear would be 3 and 5, σ² would be 9 and 25. That pattern fits the "noise pushes a maximum up" mechanism #54 named as a hypothesis. The two cells are at the same distance from the top point, so where their sector regions overlap they reach exactly the same distance, and blur makes the larger of two equal values. The review's check supports a kink there (review.md item 8): moving the second cell radially by ±δ, the sector's second difference scales as δ (0.074 δ at 30°, 0.026 δ at 60°, 0.006 δ at 90°), the tent's as δ². That gives a linear term from the kink plus the usual σ² term. The kink is present but small at 90°.
- **This is a property of the points chosen.** Two identical cells were chosen, so the sector result may not carry over to cells at unequal distances. It was not tested here.
- **Rounding** changes nothing at these four points: they are on the quarter grid.
- **Points not computed.** Point (0.5, 0.25) at 30° was not completed: its Monte-Carlo jobs ran, but its true gap and window runs were cut by the clock guard, so no bias is reported. Point (0.5, 0.25) at 90° did not run at all (§7).

## 4. Part 3: readings from #29's default starts

The pairs are D seeds 0–199, window 0, records 0 and 1 of the noise-free world under each drawing, with the gap taken under the same drawing. The reading's sign is that of gap(record 0) − gap(record 1); L3 is positive when the gap shrank. All 200 true readings are positive under every drawing. Each record is blurred independently, 500 draws per pair and σ (100,000 noisy readings per cell of the table).

Provenance: record 1 regenerated from record 0 with today's `flow.run` (seeds 0–9, 3 drawings) agrees to 1.4e-11.

| drawing | σ | flipped | read as zero | pairs with any flip | flips by start-departure third (low / mid / high) | mean (blurred − true) reading | records projected |
|---|---|---|---|---|---|---|---|
| tent | 0.01 | 0.001% (1) | 0 | 1 | 0 / 0 / 0 | +3.1e-5 | 0.04% |
| tent | 0.03 | 0.66% | 0 | 119 | 1.68% / 0.20% / 0.09% | +4.0e-5 | 0.26% |
| tent | 0.05 | 5.15% | 0.04% | 200 | 8.5% / 4.0% / 2.9% | −1.5e-5 | 0.57% |
| sector | 0.01 | 0.21% | 0 | 21 | 0.64% / 0 / 0 | +2.7e-5 | 0 |
| sector | 0.03 | 4.39% | 0 | 98 | 12.7% / 0.43% / 0 | +1.2e-4 | 0.06% |
| sector | 0.05 | 9.28% | 0.02% | 170 | 23.4% / 4.0% / 0.22% | +2.6e-4 | 0.24% |
| sweep | 0.01 | 0 | 0 | 0 | 0 / 0 / 0 | +1.1e-4 | 0.35% |
| sweep | 0.03 | 0.12% | 0 | 10 | 0.36% / 0 / 0 | +5.1e-4 | 0.89% |
| sweep | 0.05 | 0.71% | 0.06% | 58 | 2.07% / 0.05% / 0.01% | +1.2e-3 | 1.71% |
| tent | rounding | 0 of 200 | 9 (4.5%) | | | | |
| sector | rounding | 27 (13.5%) | 39 (19.5%) | | | | |
| sweep | rounding | 0 of 200 | 3 (1.5%) | | | | |

The start-departure thirds are cut at 0.600 and 0.945.

The true readings are 8.2e-3 to 8.4e-2 under the tent (median 6.2e-2), 1.4e-3 to 0.33 under the sector (median 7.3e-2), and 1.5e-2 to 0.77 under the sweep (median 0.28).

Under the tent the mean bias of a reading over all 200 pairs (−1.5e-5 to +4e-5) is one to two orders smaller than a single gap's bias at the same σ, because both records are overstated alike. Under the sector and the sweep the mean reading is overstated: up to +2.6e-4 and +1.2e-3 at σ 0.05, against median true readings of 7.3e-2 and 0.28. **[L3]** "The flips come from scatter" is an inference from these sizes (reading bias at most about 1e-3, against a reading scatter of order 1e-2), not a decomposition. The averages are over all pairs. In the lowest-departure third, where flips concentrate, the tent's mean reading bias at σ 0.05 is −1.9e-4, toward zero (the review's figure, within per-pair Monte-Carlo noise), so for the tent the bias there may add slightly to the flips (within noise).

**[L2]** Share of all flips that fall in the lowest third of start departures (≤ 0.60): tent 85% / 55% (σ 0.03 / 0.05), sector 97% / 85%, sweep 100% / 98% (counted from `out/rows.json.gz`; the earlier 96/84 and 97 were the same numbers truncated, not a different cut).

## 5. Part 4: does the bias differ between drawings?

At each of the 72 places, Δ = bias(X) − bias(Y) from the same draws, with its standard error from the paired pair means. Brief-literal count (> 1 SE) beside the headline (> 3 SE).

| σ | pair | places > 3 SE | > 1 SE | largest \|Δ\| (place) |
|---|---|---|---|---|
| 0.01 | tent − sector | 62 | 69 | +1.7e-4 (0.10, h 0.9, lev 1) |
| 0.01 | tent − sweep | 72 | 72 | −4.2e-4 (0.10, h 0.9, lev 1) |
| 0.01 | sector − sweep | 72 | 72 | −5.9e-4 (0.10, h 0.9, lev 1) |
| 0.03 | tent − sector | 62 | 70 | +1.6e-3 (0.10, h 0.9, lev 1) |
| 0.03 | tent − sweep | 72 | 72 | −3.8e-3 (0.10, h 0.9, lev 1) |
| 0.03 | sector − sweep | 72 | 72 | −5.5e-3 (0.10, h 0.9, lev 1) |
| 0.05 | tent − sector | 63 | 69 | +4.5e-3 (0.10, h 0.9, lev 1) |
| 0.05 | tent − sweep | 72 | 72 | −1.0e-2 (0.10, h 0.9, lev 1) |
| 0.05 | sector − sweep | 72 | 72 | −1.5e-2 (0.10, h 0.9, lev 1) |

- **Where they differ.** The sweep differs from both others everywhere. The tent and the sector are indistinguishable (within 3 SE) at 9 to 10 places, listed in `analysis-output.txt`: scattered over the grid, 6 of the 11 at departure levels 3–4, where the sector's bias crosses the tent's. All differences are largest at the highest place with the smallest departure (0.10, h 0.9, level 1).
- **Two cells.** All three pairs differ by more than 3 SE at all four points and all σ, except sector − sweep at 60° (h 0.7, d 0.5), σ 0.01: z −3.5.

**Status.** This is a signature: under #29's blur the three drawings give the same place different expected overstatements, most at high cells near the surface. It is not a proposed test, and nothing is adopted.

## 6. Predictions held / missed

| | prediction | outcome |
|---|---|---|
| B1 | tent > 0 everywhere; sweep > 0 at ≥ 90%; sector > 0 at ≥ 85%, any negative beyond √2 | **held**: 72/72 positive point estimates for all three drawings at every σ; no negative bias. [M2] For the sector 70 / 71 / 72 of 72 are beyond 3 SE; the three that are not lie just beyond √2 |
| B2 | tent max about 3e-4 / 2e-3 / 6e-3 (within ×3); largest at the smallest departure, smallest at departure 1.0, low; sweep 1.1–4 × tent, sweep > tent at ≥ 90% for σ ≥ 0.03; sector same order as tent | **held in part**: tent maxima 1.9e-4 / 1.7e-3 / 4.8e-3 at (0.10, h 0.9, lev 1), minima at departure 1.0, h 0.1–0.2; sweep > tent 72/72; sector same order. **Missed**: sweep/tent ratio reaches 8.4–9.9, not ≤ 4 |
| B3 | tent ratio ≤ 3% at 0.01, about 10–15% at 0.03, 25–35% at 0.05; > 10% only at departures 0.10–0.20; other drawings within ×2 | tent **held** (1.0%, 9.6%, 27.9%; > 10% only at departure 0.10, σ 0.05); sweep **held** (1.2%, 10.8%, 30.9%); sector **missed** (24.5%, 230%, 669% near the top point) |
| B4 | equivalent shift < 0.001 everywhere at 0.01; up to about the bar (0.005–0.015) at 0.05 | **held** at 0.01 (all < 0.001); at 0.05 **held** for tent (0.011) and sweep (0.0125), **missed** for sector (0.0237) |
| B5 | none at 0.01; at 0.05 largest at departure 0.10, total 5–15%, inside the cone about 8%, height clips about 2.3% | **held**: 0 at 0.01; 9.0% at (0.10, h 0.1, lev 1), surface 7.1%, clip 1.9% |
| B6 | conversion 0.25: 0; conversion 0.10: − + − + for every drawing and height; level 1 the whole gap, ratio ≥ 0.5; levels 2–4 ratio 0.1–1 | **held** for tent and sweep and for every sign; **missed** for the sector's levels 2–4 (ratio up to 5.6) |
| B7 | two-cell bias > 0 everywhere; / lone sum in [0.5, 1.5] at 60° and 90°, [0.4, 2.0] at 30°; ratio to window within ×2 of the lone cell's | **held** for tent and sweep (0.71–0.94; ratios within ×2) and for every sign; **missed** for the sector at h 0.7, d 0.5: 4.36 at 30° and 2.07 at 60° (σ 0.01), and window ratios ×2.5–7 of the lone cell's at 30° and 60° |
| B8 | flips: ≤ 1% at 0.01; tent 1–8% / 3–15%, sector 1–8% / 3–15%, sweep 0.5–6% / 2–12% at 0.03 / 0.05; tent ≥ sweep; concentrated at small departure; rounding flips ≤ 2% tent/sweep, ≤ 5% sector; zeroed 20–70% | **held**: all ≤ 1% at 0.01; sector 4.4% / 9.3%; tent 5.1% at 0.05; tent ≥ sweep; concentration in the lowest-departure third; rounding flips 0 for tent and sweep. **Missed**: tent 0.66% at 0.03 (below 1%); sweep 0.12% / 0.71% (below the ranges); sector rounding flips 13.5% (> 5%); zeroed 4.5% / 19.5% / 1.5% (below 20%) |
| B9 | tent–sweep > 3 SE at ≥ 80% at 0.01; at σ ≥ 0.03 every pair > 3 SE at ≥ 90%; largest tent–sweep at h ≥ 0.7, smallest departure, σ 0.05 | **held** for tent–sweep (72/72) and location (0.10, h 0.9, lev 1); **missed** for tent–sector at σ ≥ 0.03 (62–63 of 72 = 86–88%) |
| B10 | 18–26 min; four priority part-2 points complete; at most one optional completes | **missed** on time (26.9 min); points **held** (four complete, no optional point complete) |

My error, stated once: I treated the sector as "like the tent". Near the top point its gap and its motion are both tiny, so blur and rounding weigh much more there. I did not foresee that.

## 7. What this establishes and what it does not

**Establishes,** for the declared synthetic system only:
- With #29's blur at 0.01, 0.03 and 0.05 and #29's projection, a lone cell's expected gap exceeds its true gap at all 72 reader-grid places under the tent and the sweep, each beyond 3 SE. **[M2]** Under the sector the point estimate is positive at all 72, beyond 3 SE at 70 / 71 / 72 (σ 0.01 / 0.03 / 0.05). **[M1]** For the tent this matches the convexity argument of #54 for blur without the height cap; at the 7 (σ 0.03) and 17 (σ 0.05) places where the cap fired it is measured, not guaranteed. For the sector and the sweep it is measured, not proved.
- **[L1]** The sector's dip just beyond distance √2 is the sector gap's own change of bend there, as the package computes it (settled by the review, item 7).
- How large that excess is against a window's change and against the W-032 bar (§2.2).
- That one-window readings from #29's default starts reverse sign at the rates in §4, and that the rounding model reverses none of them under the tent or the sweep.
- That the drawings' biases differ beyond Monte-Carlo error at most places (§5), stated as a signature.

**Does not establish:**
- Anything about real systems. The motion is W-030's law. Its recorded scope, word for word (theory/APPROVALS.jsonl, W-030): "Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run."
- Anything for blur models other than #29's isotropic Gaussian and #52's rounding.
- Anything off the reader's grid, the four two-cell points, or #29's default starts.
- Whether the package's sector beyond distance √2 is the intended drawing (a theory question; the dip itself is settled, [L1]).
- Whether the sector's large two-cell excess (§3) survives cells at unequal distances. Not tested.
- **A reading's definition is unchanged.** L3 is still read from the two records as CURRENT-POSITION §4 states. No correction for blur is proposed, and none is adopted. Which drawing is right stays unselected. The equivalent position shift is a way of reporting, not a rule. Nothing here is adopted.

## 8. Runtime and what was not run

- **Run time.** Wall clock 1,616.3 s (26.9 min) on 3 workers, under the 30-minute cap.
- **Worker seconds by job kind:**

  | job | worker seconds |
  |---|---|
  | part-2 Monte Carlo | 3,564 |
  | part-2 windows | 724 |
  | part 3 | 304 |
  | part 1 | 222 |
  | part-2 statics | 9.5 |
  | part-1 windows | 8 |
  | provenance check | 0.1 |
  | **total** | **4,832** |

- **Not run:**
  - Optional point (h 0.5, d 0.25) at 90°: nothing ran.
  - Optional point (h 0.5, d 0.25) at 30°: its three Monte-Carlo jobs ran (rows kept in `out/rows.json.gz`), but its true gap, gradient, rounding and window runs did not start before the 26-minute guard, so no bias is reported for it. The job order put that point's Monte Carlo before its statics. That is a design flaw of the script, and it cost about 570 worker-seconds.
  - Package tests (`python -m pytest package/tests`): no package change was made. There is no `python` on this machine, only `python3`.
- **Printer fix after the run.** The "bias in units of 1e-5" tables in `run-output.txt` print 0.00 everywhere, because `fmt` divided by 1e5 instead of multiplying. The saved rows were unaffected. I fixed `fmt` only (blurbias.py blob c47f27007939 → 4573dfaed777) and re-printed the analysis from the saved rows into `analysis-output.txt`. `run-output.txt` is kept as the run wrote it. Re-printing also rewrote `out/part1.tsv` from the same rows; its contents do not depend on `fmt`.

## 9. Reproduce

```bash
cd /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-blur-bias
python3 blurbias.py run > run-output.txt 2>&1      # about 27 min on 3 workers; prints HEAD, pins and the predictions' sha256
python3 blurbias.py analyse > analysis-output.txt  # re-prints every table from out/rows.json.gz
```

Random numbers are keyed by strings (`bb65|p1|...`, `bb65|p2|...`, `bb65|p3|...`), so a rerun reproduces every draw. Which optional part-2 jobs run depends on the clock.

Files: `brief.md`, `predictions.md`, `blurbias.py`, `run-output.txt` (as the run printed it), `analysis-output.txt` (re-printed after the fix), `out/rows.json.gz` (every job's output), `out/part1.tsv` (one row per place, σ and drawing).

tracker #65
