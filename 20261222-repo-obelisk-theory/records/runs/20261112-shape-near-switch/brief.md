# Brief: the lit state takes the leading pattern's shape as the switch is approached (tracker #177)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no way of counting is chosen for the theory.

## Question

C-062 item 5 proves that a lit state close to the switch lies between two multiples of the round trip's leading pattern. Its first limit: the two multiples differ by a fixed factor, so "the lit state has the leading pattern's shape near the switch" is not proved; and for the same reason its bound on where the lit state sits round the axis (item 6) is weak: 0.79 where the computed share is 0.017. Does the lit state take the leading pattern's shape as the switch is approached, and at what rate?

## Picture

Just past the switch the lit state is faint, so every place answers almost in proportion to what returns: the state is almost a pattern that the round trip returns unchanged in shape, and the only such positive pattern is the leading one. The bend of the answer is what stops the state growing; it also distorts the shape, but by an amount in proportion to how faint the state is, that is, to the distance past the switch. Any other pattern is returned strictly less strongly than the leading one, by a gap; the smaller that gap, the more distortion survives.

## The check run before this brief (cheapest test first)

`numerics/before_brief.py` (uses `numerics/lit.py`), output `numerics/before_brief.log`, answer γb/(1 + b), share 1. The spread across places of (lit state / leading place pattern), minus one, at 1.5, 1.2, 1.1, 1.05, 1.02, 1.01, 1.005 times the switch:

- flat slice, split 0.7, 12 cells: 1.24, 0.62, 0.34, 0.18, 0.076, 0.038, 0.019;
- round the axis, even split, 10 bands: 2.03, 0.64, 0.30, 0.14, 0.056, 0.028, 0.014;
- round the axis, even split, 20 bands: 2.07, 0.65, 0.30, 0.14, 0.057, 0.028, 0.014.

So the spread falls in proportion to the distance past the switch (about 3.8 times it in the first case, 2.8 in the others). The premise survived.

## Statements to settle (prove, or disprove and correct). Exact small cases first.

1. **A gap.** For a non-negative round trip T on finitely many places that is connected (`SurfaceLoop.Irreducible`) and symmetric against a positive weighting (T x y · a x = T y x · a y, as the cone's is in both counts: check and prove this for `placeT` and `axisT`), with largest value λ and positive pattern v: there is a number λ₂ < λ such that every pattern orthogonal to v in the weighted sense is returned, in the weighted quadratic form, at most λ₂-fold. State what is proved about λ₂ (existence on each lattice; an explicit value where one is within reach: for the flat slice at an even split C-057 item 2 gives exactly 1/4 against 1/2).
2. **Shape, with a rate.** For a response with a first-order bend bound (as in `CheckLoopSwitch.lit_order_one`: γ − c₂y ≤ g(y)/y ≤ γ − c₁y near zero), and ε = γλ − 1 small enough in an explicit sense: write the lit state e as α·v + w with w orthogonal to v in the weighted sense. Then the weighted size of w is at most C·ε times the weighted size of e, with C explicit in terms of λ, λ₂, the bend constants and the bounds on v. Say whether the bound is in the weighted square norm only or place by place (the numerics above are place by place; a place-by-place bound follows from the norm bound on a fixed lattice with a lattice-dependent constant: state it if so).
3. **The same at second-order bend** (rate √ε or ε, whichever is true: compute a small case first).
4. **The cone.** Instantiate 1 and 2 for the flat slice and for round the axis (uniform positive share, 0 < p < 1), reusing `ConeLitState`'s `cone_lit_unique`, `axis_lit_unique`, `axis_top_pos` and the order-one theorems.
5. **Round the axis: the lit state's share off the band nearest A tends to the leading pattern's.** From 2 and the definition of the share (area times density squared of `arrA`): on each lattice, as the switch is approached, the off-A share of what the lit state sends to the surface tends to the off-A share of the leading surface pattern, with an explicit bound on the difference in proportion to ε. Together with C-059's `share_bound_tendsto` say exactly what follows when the bands are refined and the switch approached together, and whether the order of the two limits matters (the gap may shrink as bands are refined: say what is known about that; numerics if not proved).
6. **What the gap is for the cone**, if within reach: flat slice at an uneven split (the continuous band of m(ρ) sits below μ: the gap on a lattice is at least μₙ minus the largest m at a cell midpoint plus something: prove a bound); round the axis (the second-largest diagonal entry against the first). Numerics otherwise.
7. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/ShapeNearSwitch.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `ConeLitState`, `CheckLoopSwitch`, `ConeSwitch`, `RoundTheAxis`, `SurfaceLoop` as needed and changing none. Axiom report `theory/proofs/lean/check/ShapeNearSwitchAxioms.lean` in the form of `check/ConeLitStateAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.ShapeNearSwitch`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent is building `WholeSystemExistence` in the same folder and a reviewer may be rebuilding existing modules: build only your own target; on a lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-shape-near-switch/`, plus the module and its axiom report.
- No way of counting is proposed for the theory. Nothing is read as, or measures, activation; no meaning is proposed for any held item, for the 45° angle, or for A beyond the approved text. No experiments on data: numerics are exact small cases and float checks of the encoding only.
- Priority if time is short: 1, 2, 4, 5, then 3, 6. A complete proof of 1 and 2 in the abstract with the cone instantiated is worth more than partial progress on everything.

## Deliverable

`records/runs/20261112-shape-near-switch/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #177. End with one status line.
