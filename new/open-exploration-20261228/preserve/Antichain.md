# Every addition in the majority model loses and gains a distinction

[Lean proof](Antichain.lean) · [Finite table](Change.obl) · [Earlier reachability result](../occurrence/Majority.md)

In the pending F22Enacted formulation every positive act adds a product and keeps the old population. The view is the entire strict-majority display as a function of the probe. The same positive acts are available at every point. The starting things are always present.

There are three different questions here.

1. Can I still realize each previously attainable display by *some* further sequence? Yes exactly when the new product was made before, by [Persistence.recover](../occurrence/Majority.lean).
2. Can the joint display *right now* stay exactly the same? Yes, for instance when repeating the very first product.
3. Do all pairs of continuations that used to give different displays still give different displays? **Never for a positive addition, even a repeat.** Some previously identical replies also become different.

The apparent tension is resolved by keeping the test cases fixed in question 3. The statement applies to any nonempty block of positive acts. More generally, the partitions of continuation words by answer for any two distinct predictive states are **incomparable** under refinement. This is the antichain assertion.

## Proof with explicit witnesses

At a nonzero probe y, write m for the excess of positive over negative votes after history h. The starting population ties. A product other to y adds 1. Producing y itself subtracts 1. Both are available. Thus for each integer j choose a continuation s shifting m by exactly j. The effect of s is additive, independent of the starting history.

The [original batch by y](../../../framework-20261223/checks/pending/F22Enacted.lean) raises that margin by a fixed positive integer D and leaves all other nonzero margins unchanged. Zero is always a no. Compare the two continuations **s** and **s followed by this batch**. The entire displays differ iff

    m + j ≤ 0 < m + j + D,
    equivalently 1 − D − m ≤ j ≤ −m.

That interval contains exactly D integers whatever the old margin. If a second history preserves all the old distinctions, its interval contains the first. They must be identical, hence the two margins agree. Apply this at every probe. Equal margins give equal responses to all continuations by additivity. Conversely for different margins the two intervals each contain an integer missing from the other. For m < m′ take j = −m to witness a distinction only at m, and j = 1−D−m′ for a distinction only at m′.

A nonempty positive block has strictly positive margin at some probe when run from birth by the [occurrence detector](../occurrence/Majority.lean). Adding that block to any history changes at least that margin. So the construction always gives witnesses in both directions. No later positive block can restore the previous predictive state.

## One act, in full

Use the one-pair model with nonzero products 1,2,3. Different nonzero points compare positively. Start after producing 1, then repeat 1. The current yes set {2,3} and every attainable display survive. The rows name future product lists, each realizable by the same acting pairs from either population.

| Continuation | Yes before repeating 1 | Yes after repeating 1 |
|---|---|---|
| Empty | 2,3 | 2,3 |
| 2 | 3 | 2,3 |
| 2,1,3 | 2,3 | 2,3 |
| 2,2,2 | 1,3 | 1,3 |
| 2,2,2,1,3 | 1,3 | 1,2,3 |

Rows 2 and 3 merge. Rows 4 and 5 split. So the [unique safe product](../progress/Learning.md) for the attainable-display requirement fails the stronger fixed-continuation test. If that stronger requirement were enforced, this model could take no positive step. Compulsory motion and preservation would be incompatible here.

## Verification

Run `L=/absolute/path/to/lean-4.15.0/bin/lean sh antichain.sh` here. It builds the unmodified F22Enacted blob bff91d31f9fd40ac27dfc7fda1596f596dc08e08 from the consolidated base, then the previous Majority file and this proof. Local exit 0. In Lean 4.15.0, Antichain.identical and Antichain.loss_gain report propext, Classical.choice and Quot.sound. No proof holes or added axioms.

[change.py](change.py) regenerates the finite table by direct vote counts using bit y−1 for probe y. It also checks both directions for every pair of distinct product histograms through length eight on one pair, 27,060 directed witnesses. The native evaluator accepted four judgments on this table and rejected all four individual reversals. Included in [check.sh](check.sh) with the same stand-in build as [Turns](Turns.md).
