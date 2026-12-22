# Brief: the cone with its stores in continuous time (tracker #180)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law, no way of counting and no scale is chosen for the theory.

## Question

The continuous-time results are stated for systems given in the abstract (C-060, C-063) and for one place and one patch (C-065). The cone's own lattice with a hardening store beneath every patch has, so far, resting states (C-058 in a flat slice, C-061 round the axis) and level runs in discrete steps (C-058 item 6). C-058's limits say "Not proved: where runs from starts that are not level go" and C-061's say "Resting states only: no statement about runs in time". What do the continuous-time theorems say about the cone itself?

## Picture

Take the flat-slice cone with an even split and a store beneath every cell, above the fold. Its level states are the memory example's: silence, a middle level state, an upper level state, and the upper one is the loudest resting state the whole cone has. Start the cone at any state, level or not, in which every place sends more than the middle level and every store holds more than the middle level. A level state just above the middle one lies beneath this start everywhere; the level run from it rises to the upper level state; the cone's run can never fall below that level run, and can never rise above the run from the top, which falls to the same upper level state. So it is squeezed to the upper level state: every such start ends lit and level. In the same way every start that is everywhere below the middle level ends silent. Below the fold, every start whatever ends silent.

## The check run before this brief (cheapest test first)

`numerics/before_brief.py`, output `numerics/before_brief.log` (pure Python, second-order steps of size 0.02; C-058's system with scale one over the number of cells, uptake 1, loss 1/4, gain 6; middle level state sending 0.268 and store 0.349, upper level state 3.732 and 0.882). On 3 and 6 cells, at place rates 0.2, 1 and 5: six random starts that are not level and everywhere above the middle level state all ended at the upper level state; six everywhere below all ended silent; eight starts that are neither all ended at the upper level state. No run ended at a state that is not level. So the premise survived.

## Statements to settle (prove, or disprove and correct)

Use `WholeSystemFlow` (`IsFlow`, `FlowLip`, `flow_compare`), `WholeSystemExistence` (`flow_exists`, `flow_unique`, `exists_flow_from_bottom`, `exists_flow_from_top`, `flow_tendsto_of_unique'`), `MemoryDivide` (`EndsAt`, `fam_fate`, `lit_upper`, `silent_lower`, …), `ConeWithStores` (`coneSys`, `kEff`, `half_level`, `level_fixed_iff`, `greatest_level`, `cone_greatest_above`, `cone_only_silence_below`, `lift`) and `StoresRoundTheAxis` (`axisSys`, `no_lit_dens`, `no_lit_total`, `no_lit_cut`, `lit_dens`).

1. **The cone meets the hypotheses.** `ConeWithStores.coneSys n p sc (famPatch …) (answer γ)` satisfies `Hyp` (bound γ) and `FlowLip` with explicit slopes, for any split in [0, 1], n ≥ 1, sc > 0, non-negative place rates; likewise `StoresRoundTheAxis.axisSys` under both counts, with and without the cut-off. So from every start in the box there is exactly one solution for all time (corollaries of C-063), in both counts.
2. **Level starts stay level, and are the memory example's runs.** Flat slice, even split, every place the same rate: the lift of a solution of the family with the effective constants (`kEff`, the same loss, half the gain: state the exact correspondence, including the factor of two between a level sending and the family's sending in `level_fixed_iff`) is a solution of the cone; by uniqueness, the cone's solution from any level start in the box is that lift. So every level start ends at silence, the middle level state or the upper level state (C-065 item 1 carried over), and C-065's items 2 to 4 hold for level starts.
3. **Starts that are not level: above a lit level start, below a silent one.** Flat slice, even split, above the fold, positive equal rates: if a start in the box is, at every place and every patch, at or above a level start that ends at the upper level state, it ends at the upper level state; in particular every start strictly above the middle level state at every place and patch does. If it is at or below a level start that ends silent, it ends silent; in particular every start strictly below the middle level state everywhere does.
4. **Below the fold everything ends silent.** Flat slice, even split, gain below the fold (C-058 item 4: silence is the only resting state): every solution from the box converges to silence. State the exact condition and whether it needs equal rates.
5. **At the fold and the remaining starts.** Say what is and is not proved for starts that are neither everywhere above nor everywhere below a level start with a known fate (the numerics found them all ending at the upper level state in the cases tried; do not claim that).
6. **Round the axis.** Under `no_lit_dens`'s condition (density count), `no_lit_total`'s (total count) or `no_lit_cut`'s (cut-off), every solution from the box converges to silence. Under `lit_dens`'s condition the solution from the top of the box converges to a resting state that is not silence, and every solution from a start at or above the column pattern of `lit_dens` stays at or above it for ever (so does not end silent).
7. **Uneven split, flat slice.** What carries over (existence, uniqueness, the run from the top falling to the loudest resting state, the run from silence staying silent) and what does not (no level run except silence: `uneven_not_level`).
8. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/ConeFlow.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `MemoryDivide`, `ConeWithStores`, `StoresRoundTheAxis` (and through them the rest) and changing none. Axiom report `theory/proofs/lean/check/ConeFlowAxioms.lean` in the form of `check/MemoryDivideAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.ConeFlow`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. A reviewer may be rebuilding existing modules in the same folder: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-cone-flow/`, plus the module and its axiom report.
- The relaxation law, the store law, the answer law, the two counts and the scale are encoding choices; nothing here chooses one for the theory. Nothing is read as, or measures, activation; no meaning is proposed for any held item, for the 45° angle, or for A beyond the approved text. No experiments on data: numerics are float checks of the encoding only.
- Priority if time is short: 1, 2, 3, 4, then 6, then 7, 5.

## Deliverable

`records/runs/20261112-cone-flow/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #180. End with one status line.
