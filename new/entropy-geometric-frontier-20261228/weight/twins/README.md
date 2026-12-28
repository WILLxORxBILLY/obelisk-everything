# Which turns can exchange retained items?

[Proof](Twins.lean) · [Replay](replay.sh) · [Log](lean.log)

Take distinct profiles $r_i$ in the binary comparison space. Write $D(i,j)=B(r_i,r_j)$ as in [F2](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md), [F7](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F7/text.md) and [F8](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). Test [F18](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) turns as possible continuations. A **total** turn must map every retained item back into the retained set. Assume distinct unordered pairs of different items have distinct sums. This excludes four different profiles summing to zero and follows from affine independence.

**Theorem.** A total turn sends $i$ to a different $j$ exactly when its actor is $r_i+r_j$ and $i,j$ are true twins in the comparison graph. This means they compare positively to each other and agree against every other item. The turn swaps precisely these two.

Indeed $r_i+a=r_j$ forces the actor, and $B(a,r_i)=1$ forces positivity. If a third item moved, the sum of that item and its destination would also be $a$, contradicting uniqueness. The actor must therefore pair to zero with every other item. Conversely agreement away from the pair gives that silence, and the two endpoints exchange. This converse works even without uniqueness.

True twins have equal closed neighborhoods. Equality persists along every path. Thus if the menu of total single turns connects all items, every two distinct items must compare positively. This conclusion allows **any** actor menu. Conversely, with that complete comparison and all pair sums available, every transposition is a single turn. The argument permits any cardinality and imposes no measure.

For example, if one makes the $n$ retained items themselves elementary and takes $D(i,j)=[i\ne j]$, then $r_i+r_j$ is the indicator of the two positions $i,j$ in the row space of the table. These sums are unique. The rank is $n$ for even $n$ and $n-1$ for odd $n$, since any kernel vector must be constant and the all-ones vector vanishes under the matrix precisely for odd $n$. This example is a choice of comparison. Declaring the items to be histories or retained contexts gives different experiments. Neither a menu nor weight invariance follows from [F19](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) or [F22](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md).

**Scope.** The Lean results from `classify` through `complete_of_connected` require unique sums. Their paths allow only turns individually preserving the retained set. They leave open partial moves, words with inadmissible intermediate items and other encodings. The rank computation above is a written argument. For the eight visible sign triples in their ordinary linear representation, several pairs have the same sum. The uniqueness hypothesis needs checking whenever a representation changes.

Run `MATHLIB=/absolute/path/to/mathlib bash replay.sh` in this directory with the [pinned toolchain](../../Verification.md#reproduce). Eight dependency reports appear in the log.
