# The Seven-Row Circuit Theorem

For a finite binary linear constraint system with exactly seven equations, a finite-dimensional operator solution and a shortest odd dependency of length seven,

**d(unitary) = d(Pauli) ≤ 128.**

The unrestricted question for shorter odd dependencies remains open. The ceiling in this theorem is attained with seven rows and twenty variables. The statement includes all intermediate central models containing the Pauli solutions. There is no variable cap, geometry, calibration, prescribed commutation outside rows or requirement that labels be distinct. An operator is a Hermitian involution on a nonzero complex space. Each row requires all its factors to commute and their product to be its specified sign times identity. Signed tensor Paulis include identity and the zero-qubit case.

[Open the interactive atlas](index.html) · [Sharp system](sharp.lcs) · [20 operators](sharp.json) · [Lean](Probe.lean) · [Replay](replay.log)

![Octahedron and the sign sectors](preview.svg)

This is a written proof with exhaustive finite certificates. The complete theorem is not formalized in Lean. The kernel checks are identified at the end. The two structural branches that need enumeration are the planar seven-row circuits and the one extra commutation test on a six-row circuit.

## Reduction and conventions

If the underlying binary equations are classically consistent, take scalar signs. Otherwise choose a shortest odd dependency T, meaning supports XOR to zero and signs multiply to −1. Its only nonempty dependency is T itself, by taking the smaller odd part of a partition. Write m for its length. Its rank is m−1. Thus on T every even change of row signs can be made by negating individual variables. More generally after we attain the correct product of signs for each dependency of the full row list, binary elimination adjusts the individual signs. This works on the original columns, including ones currently represented by identities.

All uses of dimension are finite. An odd system needs dimension at least four. Determinants exclude odd dimension. In dimension two, commuting nonscalar involutions share their unordered pair of eigenlines. For every such pair choose one line and read the corresponding signs, with scalar signs read literally. This gives a classical solution. An invariant summand of a solution is again a solution, so we can work irreducibly for a lower bound.

Merge identical columns **on T** by their commuting product. A column of weight two is an edge on the row vertices. Call columns of weight at least four heavy. Unused columns are ignored on T. We handle extension to the other rows explicitly. For m ≤ 6 the merged heavies are central in T. Each meets all other heavies and can miss at most one edge, which is solved for in an incident equation. Fix a joint eigenvalue sector for these central elements, absorb the scalar signs, and retain odd total parity. Thus the small-graph argument in [BOUNDS](../BOUNDS.md) gives m ≥ 5. That proof also supplies the following facts.

* Odd graph equations on a planar graph are impossible. On the square graph K3,3 the exact dimension is four. On K5 it is eight, with every disjoint pair anticommuting. In the latter case the six edges off one vertex form three independent anticommuting pairs. Diagonalize one member of each and translate a basis of the common positive sector by the others. The operators become the three-qubit Paulis tensored with an identity on a multiplicity space. Outer row products determine the spokes.
* A subdivision copies its edge operator along the path. Unused edges can be identity. On six vertices with minimum degree three, a graph missing K3,3 as a subgraph is planar by [the six-vertex check](bounds.txt). A leaf fixes a scalar and a degree-two vertex identifies two edges up to sign. Products combine parallel edges.

### The crossing rule

For a spherical drawing pair each variable's occurrences by curves, allowing curves through other curves only at transverse crossings. Row words can be placed in the corresponding cyclic orders by commutation. At a crossing of two involutions A,B the cyclic word is ABAB, with sign + for commuting and − for anticommuting. If all crossings have known signs, their product must equal the product of row signs. If just one crossing is unknown, its word must equal the remaining scalar product, so it too has a forced exchange sign.

Indeed insert vertices at crossings. In each connected component contract a spanning tree toward the exceptional vertex if present. At a scalar vertex the cyclic word may be rotated to cancel the joining pair and substitute the remaining word at the other endpoint. The resulting one-vertex planar pairing is noninterlaced, hence cancels by removing adjacent pairs. Equivalently the exceptional cyclic word times the product of the other scalar words is identity, up to conjugation. Components without exceptions contribute +1. This also proves the planar graph rule.

### The Omitted Triangle Theorem

