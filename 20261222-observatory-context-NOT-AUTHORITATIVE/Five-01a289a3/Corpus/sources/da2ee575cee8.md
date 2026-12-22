# When positive pairs force composition

[Nine interactive 3D views](Atlas.html) · [Proof audit](audit.log) · [Reproduction](verify.sh) · [Previous result](../Report.md)

## 1. What the record forced

**In the full binary norm-one populations of dimension at least six, global inconsistency of the induced two-element matchings is equivalent to rigidity under every positive self-map.** This removes the assumption that maps already preserve ternary composition. A single six-dimensional exception explains the boundary. The theorem concerns which maps are possible. It entails no event, privileged site, permanent storage or direction of time.

Let V have dimension n = 2m over the binary field, Q nonsingular with alternating polar form B, C the full set Q = 1, q = 2^m and ε the sign of the quadratic Gauss sum. A positive self-map is any function C → C satisfying

    B(x,y) = 1  implies  B(fx,fy) = 1.

Only this implication is required. In particular the function can a priori identify sites or add positive pairs. A positive pair has third x+y in C. Its comparison row on C is the XOR of the two input rows. This description uses all rows simultaneously and contains no origin choice.

| Population | Every positive self-map bijective | Every positive third preserved |
|---|---|---|
| Dimension 2, either sign | Yes | Yes, vacuous for plus |
| Dimension 4, plus | No | Yes |
| Dimension 4, minus | Yes | Yes |
| Dimension 6, plus | No | No |
| Dimension 6, minus and all dimensions ≥8 | Yes | Yes |

**Connection to global inconsistency.** For any r in C consider all pairs {x,x+r} with B(x,r)=1. Between two different pairs, positive adjacency picks a reciprocal matching. A section chooses one member per pair compatibly with every matching. The [earlier count](../../parity/Proof.md) gives the number of reversing triangles through each edge of this matching system.

    D = 2^(2m−4) − ε 2^(m−2) − 2.

For m ≥ 3 every r has at least two pairs. A reversing triangle precludes a section. Conversely, if every triangle agrees, transporting either member from any one pair gives a section. Thus D > 0 exactly when there is no section, and D = 0 precisely for dimension six plus in this range. The table proves equivalence with rigidity and with preservation of every third, by classification within this family. The dimension-four minus case shows why the range matters. This equivalence does not make inconsistency a causal mechanism.

### Proof of the table

For m ≥ 2 the Gauss sum has magnitude q by squaring and using cancellation of nontrivial linear characters. Translating by u gives

    N = |C| = q(q−ε)/2
    ∑_{z∈C} (−1)^B(u,z) = −ε(q/2)(−1)^Q(u)     for u ≠ 0.

Since q/2 < N these rows separate all of V. For the adjacency matrix A the indicator of a link is half of one minus its character. Expanding the product of two indicators at distinct sites uses the characters of x,y,x+y. This gives degree k and the numbers λ, μ of common neighbours for adjacent and distinct nonadjacent sites.

    k = q(q−2ε)/4,     μ = q(q−4ε)/8,     λ = μ + εq/4
    (r,t) = (q/2,q/4) for plus, (q/4,q/2) for minus
    A² = (r−t)A + rt I + μ J.

Here r is a spectral parameter local to this proof, and J is the all-ones matrix. Distinct nonneighbours of y represent the nonzero classes of y⊥/⟨y⟩ exactly once, since adding y flips Q there. In this symplectic quotient any distinct pair has a common positive neighbour by independence of its two linear equations. Also, two adjacent sites span a nonsingular plane whose perpendicular contains a norm-one site since it is nonsingular of dimension at least two. These give paths of length at most two inside each nonneighbour row and in the complement graph respectively.

