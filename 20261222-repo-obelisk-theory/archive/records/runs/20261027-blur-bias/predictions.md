# Blur bias of the gap: predictions, written before the run (tracker #65)

```text
tracker: #65          owner: ratchet          date: 2026-10-27
script: blurbias.py (this folder); it prints HEAD, this file's sha256 and the blobs of regions.py, polar.py, flow.py, lik.py
system: the declared synthetic law only (W-030), speed law "gradient", activation ignored; nothing here is about real cells
```

## What I had seen before writing this

- No blurred gap, no bias, no flip count and no true gap value from the package. Every number below is my own back-of-envelope arithmetic from the closed forms in `regions.py` (tent t E(R)/3, sweep the tent times 3 − 3t + t², E(R) = sqrt(R² − 1) − arccos(1/R)), not a package run.
- Timings only (scratch, outside the repo): one sector quadrature call 1.6 ms; a two-cell tent or sweep `drawing_gap` about 50 ms at the default quadrature and 7 ms at #56's cheaper one (z_sub 2, z_order 6, probes 12); a two-cell `flow.run` window 34 s (tent), 0.5 s (sector), 50 s (sweep); one antithetic pair of two blurred cells under all three drawings 0.21–0.48 s (median about 0.38 s). At the same 18 two-cell points I printed |cheap − default| (up to 6e-6 for the tent), not the gaps. That difference is comparable to the bias I expect at blur 0.01, so part 2 uses the default quadrature.
- `blurbias.py dry`: every job kind once with 3 draws, written to the scratchpad; it printed only job timings.

## Design (declared; nothing here is a theoretical choice)

