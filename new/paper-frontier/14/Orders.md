# B · Fifteen squares and one parity obstruction

## The actual domain of the order test

The question is whether one reusable transition law can carry every local comparison supplied by the reversed construction. The original square alone asks for just one of the fifteen. No requirement to service every square is inferred from the fact that a profile can be generated. This section distinguishes three contracts, namely parent-conditioned formal words, storage of their order signs and actual readout.

Use the [joint five-axis result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0b2b623560c2a2326a65e9d330fbd200e5b3f8f/new/joint-acquisition-frontier/SELECTED-SQUARE-DUALITY-20270101.md#L12-L25) on the three actual charts. With parents $p_1,\ldots,p_4$ set $h_0=\sum p_i$, $h_i=h_0+p_i$. Write $ij=h_i+h_j$ for an unordered pair of different indices from 0 through 4. The ten such grades form $S$, the positive closure. $H=\{h_i\}$ consists of the remaining five nonzero grades of this span.

| Chart | Four parents | Five complementary axes |
|---|---|---|
| Reversed six | 45,13,42,58 | 48,29,61,26,10 |
| Reversed eight | 228,196,227,163 | 96,132,164,131,195 |
| Secondary eight | 3,35,4,68 | 96,99,67,100,36 |

Two edges of the complete graph on $H$ hit exactly when sharing one vertex. Actor $ij$ takes $ik$ to $jk$. Thus a transition knows its actor by the difference of its ends. Disjoint actors $ij,kl$ move a common target through the four-cycle
$$
               ik,\ jk,\ jl,\ il,\ ik .
$$
All four possible such targets are rotations or reversals of this cycle. Choosing four of the five indices and a pairing gives exactly 15 faces. Each has four distinct sides. Every side belongs to exactly two faces, since the spectator $k$ of the transition $ik\to jk$ may be paired with either of the remaining two vertices. There are 30 sides. At target $ij$ the six incident sides correspond to changing either endpoint to one of the remaining three. A face joins opposite choices with different replacements. The link is $K_{3,3}$ minus a matching, a six-cycle. This is a closed connected surface, combinatorially the unordered two-point deleted product of $K_5$ with disjoint cells. Its Euler characteristic is $10-30+15=-5$, so it is nonorientable of genus seven by the classification of surfaces. The [CAD model](PairFold.step) realizes only the graph. Filling these faces without intersections in ordinary three-space is impossible.

## Theorem 3 · Which parents can be reused?

Work **conditionally** in the [signed algebra of Observer 44](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eef5118bd96717466e1f905c9f7c2cf9f88299c7/new/observer-composition/REPORT-44.md#L59-L90). Signed homogeneous words exchange by $(-1)^B$, and have squares $(-1)^q$ with $q$ polarizing to $B$. The roster convention $q(t)=1$ on all residents extends uniquely in each frame. The [direct multiplication check](audit14.py) gives $q(S)=1$ and $q(H)=0$ in all six frame/chart tests. This convention is a specified lift. It is also forced on this four-span if every edge actor is to act multiplicatively at its hits, by [the self-product test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eef5118bd96717466e1f905c9f7c2cf9f88299c7/new/observer-composition/REPORT-44.md#L34-L52).

A positive parent pair of sum $ij$ in the span is either $h_i,h_j$ or $im,jm$ for a third index $m$. Indeed the eight possible first parents hitting $ij$ are precisely these four pairs. Give each pair its literal sum with arbitrary fixed coefficient signs. The equal squares within each pair ensure an invertible sum with square $2$ on $H$ and $-2$ on $S$. Use unnormalized sums for order, and their true inverses for reversal. Dividing by a common formal normalization on both routes leaves the answer unchanged. No assumption of an involutive literal for odd parents is justified.

For disjoint $ij,kl$ the two sums anticommute if and only if all four cross comparisons hit. To see necessity compare the four grades in the expansion. They are distinct since the within-pair differences are the independent actors. The exact alternatives are these.

* In $S$ both pairs must use the unique fifth vertex $m$ as common centre. Indeed a centre in the other actor makes one cross direction nonconstant. A common fifth centre works. Each actor therefore needs all three positive parent pairs for its three partners. Across all actors this costs 30 distinct pair contexts.
* In $H$ choose the endpoints themselves. These work simultaneously for all partners. A mixed $H,S$ choice cannot have all four hits because a two-end edge containing one endpoint outside $ij$ cannot meet both $h_i,h_j$.
* If each actor must keep one pair in the four-span, **only the ten $H$ pairs work**. The preceding argument excludes every fixed $S$ choice. All five axes are necessary as parent grades. The fifth-vertex construction and the fixed-axis construction agree on the requested relative sign, without equating their single-contact signed actions.

For one fixed $S$ pair per actor at most five faces work, since a choice works for at most one partner and each success uses two choices. Five are attained by matching $01$ with $23$, $02$ with $34$, $03$ with $14$, $04$ with $12$, and $13$ with $24$, choosing the unused centre for each match. Two choices per actor achieve ten by using the remaining edges of the three-regular disjointness graph. These bounds concern coverage of genuine all-hit pairs. They differ from the following problem about compiling a table of outputs.

One unrestricted XOR $h_0=a+c$ beyond positive production suffices as an additional grade. The four star parents hit $h_0$ and give the remaining axes. Without some escape the positive closure is closed. This recovers the [Origin 65 distinction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d633ebf511e558ceb3456b98b2a187777e59236d/new/relational-origin/REPORT-65.md#L5-L29) between a symbolic output and a writable occupied role. In particular these five even parents can define literal sums in the algebra. They cannot themselves all be used as odd signed transvection actors in that same square law.

## Theorem 4 · Exact scalar obstruction and its repair

Each transition now has a fixed invertible transport. Reversal uses its inverse. Demand that comparing the two orders gives a central minus on every face, for every incoming state. This is a compiler for the relative signs alone. It need not implement the entire particle algebra.

**Binary signs.** With an undirected sign per side, every product of the fifteen face signs is $+1$, since each edge occurs twice. More precisely, the face vectors achievable are exactly the even-weight binary vectors. A side flip toggles its two incident faces. The dual graph is connected, as seen from the links or the [spanning tree](solve.py). Move defects to one root along that tree. All cancel precisely for even weight. Thus **14 of 15** is sharp, any one failure can be prescribed, and every possible table has $2^{30-14}$ preimages. Removing the $2^9$ changes of vertex sign leaves $2^7$ gauge classes per feasible table. The [Lean proof](Atlas.lean) checks the impossibility by an integral double count. The computed maximum does not prevent exact scalar prediction on any proper subset.

**Any abelian coefficient group.** Let $-$ denote a specified nonidentity central element of order two. Multiply all face returns with any orientations. Each side contributes either identity or a square. An all-minus solution requires $-$ itself to be a square. Conversely a fourth root $i$ with $i^2=-$ suffices. In fact exactly five of the 30 sides must leave the binary subgroup in a minimum solution.

Here is a finite certificate for the last claim. Use lexicographic ordering of the ten pairs and then of the 30 adjacent index pairs, starting at zero. Orient each side toward the higher index. Number faces by the lexicographic disjoint actor pairs. Give the sides the following exponents of $i$, in order.
$$
 (1,0,0,0,1,0,2,0,0,0,\quad
 1,0,0,0,2,0,0,0,0,2,\quad
 2,2,2,0,1,0,0,0,2,1).
$$
Summing signed exponents on each ring gives 2 modulo 4. Thus the five exceptional sides are $0,4,10,24,29$. For the lower bound suppose the exceptional set has size at most four. Orient the faces so that each exceptional side is traversed oppositely by its incident faces. This is possible because no exceptional dual cycle of length at most four reverses orientation. Concretely let $s_{fe}=\pm1$ be the traversal sign in the displayed ring. Propagate face choices by $t_g=-s_{fe}s_{ge}t_f$ over the selected sides. The [orientation test](solve.py) checks all $\binom{30}{4}=27,405$ subsets without conflict. Every smaller set extends to one of those. Then exceptional factors cancel and all ordinary signs square away. The product cannot be minus. The certificate applies to arbitrary abelian groups, including ones with many nonbinary elements. The group and operations are additional formal choices. No supply of a physical fourth root follows.

**Why the minimum is five.** The disjointness graph of actors is the Petersen graph. The dual graph on faces is its line graph. Indeed two tests share a side exactly when sharing an actor, since the two distinct other actors on the remaining three indices share exactly one spectator. The Petersen graph has no triangle or four-cycle. Three disjoint pairs would need six indices, and any two different actors have at most one common neighbour. In its line graph the only triangles are stars and there is no simple four-cycle. Four cyclically adjacent edges would trace a four-cycle in the original graph unless three successive edges meet at a vertex. In that case the fourth would require degree four or a triangle.

Every star triangle in the dual permits consistent orientations. For a fixed actor $ij$, orient the other three indices cyclically $k,l,m,k$. For each successive pair $u,v$ take the ring $iu,ju,jv,iv$. At each spectator the two traversals now oppose each other. As orientation propagation only fails on a simple cycle, no set of up to four sides can fail. The five exceptional sides above trace the first possible reversal along the outer pentagon of the [actor graph](Petersen.svg). Its actors in the reversed rank-eight chart are $227,71,39,163,32$. Restriction to any five indices also forbids an all-negative binary scalar assignment for the same disjoint-pair test on larger complete graphs.

## Theorem 5 · Exact finite signed state costs

Use permutations of $d$ indices with an attached sign bit, commuting with sign reversal. There are $2d$ literal configurations at a grade. A face must return each index and reverse its sign.

**Transition-dependent rules need exactly two indices.** One is excluded above. Begin with a scalar solution failing only the first face. In addition, apply $X(u,s)=(u+1,s)$ to every transition by the first actor of that face, and $Z(u,s)=(u,s+u)$ to every transition by its partner. The two involutions commute up to the minus flip. Every other face uses at most one of the two actors and repeats it twice. This repairs exactly the exception. One extra bit beyond sign suffices. The fourth-root rule provides another two-bit implementation when reversal need not equal the forward signed map.

**One fixed involutive signed permutation per actor needs exactly four indices.** In odd dimension a commutator cannot equal minus identity by determinants, using the ordinary signed permutation matrices as a counting device. At two indices every signed permutation is diagonal or exchanges the indices. Two diagonals commute. Two off-diagonals can anticommute if arbitrary inverse orders are allowed, so it matters whether the rule is involutive. For **involutions** the off-diagonals are just the two signs of the exchange. A successful assignment would two-colour the disjointness graph, contradicted by $01,23,04,12,34,01$. For four indices write them as $(u,v)$, and use three involutions
$$
 (u+1,v,s),\qquad (u,v+1,s+u),\qquad (u,v,s+u+v).
$$
Each pair anticommutes by substitution. Give actors containing 0 the first, other actors containing 1 the second and the rest the third. Disjoint actors have different colours. This is an attainment for involutions.

If arbitrary signed inverses are admitted in the actor-only menu, **two indices suffice instead**. Use $X,Z,XZ$ on the same three colours. All three pairs anticommute and $(XZ)^2$ is sign reversal. Thus the four-index claim requires involution. The atlas compares the involutive compilers. The non-involutive option and the fourth-root test show why a blanket scalar or state impossibility would be false.
