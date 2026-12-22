# No amount of separate cut data reveals whether a fourth phase is compulsory

This connects [COPY](S12.md), the [six-endpoint fan](../Grand-Weave-01a28996/Fifth/Fan.md), the [polarization collision](S16.md), and [signed completion](Completion.md) in one experiment. Its data are observations of repeated legal encounters. The unknown is a law of multiplication. The cost in question is the order of its smallest faithful signed group.

## Fifteen charges on six unnamed endpoints

Take the even subsets of six endpoints as a five-dimensional binary space W. Use symmetric difference as addition. The full set r is the radical of the intersection parity pairing. Modulo r there are 15 nonzero classes, each with exactly one two-element representative. These pairs are the participants. They interact precisely when they share one endpoint and the result has the two remaining endpoints. The lift from a class to its pair adds on active triples but misses by r on independent silent pairs. This is exactly j from Completion up to a linear coordinate change. Indeed positive addition gives the linear map from the universal space, all pairs generate the even subsets and both dimensions are five.

Give each edge ij a bit bᵢⱼ. It is measurable by comparing A(AB) with B where A has label ij and B has any eligible label. On W put

    Q(x) = Σ_{i<j} bᵢⱼ xᵢ xⱼ.

The value on a pair is exactly its edge bit. Every assignment is realized by using just the upper triangular part for the multiplication sign. No untested local compatibility is being assumed about those 15 bits. Reversing the order on two incident edges tests the XOR on the triangle they span. Thus changing a cut of edge signs leaves all these order tests invariant.

The square of the full set has bit Q(r)=Σ bᵢⱼ. Its commutation with a pair ij is the sum of the two vertex degree parities of the marked graph b, by polarization. Restrict the possible preparations to graphs with all degrees even. Every preparation now has central r. By the completion theorem, an even edge count permits a 32-element realization. An odd count forces 64 and a central square root of minus identity.

## Two populations with identical data

There are 1,024 even-degree graphs. Choose all ten edges away from a fixed vertex freely and complete the five incident edges uniquely by degree parity. Exactly 512 have each total parity since toggling a triangle interchanges the two populations. Give each population its uniform distribution.

An experiment selects a bipartition and sees every edge bit crossing it. Whichever cut is chosen, at least three vertices lie together. Toggle the three edges among those vertices. Every degree remains even. Every observed bit stays fixed. Total parity reverses. This bijection proves **equality of the entire observed distribution at every cut**. The required group size differs for every member of the two populations. Repeated trials on independently drawn laws, even with adaptive selection of the next cut, have exactly the same transcript law, by induction on the observed past.

Two cuts on one held-fixed law suffice. Group the endpoints in pairs 01,23,45. First isolate 01 and then isolate 23. Only the three internal edges are absent from the union. At each endpoint there is exactly one unknown edge, fixed by degree parity. This recovers the whole graph. One cut fails even for the single target bit, so two is sharp.

[Exact enumeration](cuts.py) finds 180 successful unordered pairs among the 465 pairs of distinct nontrivial unoriented cuts. [Output](cuts.log) · [All 1,024 laws and successful pairs](cuts.json). The Obelisk finite operation checks all 31 individual cuts and the exhibited pair by blocks of difference graphs, with the zero graph present in every block. A collision is equivalent to an odd graph vanishing on the observed coordinates, since the domain is linear. The separate Python check compares whole histograms.

## General cut threshold

On n≥3 endpoints, with even degrees and the same total-parity target, k simultaneous cuts assign each vertex a k-bit signature. If three vertices have the same signature their unseen triangle defeats recovery. If every signature occurs at most twice, the unseen edges form a matching and degree parity repairs them all. Consequently **the least k is ⌈log₂ ⌈n/2⌉⌉**, even for adaptive queries by following the zero-answer path. This last statement is about graph recovery. The 32/64 interpretation was proved for six endpoints.

The distinction is experimentally important. Comparing separate distributions can never identify this branch. Preserving the identity of the tested law between two queries can. No increase in per-edge precision is involved.
