# Identifying every item still does not identify its origin

[Native histories](Rigid.obl) · [Finite proofs and checks](Rigid.py) · [Output](replay.log) · [Other sharp minima](Masks.md)

Imagine having a complete picture both before and after production. Each picture is so asymmetric that its comparisons uniquely identify every position in it. Can the two pictures tell us which later positions are the earlier ones?

**No.** There are two such pictures for which every answer can reverse at once. The six starting positions are recognizable individually, and so are the twelve final ones. There are exactly 68 possible ways the first positions can sit inside the last. They include two disjoint starts. This is the smallest nonempty complete reversal with a rigid initial table and a rigid final table.

More generally, for every k ≥ 7 there are connected, rigid initial and final comparison tables on 6k and 12k positions with **exactly 36ᵏ possible starting sets**. Every position can reverse simultaneously. A lossless additional record of the starting set needs exactly ⌈k log₂ 36⌉ bits at fixed length, even with both pictures given.

## What the two pictures mean

Use [permanent positive productions](Supply.md). Each step adds one new position, the sum of two positive partners. Nothing disappears. A **rigid** table has no permutation except the identity preserving every comparison. The positions of the starting table I and the final table F have separate names. No correspondence between the two sets of names is given. If those names are persistent identifiers or the derivation supplies the correspondence, the question is already answered.

An embedding sends each position of I to a different position of F with the same pairwise comparisons. By the [supply criterion](Supply.md) its image is possible exactly when it meets every nonempty blocked set in F. This follows in both directions because every intermediate table is the restriction of F to the positions present. When I is rigid there is at most one embedding with a given image, since two would differ by a permutation preserving I. When F is rigid no distinct images can be explained by a symmetry of F.

## A small explicit witness

As in [the path example](Masks.md), write ij for the two-element set {i,j} and compare by intersection parity. In the following table each column is one history. A sum of two intersecting edges is the edge on their other endpoints. The two input lists give the same ordered comparison matrix.

| Step | A | B |
|---|---|---|
| Inputs in port order | 01, 02, 03, 24, 15, 56 | 05, 04, 06, 34, 25, 12 |
| 1 | 02 + 01 = 12 | 06 + 05 = 56 |
| 2 | 24 + 02 = 04 | 34 + 04 = 03 |
| 3 | 15 + 01 = 05 | 25 + 05 = 02 |
| 4 | 12 + 15 = 25 | 12 + 25 = 15 |
| 5 | 04 + 03 = 34 | 02 + 04 = 24 |
| 6 | 05 + 56 = 06 | 02 + 12 = 01 |

The two lists of supplies are complementary. Every comparison in the final twelve-position table is unchanged. The [native program](Rigid.obl) uses one six-port matrix and the two assignments of ports to final positions. It checks all twelve positive contacts and that both probe families distinguish every item. [Rigid.py](Rigid.py) compares the two native matrices to the intersection formula at all 144 ordered entries.

**Rigidity proof.** Give each item the sorted list of degrees of its positive neighbors, where degree counts positive partners. These lists are invariant under any symmetry. In the input order the six lists are

    223   123   33   3   13   2

Here each digit is a single degree. The final lists below use A's inputs followed by B's inputs.

    5566788   55666778   367788   35678   45678   5668
    45666778   3566788   467788   567   455588   55678

Within each table all lists differ. Thus every permutation preserving comparisons fixes every item. Both initial supplies even have rank six. For instance their edges each form a spanning tree on seven points. Tree edges are independent over the two-element field by removing leaves, and span the even subsets. Intersection parity is nondegenerate on those subsets because the all-ones vector has odd weight. No economy assumption was used.

**Two finite parts of the proof.** [Rigid.py](Rigid.py) checks all symmetric zero-diagonal tables on two through five items for a nonidentity symmetry. There is always one. Zero or one starting item could never make a positive pair. Hence a rigid start needs at least six positions for a complete nonempty reversal. Two complementary copies require at least twelve. The same script tries all 924 six-position subsets of the displayed final table. It identifies the only possible port assignment by neighbor degrees, checks the entire initial table, then checks production feasibility by [exact recursion](Constraints.py). Exactly 68 survive, including two unordered complementary pairs. Of those 68, exactly 36 send precisely the first three input roles to edges containing point 0. The last count is used below.

