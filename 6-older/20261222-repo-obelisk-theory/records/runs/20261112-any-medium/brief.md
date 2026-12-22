# Brief: the switch for any medium (tracker #181)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no medium and no way of counting is chosen for the theory.

## Question

C-057 proves the cone's switch for sharp casting: a place's sending lands only at its two cast points, a share p down and 1 − p across. With an even split the threshold is gain times share sent back equal to two. "Sharp casting" is then a limit of every record built on it (C-058, C-059, C-061, C-062, C-064, C-066). C-054 has one other medium, even smearing along the place's strip of surface, and only for arrivals; C-057's limits say its round trip "was derived on paper and its largest value computed as about 0.60, neither in Lean". How much of the switch depends on the medium?

## Picture

Whatever the medium does with what a place sends, if nothing is lost on the way, the total reaching the surface is the total sent. With every place sending the same, that total is fixed by the cone's shape alone: half a unit per unit of surface on average, in a flat slice. A medium can only move arrivals about: pile them at mid-height (even smearing), lean them to the rim or to A (an uneven sharp split), or leave them level (an even sharp split). The round trip's largest value is at least what the level pattern is returned, which is the average arrival, one half; and it is at most the greatest arrival at any patch. So two is the highest the threshold can be, it is reached exactly when arrivals are level, and any piling-up of arrivals lowers it, by no more than the piling-up.

## The check run before this brief (cheapest test first)

`numerics/before_brief.py`, output `numerics/before_brief.log` (pure Python; C-057's flat-slice lattice, 8, 16 and 32 cells; five media: sharp with an even split, sharp with split 0.7, even smearing over the strip, a random spread over the strip, a random spread over the whole surface; each spreads every place's sending over cells with weights adding to one). In all fifteen cases the mean arrival is 0.500000 and the largest value lies between it and the greatest arrival. Even smearing: greatest arrival 0.651, 0.673, 0.683 and largest value 0.561, 0.579, 0.590 at 8, 16, 32 cells (ln 2 is 0.693). Sharp, even split: both exactly one half. So the premise survived.

## Statements to settle (prove, or disprove and correct)

A medium on the lattice is a table K(z, k) ≥ 0 saying what share of place z's sending reaches cell k, with Σ_k K(z, k) = 1 for every place (lossless). The round trip seen from the surface is the analogue of `ConeSwitch.latA`: (1/n)·Σ_z tri(z)·K(z, k)·K(z, l); between places it is `ConeSwitch.placeT K coneA (1/n) σ`. The arrival at cell k under level sending is (1/n)·Σ_z tri(z)·K(z, k).

1. **The mean arrival is one half, for every lossless medium**, exactly, on every lattice.
2. **The largest value lies between the mean and the greatest arrival.** For every lossless medium the surface round trip is symmetric and non-negative; it has a largest value μ with a non-negative pattern; and 1/2 ≤ μ ≤ max_k arrival(k). (Lower bound: the level pattern's quotient. Upper bound: the row sums are the arrivals.)
3. **Two exactly when arrivals are level.** μ = 1/2 if and only if the arrival is the same at every cell (and then it is 1/2 at every cell and the level pattern is a leading pattern).
4. **The switch.** Through C-044 (`ConeSwitch.weighted_switch_iff` or the generalisation in `ConeLitState`, `weighted_switch_iff_w`): for a response in C-044's class and a share σ sent back, a self-sustained state exists exactly when γ·σ·μ > 1, for any lossless medium for which the needed positivity holds (say exactly what is needed: for instance a positive leading pattern, or connectedness). So the threshold in γ·σ is at most two, and at least one over the greatest arrival.
5. **One lit state, where the round trip is connected.** State a checkable condition on the medium under which the place round trip is connected (`SurfaceLoop.Irreducible`), and then uniqueness and positivity of the lit state as in C-062 item 2.
6. **Sharp casting recovered.** For K = `coneK p`: items 1 to 4 give C-057's statements at an even split, and 1/2 ≤ μ ≤ max(p, 1 − p)-ish at an uneven split (state the exact greatest arrival on the lattice).
7. **Even smearing.** Define the lattice medium that spreads place (i, j)'s sending evenly over the cells from its across cell j to its down cell i. Prove its arrival in closed form or bound it; prove bounds on its greatest arrival (the continuum value is ln 2, C-054 item 2); conclude 1/2 < μ and μ ≤ the bound, so the threshold lies strictly below two and at or above one over the bound. If a sharper lower bound on μ than 1/2 is within reach from an explicit test pattern (the computed value is about 0.59 at 32 cells), prove it. That μ is strictly above 1/2 follows from 3 once arrivals are shown not to be level.
8. **A partial lower bound on what can be said.** Without the lossless condition (a medium that loses a share on the way) say what changes: 1 and 2 with the mean arrival in place of 1/2.
9. **Round the axis.** The same argument with places weighted by volume and cells by ring area: what are the mean and the greatest arrival there, and what do 2 and 3 become? (For sharp casting C-059 has the answer; say how the general statement specialises, and whether "the threshold is highest when arrivals per unit area are level" has any lossless medium that achieves it.)
10. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/AnyMedium.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `ConeLitState`, `ConeSwitch`, `ArrivalProfile`, `RoundTheAxis`, `SurfaceLoop` as needed and changing none. Axiom report `theory/proofs/lean/check/AnyMediumAxioms.lean` in the form of `check/ConeLitStateAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.AnyMedium`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. A reviewer may be rebuilding existing modules in the same folder: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-any-medium/`, plus the module and its axiom report.
- No medium is proposed for the theory; this says what holds for all of them and for two examples. Nothing is read as, or measures, activation; no meaning is proposed for any held item, for the 45° angle, or for A beyond the approved text. No experiments on data: numerics are exact small cases and float checks of the encoding only.
- Priority if time is short: 1, 2, 3, 4, then 6, 7, then 5, 9, 8.

## Deliverable

`records/runs/20261112-any-medium/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #181. End with one status line.
