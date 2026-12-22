# Can a completed population identify its own generators?

[Rotate the six scenes](Atlas.html) · [Exchange proof](Exchange.lean) · [Individual membership proof](Profiles.lean) · [The last bit](Ledger.lean) · [Reproduce](verify.sh)

**In a complete positive-third system, only isolated sites have recoverable original membership.** They must have been supplied. For every site with a positive neighbor, one minimum generating set includes it and another omits it. This holds even if the complete relation has repeated rows. A separate calculation shows that even the shape of the origin can be lost.

![Three starting relations on eight sites have different edge counts and one identical completion](Origins.png)

## 1. What the record forced

### Record, target and scope

Fix a population X and its entire internal relation. An origin is an unordered subset generating X under the specified rule. Demand minimum cardinality and assume a finite generating set exists. The proofs use lists to exhibit such sets. An entry repeated in a list can be removed without affecting generation, so a shortest list has no repeats. The target ignores order. We allow **all** minimum origins unless we explicitly supply additional restrictions. Generation here means membership in the least closed superset, with no clock, sequence of past events or choice of an intermediate witness in the input.

The recovery criterion is [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean). For a record R and target T, a decoder on the realized records exists exactly when

    R(u) = R(v)  implies  T(u) = T(v).

[Origins.fibre](Probe.lean) uses that theorem directly. Here the record is the completed subset inside a fixed structure. Attaching its entire labeled comparison table and every derived relation is a function of that record. The examples have identical completed subsets in identical coordinates. The obstruction survives arbitrary such processing by Origins.postprocess. For any proposed extra record M, Origins.constant_record gives the exact test inside a completion fibre. Whenever M agrees, the target must agree. All repair costs below use this test.

### The general exchange argument

For a ternary rule R(a,b,c), let closure add c when a and b are present. A reversible triple has distinct sites and admits all permutations. A site is isolated if it is on no such triple.

**Theorem 1.** Under reversible rules the intersection of the minimum generating sets consists precisely of the isolated sites. The entire origin is recoverable on this family exactly when there are no triples.

*Proof.* A site in no triple can never be produced. Suppose a nonisolated x belongs to a minimum origin G. Close the other generators to obtain D. Then x is outside D by minimality. Some triple through x must meet D. Otherwise D together with x would already be closed, hence all of X. A triple through x would then have its other two members in D, contrary to the assumption. Take a triple x,a,b with a in D. Its other site b lies outside D, or x would lie in D too. Replacing x by b recovers x through a and leaves the size unchanged. Finally, if all origins coincided, they would consist solely of isolated sites and could never generate a triple. The converse is immediate. [Origins.bridge, replace_one, can_omit, unavoidable and recover_iff_empty](Exchange.lean)

Even without reversibility, when sizes are unrestricted a site is mandatory exactly when no rule with two premises different from that site produces it. For the reverse direction take the whole population minus that one site. [Origins.mandatory_iff](Costs.lean)

### A comparison-only theorem, including equal profiles

Take a symmetric irreflexive Boolean relation B. For every positive pair a,b suppose at least one z in X satisfies

    B(t,z) = B(t,a) XOR B(t,b)   for all t in X.

Admit all such profile witnesses as positive thirds. Reversibility follows from this equation and irreflexivity. There is no assumed addition on sites. There need be no unique site with any given row. Existence of the witnesses is the closure premise.

**Theorem 2.** For any fixed site x, recovery of the truth value “x was a generator” from the completed population is equivalent to B(x,y) being false for every y. In particular every nonisolated site can also be included in some minimum origin.

*Proof.* For linked a,b choose a third z. Lift the following operation on profiles to a function f on sites. Keep sites that miss z fixed. For each site p linked to z choose a third of p,z, using b at a. This gives

    B(t,f(p)) = B(t,p) XOR (B(p,z) AND B(t,z)).

Expanding shows B(f(p),f(q)) = B(p,q) and that f sends every positive-third rule to a positive-third rule. Even if there are twins of unequal multiplicities, the **image of f generates X**. Each fixed site is present. For each moved p, both f(p) and z are in the image and they produce p. Thus f carries any shortest generating list to another generating list of the same length. A set of possible starters is closed since the possibility of starting at one endpoint transports to another. It contains a generating set, hence every site. Combine this with Theorem 1 and the fibre criterion. [Origins.transport, move, possible and membership_iff_isolated](Profiles.lean)

