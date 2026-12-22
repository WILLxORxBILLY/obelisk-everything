# Brief: solutions of the whole system in continuous time exist and are determined by their starts (tracker #178)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law is chosen.

## Question

C-060 proves how the joined system moves in continuous time, for solutions that are given. Its first limit: "Existence of solutions is not proved." Items 5 and 6 take the solutions from silence and from the top as given; items 7 and 8 (the memory family, and C-049's own runs) carry the assumption `hex` that a solution exists from every start in the box. Can the assumption be removed?

## Picture

Inside the box every rate is bounded and, under C-060's slope bounds, no rate changes faster than a fixed multiple of the change in the state. A law like that has, from each start, one way forward for a short time; C-060 item 1 says the way forward never leaves the box; so the short pieces can be joined end to end for ever. The only trap is the law outside the box, where nothing is assumed: the pieces must be built from a version of the law that is tamed outside the box and agrees with it inside.

## The check before this brief (cheapest test first)

The premise is that the field is Lipschitz on the box under `WholeSystemFlow.FlowLip`. `FlowLip` bounds rises of the answers and shares one-sidedly (b ≥ a); with `Hyp` (answers and shares non-decreasing) that is a two-sided Lipschitz bound on the stated ranges. `WholeSystemFlow.field_lip` already has the one-sided matrix bound; the reviewer of C-060 noted that `hex` "is satisfiable because the field is Lipschitz, though that is not proved in Lean". The known trap: `IsFlow` asks for a two-sided derivative at every t ≥ 0, including t = 0, so a solution on [0, ∞) alone is not enough: either extend backwards a little, or define the solution on all of ℝ for a tamed field, or prove that `IsFlow` can be weakened to a right derivative at 0 without losing C-060's theorems (it cannot be edited: state a new predicate if needed and prove the bridge).

## Statements to settle (prove, or disprove and correct)

1. **The field is Lipschitz on the box** under `Hyp` and `FlowLip`, with an explicit constant; and a tamed field on the whole space that agrees with it on the box and is Lipschitz everywhere (for instance the field composed with the coordinatewise clamp to the box, `WholeSystemRuns.clampB`: check it is what is needed).
2. **Existence for all time.** Under `Hyp`, `FlowLip` (and whatever else is needed: say exactly), from every start in the box there is a `z` with `IsFlow W c z` and `z 0` equal to the start. Route: the tamed field is globally Lipschitz, so a global solution on ℝ exists (look in the local Mathlib for what Picard–Lindelöf gives: `IsPicardLindelof`, `ODE_solution_exists`, and any global-existence or flow lemmas for globally Lipschitz fields; read, do not fetch); on t ≥ 0 it stays in the box (adapt `flow_inBox`'s barrier argument to the tamed field, or show the tamed field points inward), so it solves the true law there.
3. **Uniqueness.** Two solutions in the sense of `IsFlow` from the same start in the box agree at every t ≥ 0 (C-060 says this follows from `flow_compare` applied both ways; write it as a theorem).
4. **C-060 without the existence assumption.** Restate and prove: the solution from silence and the solution from the top exist, are monotone in time and converge to the quietest and loudest resting states (C-060 item 5, now unconditional given `FlowLip`, positive rates and continuous answers); every solution in the box lies between them (item 6); the memory family's two quarters (item 7) and C-049's runs (item 8) with no `hex`.
5. **The semigroup property and continuity in the start**, if cheap: the solution at time s + t from a start equals the solution at time t from the state reached at time s; and the solution at a fixed time depends continuously (Lipschitz, constant e^{Lt}) on the start. Only if cheap.
6. **Does C-049's `IsRun` for the worked example have solutions from every start with share in [0, 1] and sending in [0, 3]?** From 2 and `WholeSystemFlow.ofRun_isFlow`'s converse, if the converse holds: say exactly what is proved (a flow of `c049W` that stays in the range where clamped and unclamped shares agree is a C-049 run).
7. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/WholeSystemExistence.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `WholeSystemFlow` (and through it `WholeSystemRuns`, `WholeSystem`, `CoupledMemory`) and changing none. Axiom report `theory/proofs/lean/check/WholeSystemExistenceAxioms.lean` in the form of `check/WholeSystemFlowAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.WholeSystemExistence`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent is building `ShapeNearSwitch` in the same folder and a reviewer may be rebuilding existing modules: build only your own target; on a lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-flow-existence/`, plus the module and its axiom report.
- The relaxation law is an encoding choice, not a law of the theory; nothing here chooses one. Nothing is read as, or measures, activation; no meaning is proposed for any held item.
- Priority if time is short: 1, 2, 3, then 4, then 6, 5. If global existence cannot be had from the local Mathlib in reasonable time, prove local existence with an explicit time and say precisely what is missing for the global statement; do not weaken silently.

## Deliverable

`records/runs/20261112-flow-existence/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #178. End with one status line.