**Why one surviving nonedge is enough.** The general automorphism-or-colouring dichotomy for primitive strongly regular graphs is established in [Roberson, Homomorphisms of strongly regular graphs](https://alco.centre-mersenne.org/articles/10.5802/alco.50/). Here is an integer certificate proof adapted to this setting, including the disconnected small case.

Set G = A+tI and P = N(rI−A)+(k−r)J. Substitution gives GP = 0 and P² = N(r+t)P. Take rows p of P, and rows g of NG−(k+t)J augmented by N(k+t)(r+t) columns of ones. Expanding shows Gram(p) = N(r+t)P and Gram(g) = N²(r+t)G. Thus the entrywise inner product of the two Gram matrices is zero. Replacing p(x) by p(fx) preserves it because Gram(g) vanishes off the diagonal and edges, and f preserves edges. This inner product equals

    ∑_{i,j} (∑_x g(x,i) p(fx,j))².

Each summand vanishes, so G P_f = 0 for P_f(x,y) = P(fx,fy). Suppose x and y remain distinct nonneighbours. For every neighbour z of x, fz differs from fy since fz sees fx. Thus P_f(z,y) ≤ P(z,y), strictly if a nonedge became an edge. The diagonal term in the x,y equation is unchanged. Since both weighted sums are zero, none decreased. This propagates preservation to every such z. The two path properties propagate first along the row of y, then to all rows. The map is injective and hence an automorphism. Otherwise its image is a clique. [Lean certificate](Rigidity.lean) · [Small model](Block.lean)

An independent set spans a totally B-isotropic subspace of dimension at most m. On it Q is linear, so at most q/2 sites have norm one. For w pairwise adjacent sites the binary Gram matrix J+I has rank at least w−1, giving w ≤ 2m+1. A clique image would require q−ε ≤ 2m+1. This fails for m ≥ 4 and for dimension six minus. In dimension four minus a clique of five would have its first four as a basis, and the fifth would be their sum by its four pairings. Its norm would be 4+6 = 0 modulo two, impossible. Thus the maximum is at most four, too small to cover ten sites by fibres of size two.

Automorphisms carry XOR rows to XOR rows, hence preserve every third. They extend linearly by choosing any basis from the spanning population. Its image has the same nonsingular polar matrix, and every remaining image is forced by its comparisons with that basis. The norm on a basis and the polar matrix determine Q. Dimension four plus is two disjoint triangles. One can identify the components, yet every triangle maps bijectively to a triangle. Dimension two gives a singleton or one triangle. [Lean implications](Third.lean) · [Quadratic bridge](Bridge.lean)

## 2. What it did NOT force

### A map that destroys all 56 compositions

Represent dimension six plus by the even subsets of eight labels modulo complementation, using intersection parity and Q(S) = |S|/2 modulo two. The only radical before quotienting is the all-ones vector. The 28 norm-one sites are the edges of the complete graph on eight labels. This realizes the plus form. For completeness, splitting off hyperbolic planes through nonzero singular vectors reduces any such form to planes. A singular vector exists in dimension at least four by the count above. In dimension two the sign determines the plane, so sign and dimension suffice.

Identify the labels with three-bit strings. Send edge ab to edge {0,a XOR b}. Two incident edges have distinct nonzero colours and their images meet at 0. Yet the image of any true triangle is a three-edge star. For example 01 and 02 are fixed while 12 becomes 03. All 168 links survive and all 56 thirds fail. [Lean witness](Octet.lean)

Every proper collapse is of this kind up to the choice of partition and assignment of colours. Seven pairwise intersecting edges must form a star, since any intersecting family without a common endpoint lies in a triangle. Capacity forces seven colours of four disjoint edges each. Conversely every partition into seven perfect matchings works, with any image star and any colour permutation. The [exact cover enumeration](census.py) branches on the first uncovered edge and all disjoint matching choices covering it. The 6,240 partitions split into six relabelling classes of sizes 30, 630, 420, 2,520, 1,680 and 960. This gives 6,240 × 8 × 7! = 251,596,800 collapsing maps. There are also 8! automorphisms because the eight maximum stars recover the labels and their pairwise intersections recover the sites.

There is no partial loss of true triples here. One preserved triple or one distinct nonedge that stays a distinct nonedge excludes every collapse. Any further positive map is injective on a clique, so postcomposition preserves exactly the existing fibres. This is a statement about function composition with no temporal premise.

### Scope of the conclusion

Global inconsistency alone cannot protect an arbitrary record. The constant map erases the entire structure when positive links need not survive. Even with link preservation, changing the target to a sufficiently large complete graph allows arbitrary injective labellings. The theorem uses a self-map of the full specified population. The relation forces constraints on such maps. It neither selects a map nor entails that one occurs.

## 3. Exact minimum repair

For each record R and target H the test is [Obelisk.recovery_iff_constant_on_fibres](Third.lean). A decoder on realized records exists exactly when R(x)=R(y) implies H(x)=H(y). For arbitrary auxiliary bits the exact cost is the ceiling of log₂ of the largest number of distinct targets on a record fibre. Number the targets separately within each fibre to attain it. Restricted questions require their actual answer vectors to separate those targets.

* **Third image.** Hold f(01)=01 and f(02)=02. The common neighbours are exactly 12,03,04,05,06,07. Identity and five star maps realize all six images of 12. Three arbitrary bits are necessary and sufficient. Three adaptive comparisons suffice. Ask 03 first. A no leaves 12 and 03, separated by 04. A yes leaves 04 through 07, split by 45, then 04 or 06. Four fixed comparisons 03,04,05,06 suffice. After possibly complementing each column, any fixed comparison has at most two yeses. Six distinct three-bit words need at least seven ones, exceeding six. [Lean lower bound](Repair.lean)
* **Original input given a known collapse and its output.** Four sites per matching require two bits. For a known matching, compare with edges connecting its first member to its second and third respectively, using one endpoint from each. If probes must be fixed before the matching is given, four are necessary and sufficient. Every pair of disjoint edges extends to a matching, and every matching occurs by relabelling. Of 3,276 triples of probes none separates all such pairs. Of 20,475 four-probe panels 7,000 do, including 37,47,57,67. [Census](census.log)
* **Preservation as a law.** Requiring one true triple suffices and zero does not. This is a restriction on admissible maps. A bit reporting whether a map collapsed cannot invert a four-element fibre.

### Exactly four additional sites

Allow arbitrary positive self-maps of the enlarged population. Its 35 available extra sites are balanced cuts of the eight labels modulo complementation. Each cut sees crossing edges. Two cuts see each other precisely when the chosen halves intersect oddly.

The [extension census](extend.py) checks every set through size four. For each old partition a permissible colour for a cut is a matching entirely internal to the cut. Assign such colours with different colours on linked cuts. Any success gives a map into an old star. All sets of one, two or three succeed. Exactly 280 of the 52,360 quartets fail. These are precisely the pairwise positive quartets, one orbit consisting of T+a for a in A, with |T|=3, |A|=4 and one remaining label. Relabel as T=012, A=3456, remaining label 7. Along that sequence the numbers of feasible partitions are 6,240, 2,880, 1,080, 264, 0. [Deletion witnesses](witnesses.log)

**Why even moving old sites to new ones cannot evade this obstruction.** A seven-clique is one of the eight old stars or the four cuts together with 07,17,27. With one cut there are at most four mutually intersecting crossing edges. For two cuts the common crossings form disjoint complete bipartite graphs of sizes 1 by 1 and 3 by 3, giving at most three mutually intersecting edges, also an upper bound with three cuts. All four have exactly the three common crossings listed. There is no eight-clique.

Each old star maps bijectively to a seven-clique. If two stars have the same image, any different image must intersect it in at least two vertices, since the two corresponding source edges are distinct within the third star. Only the ninth clique and the star at 7 meet that often. Their intersection has size three, so at most three stars could map to each if both occur. Eight stars cannot fit. If all images coincide, each added site's image must miss a vertex of that clique by the absence of an eight-clique. Its colour is therefore absent from the cut's old neighbours. A matching avoiding two different cuts would have to pair the odd-sized intersection internally, impossible. Four distinct missing colours are needed, each matching using one of the three edges inside T. This is impossible even if the added sites map outside the clique. [Lean missing-colour argument](Missing.lean)

Thus the eight star images are distinct. The ninth meets just four old stars and cannot participate. The old sites are permuted by a relabelling. Each new site has 16 old neighbours, exceeding the old degree 12, and has a unique old neighbourhood. The full map is an automorphism.

### The 45-link theorem and its nine-cell proof

Fix those four cuts. Retain all 168 old links and **no mutual links between cuts**. Use the resulting graph for both source and target. Choose any subset of the 64 crossing links. The minimum number that forces all old thirds is **45**. This is a design minimum. Some larger panels still fail.

Every seven-clique is now an old star, so the preceding repeated-star argument reduces any failure to a common image star. A collapse exists exactly when one can colour the old edges by seven perfect matchings with a colour missing from each retained cut neighbourhood. Sufficiency follows by mapping the cuts to those missing colours in a star. Necessity follows from the absence of eight-cliques. Hence the issue is precisely whether every allowed map recovers the old input from its image. A star collapse witnesses a four-way collision against Obelisk.recovery_iff_constant_on_fibres, and injectivity on the old sites supplies its inverse.

**Construction.** For cut T+a retain the edges from T to A minus a, and also those from T to 7 except when a=3. The row sizes are 9,12,12,12. For a missing colour, at least one vertex of the odd set T must be matched outside T. Its partner can only be a, or 7 when a=3. These options are disjoint across cuts. Hence four different colours are needed. At most two outside partners are possible in each case, so a pair inside T is necessary for each colour. There are just three such edges. [Lean proof](Thin.lean)

**Lower bound by charging deletions to nine cells.** In row a write the 16 crossing edges as a four by four array with sides T+a and (A minus a)+7. Call the three by three subarray T against A minus a the interior. Suppose no collapse exists.

1. If a deleted interior edge has any disjoint deleted edge in its row, one of the first four colourings below extends to a collapse. Consequently a row containing a deleted interior edge can have at most four deletions. Indeed all others must meet it. If they use both endpoints, a deletion on one arm is disjoint from every deletion on the other. Both arms can then contain only boundary edges, at most one on each arm.
2. Thus every row with d > 4 deletions uses only the boundary. Let U be the vertices t in T with t7 deleted, and V the perfect matchings of A whose edge at a is deleted. There are three matchings, 34|56, 35|46, 36|45. The only uncounted possible deletion is a7. Hence d ≤ |U|+|V|+1.
3. Charge that row the rectangle U × V. If two rows share a cell (t,M), both omit t7 and the respective edges at their labels in M. The last two colourings below cover the cases where M pairs the two labels together or separately. Either gives a collapse. The charged rectangles must therefore be disjoint.
4. For u,v ≤ 3, the inequality (3−u)(3−v) ≥ 0 gives 3(d−4) ≤ uv. Rows with at most four deletions charge nothing. The total area is at most nine, giving at most 16+3 = 19 deletions and at least 64−19 = 45 links. [Lean grid bound](Grid.lean)

Here are all six witnesses. The 32 digits give the colours of the 28 edges in lexicographic order followed by the cuts 0123 through 0126. A colour i maps to the star edge joining 0 to i+1. Relabel T and A independently, leaving 7 fixed. Additional deletions preserve the colouring.

| Omitted in row 3 | Omitted in row 4 | Colour string |
|---|---|---|
| 04,15 | — | 01234564623153056251046412033041 |
| 04,37 | — | 01234563426155602401635413203301 |
| 04,17 | — | 01234565421633062460155413203015 |
| 04,35 | — | 01234563625144506213056402133301 |
| 07,34 | 07,34 | 01234566423153502465011406236601 |
| 07,35 | 07,46 | 01234566325145402306411653206601 |

[Lean verifies these six colourings](Six.lean). [Permutation check](grid.py) verifies the six orbits of sizes 72,36,72,72,18,36 cover the stated cases. An independent [search over retained links](thin.py) intersects bitsets of compatible partitions. It first rules out row deletions containing a pair that alone permits collapse, and prunes partial choices when a partition already works with all remaining rows full. It returns 7,040 minimum labelled panels for the fixed quartet and [45 explicit single-deletion witnesses](thin.json). The count concerns this fixed four-site design. Allowing mutual links at a price changes the optimization.

### Verification boundaries

[Lean 4.36.0](version.log) checked 44 named theorems in eleven local files, with the warning-as-error flag, one job, standard axioms only and separate kernel replays. The conditional certificate theorem, quadratic transfer, capacity implication, explicit counterexamples, third-image probe bounds, missing-colour contradiction, grid inequality and six colouring checks are formalized. Constructing all-rank certificates, the geometric counts, the orbit reductions, clique arguments and the assembly of the classification are mathematical arguments here. This is not an end-to-end Lean proof of the whole table. [Numerical checks](geometry.log) cover both signs through dimension ten and the 63-site completion.

[Native Obelisk](native.log) checked 17 paired recovery and finite requests with [SHA-256 receipts](receipts.json), including colour zero of each of the six grid witnesses and 45 single-deletion maps. These calls check finite target fibres. The exhaustive enumerations run separately. [Control replay](controls.log) covers 24 previous pairs. [Route checks](routes.log) record the canon and closed searches. The [viewer test](viewer.log) exercises the projected diagrams in JavaScript with two angles. Coordinates illustrate incidence only. Run sh verify.sh to validate the recorded evidence, or sh verify.sh full for regeneration with the same local dependencies.

## 4. Next foundational reduction

There are three distinct meanings of a repair. Four suitably placed singular sites suffice when the set can be chosen. Requiring symmetry under every automorphism of the original population makes the only nonempty choice all 35 cuts because permutations of the eight labels act transitively. Requiring closure under the ambient positive third also makes a single admitted cut generate all 35. Adding a crossing edge exchanges one label from each side, and repeated exchanges reach every balanced cut. The successive closure sizes are 29,45,63. This 45 counts sites, unrelated to the link budget above.

The full 63-site population is rigid by the same certificate. All nonzero vectors have degree 32, common-neighbour count 16 for distinct inputs and spectral parameters r=t=4. The complement has diameter two. Within the nonneighbours of a fixed y, any two distinct nonzero quotient classes have a common positive neighbour by linear independence, and coincident classes impose just one equation. Independent sets and cliques each have size at most seven, and 49 < 63.

The original population recovers its eight labels as maximum stars and hence the entire family of 35 potential cuts. It also recovers the family of 280 minimum quartets. No individual cut or quartet is fixed. The unexpanded population is already closed under positive thirds. The precise remaining question is which internal rule, if any, requires a definable family of potential distinctions to be included as actual sites. No such inclusion follows from the original closure rule.

### An exact answer for an unmarked completion

Fix the completed 63-site relation and ask for the original 28-site norm-one subset on these same sites. Every quadratic refinement with this polar form differs from a reference plus form Q by a linear functional. Nonsingularity identifies it uniquely with

    Q_u(x) = Q(x) ⊕ B(u,x).

Translation by u multiplies the Gauss sum by (−1)^Q(u). The plus refinements are precisely the 36 choices Q(u)=0. Their subsets C_u are distinct because the comparison rows separate vectors. Every one gives the same completed graph after admitting one foreign site and closing under positive thirds. The transvection x ↦ x+B(u,x)u exchanges Q and Q_u for singular u. Hence the completed relation cannot prefer an original even by symmetry. This counts actual subsets on the same carrier. They form a single orbit if only the isomorphism type is requested.

Against Obelisk.recovery_iff_constant_on_fibres the observation is constant and the target takes 36 values. Six auxiliary bits are exact. Membership in the original C_u at six basis vectors supplies six independent equations for u. Those membership answers are additional retained information. Comparisons in the completed graph alone never separate these targets. [Lean count, five-bit impossibility and six-read decoder in hyperbolic coordinates](Origin.lean)

**Relative information has a different fate.** The symmetric difference of two original subsets is

    C_u △ C_v = {x | B(u+v,x) = 1}.

Its support recovers d = u+v with no ordering of the pair. Changing the reference refinement translates both indices equally and leaves d unchanged. Given any nonzero d, the number of ordered pairs realizing d equals the number of singular u with B(u,d)=Q(d). Of the 36 singular u, their signed character sum at d is 4(−1)^Q(d) by the Gauss formula. Thus (36+4)/2 = 20 ordered pairs realize d, or ten unordered pairs. All 630 unordered pairs split into 63 equal fibres. Four arbitrary bits recover the unordered pair from d with a supplied codebook. The family of possible differences is intrinsic, while the particular support used as a record has to be supplied.

Each disagreement set has 32 sites, so two candidate originals intersect in 12. Each 29-site seed made by adding one outsider therefore determines its original subset uniquely. Forgetting the seed in the completion loses 36 × 35 = 1,260 possible seeds, requiring eleven unrestricted bits for exact recovery. [Enumeration](origins.py) · [Independent totals](unmarked.log)

The distinction is precise. The completed relation forces preservation of every positive third under positive self-maps. This is compatible with losing all evidence of which generating subset was used. A relative distinction survives exactly to the extent that the retained record separates its alternatives.