Choices in this argument witness existence of alternative origins. The completed relation is never given those choices. A policy that elects a convenient generating set from a completed relation remains compatible with every alternative history.

## 2. What it did NOT force

### Even an invariant of the old relation can disappear

Use the [previous eight-site relations A and B](../Report.md). In the binary vector space of dimension eight let the alternating matrix have row masks

    30, 241, 97, 33, 3, 14, 6, 2.

Define Q(x) as the sum of coordinates plus the sum of xᵢxⱼ over the positive pairs i < j of this matrix, modulo two. Its polar form is B. If Q(x) = Q(y) = B(x,y) = 1, their sum also has Q = 1. The fixed population C consists of the 136 vectors with Q = 1. The binary representation is an explicit model of the comparison law. Distinct profiles here follow from spanning and nonsingularity. Consequently x XOR y is the unique positive third. The 136 sites have 72 neighbors each, giving 4,896 unordered positive pairs and 1,632 positive triples.

Hold K = {4,8,16,32,64,128} fixed. Site labels are binary masks in decimal. Any two of {1,2,3} generate the third.

| Origin | Two additional sites | Old positive pairs | Cumulative sizes by closure depth |
|---|---|---:|---|
|A|1, 2|11|8, 19, 56, 131, 136|
|M|1, 3|12|8, 20, 53, 124, 136|
|B|2, 3|13|8, 21, 60, 131, 136|

Order B as [32,2,4,8,3,64,128,16] to recover the previous matrix exactly. The three edge counts exclude even an unlabeled isomorphism. [Shell.lean](Shell.lean) checks a 128-step generation certificate, containment, the cardinality 136, equality of all three closures, all three matrices and the edge counts. Eight generators are necessary because a k-element input can only generate among its 2ᵏ subset sums, while the completed population contains all eight unit vectors and their linear span has size 256. [Origins.minimum](Probe.lean) formalizes the argument. Under the fibre criterion, even the edge count fails. Two bits are sufficient and necessary on these three alternatives, attained by recording membership of 1 and 2. See Origins.loss, cost, label_minimum and no_continuation.

### The earlier unique first question can be anywhere

For A and B the [earlier proof](../Probe.lean) forced the first question and the second question on either branch of any successful three-comparison policy identifying the hidden original site. In the common coordinates these ordered triples are (1,8,64) for A and (32,4,128) for B. The tuple means first, after zero, after one.

**Even knowing the old shape A**, any of the 136 sites can have been first. Given the first, every one of its 72 neighbors can have been the second question after zero. With those two specified, every one of their 28 common nonneighbors can have been the second question after one. This gives exactly **274,176** possible ordered triples. The same list is realized by B.

For an upper bound these three incidences already hold in both templates. For attainment [roles.py](roles.py) transports the first tuple under each basis transvection and traverses the resulting orbit. Each step is checked to be a permutation of C preserving B and positive sums. The orbit meets the bound and contains the B tuple. Thus the set of possible tuples retains the incidence pattern, while the actual sites filling the roles can vary. Each tuple occurs in 1,440 placements of each rigid shape by orbit counting. [Orbit count](roles.log) · [Witness placements for the successive choices](roles.json)

This distinguishes the structural rule that determines access in a given incomplete population from knowledge of that population after completion. The rule also presupposes a target, a three-question budget and contingent access. No conclusion about physical occurrence or the necessity of storing a history follows.

## 3. Exact minimum repair

A fixed-length binary code for n distinct targets on one identical record costs exactly ⌈log₂ n⌉ bits. For the lower bound the fibre criterion makes such a code injective on representatives. For the upper bound assign an index and use a codebook. The codebook and shared labels for named sites are supplied conventions. A measurement evaluated only on the completed population cannot supply an origin-dependent code. [Origins.codes, bit_cost and census_arithmetic](Costs.lean) and [Origins.role_costs](Ledger.lean) check the coding statements and arithmetic.

| Requested target and prior information | Number of alternatives | Minimum bits |
|---|---:|---:|
|Any of A, M, B in the three-way example|3|2|
|Original shape up to relabeling, all minimum origins|2,701|12|
|Actual eight-site subset in fixed C|786,036,917,376|40|
|Actual subset, shape A supplied|394,813,440|29|
|Forced first site, shape A supplied|136|8|
|Ordered first and both second sites, shape A supplied|274,176|19|
|Eighth site given seven actual originals, worst case|72|7|
|Eighth site given the seven below and a specified successful tree|24|5|
|Eighth site given those seven and the old comparison row of 2|2|1|

