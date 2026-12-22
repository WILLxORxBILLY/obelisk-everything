# C-064 The lit state's shape near the switch: it takes the leading pattern's, at a rate set by the distance past the switch

```text
id: C-064
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/ShapeNearSwitch.lean, Obelisk/ConeLitState.lean, Obelisk/CheckLoopSwitch.lean, Obelisk/ConeSwitch.lean, Obelisk/RoundTheAxis.lean, Obelisk/SurfaceLoop.lean]
assumptions: [a round trip on finitely many places that is non-negative, connected, and symmetric against positive place weights, with a positive largest value; a response in C-044's class with two-sided bounds on how it bends near zero; for the cone, the lattices of C-057 and C-059 with a uniform positive share sent back and a split strictly between none and all; no stores, no drive; resting states only]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #177). `proved` means the statements below are Lean theorems under the stated assumptions. No way of counting is chosen for the theory: the cone's results are stated for the flat slice and for the count round the axis separately. No law is chosen, nothing is adopted, and nothing here gives a meaning to A or to the 45° angle beyond the approved text. Independently reviewed at `1bf66567` (pass with changes, findings 152 to 156 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `7d62e095`.

## What it settles

C-062 item 5 proves that a lit state close to the switch lies between two multiples of the leading pattern, and its first limit says that this is a statement about size: the state could still be tilted inside that band, so that it takes the leading pattern's shape was not proved. This record proves it, with a rate.

**A picture first.** Just past the switch the lit state is faint, so every place answers almost in proportion to what returns. The state is then almost a pattern that the round trip returns unchanged in shape, and the only positive such pattern is the leading one. Split the lit state into a part along the leading pattern and a remainder. The bend of the answer, which is what stops the state growing, also distorts its shape; but the distortion at each place is a fraction of the state there, and that fraction is in proportion to the distance past the switch. Every pattern other than the leading one is returned strictly less strongly, by a gap; the remainder is the distortion amplified by at most one over that gap. So at one per cent past the switch the remainder is at most a fixed multiple of one per cent of the whole, and at a tenth of a per cent, a tenth of that.

## Statement

"Weighted" means weighted by the places' own weights (area in a flat slice, volume round the axis). The remainder of a lit state is the state minus its weighted projection on the leading pattern. ε is the distance past the switch: gain times the largest value of the round trip, minus one.

1. **A gap.** A non-negative, connected round trip that is symmetric against positive place weights, with a positive leading pattern and a positive largest value λ, has a number λ₂ strictly below λ such that every pattern weighted-orthogonal to the leading one is returned, in the weighted form, at most λ₂-fold. The cone's round trip is symmetric in this sense in both counts. (`gap_exists`, `cone_symm`, `axis_symm`, `cone_gap`, `axis_gap`)
2. **The shape, with a rate.** For a response whose bend near zero is bounded on both sides at first order (as in C-055 item 1), and ε small enough in an explicit sense (which includes that gain times λ₂ is below one, that is, ε below λ/λ₂ − 1): the weighted size of the remainder is at most a constant times ε times the weighted size of the lit state. The constant is explicit: it tends, as ε falls to zero, to (the ratio of the two bend constants) × (the ratio of the largest to the smallest value of the leading pattern) × λ/(λ − λ₂). The bound also holds place by place, with a constant that depends on the lattice. (`shape_order_one`, `shape_of_bend`, `shape_core`, `perp_pointwise`)
3. **The same rate for a response that is straight to second order.** For a response whose bend near zero is at third order, the remainder is again at most a constant times ε times the whole: the size of the lit state grows as the square root of ε (C-055 item 1), its distortion as ε. (`shape_order_two`)
4. **The cone, both counts.** Items 1 and 2 hold for the cone's round trip in a flat slice and round the axis, with a uniform positive share and a split strictly between none and all. (`cone_shape`, `axis_shape`)
5. **Round the axis: the lit state's share off the band nearest A is close to the leading pattern's.** On each lattice, for a lit state whose remainder is bounded as in item 2: the share (area times density squared) of what it sends to the surface that lies off the band nearest A differs from the same share for the leading surface pattern by at most (4η + η²)/(1 − η)², where η is in proportion to ε on that lattice. With C-059's bound on the leading pattern's share: first approach the switch on a fixed lattice, then refine the bands, and the off-A share of the lit state tends to zero. (`axis_share_near`, `share_close`, `share_diff`, `axis_lead_share`)
6. **The gap for the cone in a flat slice.** At an even split, λ₂ is exactly a quarter of the share sent back, against a half for the leading pattern, on every lattice, and it is attained on two or more cells. At any other split strictly between none and all, λ₂ is at most the share times the largest value of m(ρ) at a cell midpoint (m as in C-057). (`half_place_gap`, `half_gap_attained`, `cone_place_gap`, `flat_surface_second`, `lift_gap`)

In plain words: as the switch is approached from above, the lit state takes the shape of the pattern the round trip returns most strongly, and the mismatch shrinks in proportion to the distance past the switch. Round the axis that means that close enough to the switch, on a given lattice, what the lit state sends to the surface sits on the band nearest A nearly as much as the leading pattern does, the difference shrinking as the switch is approached; how close is close enough depends on the lattice, and the proved constants are loose.

## Why it matters for tests

- Items 2 and 3 give the lit state's shape just past the switch without solving for it: it is the leading pattern's, to within a mismatch in proportion to the distance past the switch. A lit state near the switch whose shape differs from the leading pattern by more than the bound contradicts the encoding, for a response whose bend near zero is bounded on both sides and a gain within item 2's closeness conditions.
- Item 3 separates two things a record could confuse: for a response straight to second order the size of the lit state grows as the square root of the distance past the switch, but its shape converges at the full rate.
- Item 6 at an even split gives the mismatch constant in closed form: the leading pattern is level, so the ratio of its largest to smallest value is one, and λ/(λ − λ₂) is two.

## Corrections this record makes

1. C-062's first limit ("Not proved: that the lit state takes the leading pattern's shape as the switch is approached") is superseded by items 2 to 4; C-062 is updated to point here. Its item 6 bound near A is supplemented by item 5, which tends to the leading pattern's share where item 6's does not.
2. The brief offered a rate of either the square root of ε or ε at a second-order bend. It is ε (item 3).
3. The brief suggested that round the axis the gap could be read from the second-largest diagonal entry against the first. That is not a valid bound for symmetric forms in general (two copies of a two-by-two swap have zero diagonal and second value one), and it is not proved for the cone.
4. The gap theorem needs a positive largest value, which the brief did not state; it holds for the cone.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/ShapeNearSwitch.lean`, outside the core build, 116 declarations by environment scan, no gaps, only the three standard axioms (rebuilt by this session); `check/ShapeNearSwitchAxioms.lean`. Results, numerics and build receipt: `records/runs/20261112-shape-near-switch/RESULTS.md`.
- **The proved constants are loose, most of all round the axis.** The constant carries the ratio of the largest to the smallest value of the leading place pattern, which round the axis is computed as 82, 361, 1520 at 10, 20, 40 bands (even split), growing like the square of the number of bands; no bound on it is proved. So at 10 bands the bound applies only below about 0.003 past the switch, and at 0.001 past it gives 0.31 where the computed remainder ratio is 0.00016. In a flat slice (split 0.7, 12 cells) it gives 0.68 at 0.01 past the switch and 0.059 at 0.001, against computed 0.0135 and 0.0014.
- **Approaching the switch and refining the bands together is not proved.** Item 5 is proved on each lattice, and in the order "switch first, then bands". With the proved constants the joint limit would need the distance past the switch times the square of the number of bands to tend to zero, and even that rests on the computed growth above. Numerically the order does not matter in the range computed.
- **Round the axis the gap's size is not proved**, only that there is one on each lattice. Computed, the second value is about a third of the largest (0.360, 0.339, 0.335, 0.334 at 10, 20, 40, 80 bands, even split).
- **In a flat slice at an uneven split no lower bound on the gap uniform in the number of cells is proved.** The proved bound gives a relative gap of at least p(1 − p)/(nμ), which tends to zero; computed, the relative gap does not (0.245, 0.180, 0.151, 0.137 at 6, 12, 24, 48 cells at split 0.7).
- Items 2 and 3 are stated for lit states that are positive at every place; for the cone C-062 item 2 says every lit state is.
- The cone's second-order case is items 1 and 3 together; it is not written as one theorem. The limits in item 5 are proved as inequalities, not as statements of convergence in Lean.
- A uniform positive share, sharp casting, identical places, no stores, as in C-062. Resting states only.
- This is a statement about an encoding. It does not say the surface near A lights in any application, and it gives no meaning to any item Will is holding.
- *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* the theory's count is all the way round the centre line (W-098, TC-041). Items 1 to 3 are about any round trip of their kind; item 4's round-the-axis half and item 5 are on the theory's chosen branch. Item 6, in one flat slice, is a worked example, true as stated, not the theory's count: its first half at the theory's even split (the same row), its second at a split not taken. The header's "No way of counting is chosen for the theory" is overtaken. The reply here is per unit of surface; which reply holds Will has not decided (C-070; it is being worked from the head's reading of his surface conjecture W-095 (C-079), which is not his formalization; tracker #211, workstream R), and nothing here states a reply as the theory's. Nothing proved here changes.

## Known law

That a connected non-negative symmetric form has its largest value simple, with a gap below it, is Perron–Frobenius; that a state bifurcating from zero at a simple value leaves along that value's pattern is the standard picture of bifurcation from a simple eigenvalue (Crandall and Rabinowitz). The proofs here are from first principles for finitely many places. No source was opened for this record.