For m=7 the heavies still commute mutually. A weight-six column meets every edge. For a weight-four column H the edges that fail to commute with H lie among the three omitted vertices. No vertex can have degree one in this set, since solving that row would force the remaining commutation. Therefore H is scalar in an irreducible representation or it fails to commute with precisely the three edges of the omitted triangle. Call the latter triangles active. This uses commutation only, with no assumed sign on a noncommuting pair.

If H is active, write a,b,c for its boundary edges. These commute pairwise. Replace the two boundary factors in each of the three rows by their product and add a positive row with ab, bc, ac. Their product is I. These products commute with H by solving the original rows. All new row commutations hold and total parity stays odd. Both eigenspaces of H now carry an odd system, so **dimension is at least eight**. The same operation works for any involution commuting with everything except a triangle in a graph presentation, even if the involution is itself an edge. A triangle of possible exceptions with at least one actual exception is necessarily fully active by the degree-one rule.

If a whole seven-row circuit has no active triangles, the scalar heavies leave an odd graph problem. A square subdivision gives four, a pentagram subdivision gives at most eight, and planar graphs are impossible. In the pentagram-only case the graph lower bound follows from the [previous seven-vertex graph proof](../incidence/README.md), applied after fixing the heavies. With active triangles a pentagram subdivision already suffices by the eight-dimensional bound. For either subdivision the sign correction uses the full rank m−1 on T, even if the edge graph is disconnected.

[cover.py](cover.py) certifies all 2²¹ labeled graphs. The [counts](cover.txt) are 1,823,707 planar certificates, 255,553 square subdivisions or supersets and 17,892 remaining graphs containing a pentagram subdivision. It marks all permutations of the 822 masks in [planar.json](planar.json), checking inclusion in a triangulation. It explicitly generates paths with at most two additional vertices for K5 and at most one for K3,3. The union covers every mask. Only the planar branch remains.

## Seven-row planar branch

### The Forest Exchange Theorem

Let H omit triangle abc, now naming its vertices. Suppose the graph on the four outside vertices is a forest with an isolated vertex. Then an active H **anticommutes** with every boundary edge.

Conjugate H by any boundary edge to obtain H′. This is independent of the edge because each product of two boundary edges commutes with H. For an edge touching the triangle other than a boundary edge, choose the conjugating edge incident there. Both it and H commute with that outside factor, hence H′ does too. For every other heavy, choose a boundary edge it meets, possible since omitted triangles are distinct. Thus H′ commutes with all the other heavies. The isolated vertex's row now gives commutation with H itself. Peel outside leaves using their row equations to conclude H′ commutes with every outside edge. Conjugating by a boundary edge interchanges H and H′. Hence HH′ is a central involution. In an irreducible block it is ±I, with + excluded by activity. This proves the claim.

### The embedding test

[types7.py](types7.py) produces spherical triangulations by face insertions from a tetrahedron followed by diagonal flips at an absent opposite edge. Each step preserves a spherical embedding. For any triangulation containing the test graph, a triangle partitions the four other vertices. The vertices on each nonempty side induce a connected graph touching all three boundary vertices. To see this, triangles filling the disk are connected across interior edges, and every interior edge has an interior endpoint since the only three possible boundary-to-boundary edges are on the rim. Each rim edge has an interior third neighbor on a nonempty side. Consequently [planes.bad](planes.py) detects exactly a 1+3 split by testing components in the **triangulation**, including its added edges.

Route each active H by two arcs pairing the four outside vertices. Stay on the same side of its triangle when possible. In a 1+3 split one arc must cross the boundary once and can do so exactly once. All other crossings are between commuting factors. The extra triangulation edges are only for layout. Thus the active set S meets a crossing mask B in exactly the exceptional crossings. Empty intersection is impossible. Maintain Z, the active triangles known to anticommute on their boundaries, starting from the forest rule. If just one crossing remains unknown the crossing rule forces it to anticommute for odd intersection size or to commute for even size. The latter contradicts activity since the other two boundary exchanges follow from the first. If no unknown remains and parity is even the case is also impossible.

Each boundary edge flips precisely the eigenvalue bits of the Z operators whose triangles contain it. Joint eigenspaces of these commuting involutions are orthogonal. Starting from any nonzero one and applying edge words gives at least 2^k distinct sectors, where k is the binary rank of the triangle-edge incidence rows of Z. This argument uses no commutation assumption among the edge words themselves.