### A fully specified reduction from 72 to 24 to 2 to 1

Mark the seven original sites W = [1,4,8,16,32,64,128]. Let x be the missing original. The following numbers are specific to this W and these supplied records.

1. **Seven marks.** There are 72 possibilities. Precisely the x in C with B(x,128) = 1 suffice. If this bit vanishes, all generators miss the second coordinate and so do their positive sums. Otherwise a path of positive additions of members of W takes x to 2. This regenerates the original basis. [Paths for every x](paths.json)
2. **A specified optimal policy.** Ask 1 first, then 8 after zero or 64 after one. For the third question use 4,16,32,128 on prefixes 00,01,10,11 respectively. The seven named sites occupy all reply words except 111. The policy distinguishes all eight sites exactly when the missing site answers 111, leaving exactly 24 possibilities. Three questions attain the binary lower bound. This supplies a successful tree with its site labels. It does not supply a decoder identifying the missing site or assert uniqueness of the tree.
3. **The old comparison matrix.** In the order W, the missing row of 2 is 1001111. The comparison matrix on W is already known. Exactly x = 2 and x = 130 give this row and the specified completion. They also have identical tree answers. Their difference is 128. The table, the query tree, all reply words and the entire completion can agree while the identity of the missing original differs.
4. **One bit tied to the original.** Retain B(x,t) for one fixed t. This repairs the two-way collision exactly when B(128,t) = 1. For instance B(x,2) is zero for 2 and one for 130. Both sites exist in the completed population. Measuring the entire current table supplies both rows and leaves unresolved which row belonged to the missing generator. Recording a comparison specifically of the old generator is extra access.

[Ledger.lean](Ledger.lean) proves outside_iff, table_iff, twenty_four, same_table, hidden_bit and exact_probe. The first uses a recursive proof checker with 72 paths. The policy criterion uses the actual decoding condition on eight positions. The table proof checks all 256 possible masks. [Native comparisons](twins.log) also check all 72 candidates and the twelve pairs remaining for the specified tree.

### Where the bit lives

In this example the span H of W has codimension one. Its radical is the line generated by r = 128. The ambient pairing is nondegenerate. The old row on W therefore identifies x modulo that line.

More generally let H be a hyperplane of a nonsingular binary alternating space and let Q be a quadratic refinement. Write H⊥ = ⟨r⟩. Since B(r,r) = 0, r belongs to H. Any two vectors agreeing against a spanning set of H differ by 0 or r. For x outside H,

    B(x,r) = 1,
    Q(x + r) = Q(x) + Q(r) + 1.

For origins constrained to Q = 1 the row distinguishes x uniquely when Q(r) = 0. When Q(r) = 1 both candidates belong to the population. The transvection Tᵣ fixes H pointwise, interchanges the candidates and preserves Q and all positive-third relations. If one candidate completes the marked generators to the full Q = 1 population then so does the other. Every additional comparison against H fails and any probe outside H, tied to the missing original, succeeds. This general argument is a mathematical deduction. The case W above is also checked in Lean.

### The same table can completely resolve a different omission

For a basis g₁,…,g₈ compute the dual vectors rᵢ by B(rᵢ,gⱼ) = 1 exactly for i = j. The seven retained vectors span the hyperplane perpendicular to rᵢ. Hence Q(rᵢ) gives a direct test for the lost bit, provided the roles of the seven sites in the old table are known. The test can be evaluated in basis coordinates from that table.

For A in increasing mask order the eight dual labels are 144,128,192,96,33,152,12,39. Only omissions of **2 and 32** leave a choice. For example if 1 is omitted, its only competitor is 145, whose Q is zero. The old table then suffices without an extra comparison. If 2 is omitted its competitor 130 has Q equal to one. This explains why the seven marks plus the table can give different answers on the very same origin.

[radical.py](radical.py) solves the dual systems in the 2,701 displayed placements and checks all pairings. It checks the full candidate list directly for each omission in A, M and B. The [counts](radical.log) classify the shapes by how many of the eight omissions leave two possibilities. The [dual labels](radicals.csv) use the order of [placements.csv](placements.csv).

