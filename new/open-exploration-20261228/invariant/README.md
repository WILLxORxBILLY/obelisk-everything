# Which reversible actions reveal irreversible loss?

**[Start with the action test](Dual.md)** · [Proof on words in Lean](Half.lean) · [A live example](Half.obl) · [Counterexample without closure](Dual.md#removing-word-closure-breaks-the-test)

Find the words that move exactly half the distinct future states. Each can be undone by repeating it. Record which ones move the current state. This set only shrinks as a history unfolds. In the finite closed model below, the set decides everything reachable from y **exactly when** the experiment y remains distinguishable from zero throughout every run that keeps changing. Among these protected experiments the order of irreversible change is a Boolean cube. This is a test of what can happen, with no rule selecting what happens next.

The counting theorem assumes reciprocal history comparisons, silence on self-comparison, a positive answer somewhere, and actual word realization of every row XOR. The more general price theorem below needs none of those assumptions.

## What does it cost to prove a change cannot be undone?

**One number answers three questions.** It gives the minimum width of an XOR record excluding every return to an earlier state. Subtract one to get the exact number of paid binary products for a one-bit certificate. Along an entire trajectory take the **minimum** over its individual steps to get the same number for the journey. No probability, symmetry or autonomous choice law is needed.

[The reduction and proof](Price.md) · [Circuit theorem in Lean](Price.lean) · [Path law in Lean](Path.lean) · [Native example](Return.obl) · [Independent enumeration](Check.py)

The questions are about F21 future responses, with a fixed domain of continuation words. The price is for processing their readings given access to them. It does not include acquisition or certify a way to perform incompatible experiments on a single copy. For infinite futures the theorem concerns finite tests, and an explicit failure of exact return detection is included.

## How much of this can actually happen?

[Sharp examples](Sharp.md) give the exact smallest surviving set at every price, its rigidity, a minimal two-command realization and a run visiting every price. [Reciprocal systems](Reciprocal.md) realize **every finite family of nonzero binary differences**, even if comparisons are symmetric and self-comparisons silent. The first threshold has an operational meaning. Either one parity proves no return or a formal odd sum of continuations restores the old state. A rank-six example turns this sum into an actual involution by adding one command.

## What must survive continued activity?

[Activity and protection](Motion.md) assumes a finite system with reciprocal, self-silent history comparisons and every row sum available as a word. A state admits indefinite genuine changes exactly when some reversible word flips the current answer. The paper classifies every difference that stays distinguishable at all live prefixes. It also exhibits failure without closure.

## Replay

Build B per [the original replay](../REPLAY.md), put Lean 4.36.0 on PATH, then run `sh replay.sh` here. [Recorded output](replay.log) includes versions, dependencies, case counts and native collisions. The evaluator uses the consolidated stand-in for the unavailable v8 dependency. Each native verdict is reversed individually, requiring just that verdict to fail.

The Lean files check the shared-circuit width equivalence, the path law and its cost version. Half.lean checks the equivalence for word displacements, commutation, undo and permanent loss. The image-size bound, reachability reduction and classification have written proofs. [Check.py](Check.py) enumerates shared libraries and output partitions on three bits, difference families through four bits and binary deterministic systems with two commands through four states. It identifies machines related by swapping the command names or complementing the view for this last check. It works directly on raw states with equality tested by suffix readings.

[Reciprocal.py](Reciprocal.py) checks the involution, the realization for every spanning family with each choice of marked vector through dimension three and the bounded-alphabet construction through eight row bits. Rigidity, universality and minimal dimension have written proofs.

[Motion.py](Motion.py) checks the written classification against all compatible products in symplectic coordinates with a marked unit through dimension four, then against larger examples. It compares infinite activity by graph pruning with reversible answer flips and tests collision counts and protected differences.

For [Dual.md](Dual.md) the same script selects words directly by counting moved rows. It checks all ordered state pairs, the exact domain of the reachability test, the Boolean order, the witness counts, both native tables and the seven-state failure without word closure. The three native files have 26 judgments in total.