### The finite certificates

[check7.py](check7.py) loops over **every subset** of the actual triangles of each of the 822 planar masks, with trivial scalar heavies discarded. No minimal hitting-set heuristic is needed. For an admissible case it suffices to find a Pauli assignment of dimension at most the lower bound, since the original model does not require its labels to remain nonscalar. A smaller active set's three-qubit witness extends by identity. A higher-cost witness is checked on the specific active set.

|Outcome|Count|
|---|---:|
|No exceptional crossing in some embedding|39,995|
|Excluded by forced exchanges|306|
|New three-qubit certificate|306|
|Reused three-qubit certificate|43,087|
|Four independent flip directions|39|
|Five independent flip directions|11|
|Seven independent flip directions|2|
|Total|83,746|

[Output](check7.txt) · [Matrices and crossing masks](proof7.json). The rows of each stored record are graph mask, crossing masks, forest mask, certificates and counts. A certificate is active mask, binary exchange matrix encoded by row masks, and forced mask (zero when the triangle bound suffices). Edge and triangle order is lexicographic on vertices numbered from zero.

Here is why a finite matrix certificate suffices. [fit.py](fit.py) searches for a symmetric binary matrix with zero diagonal, zero on all row pairs, annihilating every incidence row. It requires an odd number of signed exchanges when sorting the concatenation of all rows. [check7.py](check7.py) verifies those properties directly. Binary symplectic elimination splits a rank-2q alternating matrix into q hyperbolic pairs. Assign the corresponding Hermitian Pauli words, sending the radical to zero. Row sums vanish in the quotient, so each commuting row product is scalar. The parity of the products is the sorting sign because each letter occurs evenly. Sign correction on the original system completes the solution. [sharp.py](sharp.py) independently multiplies the resulting signed words for all 358 stored seven-row matrices, checking involutions, all pair exchanges, scalar row products and odd parity in exact integer arithmetic.

## The Octahedral Ceiling Theorem

The upper bound 128 is attained. Take the twelve edges of the octahedron on vertices 0–5 with opposite pairs 03,14,25. For each of the eight triangular faces introduce a variable supported on its three complementary vertices and vertex 6. Use the signs in [sharp.lcs](sharp.lcs), with one-based variable numbers followed by the sign bit. [sharp.json](sharp.json) records supports, the exchange matrix, words, row products, faces, flips and the full orbit. A word (p,x) means i^p X^a Z^b, with a in the even bit positions of x and b in the odd positions.

Place vertex 6 inside any chosen face. Only that face has a 1+3 split. With odd total parity its boundary exchanges must be negative. Repeat for all eight faces. Each edge therefore flips the two adjacent face bits. The dual cube is connected, so these flips span the entire even subspace on eight bits. A spanning tree already generates it by paths. Thus dimension is at least 128. The supplied seven-qubit solution attains it. This direct argument needs neither the full enumeration nor a prescribed sign model. The first six row supports are connected by the edge variables and the face columns include vertex 6, so the only nonempty dependency is the full circuit.

## The Private Variable Extension Theorem

With a six-row shortest odd dependency and a seventh equation containing at least one private variable, both minimum dimensions agree and are at most eight. An empty or duplicate extra row is also harmless. The argument below for the independent row assumes a private variable.

If an extra row lies in the span of T, express it using T in the two complementary ways. One gives an odd dependency with the extra row. Its length is at least m, so the complementary expression uses at most one circuit row. The extra row is empty or a duplicate with consistent sign. For the private-variable case the extra product can be enforced by assigning one private variable the signed inverse of the commuting product of the other factors. This is itself a Hermitian Pauli. Without that variable mere independence does not suffice. The same reasoning will apply with five rows.

Let F consist of the merged edges whose **every original factor** is in the extra row. They must commute pairwise in the original solution. Restrict to joint eigenvalues of the merged heavies in T. This preserves the F commutations because each merged edge commutes with the merged heavies. In the Pauli construction put the whole operator on one representative outside the test when possible, otherwise on any representative. All other representatives, outside variables and heavies initially receive identity, then one private variable absorbs the extra product. It is enough to solve the odd graph with F commuting. The zero-extra-row case uses empty F.

