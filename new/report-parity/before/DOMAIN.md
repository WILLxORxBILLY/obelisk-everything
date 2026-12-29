# What the permission to form a tree can tell apart

Take a symmetric, self-silent Boolean comparison table with at least one positive pair. Keep the original names. A leaf is legal. An ordered node is legal exactly when its children are legal and their comparison gives one. A context is an ordered tree with any number of leaves marked as holes. Put the same tree in every hole.

**Two legal trees give the same permission in every context exactly when their rows against the original names agree.** No final output value is needed. In fact a single additional node with an original leaf on the right witnesses any difference.

[Domain.lean](Domain.lean) proves this for any starting set. In `permission_iff`, the context pairing the hole with $a$ is legal precisely when the row answers one at $a$. In the opposite direction, `substitution` propagates equal rows and matching legality simultaneously. At each node the two child rows determine the comparison by [the original pairing laws][terms]. XOR then determines the parent row. Repeated holes cause no problem.

Legality of the fillings matters. A tree with an illegal subtree stays illegal in every context containing the hole. This criterion concerns permission to construct an ordered term, without a schedule, a rule for choosing among firings or an assumption that the history is discarded.

## Which identifications can support this calculation?

Let $r$ assign a value to every tree. An implementation takes the two values at the children, decides permission for every pair of legal children and computes the parent's value on each permitted ordered pair. It has no obligation to give a prescribed value on a blocked product.

The following criteria are equivalent by `kernel_iff` and `context_iff`.

1. Such a Boolean test and ordered operation exist.
2. Equal readings of legal trees imply equal seed rows. Whenever two legal products have equal corresponding child readings, their product readings agree.
3. Substituting between legal trees with equal readings anywhere in a context preserves legality and, when legal, the reading of the whole context.

For sufficiency, choose a legal representative of each attained value and evaluate the test and operation on representatives. The two conditions in (2) make the prescribed results independent of that choice. One old leaf supplies a default on unused values. This is an existence argument using classical choice. It gives no complexity bound. The row itself satisfies (2) by `row_implements`. Thus it is the coarsest identification on legal terms compatible with this task. Finer history readings remain possible, as in [the tree study](HISTORY.md).

## What changes if a new probe is allowed?

Consider every one-point extension preserving the old table. Each choice of column $d$ on the old names gives such an extension via [Future.add][future]. `old_legal` proves that lifting an old tree preserves and reflects legality. Now the context joining the lifted tree to the fresh name tests the XOR of $d$ over its leaves.

By `extensions_iff`, permissions in all these extended contexts coincide exactly when those XOR evaluations agree for every column. Testing one name at a time reads the parity of its multiplicity. Conversely the parity mask determines every evaluation. `mask_iff` uses the archived finite theorem. `mask_any` also allows infinitely many starting names, because only the finitely many leaves of the two expressions can affect the answer. Both parity statements use decidable equality on names to write the singleton tests.

In [the native example](native/README.md), A and C start with identical rows. A single added probe positive only on C distinguishes them. A fresh probe cannot distinguish $A*B$ from $B*A$ by permission because the two masks always agree. Quantifying over extensions is a separate question from asking what the fixed table already tests.

## Verification

[Lean 4.36.0 log](logs/Domain.log) with nine axiom reports. Only the standard dependencies `propext`, `Classical.choice` and `Quot.sound` occur. With `LEAN_PATH` pointing at the isolated compiled [Uniform](Uniform.lean) and its dependencies, run

```sh
lean -j2 -DwarningAsError=true Domain.lean | diff -u logs/Domain.log -
```

[terms]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b7c4890c1de73a62151aab075171b43f7ec2f68/3-studies/otherness/Otherness-Discoveries-2006/input/Future/Terms.lean
[future]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b7c4890c1de73a62151aab075171b43f7ec2f68/3-studies/otherness/Otherness-Discoveries-2006/input/Future/Future.lean
