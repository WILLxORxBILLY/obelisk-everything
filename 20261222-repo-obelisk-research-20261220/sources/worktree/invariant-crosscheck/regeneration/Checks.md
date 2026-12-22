# Evidence and boundaries

[Mathematical argument](README.md) · [Final checks](verified.log) · [Independent audit](audit.log)

## What the kernel checked

The three modules import Obelisk. Each ran separately under Lean 4.36.0 with one job and warnings fatal. The reports contain only propext, Classical.choice and Quot.sound or smaller sets. No placeholder, custom axiom or native decision is used. The two port consequences use the guarded law in the live read-only checkout. The general collision and minimum statements invoke [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7).

* [Probe.lean](Probe.lean) and [report](probe.log) prove propagation through gates, the eventual equivalence criterion, maximality for arbitrary suffixes, injectivity on surviving classes, the predecessor chain and finite circuit, four reciprocal repairs and closure of two ports.
* [Cuts.lean](Cuts.lean) and [report](cuts.log) prove the exact criterion for a fact common to any family of cuts, including the extra condition when a decoder cannot tell which cut it has.
* [Minimum.lean](Minimum.lean) and [report](min.log) prove the indexed and unindexed profiles, their sharp cardinality bounds, absence of a nonconstant invariant scalar on the logical cycle and the implication from a family of single-coordinate collisions to all-coordinate necessity.

The chart calculation, decoder correctness on the full rational domain, correspondence of the circuit to the six-state quotient and the particular 8- and 12-slot witness families are written mathematics with executable checks. The kernel has not verified the Python compiler or an unrestricted classification of exchange models.

## The algorithm runs

The side-study protocol and live CANON were checked before the experiment. [Topic queries](queries.sh) saved outputs in [canon](canon). The live v7 checkout reported a876894371a9f56a1a0670d20734fbb2b49933cf. I used its cache read-only. The relevant antecedents are the [continuation criterion](../../../obelisk-v7/core/Obelisk/Readings/Continuations.lean) for arbitrary probe additions, the [port law](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean) and recovery on attained fibres. This calculation uses the actual autonomous continuation, without a menu of external experiments. Neither the unrelated outer-layer deletion counterexample nor an average entropy bound supplies a premise here.

[Native search](search.py) uses the checked 549,248-byte 12-source kernel, the suite list and the core_compile schema. Every native result was run again with its expected SHA-256. The 90 packets include both the requests and responses in [native](native). The second compiler checked five finite problems. [Results](search.log)

* The collision tables have 240 clean rows and 72 damaged rows. Columns are the twelve individual raw slots. The target is the intrinsic active label. The search starts with an empty reading and minimizes the number of added columns. [Generation](model.py) · [Exact inputs](work/cuts.json) · [Clean](native/clean.json) · [Damaged](native/damaged.json)
* The six-state cases start from the actual reset outcomes. The successor action is the program's next update. Testing the next two possible observation columns gives a minimum of one additional column for the unmarked stream, two for the marked stream. With the entire identical triple as the reading, the supplied binary encoding of the six tags requires three bits. [Indexed](native/indexed.json) · [Unmarked](native/either.json) · [Frame](native/only-frame.json)
* [ForceGraph](native/conflicts.json) takes the six states as vertices. A pair is joined if its reset histories differ in the proved window. Propagation finds a three-symbol encoding when names are ignored and refutes three symbols for the indexed graph. The six-symbol lower bound is from all six futures being distinct. The infeasibility of three alone would not establish it.

[Native exchange replay](trace.py) recorded all six transitions, starting with one damaged neutral reference. It batches fixed-anchor evaluations and then walks every wire in dependency order, checking the guards and the answer at each gate. On the last update the original coordinates exceeded the native 127-bit coefficient limit. The final test conjugated the entire working chart by five inverse applications of T and transported every output back. The original integer-coordinate failure is recorded [here](work/trace.err). [Successful replay](trace.complete.log) · [Independent homogeneous-coordinate check](audit.py) · [Additional trials](exact.log)

The separate audit checks 8,466 exchange evaluations and 28,418 equality results, including short-circuit guards, and checks the closure of the logical cycle. Its fresh-table test starts the second half from just three values and the computed tag with the original table discarded. It enumerates all 4,096 sensor subsets in each regime. The additional tests cover both implementations and 576 relabeled outcomes, including clean controls and substitutions in all positions. The logical cycle closes while the raw port values continue changing.

## Connection to the two sessions

[Chronological ledger](../grand_synthesis/Ledger.html) · [Updated turn index](work/turns.tsv) · [Prior replay](prior.log)

The earlier handoff results separate a changing bearer from a lost distinction. [Repair retention](../../exchange-visibility/repair-retention/Results.md) puts the cost of histories under a finite-state bound. [Protected squares](../../exchange-visibility/archive-geometry/Results.md) permits a changing archive with flat loops. The [preceding study](../necessary_comparison/README.md) shows that correct motion itself can be invisible to actual comparisons. Its [long run](work/idle.log) and [local substitution](work/arrival.log) were reproduced. The present theorem follows the surviving distinction through *both* control and port dependencies. It leaves open how much any specified seven-port implementation can compress under additional constraints.

The latest [mixed-response](../../exchange-visibility/mixed-response/Results.md) and [orientation](../../exchange-visibility/orientation/Results.md) studies found that interleaving and precedence affect the response. This study supplies a dependency graph for a concrete repair. The port axiom alone does not impose that graph or an orientation. A closed walk of dependencies is a statement of logical dependence, without a claim of curvature, handedness or a gravitational source. The saved requests of the four related studies were checked against their existing receipts. The turn index is a history pass, not independent verification of every predecessor claim.

## Reproduction

Run in this folder. The short check verifies the kernel logs, independent audit and viewer. The full check adds native receipts, alternative compiler, substitution trials and prior replay.

    ./verify.sh
    ./verify.sh full

The component runs and short check were completed. The [interactive check](ui.log) covers 4,788 simulated DOM states. Its layout depicts two roles and three phases in a diagram. The distances in that drawing have no mathematical or physical meaning.
