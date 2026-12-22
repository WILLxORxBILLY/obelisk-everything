# The eight quartets fail at two gates

In the 32-coordinate S₄ instance, a 31-AND XOR–AND circuit can have **at most two literal products**. Here a literal product means a gate whose two input wires are individual original coordinates up to complement. Their locations in the DAG are arbitrary. The statement concerns gate operands, not every quadratic computable by linear combination of wires. The argument combines determinant identities with finite enumeration. The scope of the Lean checks is given below.

All eight previously surviving quartets fail. Each of their six two-gate subconfigurations already fails, so no choice of fifth gate, earlier reuse, later cancellation or ordering can complete one. The unrestricted problem is still open. For its first three gates the following bounds apply for **all raw embeddings**, with the rank-4 and rank-5 improvements depending on finite calculations.

| Raw rank d | Number of representative forms | Dimension m of centered tests as functions | Necessary rank of the 26 × 32 raw profile X |
|---|---:|---:|---:|
| 4 | 115 | 14 | ≤13 |
| 5 | 28 | 20 | ≤19 |
| 5 | 46 | 22 | ≤21 |
| 6 | 10 | 26 | ≤22, with the simultaneous condition in §6 |

The 199 forms still take arbitrary independent 32-bit linear directions as parameters. We did not exhaust those embeddings. In particular a low rank alone is inconclusive.

[Explore all 48 matrices](Joint.html) in an offline viewer. The data come from the saved matrices and counts. [viewcheck.js](viewcheck.js) exercises every selection in a JavaScript harness.

**A useful counterfactual.** [rawfour.py](rawfour.py) computes the dimension of the raw profile on all nonconstant monomials through degree three in a four-space. Rank 14 excludes the entire space, with every possible reuse, by §5. All 256 seeded dense four-spaces tested had rank 14. None of the 35,960 spaces spanned by four individual coordinates reached 14. Their ranks range from 4 to 13. Thus the direct bilinear argument is doing indispensable work on the coordinate examples in this study. [Exact counts and seed control](rawfour.log).

## 1. Common model and determinant rule

All sums in the argument are in GF(2). Take the [original witness cover](../../s4-top-four/target.json). Write z for one plus activation, and E f for the parity sum of f over the accepting points of S₄. In these coordinates the target is the OR of 16 monomials. E 1 = 1 and E z = 0. Coordinates below are zero-based. Use affine XOR, arbitrary fan-out, 31 binary ANDs, and an affine output in input and gate wires. We replayed the [earlier study](../all-history/REPORT.md), including the perturbed rival. Only the original S₄ enters this calculation.

Here is why an identity on selected gates can exclude all suffixes. Put the 32 raw bits and the first 30 formal product bits into t. The final AND must be read. Indeed, if the last tapped gate is s, the acceptance polynomial on 32+s−1 formal bits has degree ≤2s, so odd parity requires s≥31. A purely affine readout of raw bits also has even mass. List all 62 affine operand wires w=Mt+c. The indicator of an accepting execution is

    ∏ᵢ (wᵢ₀ wᵢ₁ + rᵢ),   rᵢ=1+yᵢ before the sink,   r₃₁=affine output tail.

Every accepting input gives exactly one such execution. Parity selects the squarefree top coefficient det M. Thus M is invertible. In w coordinates write the coefficient of wⱼ,₁₋ᵦ in rᵢ as Dᵢⱼ(β), for distinct gates. Center every operand by its mean. For a selection of at most one centered operand per gate its joint moment is the determinant on those gates with zero diagonal and the corresponding D columns. Indeed, multiplying by an uncentered operand applies u(uv+r)=u(v+r), replacing the opposite linear row. The unchanged rows give identity pivots. Centering subtracts the singleton principal minors on the diagonal by multilinearity. Extend by linearity to any direction in each gate plane. On the accepting graph a product of the two operands of one gate is affine in t, including at the sink.

## 2. The fourth moment that eliminates all eight quartets

