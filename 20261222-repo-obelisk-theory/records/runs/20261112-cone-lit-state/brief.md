# Brief: the cone's lit state, not only its leading pattern (tracker #174)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no way of counting is chosen for the theory.

## Question

C-057 (flat slice) and C-059 (round the axis) compute the cone's round trip, its largest value and its leading pattern, the pattern the round trip returns most strongly. Both say in terms that the shape of the lit state itself is not proved, and C-057 says C-055 item 1 "has not been checked for this round trip". What can be proved about the lit state itself?

## Picture

Above the switch the cone has a self-sustained state. The leading pattern says which shape is returned most strongly; the lit state is what the places actually settle at once each place's answer bends. Close to the switch the two should agree in shape. Far above it every place's answer is near its ceiling and the lit state flattens, whatever the leading pattern is. At an even split in a flat slice the leading pattern is level, and a level sending comes back level, so the lit state should be level at every gain.

## The check run before this brief (cheapest test first)

`numerics/before_brief.py`, output `numerics/before_brief.log` (pure Python, answer γb/(1 + b), share 1):

- Flat slice, even split, 6 and 12 cells, gains 2.05, 2.5, 4, 10: the lit state is level to eight places and equals γ − 2 at every place.
- Flat slice, split 0.7, 12 cells: the ratio of the lit state to the leading place pattern varies across places by a factor 1.08 at 1.02 times the switch, 1.62 at 1.2 times, 2.9 at twice, 4.3 at five times. Arrivals per unit of surface lean to the rim at every gain tried (rim over A: 5.0, 3.9, 2.9, 2.4).
- Round the axis, even split, 10, 20, 40 bands: at 1.02 times the switch the share (area times density squared) of what the lit state sends to the surface that lies off the band nearest A is 0.017, 0.003, 0.001, the same as the leading pattern's. At ten times the switch it is 0.50, 0.38, 0.26.

So the premises below survived the test; the last line says the lit state sits at A only close to the switch.

## Statements to settle (prove, or disprove and correct). Exact small cases first.

1. **The cone's round trip is connected.** `SurfaceLoop.Irreducible` for the flat-slice place round trip `ConeSwitch.placeT (coneK p) coneA (1/n) σ` and for `RoundTheAxis.axisT n p σ`, for σ > 0 and 0 < p < 1. State exactly what fails at p = 0 and p = 1 (C-059 covers p = 1 round the axis).
2. **One lit state, lit everywhere.** With 1, `SurfaceLoop.state_unique` and `fixed_pos`: above the switch there is exactly one non-zero non-negative state and it is positive at every place; at or below it, none. Both counts. For round the axis the switch is γ·σ times the largest value of `latA3` (C-059 has existence above a lower bound and non-existence below an upper bound, not an exact iff: prove the iff if `weighted_switch_iff` or its analogue gives it).
3. **Even split, flat slice: the lit state is level at every gain.** For p = 1/2, any response in C-044's class, γσ > 2: the lit state sends the same amount c at every place, where c is the unique positive root of g(σc/2) = c. For the answer γb/(1 + b) and σ = 1 that is c = γ − 2. State what "level" means for places (every place, on and off the diagonal) and for what arrives at the surface.
4. **Close to the switch: held by the leading pattern.** Apply `CheckLoopSwitch.lit_between`, `lit_order_one`, `lit_order_two` to the cone, with the place pattern v(x) = Σ_s K x s · ψ(s) built from the surface leading pattern ψ (`lattice_top` in the flat slice; `lattice_top3` round the axis, where positivity of ψ must be proved or the statement restricted). State the result with its explicit constants and say exactly what "close" means.
5. **Uneven split, flat slice: which way the lit state leans.** Prove, if true, that for p > 1/2 what the lit state sends to the surface rises toward the rim, and for p < 1/2 toward A, at every gain above the switch or only near it. If only near it, say so and give the numerics for the rest.
6. **Round the axis, close to the switch: the lit state sits on the band nearest A.** From 4 and C-059's `top_concentrates` / `share_bound_tendsto`: a bound on the share of what the lit state sends to the surface that lies off the band nearest A, in terms of how far past the switch the gain is and the number of bands. State it in the strongest true form. The numerics say it must fail at a fixed large multiple of the switch on a fixed lattice; if a clean statement of that failure is within reach (for instance a lower bound on the off-A share as gain grows without bound), prove it; else report numerics.
7. **Far above the switch.** For a response with ceiling G (bounded, as in C-044's class): as gain grows the lit state at every place approaches the ceiling, in a stated sense, in both counts. If the class does not give a common form for "gain grows", do it for the family γ·h(b) with h fixed.
8. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/ConeLitState.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `ConeSwitch`, `RoundTheAxis`, `CheckLoopSwitch`, `SurfaceLoop` as needed and changing none. Axiom report `theory/proofs/lean/check/ConeLitStateAxioms.lean` in the form of `check/RoundTheAxisAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.ConeLitState`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Two other agents are building other modules in the same folder: build only your own target; on a lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-cone-lit-state/`, plus the module and its axiom report.
- No way of counting is proposed for the theory. Nothing is read as, or measures, activation; no meaning is proposed for any held item, for the 45° angle, or for A beyond the approved text. No experiments on data: numerics are exact small cases and float checks of the encoding only.
- Priority if time is short: 1, 2, 3, then 4, 6, then 5, 7.

## Deliverable

`records/runs/20261112-cone-lit-state/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #174. End with one status line.