If the simple graph does not contain K3,3, minimum degree three is planar by the earlier check. Otherwise suppress a degree at most two vertex. An odd solution on the remaining five vertices requires K5. A leaf contributes only a scalar. A two-edge path is one operator up to signs, constrained by F if either half is in F. If a direct edge is present in parallel, it commutes with that path by incidence. Require the combined edge to participate in the test only when both channels are constrained. It then commutes with every other tested product in the given solution. Such edges in K5 must intersect by its disjoint-edge anticommutations. Implement the three-qubit K5 on the unconstrained channel when available, and otherwise on either one. This lifts all required commutations. The K5 lower bound transfers through the reductions.

For graphs containing K3,3, a copy whose tested edges pairwise intersect gives a four-dimensional solution by identity extension. [six.py](six.py) enumerates all labeled graphs containing a copy and quotients by vertex permutations. On each representative [sixall.py](sixall.py) enumerates all remaining F modulo automorphisms. [check6.py](check6.py) independently checks coverage of every subset by an orbit or a usable square. The 4,039 representatives are in [all6.json](all6.json). The finite search for a Pauli matrix is only a way to route the cases. Absence of a matrix never proves absence of a unitary solution here.

### The Wheel Exclusion Theorem

[closure.py](closure.py) records possible noncommuting partners. Start with disjoint pairs except those both tested. Whenever a vertex has only one possible exception for a fixed edge, delete that exception symmetrically by solving the vertex equation. The remaining list is an overestimate. Three kinds of impossibility certificates are allowed by [check6.py](check6.py).

* **Wheel.** A five-cycle on five of the six vertices has all its present edges pairwise commuting. In the complete graph, the complementary edges form a wheel with the sixth vertex as hub. Draw the wheel with its rim bounding the outside disk, and route the five-cycle as a star polygon in that disk. All crossings commute. Delete absent edges. Odd parity is impossible.
* **Octahedron.** After fixing eigenvalues of all forced central edges the residual graph is four-regular, hence K6 minus a perfect matching. It is planar.
* **Word.** A cyclic order of the vertices has no interlacing pair of edges with possible noncommutation. Straight chords and the crossing rule suffice.

Impossibility passes to every larger F and through graph automorphisms. The checker uses 105 wheel and eight octahedron tests before propagation. The other 194 representatives have explicit rank-six exchange matrices verified from the graph and F, including a sorting parity check by interlacing edges. [proof6.json](proof6.json) stores g, F and the packed matrix, zero for exclusions. For edges indexed i<j the pair bit is j(j−1)/2+i. [check6.txt](check6.txt) gives the totals.

### The Opposite-Edge Sector Theorem

To exclude dimensions below eight in the 194 cases, repeat the closure. With at most three possible exceptions for one edge, the exceptions are empty or form a triangle by the degree-one rule. In dimension below eight the omitted triangle argument forces commutation. Restrict to common eigenspaces of these now central edges and remove them. Repeat, preserving odd parity. In 191 cases no edges remain, a contradiction. The other three share the following proof.

The graph is K6 minus 23 and 45, with at least 25 and 34 tested. Let E be edge 01. If scalar, removing it gives the octahedron. Otherwise take either eigenspace. Edges from 0 and 1 to vertices 2–5 all preserve it. The internal edges among 2–5 are 24,25,34,35. At each i in 2–5 let Pᵢ be the product of the two incident internal edges. These products preserve the eigenspace by solving their rows. P₂ commutes with P₄ and P₃ commutes with P₅, since 25 commutes with 34. In fact

    P₂ P₄ = 25 · 34 = P₃ P₅

where numbers denote edge operators. Replace each internal pair by its product and append positive rows (P₂,P₄,D) and (P₃,P₅,D) for their common product D. This is again an odd system on each eigenspace, with E read as its scalar value. Each costs at least four, proving the required eight.

## Five rows plus two extra equations

The merged edge graph is K5, so the given dimension is at least eight. Every heavy in T meets each edge and each other heavy. Work on a joint eigenvalue sector of the merged heavies. Individual factors of each edge class preserve it, since they too meet those heavies. The core products Pₑ are pentagram Paulis on three qubits with a possible multiplicity space. A class is called full in an extra row when all its factors occur there.


### The Two Private Variables Theorem

If each additional row has its own variable occurring nowhere else, the extension admits dimension eight. The proof below is a written deduction.

