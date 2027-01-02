# What must survive the next overlap?

17 December 2026 · [Lean proof](Continuation.lean) · [Exhaustive check](continuation.py) · [Results](continuation-finite.log) · [Original geometry](Orientation.html)

## Why this thread

I screened recent turns from 26 other Codex threads listed from December 13–17 Chicago time, plus the [December 16 synthesis](../../obelisk-v7/research/v7/convergence/README.md). This was a targeted review of recent replies and local artifacts. It did not replay every proof or read every historical turn. The most consequential connections were these.

- [Reusable composition](codex://threads/01a2677b-b45f-7851-b9ee-fe721d2c3d28) and its [congruence criterion](../memory-from-composition/core.md) give a way to test whether equal observations can safely be merged.
- [Profile erasure](codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca) gives the empty record and a triangle as distinct descriptions with equal current profile.
- [Question histories](../forcing/question-histories/README.md) cancel duplicate terms under disagreement. [The fourth profile](../minimum-recovery/lifting/README.md) identifies XOR on the completed comparison space. Neither establishes how two sets of constituents must merge.
- [Clock-free recovery](../clock-free/README.md) identifies neighborhoods up to reversal. [The fifth state](../persistence-from-otherness/README.md) makes persistence conditional on a minimum realization for specific experiments. Neither supplies an intrinsic arrow.
- [Future closure](../universal-record/README.md) treats arbitrary additions in a different problem with dimension cost as readout. Here we can restrict the additions to two internally symmetric configurations.

## The two-triangle test

Write s(S) for the sum of distinct vectors in a finite set S of nonzero elements. Suppose the menu contains two sets A,D meeting only at x, for every x. An exact reusable record must give the vector sum now and under the allowed set unions. Inclusion-exclusion applied to S∪A and S∪D gives

    s(S∪A∪D) + s(S∪{x}) = s(S∪A) + s(S∪D).

Thus the three continuation answers determine the answer for adjoining x alone, even though singleton additions need not be available. That answer equals s(S) exactly when x belongs to S. Repeat as a mathematical test for each x. Equality of all answers forces equality of sets. This proof works in any abelian group with the stated cover. Lean checks it in twoEnough. It is a statement about alternative continuations of a common input, without a requirement that one trajectory visits all alternatives.

In a finite nondegenerate binary alternating space of dimension d≥4, a nonzero x has 2^(d−1) positive partners. Translation by x pairs these into 2^(d−2) canonical triangles through x. Two distinct ones meet only there. This count is a written argument. The plane has just one triangle and fails the cover condition.

Two additions are necessary in the worst case. Empty and full nonzero supports both sum to zero, since each coordinate is one an even number of times. A single triangle sums to zero and leaves both answers equal. Two triangles meeting at x give x on the empty support and zero on the full one. Both supports are reachable as triangle unions if the empty start is allowed. Even the predicate “is the sum zero?” separates these two cases. Full reconstruction above uses vector answers and distinguishes the available contexts.

| Depth allowed | Distinct contexts | Classes on all subsets | Classes on triangle unions |
|---|---:|---:|---:|
| 0 | 1 | 16 | 16 |
| 1 | 21 | 16,384 | 5,989 |
| 2 | 211 | 32,768 | 6,115 |

The table exhausts the 15 nonzero four-bit vectors. The 6,115 reachable supports need 13 fixed-length bits in the worst case, compared with 15 bits for arbitrary supports. For all supports in dimension d the same reasoning gives 2^d−1 bits. These numbers price exact reusable summaries for this menu. They establish no intrinsic capacity limit or physical storage law.

## The assumption to attack

Change the merge to symmetric difference. Every triangle has zero sum, so every sequence of additions preserves the sum. A four-bit sum now suffices on arbitrary four-bit supports, and the empty start has one observable continuation class. Both rules are associative, commutative, equivariant, agree on disjoint inputs and have the empty set as identity. They differ on duplicate constituents. In particular a rule derived solely on disjoint inputs cannot decide the matter.

Test the premise that the same constituent appearing in two expressions denotes one persisting object. First hold the primitive comparison language fixed and ask which tests can detect the difference between one shared occurrence and two matching copies. If all contexts factor through XOR profiles, the distinction is inaccessible. An overlap-sensitive context needs an independently justified operation. The next useful result is an exact characterization of those operations, with one test that separates the rival interpretations or a proof that the permitted language cannot.

## Verification

Run bash verify-continuation.sh in this directory using the environment in README.md. Run python3 continuation.py with the sibling Obelisk Core installed. Python enumerates all support signatures. Core checks the two-world empty/full collision at depths zero and one and recovery at two, using interned signatures. It does not enumerate the table independently.
