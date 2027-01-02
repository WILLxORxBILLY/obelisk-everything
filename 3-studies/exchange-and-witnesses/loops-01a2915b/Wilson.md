# What the different loops can recover

[Main result](Report.md) · [Explore](explorer.html#cycle) · [Verification](Evidence.md)

## From mutual linking to a closed braid

The [official monodromy theorem](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/ToricDatum.lean#L59) identifies the failure of a double crossing to return the labels with the nonzero binary linking form. [LadderSurface](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/LadderSurface.lean#L55) gives χ as the commutator of the signed words. [OneFormSandwich](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/OneFormSandwich.lean) puts those words in the one-form symmetry construction. The electric and magnetic generators have quadratic bit zero, their composite f has bit one, and χ(f,f)=0. Self twist and mutual linking are different observations. We choose the names e,m for X,Z in that order. Exchanging both names leaves all mutual tests here unchanged.

Let A be the graph of odd pairwise integer linking numbers among c oriented components. Use zero self-framing for the mutual experiment. On charges zᵢ the product of toric mutual phases is

    (−1)^Σ χ(zᵢ,zⱼ)     summed over edges of A.

With only e and m allowed, encode the choice by x. Each term is xᵢ+xⱼ. The only visible datum in this entire menu is degree parity. In particular a triangle and the empty graph coincide. If vacuum may be placed elsewhere, testing e on one vertex and m on another recovers every edge. The distinction is access to individual ports.

The [four-state crossing](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123) is B(x,y)=(2x−y,x) mod 4. Write x=u+2v. At a crossing the low bit travels intact. The underpassing high bit toggles by the low-bit difference. The inverse crossing interchanges which strand passes underneath. A closed coloring has fixed u per component. Mod two the number of times i passes under j equals their linking number. Indeed the signed undercrossing and overcrossing sums agree since their difference is the planar algebraic intersection of two closed projected curves. Their sum is twice linking. Self-crossings contribute zero. Hence, over F₂,

    L = diag(deg A) + adjacency(A)
    Lu=0,      number of R4 colorings = 2^(c + nullity L).

One initial high bit on each component is free and sufficient. On a pure braid the open map is exactly (u,v) ↦ (u,v+Lu). Every knot has four fixed labels. Neither this nor any scalar built just from pairwise linking can see the commutator in the main result. The [earlier calibrated phases](../encounter-01a2915b/Boundary.md) concern their own coherent crossing menu. We now add a different available sector.

## Signed Ising measurement

Use the [all-size bracket choice](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/PairingIsingBraid.lean#L7) at A₀=exp(3πi/8), loop value d=−A₀²−A₀⁻²=+√2. Let γᵢ²=1 with distinct generators anticommuting. Put Dᵢ=γᵢγᵢ₊₁. The cup-cap eᵢ=(1+iDᵢ)/√2 satisfies eᵢ²=√2 eᵢ, eᵢ eᵢ₊₁ eᵢ=eᵢ and distant commutation by direct multiplication. Removing writhe gives

    Uᵢ = (−A₀³)⁻¹(A₀ I + A₀⁻¹ eᵢ) = (1+Dᵢ)/√2
    Uᵢ⁻¹ = (1−Dᵢ)/√2
    J = d^(n−1) scalar(Uword)       on n strands.

The scalar functional is cyclic by the monomial multiplication law. A term with one new endpoint cannot be scalar, so scalar(X e_last)=scalar(X)/√2 on the previous algebra. Together with scalar(1)=1 these give the bracket closure by reducing the last strand, or check stabilization directly with U and its inverse. This retains all sectors. We display a=J/d^(c−1) and set the auxiliary empty reading to +1. Changing from the [earlier negative loop convention](../higher-frontier-dec18/Proof.md) multiplies the signed answer by (−1)^(c−1). In the smoothing sum each state has loop parity fixed by its number of horizontal smoothings and n. Equivalently substitute i times the conjugate earlier root, which flips d and contributes a common writhe-corrected sign (−1)^(n−1+writhe). The answer is real and writhe has parity n−c.

| Closure | R4 count | a | J |
|---|---:|---:|---:|
| Unknot | 4 | +1 | 1 |
| Positive trefoil σ₁³ | 4 | −1 | −1 |
| Figure eight (σ₁σ₂⁻¹)² | 4 | −1 | −1 |
| Hopf σ₁² | 8 | 0 | 0 |
| Twice linked σ₁⁴ | 16 | −1 | −√2 |
| Three unlinked | 64 | +1 | 2 |
| Borromean (σ₁σ₂⁻¹)³ | 64 | −1 | −2 |

The Borromean word has zero integer pair linkings. Each proper deletion gives an unlink. Its R4 map is identity, including on all 64 inputs in Lean. The Clifford product is −1. The same signed profile occurs for [C,F] because adjacent double crossings anticommute. This equality of profiles does not require equating the braid words. Even the signed Ising value merges the two different knots in the table.

## The exact state for every pure continuation and deletion

Fix n ordered strands. A test appends any pure word and retains any subset S of strands for signed closure. A generator Gᵢⱼ for i<j moves j next to i via negative letters σⱼ₋₁⁻¹ down to σᵢ₊₁⁻¹, performs σᵢ², then undoes the preparation. Under deletion it becomes identity if an endpoint is missing, and the same renumbered generator otherwise, by cancellation of the surviving preparation. Its spin is γᵢγⱼ by conjugation. These loops generate pure braids. To see this, forget the last strand and undo the remaining braid inductively using the same lifted loops. Straighten the remaining strands by the isotopy of their motion, carrying the last point with them. The residual last point moves in a disk punctured at the other points. Cutting to the punctures along disjoint arcs gives the usual generators encircling them once with paths on the chosen common side, exactly the last-strand loops. Reversing the chosen side gives the alternative conventional generators.

Let xᵢ indicate retention. With edges in lexicographic order the spin on all masks is

    (−1)^(Σ sᵢⱼ xᵢxⱼ + Σ tᵢⱼₖ xᵢxⱼxₖ) × ∏ Gₑ(S)^pₑ.

Here G denotes its spin action, pₑ+2sₑ is linking mod four. Squaring an edge gives the pair sign. Interchanging overlapping edges gives the triple sign, independent of which two edges on that triple were used. Disjoint edges commute. These rules sort every word, including inverse letters since each edge has order four. The state updates by

    p''=p+p'      s''=s+s'+p p'   (coordinatewise)
    t''_T=t_T+t'_T+Σ p_e p'_f     for e>f with e∪f=T.

Two-strand restrictions distinguish the four powers as operators. With these fixed, triple restrictions distinguish t. Every record occurs by ordered pair powers and independent commutators. When two records differ choose a mask with unequal operators and append the inverse of the first braid. One signed reading becomes +1 and the other either 0 or −1, since every surviving pure operator is a signed Clifford monomial. This proves both sufficiency and necessity of

    2^(2 binom(n,2) + binom(n,3)) states.

The two-generator subgroup of this record for n=3 is precisely the 32-group in the main proof. Passing from this record to the extra bit v requires new access. In particular a different postprocessing of Ising data cannot supply it.

## General links and the price of a marked cut

Start with any braid closure. Choose one strand per permutation cycle at the cut, here the least in each. Order components by these representatives. For each odd edge of A take its G on the two representatives. Form their lexicographically ordered product R. **Append R⁻¹** to make every pair linking even. Deleting components commutes with this prescription. Write the adjusted sign as (−1)^P(x).

**Claim.** P has square-free degree at most three with zero constant. The ordinary reading on S is

    a(S) = scalar(R(S)) (−1)^P(S).

The scalar factor is zero for any odd degree in A[S]. Otherwise multiply the ordered γᵢγⱼ to get its sign, which need not be positive. The adjusted polynomial belongs to the marked experiment. Only its combination in the displayed formula is asserted intrinsic to ordinary closure.

Here is an algebraic proof. For the adjusted braid conjugate so the permutation cycles are contiguous blocks, in cycle order inside each. This preserves every component deletion trace since restricting the conjugating braid and its inverse gives inverse changes of cut. Choose D a product of adjacent successive single crossings on each block giving that permutation. The braid factors as pure times D. Delete only whole blocks. The pure word contributes the polynomial already proved, with strand variables replaced by their block variables. Idempotence cannot increase degree. Its remaining ordered blades can be grouped by unordered block pair. Each interchange costs at most a triple sign since only a shared endpoint matters.

Between any two different blocks there are evenly many surviving blades in that group by the linking assumption. The chosen D has no cross-block crossings. Split each such group into even monomials on its two blocks, at a cost depending only on those two selectors. Internal edges already have even size. Even factors on different blocks commute. On a given retained block, sorting the local monomials costs a bilinear inversion sum in their endpoint vectors. Each input vector depends on at most one other selector. Including the retained block costs at most degree three.

On a block of size l the expansion of D has 2^(l−1) terms, one per even subset of endpoints, because the adjacent edges form a basis of the even binary vectors. To get a scalar we must select exactly the endpoint vector of the accumulated local monomial. The adjacent edge coordinates are linear in that vector. The sign of ordering the selected blades and multiplying by the local monomial is quadratic at most, again by counting inversions. Multiplying by the block selector gives degree at most three. The magnitude 2^−((l−1)/2) cancels in the normalization. This proves the claim about P. This locality overlaps the established formula for totally proper links in [Kirby and Melvin, Theorem 1.1](https://arxiv.org/pdf/math/0410358#page=5). The present argument also gives the marked decoder.

For the raw rule, multiply the adjusted braid by R. In the grouped coordinates conjugation by a braid permutes the γ generators with signs, as follows directly from U. The adjusted operator is even in each block. An odd degree on a representative makes every term odd there, eliminating the scalar. If all degrees are even, R itself is scalar since each representative occurs evenly. This proves the formula.

Every P occurs at fixed A. Start with independent single-component trefoils or unknots in disjoint blocks. Append pair squares G² and triple commutators on representatives for selected coefficients. These act as the requested mask signs. Append R last. Hence all coefficients are independent. Measurements of adjusted singles, pairs and triples recover them by binary inclusion-exclusion. The exact binary cost for the whole adjusted profile is c + binom(c,2) + binom(c,3), even adaptively by counting. For the ordinary profile at known A form a matrix with rows the nonempty induced-even masks and columns the degree 1–3 monomials evaluated there. Its binary rank is the exact number of raw sign tests required, since a row basis attains the information lower bound.

**Unbounded raw width.** For A a cycle of length n≥4 every proper induced subgraph is a forest, so the only proper masks with nonzero reading are independent sets. Compare R with R times an adjacent triple commutator. All exact pair linkings, R4 maps and proper ordinary signed readings agree. The full signs are opposite. The triple sign appears on three ports after compensation. Width three is necessary in general because a triple commutator dies on every smaller set. On four ports vary all four triple bits at fixed cycle and fixed pair coefficients. The raw proper record is constant. All four adjusted triples are necessary for the full sign, which is their product. [Checked native result](native/cycle.receipt.json).

## Which Wilson charges can read that state?

This section allows the twist character to vary on the pure marked group. The official E problem fixes b. We use the same charge addition and conjugation action on a different group. Let N=binom(n,2), M=binom(n,3). Every binary character factors through p because squares and commutators span the remaining coordinates. Specify twist b and desired m-bit m by N-bit coefficient vectors. Color edge e by (bₑ,mₑ).

**Criterion.** Determinants bₑm_f + b_f mₑ must vanish for disjoint edges and agree for all three edge pairs in each triangle T. Denote that common value by w_T. Necessity follows by comparing the two orders in the crossed law. Commutators have zero character and give exactly that determinant in the f coordinate. For sufficiency take

    η = Σ bₑmₑ sₑ + Σ w_T t_T + Σ_{e<f} bₑm_f pₑp_f.

In its coboundary the first term gives the diagonal, the second the inversions and the last the two off-diagonal orders. The sum is b(g)m(h). All other solutions differ by a character and hence contain no new information when p is known.

**Classification.** For independent b,m, some two edge colors are independent. They must meet, and the third edge must have the third distinct nonzero color. Every edge from an outside vertex to this triangle must be zero or match the opposite edge by disjointness. If any is nonzero, the triangles through it force all three, making a K₄ with equal opposite colors. Two different outside vertices cannot both do this since two disjoint spokes would then have different nonzero colors. Edges entirely outside the triangle vanish by disjointness with all its colors. Conversely each such coloring works. Thus the number of ordered independent pairs is 6(M+binom(n,4)). Dependent pairs always pass.

**Measurement cost.** With p supplied, N+M binary f readings suffice and are necessary. Use b=m a unit edge to get s, then a three-color triangle for each t after subtracting known terms. Without supplied p these same Wilson probes return the m bit as well, giving p on the unit edges. The lower bound still applies on a fixed-p fibre.

If one setting of b permits all compatible m, the exact setting count for n≥2 is **max(N,M+1)**. For each b the dependent readings contribute at most b·s. An independent extension requires b supported on a two-edge path or a four-cycle, which determines the support triangle or K₄. There are two possible independent m differing by b, hence at most one extra row involving t. At least M settings must involve t. There is also a universal collision for **every** even-weight twist. Flip all s bits and all t bits. A dependent reading cannot see the change. A triangle reading sees one changed s and one changed t. A four-vertex reading sees two changed s and four changed t. Both sums vanish. Thus one additional odd-weight twist is compulsory, and that setting contributes at most one row. For k settings the bound is k ≥ max(M+1, ceil((N+M+1)/2)), which equals max(N,M+1) for these binomial values. This rank obstruction applies along each path of an adaptive design.

For attainment choose one two-edge path per triangle. Think of the edges of the original graph as vertices of a new graph, joining the two members of each path. The b rows are its binary incidence vectors. For n=3,4,5 omit respectively the following zero-indexed edges within each lexicographic triangle, with triangles themselves in lexicographic order.

    3     0
    4     0 0 0 1
    5     0 0 1 0 0 0 0 1 0 1

These give ranks 1,4,9 by elementary elimination. At five vertices the new graph is connected. To add a vertex v, cycle through the old vertices j with successor k. In triangle jkv join jv with jk. This attaches every new edge, using distinct triangles. Fill unused triangles arbitrarily. The b rows therefore have rank N−1 from five onward. Complete to rank N with unit edges. Each triangle setting also reads its own triple, giving the asserted bound. [Reproducible rank calculations](native/force.py) check through n=9. The setting count charges once for the choice of b, irrespective of how many allowed m readings are then made.