Index factors in each edge class e by their two membership bits in A,B. Write U,V,H for the products at 10,01,11, respectively, and use identity for an absent type. Call e mandatory if 00 is absent. Then Pₑ = UₑVₑHₑ for a mandatory edge. The same notation applies to the weight-four classes. All factors of those heavy classes commute with all edge factors, and can be taken scalar in the constructed solution. A variable absent from T is called outside. In the construction a bit 1 at a present type means assigning Pₑ to one representative of that type. All other factors start at identity. The sum of the four assignment bits on e must be odd.

Once both extra rows commute internally and have scalar products, signs can always be corrected. Render every dependency modulo T by a representative using at most two of the five circuit rows, hence of size at most four. Its sign must be even in the given system and in the constructed assignment, since a realizable odd system of at most four rows is impossible. T itself is odd in both. This proves the sign assertion for all dependencies.

**Coefficient rules.** Every factor on e commutes with the core products on the two stars at its endpoints. Those core labels span the five-dimensional symplectic perpendicular of Pₑ. Indeed the ten labels have rank six, their four independent relations are vertex cuts, and the only cuts supported on the union of two stars are generated by those two stars (the other three vertices remain connected). Thus every factor or within-class product has the form

    Xₑ = I ⊗ X₀ + Pₑ ⊗ X₁

with Hermitian coefficients on multiplicity space, X₀²+X₁²=I and X₀X₁=−X₁X₀. For two different edges carrying mutually commuting products the four core words I,Pₑ,P_f,PₑP_f are independent. Therefore coefficients commute across edges except possibly the two index-one coefficients for disjoint edges, which anticommute.

**Two simultaneous tests.** Ignore all classes with a 00 representative and use that representative for the whole core label. Among the others, those with both 10 and 01 are flexible. All remaining classes are forced into A, B or both (use a single-test representative when possible). A forced test contains the whole class in the given realization, so disjoint edges cannot be forced into the same test.

For a flexible class take X as the product on 10 and 11 and Y as the product on 01, so Y=PₑX. The X products commute across classes, and the Y products do too. In the two-term expansion of Y the coefficients of X are exchanged. For disjoint flexible classes e,f the two index-one coefficients of X therefore both commute and anticommute, whence their product vanishes. The same holds for the two index-zero coefficients. This step genuinely requires both tests. A single anticommutation does not imply zero product.

Put Qₑ=X₁². For disjoint flexible classes QₑQ_f=0 and (I−Qₑ)(I−Q_f)=0, giving Q_f=I−Qₑ and Qₑ a projection. An odd cycle of such complementations would give a projection equal to I/2, impossible. A disjoint class forced into A forces X₁=0 by commutation with its whole core edge. A disjoint class forced into B similarly forces X₀=0. Thus on each connected component of the disjointness graph choose a 0/1 value for Q at one vertex and propagate complements, respecting the prescribed values. They are consistent by the actual operator equations, including isolated vertices. Assign the whole label to 10 for value 1 and to 01 for value 0. Every test now consists of mutually intersecting edges. Use each private variable to enforce the corresponding scalar product, then adjust signs. This gives dimension eight, already necessary on T.

Without private variables, if the full system has dimension eight and all variables occur in T, the core's multiplicity is one. The coefficient rules force every edge factor to be scalar or its signed core edge (the two scalar coefficients have zero product). Heavy factors are scalar in the core commutant. Thus such a solution itself is Pauli up to a common change of basis. This does not handle larger multiplicity.

## The Split Square Extension Theorem

There is another complete case without a private variable. Suppose T has six rows, all used columns have degree two on T, and after merging the graph is exactly K3,3. The seventh equation may cut any parallel classes. Then equality holds, even when the extra row must multiply to a scalar with no outside variable.

Use the two-qubit square representation with multiplicity M. Each edge factor commutes with the two core lines through the edge, whose labels span the three-dimensional perpendicular. Thus the product Xₑ of the factors included in the extra row has the expansion above with a two-qubit core. A full class gives Pₑ and an absent class gives identity. Assume the extra row uses only these factors, since the private case is done.

