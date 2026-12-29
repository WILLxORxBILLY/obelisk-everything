# A single shared act is the exact boundary for inevitable disclosure

Compare two assignments to the same positions in a fixed frame. Use the positive construction histories of [the earlier proof](TOGETHER.md). The four [framework premises](FAIR.md) give unrestricted permission at positive pairs. For start items indexed by distinct positions, these statements are equivalent.

1. The two assignments admit even one common act.
2. They admit a common infinite history of new constructions.

The forward implication in [Boundary.lean](Boundary.lean) uses `Together.synchronize`. For the converse, at the first step both projections must have added the product of corresponding operands. This forces both comparisons to be positive (`shared`, `common_iff`). Further, **every nonempty common finite prefix can be continued in common forever**. Its last two operands remain available, so the theorem applies again to the resulting records (`forever`). Every next construction in the shared continuation is fresh. A previously used ordered pair never needs to be performed twice.

There is no need to know the future to explain the source of indefinite ambiguity. If $a,b$ met on both sides, $[a,b]$ meets $b$ on both sides. The sequence $a,[a,b],[[a,b],b],\ldots$ can renew this possibility forever. The [ten-position result](TEN.md) allows much more activity in the same common history.

## All possible starting assignments of a given size

Suppose one wants the occurrences themselves to determine a bit in every infinite run, on a family of input assignments with a common set of labelled positions. Take only inputs with a positive edge, so each admits infinite runs. For each answer take the union of the position pairs that could fire first under that answer.

* If the two unions are disjoint, the first performed act determines the answer.
* If they intersect, two opposite assignments support a common infinite history. Even waiting forever cannot guarantee recovery from the acts alone.

This is a criterion for recovery from the full role transcript. The family statement is the direct set argument above. In particular, if either assignment can be reordered freely without changing its answer, one of its positive pairs can be moved to match a positive pair of an opposite assignment. Hence no nonconstant permutation-invariant bit on such a family is guaranteed to emerge in every history. This includes the two values of the intrinsic bit on five connected positions.

## What the transcript retains

`roles` in [Boundary.lean](Boundary.lean) replaces the initial values with a single symbol, keeping every position tag. `transcript` keeps the entire ordered list of trees at every finite stage. `same_record` proves that these infinite transcripts coincide after relabelling values. `Ten.no_reader` proves that every Boolean reader of the transcript fails on at least one side of the [ten-position example](TEN.md), even under the extensive participation specified there.

If the initial comparison table is supplied in the record, the two records differ before the first act. If instead the system is taken to include **every possible construction**, the [positive certificate](../access/POSITIVE.md) is already present in that closure. Neither case implies that a particular act occurs in every admissible history. No rule selecting which enabled pair comes next, and no identification of potential acts with performed acts, has been used.
