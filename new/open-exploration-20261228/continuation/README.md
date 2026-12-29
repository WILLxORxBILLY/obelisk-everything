# Can the distinction between life and inactivity compel another act?

**[Main theorem and proof](End.md).** Whenever some histories admit indefinite genuine change and others do not, the same actual word can end activity from any state. Even excluding voluntary stops at live states leaves a finite maximal future after every live prefix. A direct one-word reading of the live bit always destroys that capacity. A reversible comparison of two readings can preserve it.

[Lean proof](End.lean) · [Four-state native test](Fork.obl) · [Output](replay.log) · [Earlier result on inevitable local effects](../generation/Local.md) · [Research log](../LOG.md)

**[When can there be an exact self-test?](Monitor.md)** An exact direct test in an extension preserving old activity is possible precisely when the table of future activity cannot itself keep changing forever. A twelve-state system computes the answer by XOR but rules out every such direct test. The same study distinguishes diagnosing capacity from predicting the actual outcome.

[Lean obstruction](Monitor.lean) · [Finite checks](Check.py) · [Output](replay.log)

## Replay

From this directory run `sh replay.sh` with Lean 4.36.0, Python 3.12 and B built per [the original instructions](../REPLAY.md). The evaluator uses the consolidated stand-in for the unavailable original v8 dependency. Each native judgment is reversed separately. End.lean checks the abstract proofs on a row multiplication with associativity, separation, cyclic comparison and self-silence. The four-state minimum and interpretation of the two histories have written proofs.
