# When a sign can answer a question

## The price of a basis

Fix the [orbit and kernel](Tree.md). For the following comparison model each permissible starting row $x$ returns one relative sign for a grade loop, against a matched baseline. First assume all rows are available. Write $\ell_i=\min\{L:r_L\ge i\}$ for $1\le i\le r$. These are **simultaneously** attainable by retaining independent columns in increasing word length. In any sorted basis the first $i$ independent words force the $i$th price to be at least $\ell_i$. Thus the exact minimum total call count for independent loop descriptions is
$$
 B=\sum_i\ell_i=\sum_{L\ge0}(r-r_L).
$$
A basis generates the kernel by concatenation. Inverses cost the same by reversal. This is vector matroid greedy, without a novelty claim.

**Two alternatives.** Allow two words with equal grade map and compare their signed outputs on the same starting grade. Concatenate the first with the reverse of the second. Its loop price is exactly their total length and its sign column is their difference. Conversely split any loop in half, reversing its suffix. With no histogram requirement, minimum sorted total lengths are precisely $\ell_i$, and minimum sorted parallel depths are $\lceil\ell_i/2\rceil$. Indeed every depth $t$ comparison lies in $K_{2t}$, and balanced splits of the greedy basis attain the bounds simultaneously. These comparisons require a shared baseline or two mutually calibrated preparations.

To identify an unknown kernel effect, the minimum number of binary row comparisons is exactly $r$. Take independent rows of the evaluation matrix. Conversely the all-zero transcript of any adaptive method must have trivial common nullspace, hence at least $r$ queries. Nonnegative row prices give exactly the dual greedy minimum by that same transcript. If row preparations are charged independently of column descriptions, a minimum row basis and a minimum column basis automatically give an invertible square. If **every cell** must be executed afresh and a row costs $c_x$ beyond its word, the complete square costs $rB+r\sum c_x$ plus any separately priced readout. This is no lower bound for other sharing conventions.

With restricted reads, replace the space by its image under the allowed linear functionals throughout. The invisible subspace is the common kernel. For instance with only differences between rows on a connected comparison graph, the loss is one dimension exactly when a uniform minus exists, zero otherwise. For several components the loss is the dimension of functions constant on each component inside $K$. If only grade or conjugation receipts are allowed, all scalar signs disappear. The algebraic rank by itself buys no sign comparison.

## Which rows to buy

For any branching tree at $p=2$ the live rows are the edges of the complete label graph. A cheapest cardinality set of probes has a remarkable complement. Leave out exactly $N$ edges. A sign supported there escapes all probes iff the omitted graph has a nonzero even-size Eulerian subgraph. With $c$ components its cycle dimension is $N-N+c=c$, so one parity equation kills everything exactly for a connected graph with unique cycle odd. This proves both directions. For positive preparation prices, maximize omitted weight under this condition or use the dual greedy rule. The count of optimal unweighted sets is
$$
 \sum_{\substack{3\le j\le N\\j\ {\rm odd}}}
 \binom Nj\frac{(j-1)!}{2}\,jN^{N-j-1}.
$$
Choose the cycle, then a forest rooted there. For the forest factor take the rooted minor of the complete graph Laplacian, with eigenvalues $N$ except for one $j$, by the matrix-tree theorem. At $j=N$ the empty minor is one. For $N=5$ the count is 162, independently returned by Core.

The **reverse** task takes an unknown starting grade and queries chosen loops. It is possible exactly when the corresponding evaluation rows are distinct. Its optimum for a priced menu is minimum weighted cover of all unordered row pairs by columns differing there. This follows by taking the union of separated pairs. The bound $\lceil\log_2|\Omega|\rceil$ applies even adaptively when all grades must be distinguished. Complementary subsets always agree for $N=2p$. For the actual ten-row bank four discovered loops suffice. The tree lower bound gives **32** calls as the cheapest worst-case independent executions with free setup, even among arbitrary loop choices. The unknown-loop task needs five reads. Confusing these two directions would miss both optima.

## A uniform minus can be much longer

The constant-layer calculation in [Tree](Tree.md) gives the exact existence test on branching trees for interior layers. A uniform minus exists for odd $N\equiv1\bmod4$ with $p\equiv2,3\bmod4$, or for even $N\equiv2\bmod4$ with $p\equiv3\bmod4$. No other cases survive. For the first family the complete graph works. For the second use a single vertex cut plus all edges. Neither paths nor endpoint layers have a minus.

On the star at $p=2$, $N\equiv1\bmod4$, let $M=\binom N2$. Every pair must swap directly, so the shortest uniform length $U$ satisfies
$$
 M\le U\le M+8(N-1).