Take two centered operand planes. Their cross matrix factors by the two-by-two determinant. In the rank-one case choose bases (a,p),(b,q) such that E ab=1 and the other three entries vanish. Equivalently D₂₁(a)=D₁₂(b)=1 and D₂₁(p)=D₁₂(q)=0. For any exterior operand h the two three-cycles give E pqh=0. If this also vanishes for the four local operands, it vanishes on every affine reading, since those plus all exterior operands span. E pq=0 covers constants.

Define the symmetric bilinear discrepancy

    Δ(h,k) = E[pqhk] + E[ph] E[qk] + E[qh] E[pk]
                      + E[pbh] E[qak] + E[qah] E[pbk].

**Δ vanishes on the whole exterior span.** For distinct exterior gates write xₕ=D₁ₕ(h), yₕ=D₂ₕ(h), uₕ=Dₕ₁(p), vₕ=Dₕ₂(q). The four smaller readings are xₕuₕ, yₕvₕ, yₕuₕ, xₕvₕ respectively. The 4×4 determinant has zero upper left block, so it is

    (xₕ yₖ + xₖ yₕ)(uₕ vₖ + uₖ vₕ).

This accounts for both pairs of transpositions and both remaining four-cycles. An early exploratory expression omitted the transpositions. The formula above and the saved tests include all four terms. For two operands of the same exterior gate, u and v are shared, and hk is affine on the accepting graph. Both sides vanish. Bilinearity proves the assertion on sums.

On any measured space W of centered affine readings containing the four local operands L, subtracting the local part leaves an exterior reading in W. Thus rank Δ(W,W) ≤ 2 rank Δ(L,W). To see this, write W=L+F with F totally isotropic. The image of L has dimension h=rank Δ(L,W). The image of F vanishes on F, so is determined by its restriction to L and has dimension at most h by symmetry. This reasoning also works with redundant labels.

**Real target.** For the first matching take (0,7),(9,14), and put p=z₀+z₇, q=z₉+z₁₄, a=z₀, b=z₉. The cross block in the original coordinates is all ones. E[pbh]=E[ph] and E[qah]=E[qh] on raw readings. Thus the two correction pairs cancel. The four local rows of Δ on raw inputs vanish, yet

    Δ(z₁₆,z₂₄) = E[(z₀+z₇)(z₉+z₁₄)z₁₆z₂₄] = 1.

It suffices to check these identities on the six displayed coordinates. Subtracting the unknown local parts of the last two readings cannot change that 1. This contradicts exterior vanishing.

[pack.py](pack.py) gives all [48 projected witnesses](faces48.json) with ten different 64-cell parity words. [joint.py](joint.py) computes the [full matrices](cert.json). For each quartet, write its four pair differences as pᵢ. On every monomial r in the eight coordinates, E[pᵢr]=0 and E[pᵢpⱼrzₗ]=0 for every l. The second assertion covers E[pᵢpⱼr] as well by multiplying r by a local coordinate when nonconstant, with the constant case checked by the pair determinant. For fifth operands f=X·z+φ, g=Y·z+ψ with any earlier local functions, the six exterior tests require

    Xᵀ Bᵢⱼ Y = 0,    (Bᵢⱼ)ₗₘ = E[pᵢpⱼzₗzₘ].

For a fifth gate all previous gates here are the quartet. The correction pairs cancel also for these operands. Every B has rank 8. The six stacked ranks in lexicographic order are 8,14,18,22,24,24 for all eight matchings. The common kernel is exactly the eight-coordinate span. The scalar equations by themselves admit solutions. The contradiction comes from enforcing them against the entire exterior span, including both readings of every other gate. It already holds for a single selected pair of gates.

## 3. The last literal triple

Literal planes must be disjoint by invertibility of M. Of 107,880 possible unordered pairs of disjoint literal planes the [previous checks](strong32.log) retain 12,576. [pair.py](pair.py) retains 7,488. In 7,296 cases the local E[pq·] hypothesis fails and the new pair test abstains. In 192 other cases its rank bound holds. On triples with all three edges present, [tri.py](tri.py) tests local minors, the common cofactor image and product profiles. Of 13,056 triples, 192 survive in one orbit under the 384 permutations of the four witness bits and their complements. These symmetries permute the 16 witness masks and hence preserve the original target. See [pair.log](pair.log), [tri.log](tri.log), [classify.py](classify.py).

