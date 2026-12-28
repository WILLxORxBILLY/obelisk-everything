# Brief: stores round the axis, do they bring a threshold back (tracker #175)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no way of counting and no scale of arrivals is chosen for the theory.

## Question

C-059: counted round the axis, with every patch sending back the same share, the cone has no threshold as the surface is divided. C-058: in a flat slice, with a hardening store beneath every patch, the cone at an even split is the memory example on level patterns, with a threshold (the fold) at gain 2 + 4·√(loss rate / effective uptake constant). Both records say nothing is proved for stores round the axis. A store that starts empty sends nothing back, so silence is always at rest; does that bring a threshold back round the axis?

## Picture

Near A a band of surface is a small ring, and many places cast across toward it. Count arrivals per unit of surface and the band at A receives the most, more the finer the bands. A store beneath it therefore fills at a low level of sending, and once it is full the band sends back everything, to the many places that cast across to it. Those places and that band are a loop of their own, and its round trip grows with the number of bands. So the expectation is: silence stays at rest, but the least gain at which a lit resting state exists falls as the surface is divided.

## The check run before this brief (cheapest test first)

`numerics/before_brief.py`, output `numerics/before_brief.log` (pure Python; store law κ(1 − s)I − λs with κ = 1, λ = 1/4; share equal to the store; answer γb/(1 + b); arrivals at a band counted as density, total arriving divided by the band's area; what a band sends back reaches each place that casts to it in proportion to the cast's share).

- Round the axis, even split: the least gain with a lit resting state is 1.325, 0.678, 0.341, 0.171 at 5, 10, 20, 40 bands: number of bands times gain 6.62, 6.78, 6.82, 6.83. A one-loop estimate (only the places casting across to the band at A, and that band) gives (1/(n(1 − p)²))·(1 + 2·√(λ(1 − p)/κ)), which is 6.83/n here. Just above the fold the lit places are those casting across to the band at A (elsewhere at most 4·10⁻⁷ at 40 bands).
- Round the axis, split 0.8: 2.89, 2.73, 1.78, 0.90 at 5, 10, 20, 40 bands; the one-loop estimate is reached only from 20 bands on.
- Flat slice, even split, 4 and 8 cells, gains 1.05, 1.5 and 3 times the fold: from 73 to 85 starts each (level, random, half-lit by row or column), every run by repeated application of the send map ended level or silent. No resting state that is not level was reached. (Repeated application reaches only states that attract; it says nothing about others.)

## Statements to settle (prove, or disprove and correct). Exact small cases first; reproduce the first four numbers before proving.

1. **The cone round the axis as a joined system.** Define it as a `WholeSystem.System` on C-057's places and the n bands, in the form of `ConeWithStores.coneSys`, with places weighted by `RoundTheAxis.vol` and bands by `RoundTheAxis.area`. State the convention exactly: what a store counts as arriving (density per unit area, times a scale `sc` if one is needed) and what returns to a place. Prove that with a uniform share it agrees with `RoundTheAxis.axisT` (the analogue of `ConeWithStores.returnAt_uniform`). Say what the other natural convention (stores see total arrivals at the band, not density) would change, and prove the main result for it too if it differs only by constants; if it differs in kind, say how.
2. **Silence is at rest, and nothing small is.** For a patch whose share is zero at an empty store: silence is a resting state at every gain. For the memory family's patch, state and prove the precise sense in which silence is isolated (for instance: no resting state other than silence has every place below an explicit level), if true.
3. **For every gain, a lit resting state once the bands are fine enough.** For the memory family's patch and answer, any gain γ > 0, any split with some share cast across: an explicit N(γ, p, κ, λ, sc) such that for n ≥ N the system has a non-zero resting state (so `greatest` is not silence, and by C-052 there is more than one resting state). Route: the send map is order-preserving (`sendMap_mono`); exhibit a non-zero state e₀, supported on the places that cast across to the band nearest A, with e₀ ≤ sendMap e₀; then the greatest resting state is at or above e₀ (`least_greatest`, `greatest_ne_zero_iff` or the fixed-point lemmas in `WholeSystem`). Prove the bound in the form "the least gain with a lit resting state is at most C/n" with C explicit, and compare C with the one-loop estimate above.
4. **A lower bound on the fold, per lattice.** On a given lattice there is a gain below which silence is the only resting state: prove one, explicit, and say how it scales with n (the numerics say in proportion to 1/n at an even split).
5. **Where the lit state sits just above the fold.** If within reach: just above the least gain, the greatest resting state is small away from the places casting across to the band at A, in a stated sense. Otherwise numerics.
6. **A cut-off near A.** If bands within a fixed distance δ of A are left out (as in `RoundTheAxis.axisTcut`), there is a gain, depending on δ and not on n, below which silence is the only resting state. This is a statement about the encoding, not a proposal.
7. **Flat slice, even split: resting states that are not level (C-058's first limit).** Decide the two-cell lattice exactly (three places, two cells): are there resting states other than silence and the level ones, at any gain? Prove the answer for n = 2 if it can be had; for general n report what the exact small cases and numerics show, and prove whatever general statement is within reach (for instance: every resting state that is positive at every place and symmetric under the lattice's own symmetry, if it has one, is level). Do not claim a general result from the small case.
8. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/StoresRoundTheAxis.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `ConeWithStores`, `RoundTheAxis`, `WholeSystem`, `WholeSystemRuns` as needed and changing none. Axiom report `theory/proofs/lean/check/StoresRoundTheAxisAxioms.lean` in the form of `check/RoundTheAxisAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.StoresRoundTheAxis`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Two other agents are building other modules in the same folder: build only your own target; on a lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-stores-round-the-axis/`, plus the module and its axiom report.
- No way of counting and no scale of arrivals is proposed for the theory; this says what each would imply. Nothing is read as, or measures, activation; no meaning is proposed for any held item, for the 45° angle, or for A beyond the approved text. No experiments on data: numerics are exact small cases and float checks of the encoding only.
- Priority if time is short: 1, 2, 3, then 6, 4, then 7, 5.

## Deliverable

`records/runs/20261112-stores-round-the-axis/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #175. End with one status line.
