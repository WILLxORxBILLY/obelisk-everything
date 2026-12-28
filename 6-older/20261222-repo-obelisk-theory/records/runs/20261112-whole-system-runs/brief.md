# Brief: runs of the whole system in time (tracker #170)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law is chosen.

## Question

C-052 (`Obelisk/WholeSystem.lean`) proves that the resting states of the joined system, many places and many patches with store-dependent shares, are the fixed points of an order-preserving map, with a least and a greatest. It proves nothing about how the system moves in time: only the condition under which the classical comparison theorem would apply (`kamke_store`, `kamke_place`). The panel brief has to say "do not say the cone settles into either". What can be proved about runs?

## Approach wanted

Discrete time, in the style of the fixed-places record (C-046, `flowStep`): one step of size τ moves each place's sending toward its answer, e ↦ e + τ·(g(return + f) − e), and each store by τ times its rate, σ ↦ σ + τ·storeRate. For a small enough step this step map preserves the order on states, and monotone bounded sequences converge. (If you find the continuous-time comparison theorem within reach for this system, prove that too and say so; the discrete result is the priority.)

## Statements to settle (prove, or disprove and correct). Exact small cases first.

Use `WholeSystem`'s definitions unchanged (`System`, `Patch`, `Hyp`, `sendMap`, `storeRateW`, `AtRest`).

1. **The step map and its resting states.** Define the step. Its fixed points are exactly the resting states of C-052 (`AtRest`), for every non-zero step.
2. **Order kept in one step.** Under `Hyp` (patches harden, answers never decrease and are bounded), with the stores' share functions Lipschitz where needed, there is an explicit bound on τ below which: if one state is below another at every place and every patch, it is still below after a step. State the bound and exactly what is assumed (a hardening share that is Lipschitz with constant L, store rate constants k and λ, arrivals bounded by the box). If order-keeping fails for larger steps, give the example.
3. **The box is kept.** For such steps, states with sendings between 0 and the bound G and stores between 0 and their resting level at maximal arrivals stay there.
4. **From the bottom and from the top.** The run from the least state of the box (no sending, empty stores) never decreases and converges to the least resting state of C-052; the run from the top of the box never increases and converges to the greatest. (Continuity as needed: say exactly what.)
5. **Every run is held between them.** Any run that starts in the box stays, at every step, between the run from the bottom and the run from the top; so every limit point of any run lies between the least and the greatest resting state. If there is only one resting state, every run in the box converges to it.
6. **Starts below a resting state stay below it; starts above stay above.** In particular a run that starts below the least resting state other than silence... state the true general form: a run starting at or below a resting state stays at or below it for ever; and a run starting from a state that the step moves down (or up) keeps moving down (or up) and converges to a resting state.
7. **The memory family beyond the worked example.** For one patch and one place in C-049's family with general positive constants above the fold of C-051 item 7 (three resting states: silent, a middle one, an upper one): every run starting at or above the upper state converges to it; every run starting between the middle and upper states at a point the step moves up converges to the upper state; every run starting below the middle state at a point the step moves down converges to silence; and no run converges to the middle state from a start that the step moves up or down. Prove what is true and say exactly which starts are left undecided. Compare with C-049's continuous-time results for the example (`silent_attracting`, `lit_attracting`, `divide_separates`), saying plainly that those are continuous time and these discrete.
8. **Directions.** If the tables respect directions (`RespectsDirections`), a run of the whole is, direction by direction, a run of each direction's own system.
9. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/WholeSystemRuns.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `WholeSystem` (and `RecordSharpenings` only if statement 7 needs its fold theorems) and changing none. Axiom report `theory/proofs/lean/check/WholeSystemRunsAxioms.lean` in the form of `check/WholeSystemAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`: the repository's proof checker reads such a line as an import.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.WholeSystemRuns`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent is building another module in the same folder: build only your own target; on a lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing.
- The discrete step is an encoding choice, like the relaxation law it discretises; say so. Nothing is read as, or measures, activation; no meaning is proposed for any held item; no law is chosen.
- Priority if time is short: 1, 2, 4, 5, 6, then 7, 3, 8.

## Deliverable

`records/runs/20261112-whole-system-runs/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt; what was not done. Cite tracker #170. End with one status line.
