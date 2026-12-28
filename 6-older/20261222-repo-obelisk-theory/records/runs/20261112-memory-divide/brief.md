# Brief: the memory example's divide: every run converges, and where the mixed starts go (tracker #179)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law is chosen.

## Question

For one place and one hardening patch above the fold there are three resting states: silence, a middle state, and the lit state. C-049 (near each state), C-056 (discrete steps), C-060 and C-063 (continuous time, with existence and uniqueness) prove that a start above the middle state in both the place's sending and the patch's store ends lit and one below in both ends silent. All four say the same thing about the rest: "the two mixed quarters are undecided", "that is where the line dividing the two fates runs, and its shape is not proved". What happens to a start that is above the middle state in one and below in the other?

## Picture

Draw the store along one axis and the sending along the other, with the middle state at the centre of a cross. The upper-right quarter ends lit, the lower-left ends silent. Through the centre, across the two other quarters, runs a line: starts on one side end lit, on the other silent, and a start exactly on it ends at the middle state. Because raising either the store or the sending can only help the lit fate, the line must fall from left to right: no point of it is above another in both. Where exactly it runs depends on which of the two moves faster. If the place answers slowly, the sending is what is remembered and the line lies nearly flat; if the place answers fast, it follows the store, and the line stands nearly upright.

## The check run before this brief (cheapest test first)

`numerics/before_brief.py`, output `numerics/before_brief.log` (pure Python, fourth-order steps of size 0.01; C-049's example: uptake 1, loss 3/4, gain 3; middle state share 2/5, sending 1/2; lit state 2/3, 3/2; rate τ of the place against the patch):

- Seven mixed starts at τ = 0.2, 1, 5: every run converged, to silence or to the lit state, and the sign pattern of the two rates changed at most once along each run. The fate depends on τ: the start (share 0.9, sending 0.3) ends silent at τ = 0.2 and lit at τ = 1 and 5; the start (0.1, 0.9) ends lit at τ = 0.2 and 1 and silent at τ = 5.
- Along an increasing path inside one mixed quarter, from (0.6, 0.05) to (0.9, 0.49): the fate switches exactly once, at 0.872, 0.536, 0.108 of the way for τ = 0.2, 1, 5; the run from the switching start is at the middle state (0.4000, 0.5000) at time 25.
- Along an increasing path in the other mixed quarter the fate also switches once, later the faster the place.

So the premises below survived the test.

## Statements to settle (prove, or disprove and correct)

Work in continuous time with `WholeSystemFlow.IsFlow`, using `WholeSystemExistence` for existence, uniqueness, the semigroup property and continuity in the start. State results for the memory family `WholeSystemRuns.famSystem` above the fold (gain at least one, 4λ/κ < (γ − 1)²) and positive rate, and where cheap for any one-place, one-patch system satisfying `Hyp` and `FlowLip`; give the worked example's corollaries for C-049's `IsRun`.

1. **Every run converges.** Every solution starting in the box converges to a resting state (silence, the middle state or the lit state). Route: the two regions "both rates at least zero" and "both rates at most zero" are kept once entered (compare a solution with its own time-shift, `flow_compare`, or argue directly); a solution that never enters either keeps one rate positive and the other negative for ever; in all cases each coordinate is eventually monotone and bounded, so converges, and the limit is at rest (`flow_limit_field_zero` or the argument behind it).
2. **Upper and lower sets.** If a start in the box ends lit, so does every start in the box at or above it in both coordinates; if it ends silent, so does every start at or below it. (Comparison, and the solutions from the top and from silence.)
3. **Open.** The starts in the box that end lit form a set open in the box; likewise those that end silent. Route: a run that ends lit is, at some time, strictly above the middle state in both coordinates; by continuity in the start (`flow_dist_le`) so are runs from nearby starts at that time; then C-063 item 5. No local-attraction theorem should be needed.
4. **The divide is met on every increasing path.** For any continuous path of starts in the box that is non-decreasing in both coordinates, from a start that ends silent to one that ends lit: the starts that end silent are an initial piece of the path, those that end lit a final piece, and there is at least one start between that ends at the middle state.
5. **Exactly one, if within reach.** If the path is strictly increasing in both coordinates, exactly one start on it ends at the middle state. Equivalently: no two starts that end at the middle state are strictly ordered in both coordinates. This needs that the middle state repels along the increasing direction: for instance a positive left characteristic vector of the linearised law at the middle state with a positive characteristic value, giving a weighted difference of two ordered runs that grows near the middle state. Prove it for the worked example at least; say exactly what is used. If not proved, give the numerics and say so.
6. **How the divide moves with the rate.** Whatever can be proved: for instance that a mixed start with the store above and the sending below the middle state which ends lit at one rate ends lit at every faster rate, and the mirror statement in the other quarter; or the two limits (place very slow: the fate is decided by the sending alone; place very fast: by the store alone) in a precise form. Numerics for whatever is not proved.
7. **What follows for C-049's runs** (`IsRun`): the same statements for share in [0, 1] and sending in [0, 3].
8. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/MemoryDivide.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `WholeSystemExistence` (and through it `WholeSystemFlow`, `WholeSystemRuns`, `WholeSystem`, `CoupledMemory`) and changing none. Axiom report `theory/proofs/lean/check/MemoryDivideAxioms.lean` in the form of `check/WholeSystemExistenceAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.MemoryDivide`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. A reviewer may be rebuilding existing modules in the same folder: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-memory-divide/`, plus the module and its axiom report.
- The relaxation law, the store law and the answer law are encoding choices, not laws of the theory; nothing here chooses one. Nothing is read as, or measures, activation; no meaning is proposed for any held item. No experiments on data: numerics are float checks of the encoding only.
- Priority if time is short: 1, 2, 3, 4, then 7, then 5, 6. Statements 1 to 4 complete are worth more than partial progress on 5 and 6.

## Deliverable

`records/runs/20261112-memory-divide/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #179. End with one status line.
