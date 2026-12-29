# Can an expression distinguish inputs from products?

**[The boundary of the answer](Interface.md)** Obelisk can read a distinction in its syntax, types and retained derivations. The same receiving input can have either earlier origin. Even holding all upstream acts fixed, the lost association can cost a full bit per delivered item.

[Lean](Interface.lean) · [Native test](Interface.obl) · [Type distinction](TypeCheck.py) · [Output](replay.log) · [Log](../LOG.md)

**[Which positions must have been supplied?](Supply.md)** Without any economy assumption the present table determines every unavoidable group of supplies. A six-position requirement can remain hidden even after every additive equation has been used. Six is minimal, and comparison rank six is also the first failure.

[Lean proof](Supply.lean) · [Native six-way case](First.obl) · [Checks](Constraints.py)

**[Can every origin reverse?](Masks.md)** Yes, even with distinct profiles and the same initial pattern and length. Eight positions suffice, or ten with all products made directly from the supplies. Both bounds are sharp. A tree count determines every possible difference between histories and the exact number of parity bits needed to resolve it.

[Eight positions](Path.obl) · [Ten positions](Pentagon.obl) · [Checks](Masks.py)

**[Do two asymmetric pictures determine the past?](Rigid.md)** Even if every position is uniquely identifiable in each picture, all twelve origins can reverse. Both the initial and final tables are rigid. Connected examples admit exactly 36ᵏ possible starting sets with the same two endpoint tables.

[Native twelve-position example](Rigid.obl) · [Counts and checks](Rigid.py)

## Replay

With Lean 4.36.0, Python 3.12 and B built per [the evaluator instructions](../REPLAY.md), run `sh replay.sh` here. The Rust build uses the consolidated stand-in for the missing historical v8 dependency. Every native judgment is also reversed individually and must fail. TypeCheck.py separately checks that the expected ill-typed calls are rejected.