For its representative use (a,A)=(z₀,z₁), (b,B)=(z₆,z₁₀), (c,C)=(z₇,z₁₉). Set p=b+B, q=c+C, h=z₂, k=z₂₇. Define Δ as above for the last two planes with distinguished inputs b,c. Put

    G = (a+A)(p+Bq),       φ(t) = E[Gt].

The cross blocks from the first plane to the other two have both rows (0,1). The last block is all ones. Thus the two directed entries into column a+A from the other selected gates vanish. For an exterior operand t, expand each determinant along that column. The only possible nonzero contribution in E[(a+A)p t] is the cycle first → second → exterior → first. In E[(a+A)Bq t] it is first → third → second → exterior → first, with the inserted edge factors equal to 1. The terms cancel. Hence φ vanishes on the exterior of all three gates, where Δ also vanishes.

The [eight-coordinate word](triplelast.log) gives Δ(h,k)=0, φ(h)=1, and for any local u,v in the six-dimensional span

    Δ(h,v)=Δ(u,v)=0,       Δ(u,k)=φ(u).

It also supplies the local E[pq·]=0 hypothesis and cancellation of the two correction pairs on these eight readings. Choose u,v making h+u and k+v exterior. The detector forces φ(u)=1, so Δ(h+u,k+v)=1. This contradicts the same two-border identity. The conclusion is at most two literal product gates anywhere in a degree-tight realization. [triplelast.py](triplelast.py) verifies the word against two extractions.

## 4. Arbitrary first three gates

The six formal operands have independent rows in the 32 raw coordinates and two preceding product bits. The raw ranks therefore progress as 2, then 3 or 4, then 4, 5 or 6. Constants can be removed sequentially, since complementing operands changes a product by an affine reading available downstream. The same applies to an invertible binary basis change within a pair, because the coefficient of the old product is the determinant. All such changes must be propagated to future uses of that product.

A labelled triple modulo invertible raw coordinate changes has two pieces of data. Keep its six two-bit product masks (first pair zero, second using only the first product) and the kernel of the map from six formal operand coefficients to raw masks. Equality of these kernels gives an isomorphism of the raw spans, extendible to 32 dimensions. The product masks must act injectively on that kernel. Conversely that condition gives formal independence. [complete.py](complete.py) independently enumerates the zero subspace, every line and every plane of the six-bit coefficient space and the 64 product mask tables. It tests that the [199 forms](normal.json) under the 216 possible within-plane changes exhaust all 13,504 keys exactly up to repetitions within an orbit. Counts by intermediate and final raw rank are below.

| Intermediate → final | Labelled keys | Representatives |
|---|---:|---:|
| 3 → 4 | 4,608 | 40 |
| 4 → 4 | 6,144 | 75 |
| 3 → 5 | 384 | 10 |
| 4 → 5 | 2,304 | 64 |
| 4 → 6 | 64 | 10 |

An initial quotient missed 144 keys when a preceding operand also used the first product. [forms.py](forms.py) now keeps all fresh product coefficients in that case. Raw coordinate changes here parameterize **embeddings**. They are not assumed to be symmetries of S₄.

For a fixed triple, form the 26 nonempty monomials selecting at most one of the two centered readings per gate. Subtract their means to get Mₛ. Write P(w)ₛ=E[Mₛw], X=P(raw), Z=P(six operands). The 26×18 matrix C is the first derivative of the selected determinants, one coordinate per row i and operand label z of a column j, including diagonal perturbations. Absent positions give zero. Let D denote the directed table, diagonal zero. For an exterior operand h define

    aₕ[i,z] = Dᵢₕ(h) Dₕⱼ(z).

By expansion of a determinant with one extra row and column, P(h)=C aₕ. Each aₕ is a rank-one array or zero. Hence col X ⊆ col [C Z].

There is an extra link among products. In the centered operand basis the centered product of pair i has coefficient 1 on each own operand and Dᵢⱼ(1−β) on selected operand (j,β) for j≠i. This follows from the diagonal centering identity E wᵢᵦ=1+coeff(rᵢ,wᵢ,₁₋ᵦ). Subtract these selected contributions from its profile. For fixed z the exterior coefficient for product i and cofactor row l is a sum over exterior gates h of

    [Dᵢₕ(1) Dₗₕ(0) + Dᵢₕ(0) Dₗₕ(1)] Dₕⱼ(z).

