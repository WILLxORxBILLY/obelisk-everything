# Neighbour map: results (tracker #56)

```text
tracker: #56     owner: ratchet (second instance)     date: 2026-10-27     reviewer: to be named by the head
  [status correction 2026-10-29, tracker #104: reviewer starscream, review.md committed at 6472d69 (pass with changes, 6); errata at 685e956; recheck at b76b46c; all on main.]
run:       HEAD 92e818c (predictions.md blob 660ba055 and nbmap.py blob 5bde0b1c, both at HEAD; printed by the run)
package:   read only; regions 6fff659e, flow e95d5338, polar d218bc27, cells d38ca69a, geometry bfa15e79 (run-output.txt)
command:   /usr/bin/python3 records/runs/20261027-neighbour-map/nbmap.py run --cap-min 25 > .../run-output.txt
           (3 workers, Python 3.9.6); then analyse.py and diag_c2.py (both written after the run, descriptive)
system:    the declared synthetic law only (W-030); speed law "gradient"; activation ignored; window 0.25 law time
status:    the 25-minute cap was reached; the last stage (S2e, quadrature check) ran 1 of 4 jobs
stage 2:   [stage 2] NOT pre-declared; asked for by the head after the results commit (07f5bb7) to complete the
           unrun points only: [F6] stage2.py was uncommitted at run time (blob 73f13ed; HEAD 8524a51), committed
           unchanged in aa3ee52; it used the committed nbmap.py (blob 5bde0b1c) unchanged and the same settings; 3 workers, 20-minute cap, not reached (13 min 19 s); out/stage2/, stage2-output.txt
```

Sections marked **[stage 2]** were added or changed after stage 2. Sections marked **[F1]** to **[F6]** apply the findings of starscream's review (`review.md`, committed at 6472d69); no new run was made for them. Everything else is as committed at 07f5bb7.

## 1. In plain words

**The question.** Suppose a second writer's stand on the same subject is nearby. How much does it move a lone stand's predicted place over one window? A window here is 0.25 of the motion rule's time, the spacing #29 used. The answers below come from the motion rule we declared for test worlds, so they say nothing about real writers.

**How big the shift is, by angle.** The angle is the one between the two stands as seen from the cone's axis.

| angle | largest shift (step 0.10) | largest shift (step 0.25) |
|---|---|---|
| 45° | at least 0.057 (nearly 6 times the bar of a hundredth) [F3] | at least 0.10 (10 times) |
| 90° | at least 0.015 | at least 0.022 |
| 120° | at least 0.003 | at least 0.0075 |

The two columns differ in how far apart the reader's departure steps are taken to be: a tenth of the cone's height per step, or a quarter. Each figure is the largest found among the points actually run in full. **[F3]** So the figures are lower bounds, and for the sweep loose ones, because the points were chosen by the screen, which ranks the sweep badly. The reviewer's extra runs found 0.0574 for the sweep at 45 degrees (step 0.10; `c0.10|A0.9,4|B0.9,4|45`), above the first run's 0.049 and above the tent's 0.047, and 0.0162 for the sweep at 90 degrees (step 0.25), above the first run's 0.013 but below the tent's 0.022.

**When the shift is exactly zero.** **[F4]** Whenever the two stands are farther apart than their "wedges" allow. On this grid that means more than about 52 to 170 degrees apart, depending on how high and how far out the two stands are. This is sufficient, not necessary: the shift is also exactly zero when the neighbour stays inside the stand's own region for the whole window (the reviewer's run, tent `c0.25|A0.9,4|B0.4,1|15`). A neighbour that starts inside the region but leaves it during the window does move the stand, by up to 0.057 (F1).

**Where the effect is strongest.** Both stands high (heights 0.8 to 0.9) and far from the cone's surface.

**What this means for "lone".** The scope's "within about 30 degrees" rule for "not lone" is far too narrow under this rule of motion. A neighbour at 90 degrees can still move a stand by more than the bar.

**[stage 2] The sweep's figures are now settled.** Under the sweep the shift is below 0.003 at every grid point from 120 degrees on. Under the tent and the sector, some points at 120 degrees still reach 0.003.

