# Exactly sixteen ways to read the pair under right carrying

Keep only the part generated from the two ordered seeds. Identify readings when they give the same equality relation on legal trees. Equivalently one can rename the reached states, preserving the starts, meanings and all active products. Values of the operation on inactive pairs never enter.

**Four independent yes-or-no choices classify all right-carrying readings.** Keep the meaning. Optionally keep each of

* the sign $S$,
* which seed stands first $F$,
* a marker $U$ for the single leaf $x$,
* a marker $V$ for the single leaf $y$.

The markers are false at every made node. Each retained bit is read from the existing record. Dropping a bit has no effect on the update of any other bit, so each choice defines a quotient respecting the active operation. It inherits right carrying from the [fourteen-state reading](UNIVERSAL.md). The number of states is $3\cdot2^{S+F}+U+V$ with the letters here indicating which fields are kept. All 16 choices have different equality patterns on [four explicit comparisons](native/FLAGS.md). The refinement order is inclusion of the retained fields.

## Why no other identifications are possible

Use the legal representatives of the fourteen tags. Suppose two tags $a,b$ receive the same answer. Their meanings necessarily agree.

* **Sign.** If the signs differ, use the tags as second inputs with a common first input of another meaning. The two outputs have equal readings and opposite signs, with the same freely chosen first leaf. This works at both other meanings. Repeat once to reach the original meaning. Thus the entire sign distinction disappears on products.
* **First leaf.** If the first leaves differ, compare $a*(w*b)$ and $b*(w*a)$ with $w$ of another meaning. The signs agree because the orientation bits cancel. Varying the sign of $w$ gives either sign and repeating covers all meanings. Thus the entire first-leaf distinction disappears on products. See [the one-test theorem](UPGRADE.md).
* **Seeds.** Replace any seed in the collision by its made twin with exactly the same meaning, sign and first leaf. The two resulting made tags agree in the reading by the first two arguments. Two distinct seeds cannot collide. Hence any seed identified with any product must already be identified with its own twin.

Conversely two tags with the same meaning that differ only in discarded fields must agree. Replace a merged seed by its twin, then change the sign and first leaf separately as needed. [Quotients.all_trees](Quotients.lean) proves this equivalence on all legal inputs using just the four representative equalities. No distinctness of the six signed labels in the tested reading is presumed.

## Consequences

* Left carrying is exactly $F=0$. If it fails, the first leaf is recoverable from every answer. The other three bits can be chosen freely.
* Recovering the second maker from first and product requires $F=U=V=0$. Any retained one of those fields separates possible second inputs whose distinction is erased at a product with the same first input. Conversely the meaning and any retained sign can be recovered.
* Recovering the first maker from second and product requires $U=V=0$, since a first leaf is transmitted from the first maker. These conditions are also sufficient.
* Distinguishing every active reversal requires $S=1$. With $S=0$, take two made inputs with the same first leaf and different meanings. With $S=1$, swapping an active pair toggles the sign.

Consequently six reached values alone need not give the quaternionic table. Keeping only the first leaf also gives six. Its second maker can be lost and its left turn fails. With second recovery and order distinction, right carrying selects exactly the signed six. The original framework leaves the carrying premise open.

The [native study](native/FLAGS.md) gives the realization and state counts. The equivalence and the propagation arguments are in [Lean 4.15](Quotients.lean). The case distinctions for recovery and order above are direct deductions from the classification.
