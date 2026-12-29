# From turn expressions to actual possible products

The [updated pairwise result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce8b86edc69d2a80ccf60bfdb55d9e4f3ee621ec/framework-20261223/checks/OnlyThoseTwo.lean) reports the Dec 29 answer “Yes, only those two”. Its `every_other` uses four premises. Permission depends on the pair alone, reads meanings, is invariant under shared turns and allows a positive act somewhere. `Later` retains earlier operands and adds a construction once when both operands are present, positive, permitted and their ordered construction has not been made yet. `nothing_withheld` allows two makeable operands to be used together. We use those conditions explicitly.

[Realize.lean](Realize.lean) gives the following bridge. Interpret a word recursively. At a positive step use the ordered product of the current expression and the indicated actor. At a silent step keep the current expression. No silent product is made. Induction gives exactly the value of the original F18 word (`follows`), and whenever the initial operands are makeable this construction is makeable (`available`).

An initial record is called sound here when each already listed compound has a positive top comparison. This holds for a list of starts and is preserved by every allowed extension. With this condition, the specific final product of the resulting expression with the reader is makeable **if and only if** the word answers one (`last`). With inputs present the same equivalence holds after **every finite continuation** (`persists`). No ordering of earlier acts removes the possibility. The exact final construction in this argument can depend on where the silent steps occurred.

This proves availability in the cited accumulating record semantics. An allowed pair can still be put off for arbitrarily long (`can_be_put_off`). No clock, fairness, persistent private memory, copying operation, chosen query or method to infer a negative from waiting has been derived. The [two-sided interface](PORT.md) has different retention assumptions.

## New source comparison

The [branch snapshot](BRANCHES.tsv) includes these advances since the earlier geometry study.

* [Step 122](https://github.com/WILLxORxBILLY/obelisk-everything/blob/afe4b8c37c7a3522c809134eec219d0a30bb49bb/framework-20261223/checks/TwoIsForced.lean) concerns views satisfying carrying conditions. [The Ellis correction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce8b86edc69d2a80ccf60bfdb55d9e4f3ee621ec/framework-20261223/checks/EllisBranch.lean) excludes a branching pattern with distinguishable arms for pair starts. We make no carrying assumption and use the updated law theorem separately above.
* [Curie's principle](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ceaebefbe8a99f9f3013ebcf4fa5684b1e24641/deep-pass-20261222/open-questions/CURIE.md) studies equivariant evolution of records. A word with a permutation-invariant answer can still have ordered roles in its syntax. Our result does not choose an order.
* [The Turok tests](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0af9f158d68468cf753e7f4f0c055a3828f80c97/framework-20261223/checks/turok/obl/Block_1_Tests.obl) concern length-48 patterns.

[OnlyThoseTwo.lean](OnlyThoseTwo.lean) is a local Lean 4.36 port of the above core 4.15 file. The [runner](verify.py) reverses two deprecated conditional lemma renamings and the removal of two explicit placeholders from five uses of `List.mem_cons_self` and checks the original SHA-256 digest. There are no other changes. [Replay](logs/realize.txt).
