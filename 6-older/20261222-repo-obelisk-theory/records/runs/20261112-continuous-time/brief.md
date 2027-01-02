# Brief: runs of the whole system in continuous time (tracker #176)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law is chosen.

## Question

C-056 proves how the joined system of places and hardening stores moves, in discrete steps: a small enough step keeps order; the run from silence rises to the quietest resting state and the run from the top falls to the loudest; every run is held between them; a resting state is a floor and a ceiling; in the memory family a start above the middle state in both sending and store goes to the upper state and one below in both goes to silence. Its first limit: "Discrete time only. The continuous-time comparison theorem was not attempted." C-049's results for the worked example are in continuous time and near each resting state. So every statement the theory has about movement of the whole either depends on a step size or is local. Do C-056's statements hold for the relaxation law itself, in continuous time?

## Picture

Two copies of the same cone are started, one at or below the other at every place and every store. Each place moves toward its answer at its own rate; each store fills and drains by its law. Raising any sending or any store never lowers the rate of any other quantity (more sent means more arrives; a fuller store sends more back; more back means a higher answer). So the lower copy can never overtake the upper at any place: at the first moment two quantities touched, the lower one's rate would be at most the upper one's. In discrete time this needed a small step. In continuous time it should need nothing but enough regularity for runs to be determined by their starts.

## The check before this brief (cheapest test first)

The premise is that the law is cooperative on the box: each quantity's rate never falls when another quantity rises. Checked by hand from the definitions in `WholeSystem.lean` (`placeRateW`, `storeRateW`, `retState`): a place's rate rises with every other place's sending (non-negative tables, non-decreasing answer) and with every store (hardening, arrivals non-negative); a store's rate k(1 − r(σ))I − λσ rises with arrivals because the share is at most one. The same facts are what `WholeSystemRuns.step_mono` uses. The known trap: with an answer or a share that is continuous but not Lipschitz, runs need not be determined by their starts, and then the comparison can only hold for least and greatest solutions. So a Lipschitz assumption on answers and shares (on the box) is expected to be needed; say exactly what is used.

## Statements to settle (prove, or disprove and correct)

A solution is a pair of functions of time (sendings, stores) on t ≥ 0 with, at every t ≥ 0, derivative equal to the law's rate, in the form of `CoupledMemory.IsRun`: each place's sending has rate (its rate constant)·(its answer to what returns − its sending); each store has rate `storeRateW`. Existence of solutions may be assumed (a hypothesis that the functions are a solution staying in the box) or proved; say which.

1. **The box is kept.** A solution that starts in the box of C-056 item 3 stays in it, under stated assumptions; or state it as an assumption and say why it could not be proved.
2. **Order is kept.** Two solutions in the box, one at or below the other at time zero at every place and store: it is at or below at every later time. State every assumption (Lipschitz constants for the answers and shares on the box; positive rate constants; the system's `Hyp`). No step size appears.
3. **A resting state is a floor and a ceiling.** From 2, with the resting state as a constant solution.
4. **From silence up, from the top down.** The solution from silence (no sending, empty stores) never decreases in time; the one from the top of the box never increases. Each converges, and its limit is a resting state: the quietest and the loudest of C-052 respectively. (Monotone in time follows from 2 by comparing a solution with its own time-shift; convergence of a bounded monotone function; that the limit is at rest needs an argument, for instance that a bounded function with a limit and a uniformly continuous derivative has derivative tending to zero, or a direct argument from the integral form.)
5. **Every solution is held between those two**, at every time; with only one resting state, every solution in the box converges to it.
6. **The memory family.** For one patch and one place with gain above the fold (C-051 item 7, `WholeSystemRuns.famSystem`): a solution starting strictly above the middle state in both sending and store converges to the upper state; one starting strictly below in both converges to silence. State what remains undecided (the two mixed quarters, as in C-056).
7. **The join with C-049.** State precisely how 6 relates to `CoupledMemory`'s continuous-time results for the worked example (same law? same constants?), and, if they are the same law, record the combined statement: local exponential approach near silence and the lit state (C-049) and the whole quarters (here).
8. **The discrete result as a consequence or not.** Say in one paragraph whether C-056 item 2 follows from 2 or is independent, without proving anything new.
9. Anything false above: say so with the counterexample.

## Suggested routes (choose, or find a better one)

- For 2: let w(t) be the sum over all quantities of the positive part of (lower − upper). Show its upper right derivative is at most a constant times w on the box, using cooperativity for the off-diagonal terms and the Lipschitz bound for the diagonal ones, and conclude w = 0 by a Gronwall inequality for one-sided derivatives (Mathlib has Gronwall bounds stated with liminf of right difference quotients; check what is in the local Mathlib before choosing). Or: a first-crossing-time argument made strict by an ε·e^{Ct} perturbation of the upper solution.
- Do not try to prove existence unless it is cheap; a theorem for assumed solutions is acceptable and is how C-049 is stated.

## Rules

- A new module `theory/proofs/lean/Obelisk/WholeSystemFlow.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `WholeSystemRuns`, `WholeSystem`, `CoupledMemory` as needed and changing none. Axiom report `theory/proofs/lean/check/WholeSystemFlowAxioms.lean` in the form of `check/WholeSystemRunsAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.WholeSystemFlow`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Two other agents are building other modules in the same folder: build only your own target; on a lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-continuous-time/`, plus the module and its axiom report.
- The relaxation law is an encoding choice of C-052 and C-056, not a law of the theory; nothing here chooses one. Nothing is read as, or measures, activation; no meaning is proposed for any held item.
- Priority if time is short: 2, 3, then 4, 5, then 6, 1, 7, 8. A complete proof of 2 with honest hypotheses is worth more than partial proofs of all.

## Deliverable

`records/runs/20261112-continuous-time/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #176. End with one status line.
