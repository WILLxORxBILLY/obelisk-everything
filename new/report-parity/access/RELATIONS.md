# Where the extra bit has an answer without choosing a marking

Fix a finite connected start with the extra dimension. A list of reached expressions gives a **relation** if their comparison rows sum to zero against the entire start. Repetitions count. The silent total is a formal query. There is no requirement to fire at a silent pair.

**Exactly on these lists, every extra marking gives the same XOR of the individual marks.** This is the intrinsic bit of a relation in this start. It need not have any preferred allocation to the individuals.

For the [positive presentation](../before/ENVELOPE.md), write $R$ for all silent parities and $H$ for those whose translation preserves the reached set. By the [index bound](../before/GEOMETRY.md#the-one-missing-bit-in-a-fibre) there are two classes in $R/H$ when an extra marking exists. Each extra marking vanishes on $H$ and is nonzero somewhere on $R$, so on $R$ its kernel is precisely $H$. For a list with total $s$ the XOR equals $l(s)$ by additivity. Hence the common bit is **zero exactly for $s\in H$**. If $s$ is outside $R$, add $B(-,t)$ to the marking with $B(s,t)=1$ to change the answer. The new marking is extra as well. A single start position can serve as $t$ by spanning.

[Relations.lean](Relations.lean) proves both directions (`canonical`, `false_iff`). It takes `Covers` explicitly. The finite index bound is a paper theorem. The promised relation can be checked against the entire bank of starting positions (`certified`). A group can sum to silence *among itself* without satisfying this promise. See the first triple in [the seven-name example](native/RELATION.md).

## When charge changes on the radical

Here there is a remarkably simple internal answer, even on disconnected lists. For a relation of length $n$,

$$\text{bit} = (n + \#\{\text{positive unordered pairs of positions}\})\bmod 2.$$

Indeed the [original charge](../before/Orbit.lean) is additive on $R$, vanishes on $H$ and takes one somewhere on $R$. Thus on $R$ it gives exactly the intrinsic answer. Each reached expression has charge one. Expanding the charge of the total proves the formula. The comparisons and a running parity suffice (`expansion` and `visible`). This test is a mathematical decision tree. [The turn word theorem](COMPILE.md) also gives one final comparison on connected lists, without a running parity.

## When charge is silent throughout the radical

By the earlier classification, if the extra bit exists here the attained points are the pairs on $m=4k\ge8$ sites. Two pairs meet if they share exactly one site. The bit of a relation is zero if every site occurs evenly, one if every site occurs oddly. These are the only two possibilities since every pair tests whether its endpoints have different parities. Charge gives zero in both cases.

**For distinct participants the only ambiguous internal table is exactly $k$ separate triangles.** For eight sites it takes six distinct participants. [Relation.obl](native/RELATION.md) verifies that minimum example. On one side are two triangles of site pairs. On the other are two three-edge stars on disjoint sets of four sites. Every position meets two others in both experiments. Adding the six edges gives respectively the empty set and all eight sites. By [the closed-list theorem](LOCAL.md), no sequence of internal comparisons and products separates them.

### Proof, allowing repetitions

Make a graph on the list positions by positive comparison. In each component containing an edge, the site pairs use a connected set of $s$ sites. Its support is disjoint from all other components. An intersecting pair would be adjacent, and a duplicate would meet its twin's neighbour.

Close the internal comparison rows of this component under positive addition. This calculation uses only the table. Following a simple site path gives every pair on its sites, and adding two meeting pairs gives another pair. Two site subsets answer identically on the component exactly when their difference is empty or full on its support, by connectivity. Hence there are $\binom{s}{2}$ reached rows for $s\ge5$, and three for $s=3,4$. For $s\ge5$ the sites are recovered from the closure as the largest cliques. Any mutually intersecting family with no common endpoint has size at most three, whereas stars have size $s-1$. Each position belongs to exactly two such stars. This recovers degree parity, with multiplicities, on that component. It decides the global bit under the relation promise.

The remaining components have three or four sites. Each is complete multipartite with two or three nonempty parts. A part consists of copies of an edge and possibly copies of its complement on four sites. Silence of the total within this component says the three part sizes have equal parity, counting the absent third part as zero. For an all-odd answer the support must use four sites.

* With distinct entries an isolated edge would preclude the all-even answer. A part of size two forces complementary pairs on four sites. By the parity condition every nonempty part then has size two. Each such part covers all four sites and the answer is forced. The only remaining possibility is three singletons per component. For an all-odd realization these triangles must each use four sites, exhausting $m$. Conversely realize them as stars for one and triangles for zero.
* With repeats let $c$ count the nontrivial components and $d$ the isolated positions. The latter are copies of disjoint edges. Ambiguity requires the small multipartite components just described. It occurs exactly when either $d=0,\ m=4c$, or $d>0$ is even and $m=4c+2p$ for some even $p$ with $2\le p\le d$. Indeed an even realization takes even multiplicity at every isolated edge and an odd one takes $p$ disjoint isolated edges each with odd multiplicity. For sufficiency realize the even side on three sites per component, repeating the triangle edges by part, and place all isolates on one unused pair if present. For the odd side use four sites per component. For odd part sizes repeat the three star edges. For even sizes start with the triangle realization and replace one occurrence by its complementary edge, toggling all four parities. Give the $p$ isolated pairs odd multiplicities totalling $d$.

Thus **connected relations in a fixed geometry always determine the bit from within**, even with repetitions. With repetitions and no connectivity requirement the minimum ambiguous length is $m/2$ by site coverage and the isolated example. Requiring a positive neighbour for each position makes it $3m/4$. The classification of internal tables is by hand.

## What is fixed across experiments?

These results hold within a fixed ambient geometry. Even a connected list cannot always identify which ambient case it belongs to. Consider the seven mutually positive seeds of [Relation.obl](native/RELATION.md) themselves. They form a relation with bit one. Compare a different start whose first seven seeds have the same table and whose eighth seed meets just the first four. Their sum $r$ over the first seven is still radical. Here $r$ has charge $7+21=0$ modulo two. The eighth seed plus the first four is also radical, of charge $5+6+4=1$ modulo two. Charge therefore changes on the radical, so the first seven now give bit zero. The extra class exists by the [charge construction](../before/ENVELOPE.md#where-the-extra-bit-comes-from). The same connected internal table gives opposite intrinsic answers in two starts. Both starts have rank six. No contact with the eighth participant was part of the seven-role test.

This is sharp in number of connected roles across the two cases. A discrepancy requires an odd cover in the exceptional case, since the other case reads just charge. A connected graph covering at least eight sites has at least seven edges. Across two exceptional starts the same recovery argument works on connected lists without knowing the site count.

[Evidence and assumptions](INDEX.md)