$$
Indeed take an Euler circuit of the complete token graph starting at the center label. At every step swap the center with the leaf holding the next label. This gives every required crossing and returns the center. The leftover permutation of the leaves is even since $M$ is even. Correct by at most $N-1$ three-cycles, by pairing the transpositions in a cycle decomposition (two disjoint transpositions use two three-cycles). Each three-cycle costs eight calls with zero parity graph. Follow a four-cycle of token names starting at the center twice. A single tour cycles the other three labels, so doubling still gives a three-cycle. Reverse as needed.

Thus a rank-$D$ kernel generated entirely at length eight can hide its common sign for asymptotically $\frac12 d^2$ calls at $d=N-1$. [Exact controls](extra.py) give $U=12$ for $N=5$ by breadth-first search of permutation and crossing mask, and $U=36$ for $N=9$ by a tight tour. The general additive gap remains open here. These are uniform guarded signs, with no restriction on histograms. They neither contradict nor extend the literal CP14 linear bound in its own alphabet.

## A circle separates one input from all inputs

For $n\ge3$ odd take independent actors on the edges of an $n$-cycle with consecutive comparisons. Use nonzero even-weight $h=\partial^t P$. A mask maps to $S=P+\partial x$ with one more bit than the subset chart, since the whole edge cycle spans $\ker\partial$. Give each original vertex token an integer displacement around the oriented circle, counting a clockwise step as positive. In a permutation identity these are $nw_i$, with $\sum w_i=0$.

All integer windings of sum zero occur. Exchange two chosen tokens along one simple arc by successive adjacent swaps and reverse all but the last edge, fixing interior tokens in position. Exchange them back along the complementary arc. This costs $2n-2$ and winds the two in opposite senses once. These differences span. For any occupied set $S$, net occupied flow across **each** oriented edge is $W_S=\sum_{i\in S}w_i$ by conservation and total displacement. Thus the sheet toggles by $W_S\bmod2$. All subsets and both sheets occur by transpositions and a winding that crosses the occupancy cut. Identity on all masks requires permutation identity by layer faithfulness, then all $w_i$ even. Indeed constant zero subset sums imply equal parities and $n$ is odd. It follows that $|G|=n!2^{n-1}$.

For each pair the signed count of their crossings is $w_i-w_j$ up to orientation. Lift their positions to the line and count crossings of multiples of $n$ by their difference under continuous adjacent swaps. These are exactly the direct exchanges. Thus for a grade identity the parity graph vanishes. In the occupied product proof of [Tree](Tree.md), the orientation contribution is now zero and the direction factors give $i^{nW_S}$ up to inversion. Since $W_S$ is even the sign bit is
$$
 \sum_{i\in S}w_i/2\pmod2.
$$
The even binary vectors evaluated on the layer have rank $n-1$ by the same parity argument. Hence $r=n-1$ and the signed order is $n!4^{n-1}$.

## Exact lengths on the circle

A nonzero effect requires some $w_a\ge2$ and some $w_b\le-2$ by evenness and zero sum. Every call is a direct exchange. The preceding lifted crossing count gives
$$
 L\ge\sum_{i<j}|w_i-w_j|
 \ge |w_a-w_b|+\sum_{i\ne a,b}(|w_a-w_i|+|w_i-w_b|)
 \ge4(n-1).
$$
Double the complementary-arc construction. Its price is exactly $4n-4$, and pairs from one fixed vertex to the other $n-1$ vertices give a basis. **Every** minimum generating length is $4n-4$. The two sheets are inseparable by kernel probes, though live grade masks distinguish them. For independent cycle actors the comparison radical is generated by the all-ones vector (the neighbor recurrence has period two), so the minimum ambient dimension is $d=n+1$. The first nonzero loop already costs $4d-8$. This is a linear lower family beyond the tree charts, without a universal sharp maximum claim for all graphs.

The [fixed-input theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9aeae5a43015e028acb8917a7e14519e0c4e2925/new/paper-frontier/14/Hits.md#L5-L16) instead gives a legal negative hit-only return of length $2n$ on this very start. It need not close on all other inputs. If $h=0$ there is no hit. For odd-weight $h$, [CP14's area obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9aeae5a43015e028acb8917a7e14519e0c4e2925/new/paper-frontier/14/Hits.md#L17-L39) applies at every reachable mask since every call preserves guard parity. Delete misses from a grade loop at any input. Independence implies even hit counts, so the obstruction gives zero sign and $K=0$. [Small search](check.json) reproduces the first two odd orders. [Direct masks](extra.json) check the winding construction through 13 actors.