| Ambiguous omissions | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Shapes |77|338|702|779|531|207|60|7|0|

Thus every shape in this census has some site whose loss is harmless **given the old table and the other seven aligned roles**. In 77 shapes every single omission is harmless under that promise. No such aligned table is included in unmarked completion. The data do not assert that a particular safe omission is canonically preferred.

### Why the global counts are exact

The following census is reproducible finite computation with two counting arguments. Its exhaustive search is outside the Lean kernel.

**Shapes.** A minimum eight-site origin must be a vector basis since its span contains C. Its Gram graph is connected. Otherwise all generated elements would remain in disjoint orthogonal summands, with no positive pairs between them, while C is connected. The initial graph A is connected and every new positive third is joined to its parents. The graph is nonsingular, and Q on the basis is fixed to one on each vector. The Gram graph therefore determines the complete quadratic form in basis coordinates.

[census.cpp](census.cpp) adds a vertex with a nonempty neighborhood to each connected graph of one smaller order. Every connected graph can arise by removing a leaf of a spanning tree and restoring its incident edges. Vertex classes are refined by neighbor counts. Among all orders inside the canonical classes the least adjacency code is used, and the number of minimizing orders is the automorphism count. Of 11,117 connected eight-vertex graphs, 2,701 pass the rank and 136-site generation tests. [Counts](census.log) · [All shapes](shapes.csv)

[verify_count.py](verify_count.py) uses different isomorphism invariants and exact within-class permutations. It checks nonduplication, automorphism orders, all exchange signatures and [actual placements](placements.csv) in C. All 2,701 placements are also closed individually. The sum of 8! / |Aut| for these distinct shapes is 80,273,378 labeled graphs.

**Independent upper bound.** [border.cpp](border.cpp) counts every connected nonsingular alternating matrix with the required quadratic sign, without graph isomorphism or closure. For even n, put m = n−1. Enumerate all alternating matrices in m variables. A nonsingular extension is possible exactly for rank m−1 and an added column t having t·r = 1 on the unique nonzero radical r. This follows by solving the bordered kernel equations. Define

    G(t) = ∑ₓ (−1)^(Q(x)+t·x).

The sign sum of the extension is G(0) − G(t) since the new basis vector has Q = 1. Squaring G(t) and grouping pairs with difference d gives zero from each nonradical d by character cancellation. Thus

    G(t)² = 2ᵐ (1 + (−1)^(Q(r)+t·r)).

If G(0) is nonzero then G(t) vanishes on valid columns. Otherwise only valid columns have nonzero values, of magnitude 2^(n/2). The sum of all G(t) is 2ᵐ, giving the counts of both signs. Remove disconnected graphs by splitting off the component of the first vertex, choosing its remaining labels and multiplying the signs of the two parts. Every component is even-dimensional because the full matrix is nonsingular. At dimension eight the negative sign is equivalent to 136 ones. [Independent totals](border.log) give 80,345,856 negative forms and 80,273,378 connected ones. The latter exactly matches the exhibited count. This also proves that any connected basis in C generates C.

**Placements and orbits.** An isomorphism of Gram graphs on bases extends uniquely to a linear Q-isometry by expanding Q in the basis. Every symmetry of the completed comparison relation restricts to a Gram isomorphism on a basis. Its extension agrees everywhere by nondegeneracy. Conversely every Q-isometry preserves C. Thus shapes are precisely the orbits of actual subsets under the symmetries of C.

To count that group take the ordered frame (6,19,12,71,39,153,1,36). It consists of three hyperbolic pairs and an anisotropic pair. At each prefix, the candidates for the next image must have the same Q and the prescribed pairings with the fixed prefix. Transvections Tₛ(x) = x + B(x,s)s for s in C perpendicular to the prefix fix it. The [independent check](count.log) traverses these moves and verifies that their orbit fills the candidate list at every step. The frame spans. Orbit and stabilizer counting gives

    |O(Q)| = 119 × 64 × 27 × 16 × 5 × 4 × 3 × 2 = 394,813,440.
    ∑ |O(Q)| / |Aut| = 80,273,378 × 394,813,440 / 8!
                     = 786,036,917,376.

