# Neighbour map: predictions, written before the run (tracker #56)

```text
tracker: #56          owner: ratchet (second instance)          date: 2026-10-27
script: nbmap.py (this folder); it prints HEAD, this file's blob and sha256, and whether each is at HEAD
system: the declared synthetic law only (W-030), speed law "gradient", activation ignored; nothing here is about real writers
```

## What I had seen before writing this

- The audit's probe C output (`../20261027-assumption-audit/probe_neighbour_output.txt`): equal neighbours, four starts, 45 to 135 degrees. Its largest shift was 0.0378 (sweep, 45 degrees). At 75 degrees the largest was 0.013, at 105 degrees 0.0032, and at 135 degrees every shift was 0.
- The audit's `wedge_table_output.txt`.
- Development checks in `dev/`, all on probe C's own points except two:
  - `dev/timing.py`, one grid point (both cells at height 0.6 and departure 0.4, 45 degrees). FULL displacement there: tent 0.0222, sector 0.0094, sweep 0.0230.
  - `dev/selftest_output.txt`, one grid point (both cells at height 0.6 and departure 0.5, 60 degrees). Screen value P0 there: tent 0.020, sector 0.0099, sweep 0.032.
- From those checks: P0 overestimated the FULL displacement at all 12 probe C points. The ratio FULL/P0 ran from 0.16 (sweep) to 0.92 (tent). The cheaper section quadrature reproduced the default to 4 decimals.

## Design in one paragraph (details in nbmap.py's docstring)

A FULL run of every grid point is out of reach. At the dev timings a tent or sweep pair run costs 3 to 12 s at the cheaper quadrature, and the grid has 15,944 overlapping (point, angle) pairs per drawing. That is roughly 100 CPU-hours.

The run therefore works in two layers:
- **Screen (P0).** Every overlapping grid point gets P0: T times the change the neighbour makes to the cell's starting pull. This costs about 0.06 s for the tent and the sweep and 0.02 s for the sector.
- **FULL runs.** These measure the displacement the brief defines where it decides something: the top five points by P0 at each angle from 45 to 120 degrees, the top three at 15 and 30, drawing-contrast points under all three drawings, a seeded random sample, controls, and a check against the default quadrature.

A threshold is reported twice, once by the screen and once by the FULL runs. The report also says how many points above the FULL threshold have P0 at or over the threshold but were not run. Estimated cost is 22 min of wall time on 3 workers: the screen about 12 min, the FULL runs about 10. The cap is 25 min, and stages are cut from the end.

**Conversion.** SCOPE §2.2 says no distance per departure step "is stated anywhere". The map therefore uses the audit's two conversions, 0.10 and 0.25 cone units per level, as named alternatives. It selects neither and reports every table under each.

## Predictions

The threshold angle for θ is the smallest grid angle from which every grid point's displacement is below θ, at that angle and at every larger one. The value 180 means some point at 120 degrees still reaches θ. No grid pair interacts at 180 degrees, because the largest sum of wedge half-widths on the grid is 169.6 degrees.

**N1. Threshold angles, by the FULL runs**

| conversion | below 0.01 (tent, sector, sweep) | below 0.003 (tent, sector, sweep) |
|---|---|---|
| 0.10 | 90, 90, 90 | 120, 120, 120 |
| 0.25 | 120, 120, 120 | 180, 180, 180 |
| both | 120, 120, 120 | 180, 180, 180 |

- Missed if any cell of the table is off by more than one ladder step.
- The sector may come in one step lower than the tent. Only a sector threshold above the tent's counts as a miss of N2.

**N2. Which drawing has the largest effect**

- (a) The sector has the smallest effect: in the "largest P0" count, it wins the fewest points at every angle.
- (b) At 45 and 60 degrees the sweep has the largest worst case (FULL). At 75 degrees and above the tent does.
- Missed if the sector wins the most points at any angle from 45 to 120, or if (b) is reversed at both conversions.

**N3. Worst cases.**
- At 15 degrees the worst FULL displacement is a covered cell. A farther neighbour covers it, it is frozen, and its displacement equals its own lone travel in the window.
- That worst value is between 0.08 and 0.25 under each drawing.
- From 45 degrees up, the worst cases have both cells high (height 0.7 or more) and the larger departure levels.

**N4. The screen is conservative.**
- On every FULL run of a grid point, FULL ≤ P0, with at most 3 exceptions in all, and none above 1.1 times P0.
- The median of FULL/P0 is between 0.5 and 0.9 for the tent and the sector, and between 0.3 and 0.7 for the sweep.
- Missed if more than 3 runs exceed P0. In that case the proposed rule cannot use P0 unscaled.

**N5. The neighbour biases between drawings, not just blurs.**
- At 75 degrees, under both conversions, some screened point has a vector difference between two drawings' predicted displacements of 0.003 or more. That is a third of the blur bar.
- The same holds at 90 degrees under conversion 0.25.
- Missed if the largest difference is below 0.003 at 75 degrees under either conversion.

**N6. Controls.**
- C1 (wedges apart): FULL is exactly 0.
- C2 (a landed neighbour inside the cell's wedge): FULL < 1e-6 and P0 < 1e-6.
- C3 (wedges overlap, regions apart, probe C's 135-degree pair): FULL < 1e-4 under each drawing.

**N7. Quadrature (S2e).** The default and the cheaper quadrature agree to within 2e-4 at every point checked.

**N8. Runtime.** The run finishes inside 25 min. I put the chance that the cap cuts stage S2e or S2d at about one in three, because the machine is shared with two other simulations.

## What would change the plan

If N4 fails, the rule's predicted displacement must come from FULL pair runs, or from P0 times the measured worst ratio, and not from P0 alone. If the cap cuts S2a, the thresholds rest on the screen alone, and RESULTS says so.
