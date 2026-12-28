# Brief: round the axis, is there a threshold at all (tracker #173)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no count is chosen for the theory.

## Question

C-057 proves a threshold for the cone in a flat slice. Counted round the axis, with places uniform in volume and arrivals per unit of surface, it proves only that the part of the round trip returned to the same patch grows without bound toward A (`ConeSwitch.contM3_diag_unbounded`) and reports numerically that the lattice's largest value grows in proportion to the number of cells (2.6, 5.0, 10.0, 20.0 at 10, 20, 40, 80 cells, even split). C-054 item 6 has the same contrast for arrivals. So in that count there may be no threshold. Is that so, and which ways of counting places and measuring surface give a bounded round trip?

## Picture

Near A there is very little surface (a ring of radius ρ has area in proportion to ρ) and a great many places that cast across toward it (every place at the right height, at any distance from the axis). Per unit of surface, what the region near A receives and returns is therefore large, and larger the nearer to A. If the round trip has no largest value, then however small the gain, a pattern concentrated near A is returned more than it was sent once the surface is divided finely enough.

## Statements to settle (prove, or disprove and correct). Exact small cases first; reproduce the four numbers above before proving.

1. **The lattice round trip round the axis.** Define it precisely as the analogue of `ConeSwitch.latA` with each place weighted by its distance from the axis (uniform in volume) and each surface cell by its ring area, in the overlap form of `SurfaceLoop.loopM`. State exactly the convention (cell midpoints; what plays the part of `1/n`). Prove its entries in closed form if they have one (the continuum form is `contM3_form`).
2. **No largest value as the lattice is refined.** Prove a lower bound on the lattice's largest value that grows without bound with n, for any split with some share going across (p < 1), from the Rayleigh quotient of a pattern concentrated on the cell nearest A. If the growth is in proportion to n, prove the constant or a bound on it.
3. **So no gain is below threshold.** Through C-044 on the lattice (`ConeSwitch.weighted_switch_iff` or `SurfaceLoop.switch_on_iff` as fits): for any positive gain and any positive share sent back there is an n beyond which a self-sustained state exists. State it exactly, with what "an n beyond which" means.
4. **Where the pattern lives.** Show that the leading pattern concentrates toward A as n grows (in whatever precise form is provable: for instance that its share of weight on the cells within a fixed distance of A tends to one, or a weaker bound). If only numerics are within reach, give them and say so.
5. **All going down.** For p = 1 (nothing cast across) the round trip round the axis is bounded: prove it, with its largest value, or correct this.
6. **Which counts give a bounded round trip.** Consider the family: places weighted by r to a power a (a = 0 is the flat slice, a = 1 uniform in volume), surface measured by ρ to a power b (b = 0 flat, b = 1 ring area). For which (a, b) is the diagonal part of the round trip bounded near A, near the rim? Prove the classification for the diagonal part (it is an explicit function), and say what follows for the whole round trip.
7. **What a cut-off near A does.** If cells within a fixed distance δ of A are left out (or A's neighbourhood is treated as one patch), the round trip is bounded for every n: prove a bound in terms of δ. This is a statement about the encoding, not a proposal.
8. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/RoundTheAxis.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `ConeSwitch`, `ArrivalProfile`, `SurfaceLoop` as needed and changing none. Axiom report `theory/proofs/lean/check/RoundTheAxisAxioms.lean` in the form of `check/ConeSwitchAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.RoundTheAxis`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent is building another module in the same folder: build only your own target; on a lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing.
- No way of counting is proposed for the theory; this says what each would imply. Nothing is read as, or measures, activation; no meaning is proposed for any held item, for the 45° angle, or for A beyond the approved text.
- Priority if time is short: 1, 2, 3, 5, then 6, 7, 4.

## Deliverable

`records/runs/20261112-round-the-axis/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt; what was not done. Cite tracker #173. End with one status line.