**One exchange class.** Connect two shapes when a linked pair in a basis permits replacing one member by the positive third. The [move table](moves.csv) and its independent check give 29,787 undirected links between distinct shapes. The graph is connected with diameter nine. This is a distance between shapes. The named bases are connected too. The frame calculation shows that the transvections generate the full isometry group. Transvections of a generating basis suffice because T₍ₓ₊ᵧ₎ = Tₓ Tᵧ Tₓ for linked x,y. Applying one basis transvection can be realized by successively exchanging each linked member against the fixed pivot. From a placement gE the pivot g(eᵢ) gives T₍g(eᵢ)₎ g = g T₍eᵢ₎. Hence the whole orbit is reachable. Together with the paths between shapes this connects every named basis.

### Seven marks or a restricted question language

[seven.py](seven.py) deletes each of the eight basis elements in every shape. An eighth site succeeds exactly when it is outside the span of the seven and joins every connected component of their graph. These conditions characterize a connected basis, now proved sufficient by the census. Weight each case by the number of placements and divide by the number of successful eighth sites. This counts each unordered seven-site set once. [All 21,608 cases summarized](seven.log)

| Possible eighth sites | Deletions in representatives | Distinct seven-site subsets |
|---:|---:|---:|
|36|12|32,901,120|
|54|4|4,112,640|
|60|90|280,482,048|
|64|13,949|63,716,308,992|
|70|188|658,296,576|
|72|7,365|29,807,435,520|

Even the most informative seven leave 36 possible origins under the bare membership promise. A convention using at most seven unordered flags placed anywhere on C has only ∑ᵢ₌₀⁷ binom(136,i) = 154,176,832,991 outputs. This falls short of the number of origins. Eight flags suffice by marking exactly the origin. This model excludes ordering, colors and auxiliary labels.

For **fixed membership queries** asking whether specific sites belonged to the original, the exact minimum is **135**. [swaps.py](swaps.py) starts with the two possible pair types {1,3} and {1,7}, each with the same seven companions as 1 in A. It transports both ends by basis transvections and explicitly supplies [one witness for every omitted pair](swaps.json). There are 4,896 linked and 4,284 unlinked pairs. Both endpoints of every witness are checked as connected bases. A panel missing any two sites confuses those two origins. Testing all but one site suffices by the known cardinality eight. [Origins.fixed_iff](Costs.lean) is the abstract kernel proof given these witnesses and incomparability of distinct equal-size sets. The witness sweep is computational. Adaptive membership panels are a different question.

## 4. Next foundational reduction

The exact surviving ambiguity for the marked seven is a radical line. The rank-eight census finds no shape with eight ambiguous omissions. Is there a dimension-independent criterion guaranteeing a singular dual vector for full generating bases, and when can the original relation distinguish one such role invariantly? Selecting the actual historical hyperplane from C alone would already reintroduce part of the missing origin. In this example the completed population supports all admissible choices at once. Any further proposed mechanism has to distinguish the two histories 2 and 130 in the same seven-site context.

### Verification boundary

* Six local Lean files contain 52 named theorems. Lean 4.36.0 checked them individually with one job and warnings as errors. [Probe replay](Probe.kernel) · [Shell replay](Shell.kernel) · [Costs replay](Costs.kernel) · [Exchange replay](Exchange.kernel) · [Profiles replay](Profiles.kernel) · [Ledger replay](Ledger.kernel). Only the standard axioms appear. The replay excludes four compiler-generated unsafe recursive implementations. No theorem is excluded.
* [Canon and closed route lookup](routes.log) · [28 parent controls](controls.log) · [23 native checks](native.log) · [7 policy and twin checks](twins.log) · [Inputs and receipts](receipts.json) · [Additional receipts](twins.json). Each new case pairs local recovery with a SHA-256 checked core finite replay. Six blocks cover the shapes with an explicit block index. They do not by themselves prove the global code cost. The omitted-pair native sample covers 128 pairs. The full 9,180-pair certificate is separate.
* The [viewer](Atlas.html) is self-contained. Drag the plots to rotate them. Select the last scene and swap the two mates. Coordinates group bits for legibility. Lines in the left panel are literal positive pairs. [Node checks](viewer.log) exercise the projections and data without launching a browser.
* Run `./verify.sh` in this directory to verify the local and parent manifests, receipt consistency, proof logs and viewer. The `full` option also regenerates the census, native receipts, derived Lean sources, objects and vector figures using the existing local dependencies. The [audit](audit.log) separates these checks from the proofs. All generated files remain within this directory.