It is alternating in i,l. [alt.py](alt.py) tests one simultaneous linear system for all three products.

### Two exterior operands

Let λ kill C and Z on the left. Set ℓ=Σ λₛMₛ. Define Hλ as the corresponding sum of second derivatives of the formal determinants, using distinct rows and distinct columns. Take derivatives before evaluating in GF(2). Then

    E[ℓ h k] = Hλ(aₕ,aₖ)

for any two exterior operands. In the enlarged permutation expansion the direct exterior two-cycle cancels by centering. Permutations joining h to k or k to h as one path give first cofactors and disappear because λᵀC=0. The remaining permutations insert both new indices separately, giving exactly the second cofactors. For two readings of the same gate, hk is affine on the accepting graph and ℓ kills all affine readings. The right side also vanishes since the two arrays have the same right factor and swapping their column attachments cancels. The identity extends to arbitrary sums in the exterior span.

Here is a way to use that identity without guessing the suffix. W consists of raw readings, the six operands and three products, centered. Allow redundant coordinates. Form

    J = {(w,a) : P(w)=Ca},        K = {(w,a) in J : w uses only the six operands}.
    Rλ((w,a),(v,b)) = E[ℓ wv] + Hλ(a,b).

Every element of J splits into a member of K and an exterior lift, by subtracting the selected operand part of w, lifting the remaining exterior part linearly and putting the unused array in K. With redundant labels keep the original w minus its selected part, so relations in W cause no problem. The exterior lifts are totally isotropic for Rλ. Consequently rank Rλ(J,J) ≤ 2 rank Rλ(K,J) by the same argument as in §2. [hess.py](hess.py) tests a basis of λ. One failure suffices. Passing a basis does not certify every linear combination or a completion.

## 5. Restrictions independent of the embedding

Let F be the span of differences of the 26-component uncentered monomial evaluation vectors on the projected 2ᵈ input points, with the operand bits centered first. Its dimension m is the number of independent test functions modulo constants. All profile columns belong to F, because readings are centered. If rank X=m then F must be contained in col [C Z]. We can test that hypothesis without searching 32-bit masks.

**Rank 4.** For each of the 115 representatives, the raw four-bit projected mass has odd total and each first moment is zero. These conditions leave 2¹¹ parity words. The test space has dimension 14. [r4.py](r4.py) and [local4.py](local4.py) enumerate these words and directed tables. [recheck4.py](recheck4.py) independently starts from all 65,536 Boolean words and evaluates truth tables. There are 181,412 locally consistent representative, word and table triples. Only 216 permit full coverage of F, and 40 pass the alternating product test.

For these 40 take U=C⁻¹F and K₀=C⁻¹(col Z). If X spans F, every element of U is a sum of an actual exterior array combination and an element of K₀. Use a λ killing C and F. The corresponding ℓ is identically zero because its uncentered function is constant on the projected cube. Hence Hλ must vanish on pairs of actual exterior arrays. In [four.json](four.json) the ranks on U×U and K₀×U are (2,0) in 32 cases and (4,1) in eight. Equivalently each of five distinct packed Gram tables has an edge remaining 1 under every K₀ correction of both endpoints. This excludes rank 14. The code checks the second cofactors again by direct permutation expansion. No presumption of an actual suffix entered the exclusions.

**Rank 5.** For each representative use all four possible pairs of earlier product means to center the operand rows, since the raw input means vanish. The uncentered vector μ of moments of the centered operands' monomials is fixed by D. It must be in the affine hull of the evaluation vectors. This leaves 361,920 representative, mean and directed table combinations. If X spans F then dim(F ∩ col C) ≥ m−6, leaving 13,806 combinations, with 1,809 distinct pairs (F,D).