- **Blur.** #29's model: independent N(0, σ²) on x, y and height, σ ∈ {0.01, 0.03, 0.05}; the one cell at azimuth 0. Then `lik.onto_domain` on (r, h) (height clipped to [0, 0.999]; a place on or inside the cone put on the surface along its radius), azimuth kept. A draw counts as projected if either rule fired; the two rules are counted separately.
- **Monte Carlo.** 1,000 antithetic pairs (e, −e) per point and σ = 2,000 draws. The bias estimate is the mean of the 1,000 pair means minus the true gap; its standard error is the standard deviation of the pair means over √1000. Common random numbers: the same standard normals for all three drawings and all three σ at a point (scaled by σ), keyed by the point. Antithetic pairs are a variance reduction only: each draw still has the declared blur's distribution.
- **Rounding.** #52's `round_d0.25` exactly as `probe_blur.py` codes it: height to tenths capped at 0.9 and floored at 0, departure to steps of 0.25 floored at 0, Python's `round` (half to even), azimuth kept. Deterministic, one evaluation.
- **Window change.** `flow.run` from the true place, `FlowSetting(drawing=X)` at its defaults (speed law "gradient", activation ignored, max_step 0.005), `max_time` 0.25; window change = gap at the end minus gap at the start (negative under the law). Reported as |bias| / |window change|.
- **Against the W-032 bar.** The bar is a position accuracy, the bias a volume, so I report the bias as an equivalent position shift: bias / |∇gap|, with ∇gap from the package's `flow.gradient` at the true place, beside the raw bias. This is a reporting convention for the comparison, not a rule.
- **Part 2 points.** Both cells at the same height and departure, the second rotated by 30, 60 or 90 degrees: (h, d) = (0.7, 0.5) at 30, 60, 90, and (0.5, 0.25) at 60, in that priority order; then (0.5, 0.25) at 30 and 90 if the clock allows. Same blur and projection per cell (each cell blurred independently), rounding per cell. **500 antithetic pairs (1,000 draws) per point and σ, not 2,000:** at about 0.38 s a pair, 2,000 draws on four points would take about 80 worker-minutes, beyond the 30-minute cap on 3 workers; the brief's 2,000 is stated for part 1. Default quadrature. Window change from `flow.run` with both cells, default setting. ∇ from `flow.gradient` over both cells.
- **Part 3 pairs.** #29's D stratum, seeds 0–199, window 0: records 0 and 1 of the noise-free world generated under drawing X (`records/runs/20261025-ident-test-v4/state.json.gz`), with the gap under the same X. Reading sign = sign of (gap at record 0 − gap at record 1), L3's sign (CURRENT-POSITION §4: positive when the gap shrank). Each record blurred independently, 500 draws per pair and σ, plus the rounding model. A **flip** is a strictly opposite sign; a **zeroed** reading (blurred change exactly 0) is counted apart. Pairs whose true change is 0 are reported apart and left out of the denominators. Provenance check: record 1 regenerated from record 0 with today's `flow.run` for seeds 0–9 under each drawing, largest difference printed.
- **Part 4.** At each grid point and σ, for each pair of drawings, Δ = bias(X) − bias(Y) from the same draws; its standard error from the paired pair means. "Differs by more than its Monte-Carlo error" is reported at 3 standard errors (headline) and at 1 (the brief's literal wording; about a third of null comparisons pass 1 SE by chance).
- **Clock.** 3 workers, longest jobs first: the four priority part-2 points (Monte Carlo, window runs, statics), then part 1 and its window runs, part 3, the provenance check, then the two optional part-2 points; an optional part-2 job does not start after 26 minutes and is reported as not run.

## Predictions

**B1. Sign, one cell, Gaussian blur.**
- Tent: bias > 0 at every grid point and σ (Jensen; inside the cone the gap function is 0 anyway, so the radial projection does not change the value; the height clip can only pull it down slightly at h = 0.1 and 0.9). Missed if any tent bias is negative by more than 3 SE.
- Sweep: bias > 0 at ≥ 90% of the 72 points at every σ.
- Sector: bias > 0 at ≥ 85% of the points at every σ; any negative sector bias lies where the cell is farther than √2 from the top point (the sector's quadrature region, low heights and large departures).

**B2. Size, one cell (Gaussian).** Largest at the smallest departure (0.10 under conversion 0.10); smallest at departure 1.0, low height.
- Tent: σ = 0.01: 1e-5 to 3e-4; σ = 0.03: up to about 2e-3; σ = 0.05: up to about 6e-3. Missed if the largest tent bias at a σ is outside a factor 3 of these maxima.
- Sweep: 1.1 to 4 times the tent's at the same point, larger at greater heights (the factor 3 − 3t + t² and its curvature); sweep > tent at ≥ 90% of points for σ ≥ 0.03.
- Sector: no size predicted beyond "same order as the tent".

**B3. Against the window change.** |bias| / |window change|, tent: ≤ 3% everywhere at σ = 0.01; up to about 10–15% at σ = 0.03; up to about 25–35% at σ = 0.05, at the smallest departure. Above 10% only at departure 0.10 and 0.20 (conversion 0.10) at σ ≥ 0.03. Same pattern for the other two drawings within a factor 2.

**B4. Against the W-032 bar (equivalent shift = bias / |∇gap|).** σ = 0.01: below a tenth of the bar (below 0.001) at every point and drawing. σ = 0.05: up to about the bar itself (0.005 to 0.015) at the smallest departure.

**B5. Projection.** σ = 0.01: none anywhere. σ = 0.05: largest at departure 0.10 (inside the cone, about 8%), plus height clips of about 2.3% at h = 0.1 and 0.9; the largest total at any point between 5% and 15%.

**B6. Rounding model.** Under conversion 0.25 every grid point is its own rounded place: bias 0 (to rounding error, < 1e-12) at all 36 points. Under conversion 0.10 the departures 0.1, 0.2, 0.3, 0.4 round to 0, 0.25, 0.25, 0.5: bias −, +, −, + respectively for every drawing and height; at level 1 the bias is minus the whole gap (the cell is read as on the surface), so |bias| / |window change| ≥ 0.5 there, and between 0.1 and 1 at levels 2–4.

**B7. Two cells.** Bias > 0 for all three drawings at every part-2 point and σ. Two-cell bias / (sum of the two lone-cell biases at the same h, d and σ from part 1): in [0.5, 1.5] at 60 and 90 degrees, in [0.4, 2.0] at 30 degrees. Relative to the window change, within a factor 2 of the lone cell's ratio.

**B8. Flips (part 3).** Fraction of the 200 pairs × 500 draws whose reading sign flips:

| σ | tent | sector | sweep |
|---|---|---|---|
| 0.01 | ≤ 1% | ≤ 1% | ≤ 1% |
| 0.03 | 1–8% | 1–8% | 0.5–6% |
| 0.05 | 3–15% | 3–15% | 2–12% |

Ordering: tent ≥ sweep at every σ (the sweep's gap is steeper, so its window change outruns the blur). The flips concentrate on starts with small departure (small gradient). Rounding model: strict flips ≤ 2% under the tent and the sweep (both gaps fall in height and in departure along the law's path, so rounding can freeze a reading but hardly reverse it), ≤ 5% under the sector; zeroed readings 20–70% under every drawing.

**B9. Signature (part 4).** At σ = 0.01 the tent–sweep bias difference exceeds 3 SE at ≥ 80% of the 72 points; at σ ≥ 0.03, every pair of drawings differs by more than 3 SE at ≥ 90% of points. The largest tent–sweep difference is at heights ≥ 0.7 and the smallest departure, σ = 0.05.

**B10. Runtime.** 18–26 minutes wall on 3 workers; all four part-2 priority points complete; at most one of the two optional points completes.

These are predictions, not claims. Nothing here is adopted, and the reading's definition is not changed.