The squares of all coefficients commute with all coefficients by the coefficient rules. Fix a nonzero joint eigenspace on M. Expand the scalar extra product in the core Pauli basis. At least one term has nonzero coefficient and core label zero. Let S be its index-one choices. They include all full classes, exclude absent classes and sum to zero in binary core labels. Each selected index-one coefficient has nonzero scalar square on this sector. Divide each by its positive norm to obtain involutions with the same signed exchanges as the core labels on S. If this exchange matrix has rank 2r, the multiplicity is at least 2^r. Indeed symplectic elimination gives r independent anticommuting pairs by taking phased products, and joint eigenvalue flips prove the dimension bound.

Realize this matrix on r qubits by Paulis Dₑ. The all-ones vector is in its radical since the selected labels sum to zero, hence the product of these Dₑ is scalar using the radical-zero construction. Full labels are isolated in this matrix by the original scalar index-one coefficient and can take Dₑ=I. On each selected partial class put Pₑ⊗Dₑ inside the test and I⊗Dₑ outside. For an unselected class put its core operator outside. Place full labels inside. The original square is preserved, and the extra row commutes and has scalar product. Use sign correction as before. The construction costs at most 4 dim M. In fact four dimensions always suffice here. If there is no full class use all outside. Otherwise every selected edge intersects the full one. The selected subset is contained in the union of its two lines. Each line contributes either both other cells or neither, since one alone has a binary component independent of the full cell and the opposite line. Zero sum with the full cell requires exactly one completed line. This line suffices without auxiliary qubits.

## Scope and reproduction

[replay.sh](replay.sh) replays the frozen fixtures, graph coverage, exact matrices, native checks, single-file Lean and visualization tests. [SHA256SUMS](SHA256SUMS) lists the outputs. The earlier route receipts are in [prior.log](prior.log) and [replay.txt](replay.txt). The canon queries cover binary LCS, omitted triangle, Pauli and exchange. The argument uses signed product relations explicitly. It does not derive signs from a generic symmetry or from unsigned data.

[Probe.lean](Probe.lean) and [Probe.log](Probe.log) check the triangle product identity, reachability under XOR generators, 128 distinct flip masks for the supplied seven generators, the action equality for equal compiled products and the abstract two-case recovery collision. Only standard axioms occur. The group, spectral, topological and coverage arguments above are outside Lean. [native.py](native.py) checks all seven sharp row products, comparison rank 14 and the two-input repair, with [expected SHA-256](native/sharp.checked), [result](native/sharp.out) and [log](native.txt). The local quantum call is a two-state control. [test.js](test.js) checks the atlas calculations and generated SVG strings in a mock DOM ([log](test.txt)). It does not check actual browser layout. The atlas's six-row cases show the private-variable test only.

## 1. What the record forced

The entire omitted-triangle branch is closed. A shortest odd dependency of length seven cannot separate the dimensions, and the largest minimum dimension in that branch is exactly 128. The other complete subcases above narrow the search. The absolute finite-gap intervals remain **12–27 variables and 7–19 equations**. Allowing an infinite Pauli minimum changes the upper endpoints to 24 and 18. See [prior bounds](../incidence/README.md).

## 2. What it did NOT force (exact collision witnesses + supplied choices)

Seven equations alone do not specify the minimum dimension. On [the same supports](sharp.lcs), replace the sign bits by zeros to get dimension one, while the displayed signs give 128. The probe below is supplied for these two inputs only. Separately, a commuting extra row need not be scalar. In a square with three parallel copies of every cell, put the cell on one copy and identity on the others. Test the three first copies from one line. Putting all three cells on the tested copies gives a scalar. Moving just one onto its second copy leaves a nonscalar product, still with all required commutations. Sign changes cannot alter that defect. This is a collision of assignments, not a strict dimension gap.

## 3. Exact minimum repair

For the two octahedral inputs with row count as the record, allow the XOR of the seven sign bits as the added observation. Return 128 for odd and 1 for even. Both answers occur, so one bit is necessary and attained. In fact this decoder works for arbitrary future sign changes on the fixed supports by rank six of their incidence matrix. No new supports are promised.

## 4. Next foundational reduction

The unresolved seven-row regimes have a shortest odd dependency of length six with an extra row lacking a private variable outside the split-square result, or length five with two extra rows outside the proved cases. The scalar-product constraint must be tested together with commutation. In particular the 4,039 six-row graph tests alone cannot certify unrestricted equality for all seven-equation inputs. The remaining target is to characterize which scalar products can be attained by partial edge classes in the larger graph cores.