Enumerate the 441 possible nonzero outer products a of a three-bit and a six-bit vector. Keep those with nonzero Ca in F. Zero images can be dropped because they do not contribute to the required span. For every λ killing C and F the centered function ℓ is identically zero. Declare a,b compatible when Hλ(a,b)=0 for all such λ. All actual exterior contributions are pairwise compatible, including two readings of the same gate. Their images must span at least m−6 dimensions. Remove any a whose compatible neighbours' images cannot reach this dimension. Such removal preserves any actual spanning family.

[filter5.py](filter5.py) eliminates all 13,806 combinations. [recheck5.py](recheck5.py) independently constructs all 441 dyads and uses permutation expansions for the two borders. One round suffices. Of 13,518 cases with m=20, the remaining image ranks are 10, 11 or 13, below 14. For all 288 with m=22 the remaining rank is 8, below 16. This proves the strict rank caps in the opening table with finite computation.

In both ranks, and in rank 6 below, there must be a **nonzero centered function of the raw directions that annihilates every raw coordinate**. It belongs to the selected test span and has Boolean degree at most three. For the degree claim eliminate the gates backwards. At a selected gate, multiplying its selected operand by its own product leaves that product unchanged, or gives an affine correction for a centered operand. At most one degree is added by each substitution that does not encounter a selected operand. For a direct three-gate check, expand the third affine reading in raw bits and y₁,y₂. A y₂ term times a second operand reduces to a multiple of y₂. Expand y₂ in its two affine factors in raw bits and y₁. Any y₁ term times the first operand reduces in the same way. Terms with fewer selected operands satisfy the same bound. Higher-degree moments of S₄ still enter the bilinear test.

## 6. Rank 6 and the common radical

For d=6 the raw six-bit map is onto and the earlier products act by a triangular permutation of the six coordinates. Thus m=26. If the undirected support of D is disconnected, C has rank at most 10 by the block decomposition, hence rank X≤16. If connected there are two independent label differences. For a gate labelling t define the perturbation

    G(t)ᵢⱼ(β) = (tᵢ+tⱼ) Dᵢⱼ(β).

Each permutation uses each label twice, so CG(t)=0. Differentiate the polynomial identity in an arbitrary direction b. The derivative of G contributes the same label differences applied to b. Thus

    Hₛ(G(t),b) = Cₛ G_b(t).

In particular Hλ(G(t),b)=0 whenever λᵀC=0. [common.py](common.py) checks the derivative against all 4,096 directed tables. This proves the earlier rank C≤16 and gives more.

For connected support, split each raw reading into its six local coefficients and an exterior lift modulo the two label directions. The resulting linear map has at most 6+18−2=22 coordinates. Let B₀ be the subspace with zero local coefficients and N the kernel of the full map. Then dim B₀≥26 and dim N≥10. For **every** λ killing C and Z,

    N ⊆ ker X,      E[ℓ x y]=0   for x ∈ N, y ∈ B₀.

This is one common radical after restricting to B₀. It does not assert vanishing for unrestricted y. At least four independent λ exist, giving independent centered functions because m=26. When rank [C Z]=22 the two parts of the profile separate, ker C is exactly the label space, and both subspaces are recoverable from the candidate alone. In this case B₀=X⁻¹(col C) and N=ker X. This gives a direct test in [gatecheck.py](gatecheck.py). A connected candidate with rank [C Z] below 22 must still admit the subspaces, but this recovery of them need not be unique.

## 7. Executions, Obelisk record and verification

The [70 supplied nested raw subspace choices](plans.json) come from 14 lists and the five legal growth patterns. The lists include the first quartet, the last triple, a single byte, a mixed set, linked forms, eight seeded dense lists and antipodal differences. For each flag the [enumerator](flags.cpp) allows all independent planes modulo within-pair changes. To see completeness, take the span of previous formal operands and a product complement. With two new raw directions, add any old raw and product combination to each. With one new direction, choose a nonzero complement vector as the row without new raw part, add any previous operand combination, and choose the fresh row modulo that row. With no new direction, lift the two complement basis vectors by all previous operand combinations. The quotient by a product basis change includes its downstream affine correction.

