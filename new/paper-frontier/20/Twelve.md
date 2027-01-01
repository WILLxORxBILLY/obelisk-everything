# Dimension twelve and shared transports

## What is settled here

For every connected eleven-actor comparison table with at most fifteen edges fitting dimension twelve, the last independent sign costs **at most 169 calls**. The proof is computer assisted. All guards are covered. For one table 169 is exact in the seven-leaf tree class defined below. On the [Checkpoint 19 path](../19/Theorem.md) that restricted optimum is **111**, down from the known 157-call witness. These are upper bounds for unrestricted trace prices.

The lower bound $B(12)\ge75$ follows by embedding the [dimension-ten extremizers](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d1fc4021c76407e368b6b49f4f62733d538f713a/new/paper-frontier/17/Ten.md#L1-L15). The sparse result does not cover all twelve-dimensional rosters. Even there the unrestricted maximum remains unknown.

## The search space

Let $r$ generate the radical. In the cases requiring a trace, $Q(r)=q(r)=1$, where $q$ is the upper-triangle quadratic of $\Gamma$ and $Q=q+$ weight parity. The directions reachable from simple actors by $\tau_i v=v+(\Gamma v)_i e_i$ are the nonradical $Q=1$ roots in these cases. There are 1,023 at rank ten, one per nonzero quotient vector since adding $r$ toggles $Q$. This is checked by orbit closure.

Choose an isotropic three-space in the symplectic quotient. Lift its seven nonzero points to roots. Together with $r$ they form an affine three-flat since on the inverse image the polar form vanishes and $Q$ becomes linear. Their seven rank-one squares sum to $rr^t$, by summing a degree-two polynomial on the flat. Their mutual comparisons vanish, so the residuals add under composition. The trace is one by [the contraction formula](../17/Growth.md).

The allowed synthesis is a tree. Each leaf emits one simple call. A branch can move its entire set of directions by a common transvection, implemented by one call before the subword and the same call after it. Joins concatenate disjoint subsets at no extra cost. The seven transported directions at the root must be the seven lifts above. We count the resulting letters before any other word simplification.

## Why enumerating triples suffices

Each transporting edge costs two. The tree can be rerooted across that edge because the same transvection is its inverse and fixes $r$. Equivalently, the new set of final directions is the old plane transported as a whole. The simple leaves remain simple at their own nodes. Resolve any high-degree join by zero-cost binary joins. Take a leaf-count centroid. Moving into a component with more than half the leaves terminates, and at a centroid the three resulting parts have sizes $3,3,1$ or $3,2,2$. Leaves can be attached at zero cost to make them pendant. Suppress degree-two vertices when finding the centroid and retain their edge paths for pricing.

For a set $A$ of one, two or three commuting distinct roots let $D(A)$ be its exact price in a branch. Singletons have distance one at simple actors and add two per conjugating step. For larger sets seed each state with the minimum sum of prices over proper binary splits. Close those costs under
$$
 D(A)\le2+D(\tau_i A).
$$
This recurrence is exact. Read down the stem to the first branching vertex. Everything before that split is a sequence of common transports. Conversely each relaxation constructs a word. Positive edge lengths permit bucketed shortest paths. The [engine](tree.cpp) retains triples in a dense array by combinatorial index, with [pairs](pack.cpp) and [singletons](action.hpp) precomputed. The pair queue checks its seed range and the triple routine checks both the byte bound and the number of popped final states.

In dimension ten of the quotient there are $1023\cdot510\cdot253/6$ commuting triples, including dependent triples. For a plane, exclude the sum of the first two directions as the third choice, then divide by 168 ordered bases. This gives $1023\cdot510\cdot252/168=782595$ planes. The program chooses the first three independent points in increasing traversal order, rejecting a plane whenever an earlier required point was skipped. There are 70 partitions of the first size type and 105 of the second. Evaluate all 175, recover the minimizing word by strict descent, and verify its entire residual column by column.

## Finite optima and a decisive negative control

| Instance in the atlas | Planes | Tree price | Other verified word |
|---|---:|---:|---:|
| Ten A | 11,475 | 79 | 75 |
| Ten B | 11,475 | 79 | 75 |
| Sparse A | 782,595 | 169 | 169 |
| Sparse B | 782,595 | 161 | 159 |
| Sparse C | 782,595 | 159 | 157 |
| Sparse D | 782,595 | 161 | 159 |
| Path at twelve | 782,595 | 111 | 111 |

The [graph6 table and words](trees.txt) use ASCII code 48 plus the zero-based actor. The colon character in a word is actor ten. The [independent parser](certificate.py) matches equal letters in a noncrossing nesting with the minimum number of singletons. It verifies the seven transported roots, affine closure, all pairings and the tensor identity, producing [the visual data](certificate.json).

The [period search](period.cpp) finds two 15-letter seeds whose fifth powers attain the established unrestricted price 75. [The periodic witnesses](periods.txt) disprove equality of the tree and unrestricted optima. The [slide search](slide.cpp) transports a letter across a segment whenever its transformed direction is simple, removes coincident directions and sometimes inserts a canceling pair. [Its outputs](slides.txt) give further strict separations in dimension twelve. Neither heuristic's failure is a lower bound. The value 251 in [search logs](powers.txt) and [the longer run](p25.txt) is a sentinel for no result below the cap.

## The sparse upper certificate

Use nauty 2.8.9 geng on connected graphs of order eleven with ten through fifteen edges. Of 468,239 graphs, 322,142 are nonbipartite of rank ten. Lower rank cannot fit. Bipartite cases have no sign cost by the [even-subgraph argument](../16/Frontier.md).

[The extended seed solver](seed.cpp) uses 128-bit columns for 66 Boolean quadratic coefficients. It follows [the restriction audit](../17/Ten.md). Start with the universal complementary-path squares on induced odd cycles. Close under single-letter conjugation, retaining independent differences by increasing price. In the notation of the earlier proof a step sends the difference of $y_i(v^ty)$ and its transport by $j$ to
$$
 y_j\left[\Gamma_{ij}v^ty+(\Gamma v)_j(y_i+\Gamma_{ij}y_j)\right].
$$
The [histogram](seeds.txt) gives a maximum sufficient price of 52. A span of dimension 65 is precisely the trace hyperplane. A grade loop has residual zero or $rr^t$, with the second possible only when the installed guard annihilates $r$, $Q(r)=1$ and, to add trace, $q(r)=1$.

For smaller seed spans the program integrates the signs of individual hits over reachable masks for every invisible guard, rejecting inconsistent cycles. It restricts to the span of the comparison image and the installed guard, using a basis and all pair sums. On that domain subtract both the seed dimension and the independent blind evaluations. Any remaining one-dimensional deficit is harmless when the trace is independent of blind evaluations and a trace-one residual is impossible. The [only unresolved row of that test](loss.txt) is the eleven-cycle with image guard. Here $Q(r)=0$, so every grade loop has zero residual and closes on **all** guards. The code verifies 56 independent blind evaluations on the ambient domain, leaving exactly the ten seed dimensions.

## Paying for the last direction

[The trace screen](sparse.cpp) finds 41,584 rank-ten tables with $Q(r)=q(r)=1$. All have the required full root orbit. The engine constructs a seven-root word and checks every column for each graph. [2,962 entries](rare20) exceed 95 calls under individual lifts. For the 156 exceeding 169 the [paired compiler](pairs.cpp) shares the outward and return paths of three pairs. [One result](top.txt) still exceeds 169. Its graph6 code is J?AA@AOU@I?, its radical is 1181 and it is Sparse A in the tree table. The centroid solver closes that final case at 169. Its independent-root, pair and tree prices are respectively 241, 179 and 169.

Thus the upper certificate covers every eligible graph and every guard in this sparse stratum. The paired solver only needs to find a word at the threshold. The exact minimum in the restricted tree class for Sparse A and the individual witnesses for all other cases together also give 169 as the largest minimum tree price among the trace-screen positives in this census. A missing short tree cannot exclude an unrestricted relation, as the control table demonstrates.

