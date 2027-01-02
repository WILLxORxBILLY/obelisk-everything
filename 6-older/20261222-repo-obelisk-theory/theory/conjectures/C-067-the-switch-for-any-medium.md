# C-067 The switch for any medium: the threshold is at most two, and two exactly when arrivals are level

```text
id: C-067
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/AnyMedium.lean, Obelisk/ConeLitState.lean, Obelisk/ConeSwitch.lean, Obelisk/RoundTheAxis.lean, Obelisk/ArrivalProfile.lean, Obelisk/SurfaceLoop.lean]
assumptions: [the lattices of C-057 (one flat slice, places counted by area) and C-059 (round the axis); a medium given as a table of non-negative shares saying how much of each place's sending reaches each cell, lossless when each place's shares add to one; every patch sending back the same share; a response in C-044's class; no stores, no drive; resting states only]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #181). `proved` means the statements below are Lean theorems under the stated assumptions. No medium and no way of counting is chosen for the theory: this record says what holds for every lossless medium and for two examples. No law is chosen, nothing is adopted, and nothing here gives a meaning to A or to the 45° angle beyond the approved text. Independently reviewed at `9e7f26f0` (pass with changes, findings 167 to 173 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `d2cb5a9d`; one carried sentence about loss in STATUS and the panel brief was narrowed after it (finding 174), and found closed on recheck under tracker #211 (noted 2026-11-13, tracker #211).

## What it settles

C-057 proves the cone's switch for sharp casting, where a place's sending lands only at its two cast points; with an even split the threshold is gain times share sent back equal to two. Every record built on it lists "sharp casting" as a limit. This record asks how much of the switch depends on the medium.

**A picture first.** Whatever a medium does with what a place sends, if nothing is lost on the way, the total reaching the surface is the total sent. With every place sending the same, that total is fixed by the cone's shape: in a flat slice, half a unit per unit of surface on average. A medium can only move arrivals about: leave them level (sharp casting with an even split), lean them toward the rim or toward A (an uneven split), pile them at mid-height (even smearing along the strip). The pattern the round trip returns most strongly is returned at least as strongly as the level pattern, which comes back by the average arrival, one half; and no pattern is returned more strongly than the greatest arrival at any patch. So two is the highest the threshold can be; it is two exactly when arrivals are level; any unevenness of arrivals lowers it; and it can never fall below one over the greatest arrival. A medium here is any table of shares: it need not respect where a place casts.

## Statement

The arrival at a cell is what reaches it, per unit of surface, when every place sends one unit. The largest value is that of the round trip seen from the surface.

1. **The mean arrival is one half.** For every lossless medium in a flat slice, on every lattice, the arrivals average exactly one half. (`mean_arrival`, `sum_arrival`)
2. **The largest value lies between the mean and the greatest arrival.** For every lossless medium the round trip has a largest value, with a pattern that is nowhere negative; it is at least one half and at most the greatest arrival at any cell. It is also at least one half plus twice the variance of the arrivals across cells. (`flat_top`, `flat_between`, `flat_half_le`, `flat_le_arrival`, `flat_cs`)
3. **One half exactly when arrivals are level.** The largest value equals one half if and only if the arrival is one half at every cell; and then the level pattern is a leading pattern. (`flat_half_iff`, `flat_level_iff`, `flat_level_eigen`)
4. **The switch, for any lossless medium.** A state that is not silence and nowhere negative exists exactly when gain times share sent back times the largest value exceeds one. So one exists whenever gain times share exceeds two, and none exists while gain times share times the greatest arrival is at most one. No further condition on the medium is needed. (`flat_switch`, `flat_switch_of_two`, `flat_no_switch_of`, `switch_any`)
5. **One lit state, where the round trip is connected.** If every place sends a positive share to both of its own cast cells, or some one cell receives a positive share from every place, the round trip between places is connected for a positive share sent back; then above the switch there is exactly one lit state and it is positive at every place. (`flat_irreducible_of_cast`, `irreducible_of_hub`, `flat_lit_unique`)
6. **Sharp casting recovered.** Sharp casting is lossless and its round trip is C-057's. For a split between none and all, its greatest arrival is exactly 1/2 + |2p − 1|·(n − 1)/(2n), so its largest value lies between one half and that; its arrivals are level exactly at an even split (or on one cell). (`coneK_lossless`, `surf_coneK`, `sharp_arrival_attained`, `sharp_arrival_le`, `sharp_level_iff`, `sharp_top`)
7. **Even smearing.** The medium that spreads each place's sending evenly over the cells from its across cell to its down cell is lossless and its round trip is connected. On three or more cells its arrivals are not level, so its largest value is strictly above one half and its threshold strictly below two. Its arrival at every cell is at most ln 2 + (1/2 + ln n)/n, so its threshold is at least one over that. On one or two cells it has the same arrivals and the same largest value as the even sharp split. (`smearK_lossless`, `smear_irreducible`, `smear_half_lt`, `smear_arrival_le`, `smear_top`, `smear_small`)
8. **A medium that loses a share on the way.** The same bracket holds with the mean of what comes back to the surface in place of the mean arrival, and the greatest arrival still bounds from above. It does not hold with the mean arrival itself: sharp casting at an even split in which only a share t reaches the surface has mean arrival t/2 and largest value t²/2. (`flat_lossy`, `back_le_reach`, `loss_counterexample`)
9. **Round the axis.** With places weighted by distance from the axis and surface by ring area, for every lossless medium: the mean arrival per unit of surface is 2/3 − 1/(6n²); the largest value is at least that and at most the greatest arrival per unit of surface; it equals the mean exactly when arrival per unit of surface is the same at every band; and the switch is again at gain times share times the largest value equal to one. A lossless medium that reaches the level case exists: one that spreads every place's sending over the whole surface in proportion to ring area. (`axis_mean_le`, `axis_le`, `axis_level_iff`, `axis_switch`, `areaK_top`, `sum_area`, `sum_volP`)

In plain words: in a flat slice the number two does not belong to sharp casting. It is the ceiling of the threshold for every medium that loses nothing, and a medium reaches it exactly when it delivers the same to every patch. A medium whose arrivals are uneven lowers the threshold, and the threshold stays at or above one over the greatest arrival. Round the axis the ceiling is one over (2/3 − 1/(6n²)), which is just above three halves on every lattice (1.6 on two bands, about 1.506 on eight) and tends to three halves as the bands are refined; it is reached by a medium that ignores where places cast; sharp casting there is the far extreme, piling arrivals toward A without bound (C-059).

## Why it matters for tests

- Items 2 to 4 tie two things that can be read separately: where arrivals fall along the surface (C-054) and the gain at which the loop lights. Under the encoding, a threshold above two (in gain times share) contradicts every lossless medium at once; a threshold of exactly two goes with level arrivals and no other pattern.
- Item 2's second bound reads the threshold's drop off the arrivals: the more the arrival varies from patch to patch, the lower the threshold must be.
- Item 8 says the test needs the loss on the way to be known. In the example where every place keeps the same share t, the threshold is two over the square of t. In general loss changes the bracket and need not put the threshold above two.

## Corrections this record makes

1. The limit "sharp casting" in C-057 and the records built on it is narrowed: the existence of a switch, its ceiling of two in a flat slice, and one lit state where the round trip is connected, hold for every lossless medium. The exact values (one half and a quarter at an even split, the closed form at an uneven split, the leading pattern's lean) remain results about sharp casting. C-057 and C-062 are updated to point here.
2. C-057's limit says the smeared round trip's largest value was "computed as about 0.60, neither in Lean". It is now bounded in Lean on each side (item 7); the value itself is still only computed.
3. The brief expected the switch to need a positivity condition on the medium. It needs none (item 4).
4. The brief said that for a medium with loss the same statements hold with the mean arrival in place of one half. That is false (item 8).
5. The brief stated item 7 for every lattice. It needs three or more cells.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/AnyMedium.lean`, outside the core build, 168 declarations by environment scan (107 named, the rest generated by Lean), no gaps, only the three standard axioms (rebuilt by this session); `check/AnyMediumAxioms.lean`. Results, numerics and build receipt: `records/runs/20261112-any-medium/RESULTS.md`. This session's check before the brief: `records/runs/20261112-any-medium/numerics/before_brief.log`.
- **The smeared threshold is bracketed, not found.** Computed, the largest value under even smearing is 0.561, 0.579, 0.590 at 8, 16, 32 cells (threshold 1.78, 1.73, 1.70). Proved: strictly above one half, and at most ln 2 + (1/2 + ln n)/n, a bound that is below one only from nine cells on. The variance bound of item 2 gives 0.5615 at 32 cells, computed, not proved as a number. There is no closed form for the smeared arrival except at the cell nearest A. The owner's numerical script prints and tests the weaker bound ln 2 + (1 + ln n)/n, not the proved one.
- **A lattice statement.** Nothing is claimed for the continuum.
- A medium here is a fixed table of shares: it does not depend on how much is sent, and it has no delay. A uniform share sent back, identical places, no stores, as in C-057.
- Round the axis, the medium that reaches the level case spreads over the whole surface. Whether a medium confined to a place's two cast cells, or to its strip, can make arrival per unit of surface level is not proved; a numerical feasibility check says yes at 2, 4, 8 and 12 bands.
- Item 5's two conditions are sufficient for the round trip to be connected, not necessary.
- This is a statement about an encoding. It proposes no medium for the theory and gives no meaning to any item Will is holding.
- *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* the theory's count is all the way round the centre line (W-098, TC-041). Items 1 to 8, in one flat slice, are worked examples, true as stated, not the theory's count: the ceiling of two is the flat count's, and so are item 6's level arrivals at an even split, the theory's split (the same row). Item 9 is on the theory's chosen branch: for every lossless medium the threshold in gain times share is at most one over (2/3 − 1/(6n²)), just above three halves, and a medium reaches that ceiling exactly when arrival per unit of surface is level. The header's "No medium and no way of counting is chosen for the theory" is overtaken for the count; no medium is chosen. The reply here is per unit of surface with a uniform share; which reply holds Will has not decided (C-070; it is being worked from the head's reading of his surface conjecture W-095 (C-079), which is not his formalization; tracker #211, workstream R), and nothing here states a reply as the theory's. Nothing proved here changes.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `AnyMedium` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

That the largest value of a symmetric non-negative form lies between its mean row sum and its greatest row sum is elementary (the level pattern's quotient, and the row-sum test); that it equals the mean exactly when the row sums are equal follows from the equality case. No source was opened for this record.
