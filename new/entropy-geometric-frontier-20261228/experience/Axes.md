# When a fast-growing component has the wrong geometry

[Joint source ledger, January 1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/43a6d8337fc0fb41aa17a59fc0aa414ce00efc13/new/joint-acquisition-frontier/FALSE-GEOMETRIC-BRIDGE-20270101.md) · [Calculation](axis.py) · [Phase distributions](axis.log) · [Actual starts](axis.json)

## F.1 The remaining problem in the joint proof

Use its orthogonal decomposition $W\oplus Z$, with $W$ the selected four-space, $S$ the ten available grades and $H$ the five missing ones. Write $H=\{h_1,\ldots,h_5\}$. They meet pairwise and sum to zero. $S$ consists of the ten pair sums. The target is any true $H$ (one generates them all with $S$). The joint source proves the one- and two-external-seed criteria and leaves open sufficiency of inconsistency of the quadratic constraints. It also identifies the faster gains of some unsuccessful seed classes. We give a finite-rank decision theorem, an all-rank obstruction and an exact failure of identification by the **limiting entropy**.

First discard components of the initial comparison graph disconnected from $S$. They lie in $Z$ and remain silent to everything generated from the connected component by bilinearity. Test the remaining seeds. Zero contributes nothing. A quadratic refinement here means a binary function with polar form $B$. Its values on a basis determine it by the formula in D.6. Let $q_W$ be the unique refinement taking value one on $S$, hence zero on $H$ and zero.

**Theorem at rank eight.** A true axis is unavailable by positive production exactly when at least one of the following certificates exists on the retained seeds.