**The three drawings react differently.** At 75 degrees one high neighbour moves a stand by 0.033 under the tent, 0.002 under the sector and 0.021 under the sweep. At 90 degrees the drawings' predicted shifts differ from each other by up to 0.02, twice the bar. So a neighbour does more than blur the drawing decision: it can push the decision toward one drawing. That is information about the drawing question. It is not evidence for any drawing, and none is claimed.

## 2. What was computed

**Two measures.**
- **FULL.** The brief's displacement: the distance between the cell's end with the neighbour present and its end alone, both from `obelisk.flow.run` over the window.
- **P0 (the screen).** Window × |change in the cell's starting pull caused by the neighbour|, from one `obelisk.flow.gradient` call.

P0 was computed on every grid pair whose wedges overlap: 15,944 pairs, each under all three drawings. Pairs whose wedges do not overlap have displacement exactly 0 in the package; control C1 confirms this. FULL was run on 235 chosen (point, drawing) cases:
- the top 5 by P0 at each angle from 45 to 120 degrees;
- the top 3 by P0 at 15 and 30 degrees;
- 19 drawing-contrast runs;
- 30 seeded random runs.

**[stage 2]** Stage 2 then ran FULL on the 369 sweep points that the first run's screen put at or over a threshold without a FULL run:
- 214 at 120 degrees with P0 ≥ 0.003 (28 under conversion 0.10, 186 under 0.25);
- 155 at 90 degrees under conversion 0.10 with P0 ≥ 0.01 (the 156th of the first report's count is one of the 214).

It also ran the 3 default-quadrature points S2e did not reach. Stage 2 was not pre-declared and adds no predictions: it only completes points the first run's own rule had selected as unrun.

**Grid.**
- Heights 0.1 to 0.9 for both cells.
- Departure levels 1 to 4 for both cells.
- Angles 15, 30, 45, 60, 75, 90, 120 and 180 degrees.
- Two departure conversions, neither selected, since SCOPE §2.2 says no distance per step "is stated anywhere": 0.10 and 0.25 cone-height units per level.

Departure level 0 appears only as a control. A cell that has already landed on the surface does not move, so it is not mapped.

**Numerics.**
- `max_step` 0.01.
- Tent and sweep pair volumes use the section quadrature `z_sub` 2, `z_order` 6, `probes` 12 (declared and checked; see N7).
- The sector uses the package defaults.

## 3. Tables

### 3.1 Largest shift per angle: P0 (screen, every overlapping grid pair) / FULL (among the points run in full)

Conversion 0.10 cone units per departure level:

| angle | tent P0 / FULL | sector P0 / FULL | sweep P0 / FULL | pairs with no wedge overlap (of 1,296) |
|---:|---|---|---|---:|
| 15 | 0.113 / 0.075 | 0.056 / 0.033 | 0.319 / 0.052 | 0 |
| 30 | 0.094 / 0.046 | 0.026 / 0.021 | 0.238 / 0.050 | 0 |
| 45 | 0.066 / 0.047 | 0.015 / 0.011 | 0.180 / 0.049 [F3: ≥ 0.0574] | 0 |
| 60 | 0.051 / 0.035 | 0.0073 / 0.0053 | 0.135 / 0.027 | 17 |
| 75 | 0.037 / 0.024 | 0.0037 / 0.0031 | 0.095 / 0.016 | 138 |
| 90 | 0.026 / 0.015 | 0.0023 / 0.0019 | 0.060 / 0.0075 | 456 |
| 120 | 0.0085 / 0.0033 | 0.0006 / 0.0005 | 0.014 / 0.0010 | 1,118 |
| 180 | 0 / 0 | 0 / 0 | 0 / 0 | 1,296 |

Conversion 0.25 cone units per departure level:

| angle | tent P0 / FULL | sector P0 / FULL | sweep P0 / FULL | pairs with no wedge overlap (of 1,296) |
|---:|---|---|---|---:|
| 15 | 0.126 / 0.109 | 0.133 / 0.103 | 0.343 / 0.194 | 0 |
| 30 | 0.100 / 0.073 | 0.093 / 0.068 | 0.311 / 0.139 | 0 |
| 45 | 0.073 / 0.060 | 0.063 / 0.044 | 0.205 / 0.096 | 0 |
| 60 | 0.057 / 0.046 | 0.042 / 0.028 | 0.154 / 0.059 | 0 |
| 75 | 0.044 / 0.033 | 0.027 / 0.018 | 0.110 / 0.033 | 0 |
| 90 | 0.031 / 0.022 | 0.017 / 0.010 | 0.073 / 0.013 [F3: ≥ 0.0162] | 21 |
| 120 | 0.012 / 0.0075 | 0.0053 / 0.0032 | 0.021 / 0.0027 [stage 2; 0.0024 before] | 450 |
| 180 | 0 / 0 | 0 / 0 | 0 / 0 | 1,296 |

`run-output.txt` also gives, per angle, how many grid pairs have P0 at or above 0.01 and at or above 0.003. **[F1]** At 60 to 120 degrees these counts are upper bounds on the pairs whose FULL shift exceeds each threshold, as far as tested: no FULL run there exceeded its P0, including the reviewer's 107 targeted runs just under each threshold. For example, at 120 degrees and conversion 0.25: tent 4 and 143, sector 0 and 14, sweep 19 and 191. At 15 and 30 degrees under every drawing, and at 45 degrees under the sweep, they are **not** upper bounds. There, one cell can lie inside the other's region. The screen then gives exactly 0 for the covered neighbour's effect, yet the full shift reaches 0.057; and the screen also undershoots by up to 1.5 times (tent) and 6.3 times (sweep) with neither cell covered (§3.3).

### 3.2 Smallest angle beyond which every grid point's shift is below 0.01 and below 0.003

The angle is read on the ladder 15 to 180. "180" means some grid point at 120 degrees still reaches the threshold; at 180 no grid pair interacts. "unrun" counts the points at or above the FULL angle whose P0 reaches the threshold but which were not run in FULL.

| drawing | conversion | below 0.01: screen / FULL (unrun) | below 0.003: screen / FULL (unrun) |
|---|---|---|---|
| tent | 0.10 | 120 / 120 (0) | 180 / 180 (0) |
| tent | 0.25 | 180 / 120 (0) | 180 / 180 (0) |
| tent | both | 180 / 120 (0) | 180 / 180 (0) |
| sector | 0.10 | 60 / 60 (0) | 90 / 90 (0) |
| sector | 0.25 | 120 / 120 (0) | 180 / 180 (0) |
| sector | both | 120 / 120 (0) | 180 / 180 (0) |
| sweep [stage 2] | 0.10 | 180 / 90 (0; was 156) | 180 / 120 (0; was 28) |
| sweep [stage 2] | 0.25 | 180 / 120 (0; was 14) | 180 / 120 (0; was 186) |
| sweep [stage 2] | both | 180 / 120 (0; was 15) | 180 / 120 (0; was 214) |

**The tent and the sector are settled.** Their FULL angles have no unrun points, and they are confirmed by FULL runs that reach the threshold one step below:
- tent at 120 degrees and conversion 0.10: 0.0033;
- sector at 120 degrees and conversion 0.25: 0.0032.

**[stage 2] The sweep is now settled in the same sense** (`stage2-output.txt`). After the first run its FULL angles were not established: the screen overestimates the sweep (§3.3) and ranks its points badly (§3.4), and 214 points at 120 degrees with P0 ≥ 0.003 had not been run. Stage 2 ran every point the first report counted as unrun.

| set | runs | largest FULL | FULL ≥ 0.003 | FULL ≥ 0.01 |
|---|---:|---:|---:|---:|
| 120 degrees, P0 ≥ 0.003 | 214 | 0.0027 | 0 | 0 |
| 90 degrees, conversion 0.10, P0 ≥ 0.01 | 155 | 0.0056 | 17 | 0 |

The 17 points at 90 degrees that reach 0.003 are expected: 90 is below the threshold angle of 120.

So, under the sweep, the shift is:
- below 0.01 from 90 degrees on under conversion 0.10, and from 120 degrees under conversion 0.25;
- below 0.003 from 120 degrees on under both conversions.

The confirming runs one step below each angle are: for 0.003, 0.0075 at 90 degrees (conversion 0.10) and 0.0125 at 90 degrees (conversion 0.25); for 0.01, 0.0163 at 75 degrees (conversion 0.10) and 0.0125 at 90 degrees (conversion 0.25).

Unlike the tent and the sector, the sweep needs no angle beyond 120 for 0.003. As for every drawing, "settled" means:
- every grid point with P0 at or over the threshold at those angles was run in FULL;
- the points below rest on P0 bounding FULL, which held in every run made (§3.3).

**[F1] Why the threshold table is not affected by F1.** Every threshold angle in the table is 60 degrees or more. On the screen's own coverage flags, no grid point at 60 degrees or more has either cell inside the other's region; coverage occurs only at 15 and 30 degrees, and at 45 under the sweep (925 cases each way: tent 209 and 33 at 15 and 30; sector 150 and 16; sweep 402, 107 and 8 at 15, 30 and 45). And at 60 degrees and above, no FULL run exceeded its P0: none of the 604 runs made, and none of the reviewer's 107 points just under each threshold. The angles still rest on that observation for points with P0 below the threshold, so they are settled in that sense and not proven.

**By the cell's own height** (screen, both conversions; `analyse_output.txt` §5). For the tent, P0 falls below 0.003 from 120 degrees on for heights 0.1 to 0.4, and only beyond 120 degrees for heights 0.5 to 0.9.

### 3.3 Is the one-gradient screen conservative? (FULL / P0, all FULL runs of grid points)

| drawing | runs | min | median | max | runs with FULL > P0 |
|---|---:|---:|---:|---:|---:|
| tent | 78 | 0.03 | 0.67 | 0.94 | 0 |
| sector | 79 | 0.13 | 0.72 | 0.93 | 0 |
| sweep | 78 | 0.02 | 0.15 | 0.62 | 0 |
| sweep, stage 1 + 2 [stage 2] | 447 | 0.014 | 0.11 | 0.62 | 0 |

**What the table shows.**
- P0 bounded FULL in all 235 runs, and [stage 2] in all 604 with stage 2. **[F1]** This is a property of how the runs were chosen (by large P0, plus a random sample at 45 to 120 degrees), not of the screen. See below.
- For the sweep it overestimates by a factor of 2 to 50 in the first run, and up to 70 with stage 2 (stage-2 medians: 0.12 at 120 degrees, 0.08 at 90). The median ratio falls with angle: 0.34 at 15–30 degrees, 0.24 at 45–60, 0.14 at 75–90 and 0.07 at 120.

**Why, read from the data and not tested.** Under the sweep the neighbour's starting pull on the cell is much larger than its effect over the window, so the interaction must fade quickly once both move.

**[F1] The screen does underestimate, at points the selection could not reach** (the reviewer's runs, `review.md` F1):
- **A neighbour inside the cell's own region** (925 screened cases, all with P0 = 0, none run in this record). 20 of the reviewer's 28 such runs moved the cell (recounted by the reviewer at recheck; 8 gave exactly zero), by up to 0.057 (sweep `c0.25|A0.9,4|B0.1,3|15`; sector up to 0.024, tent up to 0.009). The mechanism: the cell moves toward the surface, its region shrinks, the neighbour is uncovered during the window and then moves and pulls the cell. The 7 whose neighbour gave a zero shift (the reviewer did not trace whether each stayed covered all window) gave exactly 0. The screen's zero is an instantaneous statement, not a statement over a window.
- **Neither cell covered, 15 and 30 degrees.** 7 of 48 targeted runs had FULL > P0: up to 1.50 times under the tent (`c0.25|A0.9,3|B0.3,1|15`, 0.00364 against 0.00242) and 6.3 times under the sweep (`c0.25|A0.9,2|B0.2,2|15`, 0.0713 against 0.0113).
- **A neighbour directly below** (same azimuth, off the grid): up to 1.40 times under the tent.

So the screen is an upper bound only where it was tested and held: 60 to 120 degrees, with neither cell covered. It is not proven even there.

### 3.4 Where the drawings differ

**FULL under all three drawings at the same point** (15 points; `run-output.txt`).

| point (conversion, A height and level, B height and level) | angle | tent | sector | sweep | largest vector difference between drawings |
|---|---:|---:|---:|---:|---:|
| 0.25, A 0.9 l4, B 0.8 l4 | 45 | 0.046 | 0.044 | 0.081 | 0.062 |
| 0.25, A 0.9 l1, B 0.9 l4 | 45 | 0.060 | 0.005 | 0.061 | 0.058 |
| 0.25, A 0.9 l1, B 0.9 l4 | 75 | 0.033 | 0.002 | 0.021 | 0.031 |
| 0.10, A 0.9 l2, B 0.9 l4 | 75 | 0.022 | 0.001 | 0.012 | 0.021 |
| 0.25, A 0.9 l1, B 0.9 l4 | 90 | 0.022 | 0.001 | 0.011 | 0.021 |
| 0.10, A 0.9 l4, B 0.9 l4 | 90 | 0.015 | 0.002 | 0.0075 | 0.013 |
| 0.10, A 0.9 l4, B 0.9 l4 | 120 | 0.0033 | 0.0005 | 0.0010 | 0.0028 |
| 0.10, A 0.2 l4, B 0.2 l4 | 45 | 0.0104 | 0.0108 | 0.0095 | 0.0013 |

**Patterns.** **[F3]** The comparison is fair at each point, since all three drawings were run there. But the 15 points were picked by the screen (each drawing's top point and the largest screen contrast), so which drawing moves the cell most over the whole grid is not established.
- By FULL, the sector moves the cell least at 14 of these 15 points.
- The tent moves it most at 11 of the 15 points, the sweep at 3 and the sector at 1.
- Ranking by P0, the sweep "moves most" at all 15 points. That is wrong at 12, so P0 cannot be used to say which drawing a neighbour affects most (`analyse_output.txt` §4).
- The screen's count of which drawing has the largest P0 (`run-output.txt`) has the same bias, and is reported but not read as a finding.

**Height pattern** (screen tables at 75 and 90 degrees in `run-output.txt`).
- Tent and sweep: the shift grows steadily with both cells' heights and is largest when both are at 0.9. **[F5]** For the sweep this is a pattern of the screen, which ranks the sweep badly (its FULL/P0 ratio runs from 0.01 to 0.62); it is not confirmed by full runs. The full runs made, and the reviewer's at 45 degrees, are consistent with "both high" for the sweep, but the sweep's height pattern was not mapped in full. For the tent and the sector the ratio is steadier, so their screen patterns are a better guide.
- Sector: the shift peaks when the two cells are at about the same height, and falls off when they differ (the diagonal of its table).

Neighbours at the same height matter most under the sector, high neighbours matter most under the tent and the sweep. This is a difference in kind between the drawings, reported for the drawing question and not claimed.

**Worst cases** (`analyse_output.txt` §1). **[F3]** These are the worst among the points run, so they are lower bounds. The reviewer's sweep at 45 degrees, conversion 0.10, `c0.10|A0.9,4|B0.9,4|45`, gave 0.0574. From 45 degrees up, the worst FULL point under the tent and the sweep has both cells at height 0.9 and the neighbour at level 4. Under the sector at conversion 0.10, the worst points at 30 to 60 degrees are low (heights 0.2 to 0.5) and level 4. At 15 degrees the worst cases were:

| drawing | worst shift at 15° | how |
|---|---:|---|
| tent | 0.109 | a covered cell, whose own lone travel is 0.112 |
| sector | 0.103 | not covered |
| sweep | 0.194 | not covered |

## 4. The 49–170 degree interaction range, reconciled with the map

**What the package does.** `regions.wedge_half_width(p) = arccos(1/R)`, with R = r / (1 − h) = 1 + departure / (1 − h). This is the azimuth of the tangent from the cell to the cone's cross-sections. Every drawing's region outside the cone lies within this azimuth of the cell's own: for the tent and the sweep each cross-section's window has exactly this half-width at every height, and for the sector it is the fan's tangent-generator azimuth.

`regions.components` puts two cells in one group when their azimuth difference is below the sum of their half-widths. Otherwise their regions are disjoint outside the cone, the gap is the sum of the two closed forms, and the neighbour's effect is exactly zero. **[F4]** This holds over the whole window, not only at its start: the reviewer found that a lone cell's wedge never grew over a window, and that no interacting cell's outer wedge edge moved outward. Non-overlapping wedges are sufficient for zero effect, not necessary: a neighbour that stays covered all window also gives zero. For equal cells the sum is 2·arccos(1/R).

**Where 49–170 comes from.** `wedge_table.py` evaluated 2·arccos(1/R) on heights 0.0 to 0.9 and levels 1 to 4 under both conversions:
- the minimum, 49.2, is at height 0.0, level 1, conversion 0.10;
- the maximum, 169.6, is at height 0.9, level 4, conversion 0.25.

On the brief's heights, 0.1 to 0.9, the smallest sum on the grid is 51.7 (both cells at height 0.1, departure 0.1). So every grid pair interacts at 15, 30 and 45 degrees, and none at 180.

**Reconciliation.**
- Overlapping wedges are necessary for any effect but say little about its size.
- Each region thins to nothing at its wedge's edge, because the cross-section's boundary is tangent to the cone's disc there. So the volume two regions share grows from zero as the angle falls below the wedge sum, and the shift grows with it.
- Control C3 shows the floor. An equal pair with a wedge sum of 141 degrees, at 135 degrees, shifts the cell by at most 2.05e-5 (tent; sector 1.4e-5, sweep 5.8e-6) [F4], with P0 at 1.0–1.5e-4.
- The tent's worst point at 120 degrees has a wedge sum of 157 degrees and shifts 0.0033. So measurable effects lie inside about three quarters of the wedge sum at these heights.
- Yet the wedge sum is large at most grid points: at 90 degrees only 456 (conversion 0.10) and 21 (conversion 0.25) of 1,296 pairs are apart. So "the wedges do not overlap" is an exact test for "no effect", but a very strict one.

## 5. Predictions (`predictions.md`, committed at 92e818c before the run)

**Before the run.** The run printed the predictions blob 660ba055 and its presence at HEAD. A wiring test after predictions were written showed FULL values at 4 grid points (`dev/wire_output.txt`). The predictions were not changed after it.

| | prediction | outcome |
|---|---|---|
| N1 | Threshold angles by FULL (table in predictions.md); missed if any cell is off by more than one step | **Held by its criterion.** Every cell is within one step: tent 120/180 against predicted 90/120 at conversion 0.10, sector 60/90 against 90/120. [stage 2] The sweep, now settled: 90/120 at conversion 0.10, matching the prediction exactly; 120/120 at 0.25 and for both, against 120/180, one step |
| N2 (a) | The sector wins the fewest points (largest P0) at every angle | **Missed as stated.** At conversion 0.25 the sector won more points than the tent at every angle (for example 74 against 1 at 75 degrees), and at conversion 0.10 at 60 degrees (2 against 0). The pre-stated miss condition, the sector winning the most points at some angle from 45 to 120, did not occur. Both counts are dominated by the sweep's inflated P0 (§3.4) |
| N2 (b) | The sweep has the largest worst FULL at 45 and 60, the tent at 75 and above; missed if reversed at both conversions | **Held by its criterion.** Reversed at one conversion each: 60 degrees at 0.10 (tent 0.035, sweep 0.027) and 75 degrees at 0.25 (sweep 0.0330, tent 0.0328). **[F3]** The worst values are lower bounds chosen by the screen, which misranks the sweep. The reviewer's 0.0574 for the sweep at 45 degrees (0.10) agrees with the prediction there; the reversals at 60 and 75 degrees may not survive a full search, so this row is less firm than its score |
| N3 | Worst at 15 is a covered, frozen cell, shifted by its lone travel, 0.08–0.25; from 45 up the worst cases have both cells high and large levels | **Partly missed.** Covered held for the tent only (0.109 against lone travel 0.112), not for the sector or the sweep. Size held (0.103–0.194). "Both high" held for the tent and the sweep, missed for the sector at conversion 0.10, 30–60 degrees |
| N4 | FULL ≤ P0 with at most 3 exceptions; median FULL/P0 0.5–0.9 for the tent and the sector, 0.3–0.7 for the sweep | **Conservative part held on the runs made** (0 exceptions in 235 runs; [stage 2] 0 in 604). **[F1]** But the selection, by large P0, could not have found a miss. On points it could not reach, the reviewer found 19 covered-neighbour runs with P0 = 0 and a non-zero shift, and 7 more with FULL > P0 at 15–30 degrees. Had those been run, N4 would have **missed** by its own criterion (more than 3 exceptions). **Sweep median missed** (0.15; [stage 2] 0.11 over 447 sweep runs). Tent 0.67 and sector 0.72 held |
| N5 | A drawing vector difference ≥ 0.003 at 75 degrees under both conversions, and at 90 under 0.25 | **Held.** Screen 0.094 and 0.108, and 0.071. FULL also: 0.021 and 0.031 at 75, 0.021 at 90 |
| N6 | Controls: C1 exactly 0; C2 FULL and P0 < 1e-6; C3 FULL < 1e-4 | **Missed (C2).** C1 was exactly 0 under each drawing and conversion, C2's P0 was 0, and C3's FULL was ≤ 2.05e-5 [F4]; but C2's FULL was 4.6e-5 to 1.1e-4. Explained below |
| N7 | Default and cheaper quadrature agree within 2e-4 | **Held on the one point run** (tent, 0.25, A 0.9 l1, B 0.9 l4, 75 degrees: 0.03269 against 0.03275). [stage 2] **Held at all 4 points**: the other three differ by 1.9e-5 (tent, 0.10), 4.9e-6 (sweep, 0.10) and 6.1e-6 (sweep, 0.25); the largest difference is 6.4e-5 |
| N8 | Finishes inside 25 min | **Missed.** The cap stopped S2e after 1 of 4 jobs. The script's clock read 1,557.8 s at RUN END, because the cap is checked when a job finishes and the last job (58 s, default quadrature) started before the cap. Total wall 26 min 11 s including the report |

**The N6 miss, explained** (`diag_c2.py`, `diag_c2_output.txt`). The control's landed neighbour does not affect the cell at all:
- It is covered under every drawing, its gradient is exactly zero, and the cell's gradient with and without it is identical at every point of the path.
- The two runs part in their first step only (5e-5 to 1.4e-4), and the gap stays the same afterwards.

**Why.** The script builds the neighbour directly as a `FlowCell` on the surface: departure −5.6e-17, `landed=False`. The package's `run` then takes an Euler step instead of a midpoint step for every cell while any not-yet-flagged cell's half step touches the surface. The code reads: `if any(m.departure <= 0.0 and not c.landed ...): v1 = v0`. After that first step the neighbour is flagged landed, and the runs go on identically.

So C2 measured the integrator's first-step difference, about 1e-4, not a neighbour effect. This also corrects the explanation I gave the head before the run: a "tiny velocity forcing a tiny step" was wrong. `FlowCell.from_cell` would have flagged such a cell as landed at the start.

**Consequence.** A run in which some cell touches the surface mid-window carries one Euler step, and so an integrator difference of order 1e-4. That happened in 1 S2 run where the neighbour landed, and 25 where the cell landed. It is below the thresholds mapped by a factor of 30 or more.

## 6. What this establishes and what it does not

**Establishes**, in the declared synthetic system, for one window of 0.25 law time from a standing start, one neighbour, on this grid and these two conversions:
- **Size of the shift.** Under the tent and the sector, a single neighbour shifts a cell's window end by 0.003 or more at 120 degrees at some grid points. So no angle short of wedge separation keeps the shift below 0.003 everywhere on the grid; below 0.01 it takes 120 degrees.
- **The 30-degree rule.** The scope's "about 30 degrees" leaves shifts of 0.015–0.07 (tent) at 30 to 90 degrees unflagged.
- **[stage 2] The sweep's thresholds.** Below 0.003 from 120 degrees on, under both conversions; below 0.01 from 90 degrees (conversion 0.10) or 120 (conversion 0.25).
- **The screen.** P0 bounded the full shift in every run made (235 runs; [stage 2] 604), but is a poor estimate for the sweep. **[F1]** Those runs were chosen by large P0. At 15–30 degrees, and wherever one cell is inside the other's region, the screen undershoots (up to 0.057 against a screen value of 0). It is not an upper bound in general.
- **Drawing contrast.** The shift differs between drawings by up to 0.02 at 90 degrees, so neighbours can bias the drawing decision.

**Does not establish:**
- **Real writers.** Anything about real writers or real stands. W-030's recorded scope, word for word:

  > Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

- **That P0 is always conservative.** It was tested on 235 chosen runs ([stage 2] 604). **[F1]** It is known false at 15–30 degrees and for covered neighbours.
- **Other settings:**
  - three or more cells;
  - window lengths other than 0.25 law time;
  - the speed law "gradient × departure";
  - cells already moving;
  - blur in azimuth;
  - departure conversions other than the two used.
- **Any decision.** Which conversion is right, which drawing is right, and what "lone" should mean all stay open. W-035 (Will: "ok") stands as recorded: "the first real-motion test watches lone cells only". The proposed rule (`PROPOSED-RULE.md`) is for quintus-prime to consider for the next scope revision. **Nothing is adopted.**

## 7. Not run

- **Default-quadrature check (S2e):** 3 of 4 points were cut by the cap; [stage 2] all three were run in stage 2.
- **FULL runs on all screened points:** 235 of 47,832 (point, drawing) cases were run in full in the first run, and [stage 2] 604 with stage 2. The rest rest on the screen. [stage 2] Every point the threshold definitions count as unrun has now been run, for all three drawings.
- **Package tests:** no package change was made.
- **No review yet.**
- *Status correction (2026-10-29, tracker #104):* reviewed by starscream (review.md, 6472d69: pass with changes, 6 findings); errata applied at 685e956; recheck at b76b46c.
- **Departure level 0 as the moving cell:** a landed cell does not move.

## 8. Runtime

- Start 15:21:44 CDT; end about 15:47:55 CDT. Wall 26 min 11 s; user CPU 4,096 s; 3 workers. The machine was shared with two other simulations, so per-job times were inflated.
- Stage wall times, in seconds:

| stage | wall (s) | jobs |
|---|---:|---:|
| S0 | 1.9 | |
| S1a | 598.5 | 32,280 |
| S2a | 292.9 | 150 |
| S2c | 51.3 | 19 |
| S1b | 426.7 | 15,552 |
| S2b | 84.5 | 36 |
| S2d | 43.4 | 30 |
| S2e | 58.0 | 1 of 4 |

- After the run (not counted in the budget): `analyse.py` (seconds) and `diag_c2.py` (about a minute, single process).
- **[stage 2]** Started 15:54:58 CDT. Wall 13 min 19 s including the report; the script clock read 798.6 s at its end. User CPU 2,246 s; 3 workers; the 20-minute cap was not reached.

| stage-2 set | wall (s) | jobs |
|---|---:|---:|
| Q (quadrature) | 99.4 | 3 |
| A (120 degrees) | 504.5 | 214 |
| B (90 degrees, conversion 0.10) | 194.8 | 155 |

## 9. Reproduce

```
cd <worktree>
/usr/bin/python3 records/runs/20261027-neighbour-map/nbmap.py run --cap-min 25 > records/runs/20261027-neighbour-map/run-output.txt 2>&1
/usr/bin/python3 records/runs/20261027-neighbour-map/nbmap.py report      # tables from out/ only
/usr/bin/python3 records/runs/20261027-neighbour-map/analyse.py > records/runs/20261027-neighbour-map/analyse_output.txt
/usr/bin/python3 records/runs/20261027-neighbour-map/diag_c2.py > records/runs/20261027-neighbour-map/diag_c2_output.txt
/usr/bin/python3 records/runs/20261027-neighbour-map/stage2.py run > records/runs/20261027-neighbour-map/stage2-output.txt 2>&1   # [stage 2]
```

The grid is deterministic and the random sample is seeded (`"nbmap56-sample"`). FULL values depend only on the package blobs above. A rerun under a different load may be cut at a different job by the wall cap.

## Files

- `predictions.md`, `nbmap.py`: committed before the run.
- `dev/`: development checks and the wiring output.
- `run-output.txt`, `start-time.txt`, `time-output.txt`: the run.
- `out/meta.json`, `out/stages.json`, `out/screen.jsonl.gz` (every P0, with its vector), `out/full.jsonl.gz` (every FULL run, with its vector and ends): the run's data.
- `analyse.py`, `analyse_output.txt`, `diag_c2.py`, `diag_c2_output.txt`: after the run.
- `PROPOSED-RULE.md`: the one-page proposed loneness rule.
- [stage 2] `stage2.py`, `stage2-output.txt`, `stage2-time.txt`, `out/stage2/full.jsonl.gz`, `out/stage2/stages.json`.
