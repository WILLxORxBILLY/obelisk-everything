# Pre-run findings: two package defects found while wiring the driver (tracker #26)

```text
owner: ratchet          reviewer: starscream          tracker: #26
date: 2026-10-24        status: the frozen run (PROTOCOL v2) is ON HOLD (lead, 2026-10-24)
evidence: development seed 3 and hand-made configurations only; no frozen start was run
```

The protocol (`records/runs/20261024-flow-protocol/PROTOCOL.md`, v2) is untouched. These findings come from the driver's smoke and wiring checks. The lead held the run on them. He asked for a bounded package fix with tests and review, and then a v3 re-pin by the protocol owner after Will agrees to merge. The run starts from v3, not before.

## Finding 1: the tent volume is very slow when a cell hovers just above the floor

**What was seen.** On development seed 3 (the sector-driven world, 31 records), `regions.drawing_rule(places, "tent")` took 40–146 s per configuration in 7 of the 31 records. That came to 597 s for those 7 (`pre-run/slowcfg.txt`). Every other configuration took about 0.3 s. In all 7, one cell sat at height 1.14e-4, just above the floor. The sweep and the sector were not affected. A hand-made two-cell group with one cell at 0.45 and one at height 1.14e-4, 60° apart, took 9.4 s and 126 994 theta pieces.

**Which jobs it would have pushed past timeout.** `read_flow_world` computes the tent volume for every record of every world, whichever drawing drives it. The step-level checks compute it at every step. So the following were at risk:
- The reading jobs. The protocol estimates 4–6 min against a 30-min timeout; this would have been about 15–35 min per world. A cell close to the floor is expected in many worlds, because far cells head for the floor's rim.
- The seed-101 step-level checks, against a 1-h timeout. Hundreds of steps at up to 146 s each would make a timeout near certain. The driver's own reduced run on seed 3 had one 8-record tent step check still running after more than 20 minutes.
- Total CPU, which would have moved toward the 20 core-hour cap.

Under the frozen rules those jobs end INCOMPLETE, so the likely overall answer would have been "not established", after up to 8 hours of machine time.

**Cause.** At heights z far below a low cell (Gauss nodes such as z = 3.8e-7 in the slab under a cell at 1.14e-4), the tent section of a higher cell in the same group is nearly degenerate. Its scale factor is μ = z/h ≈ 1e-6, so its disc almost coincides with the cone's disc, and its tangent segments are about 2e-7 rad long. Across such a short theta piece, the small arc, the segments and the cone's disc agree in radius to rounding (about 1e-16). The winning branch therefore flips on rounding from probe to probe, and `regions._piece` kept splitting on that noise until its depth limit or 1e-13 width. One slice produced about a million pieces, each with 32 probes and a 64-step bisection. Nothing was wrong with the value it returned; only the cost was.

## Finding 2: the reported tent gap and the gap the flow descends differ by about 6e-9

**What was seen.** At the seed-3 start, two wedge groups `[[0, 2], [1]]`, the tent gap from `regions.drawing_rule` minus `flow.drawn_gap` was 5.71e-9. Starscream found −6.23e-9 on a hand-made pair-plus-lone-cell configuration, against a bracket half-width of 1.8e-8, with the sweep and sector agreeing to 1e-15 there. On another hand-made configuration in the fix review (groups `[[0, 1], [2]]`), the old sweep was also off, by 7.8e-8: the mismatch was not confined to the tent. With a single group, or only lone cells, all three agree to about 1e-15. Protocol R5 asks the reported `start_gap`/`end_gap` to equal `drawn_gap` to 1e-12. Every world starts as one group and later splits into a pair plus a lone cell, so R5 would have FAILED under the tent entry in every driving stratum, and the overall answer would have been "no" for a bookkeeping reason.

**Cause.** The two code paths split the same integral differently. `flow.drawn_gap` adds the wedge groups: the closed form for a lone cell, and a section quadrature cut at that group's own heights for a larger group. `regions.drawing_rule`, through `tent_rule`, integrated all cells at once, so every group's heights became z cuts in every group's integral. The groups' regions are disjoint outside the cone, so mathematically the two are the same number. Numerically they are two quadratures, and each is off by a few 1e-9 on the tent: the integrand has kinks in z where one cell's section starts to cover another's, and these are not breakpoints (#21 RESULTS §6). At the seed-3 start the pair's own-cut integral was 4.4e-9 from a 48-piece reference, and the all-cells integral was 1.7e-9 from its reference. Neither is a bug in isolation. The defect is that the reading reports one estimator while the law descends another.

## The fix (bounded; on this branch; no declared setting or threshold changed)

`package/src/obelisk/regions.py`:

1. **Rounding-level ties are not split.** `_piece` stops splitting a theta piece when every probe's winning radius equals the first winner's radius on its own branch to `TIE_TOL = 1e-14` (relative to the cone's section radius, via the new `_Section.rho_on`, which evaluates one branch's own curve). Such a piece is then integrated along the first winner's branch. If the radii agree to that tolerance across the piece (checked at the probes, under the same assumption as for a uniform piece), the area moves by at most about `TIE_TOL · a² · (hi − lo)`. On 104 adversarial slices the review measured |new − old| ≤ 2.2e-14. Real crossings, where radii differ by more than that, are still located and split as before.
2. **One decomposition.** `drawing_rule` and `drawing_gap` now add the wedge groups' terms (`_group_terms`): the closed form for a lone cell, and the group's own quadrature otherwise. Brackets are the sum of the groups' error estimates. This is the decomposition `flow.drawn_gap` uses. `flow.drawn_gap` itself gives bit-identical values to before, because it only ever passed single groups. `tent_rule` and `sweep_rule` stay the all-cells-at-once section rules.

Measured on this machine (numbers in RESULTS of the fix, below).

## What this does and does not change

- The law and the flow are unchanged: `flow.drawn_gap` values are bit-identical. The fix touches only the cost of slices with rounding-level ties, which can move a slice's value by at most TIE_TOL · a · (hi − lo). The reading's reported gaps and brackets change for configurations of more than one wedge group. The gaps moved −5.7e-9 at the seed-3 start, and up to 2.2e-7 (tent) and 7.8e-8 (sweep) on the review's hand-made configurations; every move stayed inside the old brackets. The brackets are now sums of per-group error estimates, with lone cells at ±0. Their full widths moved, for example tent 5.9e-6 → 7.2e-6 and 9.3e-6 → 1.7e-5, and sweep 4.4e-8 → 3.1e-7. PROTOCOL §5.1 builds ε from these brackets, so ε's formula is unchanged but its values per window move, by up to about 1e-6 against the 2e-6 floor. The v3 dated reason must say so.
- The protocol is not edited. Its §2.6 pins `regions.py` at `f065417530e8`. The changed blob is different, so the driver's pin check refuses to run until the protocol owner issues v3 with new pins and a dated reason, after Will's word to merge.
- The driver review (`driver-review.md`, HOLD) also asked for evaluator fixes (empty criteria must not PASS; hand-made runs must reach their declared horizon; the reading must be one job again, or accepted in writing; MINI isolation; provenance). Those are driver changes, made separately and re-reviewed before any run.