| d | Normalized prefixes | Local determinant | Raw containment | Joint product test | Two-border survivors |
|---|---:|---:|---:|---:|---:|
| 4 | 286,720 | 76,923 | 707 | 699 | 0 |
| 5 | 1,605,632 | 274,964 | 956 | 804 | 0 |
| 6 | 3,670,016 | 512,688 | 566 | 566 | 0 |

These are counts across chosen flags. A different order of basis vectors can give overlapping flags, and this table makes no coverage claim over all 32-dimensional embeddings. The C++ census was repeated with bounds and undefined-behavior checks and compared byte for byte. [finish.py](finish.py) checks every directed table on the 2,229 survivors, including 3,926 table instances reaching the second-order test. [verify.py](verify.py) instead derives D from the actual formal inverse on independent positive controls. All 563 odd-mass random degree-tight controls passed (42 at rank 4, 268 at rank 5, 253 at rank 6), as did the earlier 16-input 15-gate example. Even-mass draws are outside this test.

**Collision and minimum repair.** The old observation consists of raw moments through order three, the local quartet distribution and its first raw profiles. Take S₄ and XOR its truth table with the indicator of the 16-point linear face spanned by e₀,e₉,e₁₆,e₂₄. This is a counterfactual Boolean target. It leaves the old observations unchanged. Every degree-at-most-three monomial misses a free direction, and every local function times a single raw coordinate misses one of the two exterior directions. The reading E[pq z₁₆ z₂₄] flips. No decoder can predict it on this two-state fibre from the old data. One additional Boolean reading attains the minimum, by returning that bit. This one-bit repair concerns **that observation on that fibre**. For continued search the permitted future observations are the profiles and simultaneous products of new affine readings. Preserve the shared D, and the joint records of parity, first and second raw moments on each projected cell. They suffice to evaluate the displayed tests for readings linear in the raw inputs plus a function of that cell. A new independent raw direction used to refine the cells requires recomputing the refined record.

[pinned.py](pinned.py) evaluated the detector on all 64 cells through the 12-source native Boolean engine and checked the flip for all 48 labelled witnesses. Its finite repair and the local recovery tool both returned one bit. The [requests and SHA-256 checked replies](fifth-native.json) are retained. The native run checks the finite detector and recovery. It does not enumerate unrestricted circuits.

**Lean boundary.** [Probe.lean](Prior.lean) imports Obelisk. [lean.log](lean.log) contains the axiom reports for the recovery primitive and 25 local theorems. The checks include the two-border Boolean identity, shared row cancellation, bilinear transfer, all ten six-bit parity words, the final triple detector and table, the five rank-four corners, the pruning implication, basis change, and the label and common-kernel steps. Only the three permitted standard axioms appear. In addition Lean evaluates the two representative projection sums directly from the witness masks. The 16 witnesses form two classes each partitioning the 32 edges. Expand the OR over nonempty subsets. After choosing black witnesses, any white witness with an uncovered external edge is forced, and the others are optional. Multiply by its local monomial when forced and by one plus that monomial otherwise. XOR the 256 black choices. This counts the projected parity because every external variable must occur. See also [bipartite.py](bipartite.py).

The general determinant reduction, correctness of the projection algorithm, span and dimension arguments, symmetry transport, coverage of the normal forms and the exhaustive program counts are written arguments or executable checks. This is not an end-to-end formal proof of a lower bound. No Lake build was used. The prior fixtures, local schema and native receipts are replayed in this folder by [replay.sh](replay.sh). The full calculation is [run.sh](run.sh).

For an arbitrary first triple, run the command below in this directory. Bits 0–31 denote raw z, 32 and 33 denote the first two products, and bit 34 denotes one. A survival is only a necessary-condition result.

    python3.12 gatecheck.py '[[1,128],[512,16384],[262144,2097152]]'

**Next attack.** Search the 199 forms for embeddings in which a nonzero centered selected polynomial annihilates all raw coordinates. Use the same embedding for the full collection of second-moment equations, with the common restricted radical when the support is connected. For rank 4 this first filter can be run once per four-dimensional raw space, since the 14 centered tests are all degree-at-most-three functions there modulo constants. For rank 6 the four independent conditions must coexist. A surviving triple would identify a real target for the next border. Neither that search nor a universal exclusion of low-rank embeddings is claimed here.