1. Some $q_W\oplus q_Z$ is one on them all.
2. They lie in a set
$$
 K_A=S\ \cup\ \{h+z:h\in H,z\in A\}\ \cup\ \{z+z':z,z'\in A,\ z\ne z'\},
$$
where $A$ is a set of five mutually hitting vectors in $Z$. There are exactly six such sets $A$.

Thus sixteen quadratic tests and six set containments suffice for **any** number of supplied seeds. The second obstruction can be essential. At rank six the first suffices. In any rank a connected failure with inconsistent quadratic equations contains a subsystem of this second type with $|A|=5,9,13,\ldots$, summing to zero. Five additional seeds are necessary for such a failure at any rank and sufficient from rank eight on. These criteria decide possible positive generation. They do not force enactment.

## F.2 Reducing an inconsistent circuit

Write a grade as $a+z$ in the decomposition. Saturate the positive closure. At a fixed shift $z$ the presence of one member of $S+z$ gives all of it, and likewise for $H+z$, by acting with $S$. Indeed turning by $h_i+h_j$ interchanges $h_i,h_j$ and fixes other axes. All nontrivial such moves are positive additions. Call the present types at a shift $E$ (edge) or $A$ (axis). Both at one shift give a true axis by an incident edge and an axis. Assume no success. Thus each occupied nonpure shift imposes just one value $c(z)$ on $q_Z$, zero for edge and one for axis, including $c(0)=0$.

Pure $Z$ seeds in the retained component supply no further constraints once the nonpure types in the closure are taken into account. If a pure $z$ hits $a+t$ with $a\ne0$, the shifted copy $a+t+z$ has the same type, and any fitting refinement has $q_Z(z)=1$. For a chain of pure hits, if $z$ has such a nonpure neighbour and $z'$ hits $z$, then $z'$ hits at least one of that neighbour and its translate by $z$. Induct from a nonpure seed along a connecting path.

Fix any reference refinement on $Z$. The differences of refinements are linear. Inconsistency therefore gives a shortest list of distinct occupied nonpure shifts $z_i$ with
$$
 \sum_i z_i=0,\qquad \sum_i c(z_i)+\sum_{i<j}B(z_i,z_j)=1
$$
in the binary field. Indeed this is a dependent set violating linearity after subtracting the reference. Every proper subset is independent, since splitting off a dependent subset leaves an inconsistency in one part. The list has at least three members.

If any two members can be added by a positive product with nonzero $W$ result, the resulting occupied shift has the forced value $c_i+c_j+B(z_i,z_j)$. This follows from polarization on $W$ and the total hit. Replacing the two by their sum yields a shorter violation, cancelling repeats if needed. To arrange such a product, choose the $W$ comparison to be $1+B(z_i,z_j)$. With at least one edge, both choices are possible with distinct nonzero operands, by incidence or disjointness. Two axes can give a hit by being distinct. The only impossible case is two axis types needing a silent $W$ comparison, since they would have to coincide. Hence every member is axis type and all shifts pairwise hit.

Their number $l$ is odd by pairing the sum with one member. Inconsistency says $l+\binom l2$ is odd, so $l\equiv1\bmod4$. They span dimension $l-1$. This proves the rank-six assertion. For the seed lower bound, inconsistency on the retained **initial** seeds requires a dependency among their nonzero shifts if there is no true axis. Their span contains the $l-1$ independent shifts of the circuit, so at least $l$ extra seeds were required.

## F.3 The exceptional component and maximality

The shifts of such a circuit generate $K_A$ together with $S$ and their full shifted axis types. In particular equal $W$ axes at distinct shifts give their pure pair sums. These are precisely the edges of a complete graph on $5+l$ letters, the two sets of letters being $H,A$. Comparison of two different edge grades is one exactly at a shared end. Positive addition gives the third edge of the triangle. This proves closure and exclusion of every true axis. One input $h+z$ for each $z\in A$ suffices. Such a five-set exists in a nondegenerate four-space, for instance the complement of the ten-edge chart. This proves sharpness and disproves sufficiency of quadratic inconsistency even without disconnected parts.

In rank eight $l=5$ exhausts the complementary dimension. Every nonzero shift is one of the five or one of their ten pair sums. An extra edge type at a singleton immediately conflicts. An axis type at a pair sum propagates to every pair sum by permutations from the pure edges of $A$. Combine two such types at disjoint pairs using distinct $W$ axes. This gives an edge type at the remaining singleton and hence success. An edge type at a pair sum combines with an axis type at a disjoint singleton to make an axis type at another pair sum (use incident $W$ operands). A pure singleton combines with an axis type at another singleton to make an axis type at a pair sum. This exhausts every extra nonzero grade. For the five-set count choose two hits in 15 and 8 ways, a third hitting both in four ways excluding their sum, and a fourth hitting all three in two ways. Their Gram matrix is invertible, and their sum is the fifth. Division by $5!$ gives six. This proves the criterion.

## F.4 What occupation measures detect

The rare-sector amplification of Appendix A against $S$ is $4/3$ for either true or shifted axes, $2$ for shifted edges and zero for silent outsiders. Indeed $S$ has degree six and receives four, six or zero hits respectively. Where the ambient inventory is incompletely seeded this calculation is a linearization only. An absent class with no producing path has no growth obligation. The fastest single-seed class can grow without ever opening a true axis. In the shifted-edge double copy, the two equal comparison rows per edge can be pooled for the production recurrence. This does not demonstrate the presence of a specific copy.

The exceptional connected component has 45 meanings, degree 16 and separated rows (two different edges have distinct neighbours). Report 37 therefore gives equal limiting occupancy on completed production. The true four-space has 15 nonzero meanings of degree eight with the same conclusion. For every **single** true axis the readings agree,
$$
 \Pr_{\rm counted}(\text{hit})=\frac{4+5\cdot4}{45}=\frac8{15}.
$$
This notation denotes a ratio of counts. It applies to an external linear reader, without implying access to the axis as a resident. The observed sign has $d=1/15$, $U=224/225$, $C=g(1/15)$ and $S_{\rm spectral}=0$ with no further record. In particular this holds on the historical chart for mask 51. Even the entire five-element list of single-axis entropy readings misses the obstruction.

Two distinct such probes on the same occurrence have joint hit frequency $16/45$ on $K_A$ and $4/15$ on the true four-space. Their XOR is an old edge with hit rates $16/45$ and $8/15$, respectively. To count, an edge meets six old and ten crossing edges. Two axis hits then follow by inclusion using XOR. Thus one old edge suffices to separate these two completed laws, or exactly two co-observed axes if restricted to that menu. This comparison concerns these two hypotheses only. The same-table shifted 15-grades of the joint source are stronger substitutes against internal reads. Authentication of all shifts still costs the source's separate four trusted complementary tests at rank eight under its linear contract.

## F.5 What the taps would supply

For the historical star, taking the **five specific** tap values at phases 25, 136, 41, 4 and 17 gives the inconsistent 45-grade failure. For Origin's star use 37, 94, 99, 44 and 8. These are selected subsets, not consecutive runs. With a different declared contract that enlists every successive tap, keeps the original star and allows every positive consequence, **14 successive phases always suffice** on the historical chart, and 16 on Origin's. Both bounds are sharp over cyclic starts. This is a bound on the length of an input window to make an axis derivable. Subsequent production depth, act count, custody and traversal are separately priced.

The [independent check](axis.py) computes both decompositions, all six exceptional sets, maximality against all 210 remaining nonzero grades per set per chart, and all 28,680 pairs of outside seeds per chart against the two-seed theorem. It compares the 22-certificate decision with direct closure on all 512 starts through first success, including intermediate failures. [Exact frequencies](axis.log) refer to enumeration of cyclic starts. A single path need not visit those starts equally.
