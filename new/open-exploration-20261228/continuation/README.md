# Can the distinction between life and inactivity compel another act?

**No.** A true answer to “Can I keep changing?” is compatible with this being the last actual event. Even if we require the expression to take a step whenever it can, a permitted step may remove its last possibility of changing. In a four-state example the expression checks its own capacity, gets a positive answer and restores its starting state. From that identical past it can alternate forever or reach permanent rest in two changes.

**[Main theorem and proof](End.md).** Assume the same words are available everywhere, states are identified by future answers, comparison is reciprocal, and self-comparison is silent. Whenever some histories admit indefinite genuine change and others do not, the same actual word can end activity from any state. Even excluding voluntary stops at live states leaves a finite maximal future after every live prefix. A direct one-word reading of the live bit always destroys that capacity. A reversible comparison of two readings can preserve it.

[Lean proof](End.lean) · [Four-state native test](Fork.obl) · [Output](replay.log) · [Earlier result on inevitable local effects](../generation/Local.md) · [Research log](../LOG.md)

**[When can there be an exact self-test?](Monitor.md)** An exact direct test in an extension preserving old activity is possible precisely when the table of future activity cannot itself keep changing forever. A twelve-state system computes the answer by XOR but rules out every such direct test. The same study distinguishes diagnosing capacity from predicting the actual outcome.

[Lean obstruction](Monitor.lean) · [Finite checks](Check.py) · [Output](replay.log)

**[Exactly which restrictions would suffice?](Guards.md)** No direct word can report the availability of even one more change in a nontrivial shared-word model. Under maximality the least restriction enforcing indefinite activity can require different choices at different states. Even a positive-comparison restriction can permit a last positive act.

[Lean proof for arbitrary relations](Now.lean) · [Menu checks](Guards.py)

**[The exact cost of self-diagnosis](Cost.md)** In finite XOR-closed systems it can take fewer readings to decide whether activity can continue forever than whether one more change is possible. With restoration the latter may even be impossible. Only the four-state example allows one linear reading of indefinite capacity.

[Two-component native test](Two.obl) · [Finite checks](Cost.py)

**[When a test creates the activity it reports](Feedback.md)** The self-consistency problem for one executable turn has an exact solution by closing the old live set under products and factors. Five states suffice for two different answers. Even a unique answer with an existing operation permits a last act.

[Finite checks](Feedback.py)

## Replay

From this directory run `sh replay.sh` with Lean 4.36.0, Python 3.12 and B built per [the original instructions](../REPLAY.md). The evaluator uses the consolidated stand-in for the unavailable original v8 dependency. Each native judgment is reversed separately. End.lean checks the abstract proofs on a row multiplication with associativity, separation, cyclic comparison and self-silence. The four-state minimum and interpretation of the two histories have written proofs.
