# Do internal dependencies require an expression to protect its capacity for further distinction?

**No in general.** There are closed systems where every step obeys all the defining equations, maintains every operating permission it needs and can be undone exactly, yet every step loses a distinction between two possible experiments. We can even make the two experiments end in literally identical configurations after the step.

**[Exact positive criterion](Context.md)** For finite states and total commands, preservation at every step requires and suffices that each command permute the states and the result of a fragment determine its action on every reachable input. [Lean](Context.lean) · [Native separation](Reuse.obl) · [Memory cost](Cost.md)

**[One protected crossing costs unbounded extra memory](Phases.md)** The previous crossing example admits a reversible escape under the contextual record. A fixed number of extra bits cannot suffice. [Lean](Phases.lean)

**[Internal permissions](Guards.md)** For positive ordered turns among the expression's own factors, preservation holds exactly when the actor has one neighbor. [Lean](Guards.lean) · [Witness lengths](Length.md)

**[Only three factors](Three.md)** Every legal adjacent crossing maintains the composite transformation, permits continued operation and sacrifices a distinction. [Native counterexample](Three.obl)

**[Two mutually acting triples](Frames.md)** Six live slots, each the disagreement of two others. [Actual turns](Frames.obl) · [Checks](Frames.py)

## The implication being tested

For a present state x let x·u be the result of an admitted word u. Compare endpoints by [F21 and F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md). Write p ≃ q if they have identical answers to all future experiments, including the empty one. Include which future requests are legal if these are part of the operation. [D4](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md) then poses the following question for a step x → y.

    For all words u,v legal at both starts,
    does y·u ≃ y·v imply x·u ≃ x·v?

Equivalently, can every pair of words previously separable by some further experiment still be separated by some further experiment? The separating experiment can change. This is the same [capacity](../capacity/Crossing.md) as before. The guard and crossing witnesses use common positive words, so they also apply if illegality is itself given a separate answer.

Internal dependencies can mean simultaneous equations, comparisons needed to authorize moves, or the need to update the expression from its own record. We test all three. In particular, valid reuse demands that equal records have equal permissions and update to equal records under the same request. This propagates equality **forward** when the same suffix is attached. Capacity asks us to **cancel a prefix** from equality. Correct current updates supply no such cancellation in general.

No termination, action selection or global duty of preservation is postulated. [F12](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) separates required outcomes from allowed acts. [D6](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md) explicitly distinguishes availability from execution. An actual controller that needs a particular historical distinction must keep enough information for it. The issue is whether that extends to *every* distinction between possible experiments without imposing that task separately.

Base d92abba426b55635cc47e15e88d22c280556e9bf. New research branch codex/open-exploration-20261228-0df33de0.

## Replay

Export B as in [REPLAY](../REPLAY.md) and run `sh replay.sh` here. [Local output](replay.log), exit 0. Lean 4.36.0, Python 3.12.14. The new proofs use only the standard axioms reported in the log. No proof holes. The evaluator uses the consolidated v8 stand-in. All 21 judgments passed and each individual reversal failed. The archives are used for source definitions and previous results, without assuming they were rebuilt by this replay.
