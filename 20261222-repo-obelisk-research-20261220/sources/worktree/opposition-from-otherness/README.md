# When changing the probe breaks opposition

[Rotate the comparison tetrahedron](atlas.html) · [Lean](Triangle.lean) · [Finite checks](check.py) · [Results](check.log)

**The distinction to keep straight.** Two unlike marks remain interchangeable. The symmetry that fails is a pairing of their *comparison records* into opposites, consistent across changes of role. This is a structural result about what can be distinguished. It does not assert that an operation runs or that a third primitive mark materializes.

## The Two Names Theorem

On a single unlike pair with silent self-comparisons, exchanging the two names preserves the entire relation. The two rows are distinct. Even full row separation therefore fails to force a choice between the names. In fact on arbitrarily many raw positions every permutation of positions commutes with simultaneously reversing the two names. This is a countermodel to unconditional symmetry breaking on raw assignments.

## The Shared Probe Theorem

Restrict any symmetric, diagonally silent Boolean relation to a positive pair. Call the marks A and B. On that pair the comparison is ordinary inequality. Allow three labelled occurrences, with repetitions, and ask only whether the first and second differ. Require an exact record that can still answer that question after cycling the roles of the occurrences. These are the minimal data for two distinct pair questions sharing a position. No time, arithmetic on the answers, composition gate or preferred name is supplied.

Write the two answers as r(x,y,z) = ([x≠y],[y≠z]). The second must be recoverable by changing roles once. The complete possibilities are

| Raw assignments differing only by exchange of names | r | After (x,y,z) becomes (y,z,x) | All three answers xy, yz, zx |
|---|---|---|---|
| AAA, BBB | 00 | 00 | 000 |
| AAB, BBA | 01 | 11 | 011 |
| ABA, BAB | 11 | 10 | 110 |
| ABB, BAA | 10 | 01 | 101 |

Every exact record distinguishes these four cases, because the original question and one role change recover both bits. Conversely those two answers identify the triple up to exchanging A and B. Thus the minimum is exactly four records. For a record blind to the names themselves there are exactly four reachable values, even without a minimization requirement.

The third answer in this table is a deduction. When the first two answers agree, the outer marks are equal. When they differ, the outer marks differ. Only now can the induced role change be written as (u,v) ↦ (v,u XOR v). The earlier [one-bit composition study](../minimum-recovery/composition/README.md) treats the general endpoint problem. Here we restrict to a single positive edge and prove the consequences for oppositions.

## The Unpairable Records Theorem

The role change fixes agreement and cycles the three ways to single out a position. An opposition J is a fixed-point-free involution on records. If J commuted with the role change, it would send the sole fixed point to another fixed point. This is impossible. In fact every commuting map fixes agreement.

This excludes **every possible encoding into opposite pairs**, including the three possible matchings of four records. A single change of coordinates on a two-bit display cannot repair it. On raw triples the very same rotation preserves all four complement pairs, as verified in Lean.

Two positions have only agreement and disagreement, both fixed by every role permutation. They admit an opposition. Three positions are minimal. Holding the middle probe permanently fixed still allows exchanging the two outer positions, which acts by swapping the answer bits and preserves their complement. Access to different roles matters.

## The Equal Pair Theorem

There is a direct comparison between these records using just the original question. For a nonconstant triple p, find its unique pair of equal positions. Ask whether those two positions differ in another triple x. A constant triple selects no pair and is assigned the silent test. Equivalently, exchange that equal pair in x and test whether x's record changed. The constant controller leaves x alone.

This gives a symmetric table with a silent diagonal. The answer is one exactly when p and x are different nonconstant records. Each of the three nonconstant records is therefore active and distinct. There is no preference between them. Among symmetric silent-diagonal tests that keep agreement silent, respect position renaming, and are positive somewhere, this test is unique because the three unordered pairs of different nonconstant records form one orbit.

The exchange also acts exactly as the previous flip. If x and p interact, it returns the remaining active record. Otherwise it fixes x. In the two-bit coordinates, the interacting result is coordinatewise disagreement. Lean verifies both this identity and the response law of the resulting coordinatewise join. The join is a derived operation on records. Physical availability as an instruction on the original two marks does not follow.

## The Invariant Cut Theorem

Let m ≥ 2 positions be filled from the two marks. Keep their complete equality pattern and forget the labels of the two sides. The records are unordered bipartitions allowing the empty side. Let H be any group of allowed changes of position.

**An opposition commuting with all of H exists exactly when H preserves some nontrivial unordered bipartition.**

Necessity follows by applying the opposition to the all-equal record, which is fixed by H. Conversely choose one side C of a preserved split and exchange A and B in precisely those positions. Choosing the other side gives the same record up to global reversal. The operation is well-defined, involutive, and fixed-point-free because C is nonempty and proper. It commutes on records with every allowed permutation since each takes C to C or its complement.

Equivalently, opposition fails precisely when H is transitive on the positions and has no invariant partition into two nonempty blocks. If H is intransitive, any nontrivial orbit gives a fixed split. With all permutations available and m ≥ 3 no split survives. Indeed switching an element on each side disrupts the split and leaves at least one position unchanged, so it cannot exchange the sides wholesale.

## The Odd Cycle Theorem

One role permutation moves an odd number of records exactly when it is a single cycle of odd length on all m positions.

For a permutation with k cycles, the records fixed by preserving each side number 2^(k−1), since each side is a union of cycles. A fixed record may also exchange sides. That happens precisely when all cycles are even, in which case alternating each cycle adds another 2^(k−1) fixed records. The total record count 2^(m−1) is even, so odd motion occurs exactly when k=1 and m is odd.

For even m ≥ 4 the full group destroys every opposition even though no individual position permutation moves an odd number of records. This does not contradict the [Odd Motion Theorem](../third-from-otherness/README.md), which used expression banks closed under substitution, copying and selection. Bare permutations of a fixed set of positions have fewer operations.

## The Comparison Graph Theorem

Choose which pairs of positions may be queried. If the resulting graph has k connected components on m positions, the distinguishable answer patterns number 2^(m−k). Each component can reverse its labels independently without changing an answer, and agreement along edges propagates that freedom throughout a component. A spanning tree is sufficient and minimal for complete records.

An answer pattern and its bitwise complement are both realizable precisely when the graph is bipartite. Indeed the positions where the two realizations differ must contain exactly one endpoint of every edge. Conversely flipping such a side reverses every answer. A tree always allows this. One extra edge closing an odd cycle forbids it. With three positions the missing edge need not be measured separately since the other two determine it.

This distinguishes coordinatewise reversal of measured answers from an arbitrary opposition commuting with a group of role changes. The triangle exhibits both obstructions. The extra measurement here is distinct from the extra flip needed to generate a larger transformation group.

## Scope and replay

Run `lean Triangle.lean` and `python3 check.py` here. Lean verifies the minimal observation implication for arbitrary record types, the exact anonymous quotient, the raw and induced symmetries, the obstruction for arbitrary commuting maps, and the equal-pair action. The general group and graph proofs are handwritten. The checker tests all role subgroups on two through four slots against all possible record matchings, and all individual permutations through seven slots. The diagram uses the three literal pair answers as Euclidean coordinates for display only. No priority claim is made.
