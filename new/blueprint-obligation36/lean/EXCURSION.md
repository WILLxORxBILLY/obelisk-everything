# One active block and the excursion graph

[Excursion.lean](Excursion.lean) was checked with Lean 4.36.0 and Std. Run `lean lean/Excursion.lean` from Blueprint 36. Exit status 0. All eight printed axiom dependencies are subsets of `propext` and `Quot.sound`. There are no admitted goals.

## Contract

A placement maps each input name to a block. Every block starts at the reference value $x$. Each touch designates one name and a list of zero or more additional names. For a given all-shared trace, the required old value is the shared output of the preceding touch, or $x$ initially. The new value is arbitrary. A legal touch with additional readers leaves the value unchanged. Each touched block must actually contain the required old value. Only the block of the designated name is updated. A write of an unchanged value is a no-op.

The result applies equally to full grades, signed states, or other values if the full value is required by the interface and the declared transition is a function of those inputs. Equal partial readings alone need not imply equal values. A covert transfer to another block, a second changed name at the same step, or a requirement on a private variable omitted from the value would need a different argument. The theorem analyzes given traces. It supplies no installation or activation rule.

## Three equivalent certificates

* `preserve` and `launch` prove the exact streaming criterion. At home the monitor holds no block and every physical block contains $x$. Away from home it holds the unique block containing the current shared value. Every other block still contains $x$. Every name at a touch while away must select that active block. After a successful step the monitor becomes empty if the new value is home. Otherwise it holds the designated block.
* `compile` and `characterize` derive a graph without looking at the placement. Whenever a touch leaves a nonhome value and another touch follows, join the former designated name to every name in the latter touch. An arbitrary placement agrees for the whole trace iff it identifies the two ends of every such edge. This is equivalent to being constant on each connected component. The graph needs only the previous designated name or an empty cursor during construction.
* `excursion` proves that a legal trace beginning with a departure and ending on or before the first return agrees iff every touched name belongs to the departure block. The returning touch is included even when it restores the reference immediately. A joint unchanged read while away must also use only that block. Joint reads at home create no such constraint.

The equivalences are exact for any finite list of touches. The lists may contain repeated names and the placement need not be injective. No passage to an infinite history, probability measure, or uniform schedule is needed.