## Connected examples with exponentially many distinct starting sets

Take k disjoint copies of the example, then **add comparisons between them** as follows. Let M be the complement of the tree with a single branch point and arms of lengths 1, 2 and k−4. Its arms have different lengths, so the tree and M are rigid. M has minimum degree k−4 ≥ 3 and is connected. Indeed, disconnection would require two components of at least k−3 vertices each, impossible for k ≥ 7.

Call an edge containing point 0 a connector in its copy. Inside each copy keep all comparisons. Between copies i,j set the comparison to one exactly for two connectors with i,j adjacent in M. Take the starting picture to be the first six positions of each block and the final picture all twelve. They are both connected as graphs of positive comparisons. In each block the connector roles are the first three ports in both starts.

**The local acts survive and no cross-block production is possible.** Work on the direct sum of k spaces of even subsets of seven points. On each use the internal intersection pairing. If f reads membership of 0, the cross pairing between adjacent blocks is f(x)f(y). This defines a symmetric alternating bilinear form, so every internal sum still gives the right answers on all other blocks.

The form is nondegenerate. Internally let u represent f by the nondegenerate pairing. Then f(u)=0 by alternation. If a vector x pairs to zero against everything, testing in block i gives

    xᵢ = u · (sum of f(xⱼ) over neighbors j of i).

Thus f(xᵢ)=0 for every i and hence all xᵢ vanish. The displayed initial positions span the direct sum. Equality of final rows therefore implies equality of vectors. The sum of positions in two different blocks is supported in both, so it cannot equal a present position. This excludes productive triples crossing blocks, even though positive comparisons connect them.

**The partition into blocks is recoverable from either picture.** In both pictures the connectors are exactly the positions of degree greater than eight. Other degrees never exceed eight, and each connector sees at least three connectors in each of at least three neighboring blocks. Within the induced graph on connectors, group positions that have equal closed neighborhoods (their neighbors plus themselves). This recovers the blocks of connectors. In a block they form a clique with identical external neighbors. In M two different vertices cannot have identical closed neighborhoods, since exchanging them would preserve M. Collapsing the groups therefore recovers M. Every other position reaches a connector within its block by a positive path, and it cannot reach another block before a connector. Hence the full partition is determined. Rigidity of M fixes the blocks, then local rigidity fixes every position.

**No uncounted embeddings.** Consider any embedding of the starting picture into the final one.

1. Every starting connector has too high a degree to map to a nonconnector. In the graph on the images of the starting connectors there are k distinct closed neighborhoods. All images in one final block have the same closed neighborhood in that graph. There must be at least k occupied blocks, hence exactly k, each realizing one whole group. The induced correspondence on groups preserves M, so it is the identity.
2. Each block now contains three images of starting connectors. No remaining starting item can map to a final connector. It would then have at least nine neighbors among the images of the connectors of neighboring blocks, exceeding its starting degree. Following paths through nonconnectors to the first connector pins all images to their respective blocks.
3. Thus in each block we must use one of the 36 local embeddings respecting connector membership. Production cannot cross blocks, so every block must be feasible separately. Conversely every such choice works independently, since the cross comparisons agree and each internal production remains valid.

This gives exactly 36ᵏ admissible images. Taking A in every copy or B in every copy reverses all positions. There is no choice of symmetry that can relate the two, even if we forget every name. To distinguish all the images by extra fixed-length binary data takes at least ⌈log₂(36ᵏ)⌉ bits, and an index suffices. This concerns the starting set only. Different production orders can have the same starting set.

[Replay](replay.log) checks the local counts and compares ranks, connector classes, sample starts and absence of cross-block sums for k = 7, 8 and 13. The argument for all k is a written proof. The finite counts and the lower bound on rigid size use exhaustive checks. No time evolution, observation of a trace or preferred order was inferred from a present comparison.
