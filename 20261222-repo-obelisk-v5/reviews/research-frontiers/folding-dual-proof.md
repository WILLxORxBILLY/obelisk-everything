# The all-size folding kernel on the equal-half triangle

**Theorem.** Let n≥3. Use the reflecting, equal-half, split-diagonal stencil in the [model specification](perplexity-folding-handoff.md), with q₀,…,qₙ₋₁>0. If the successive slopes tᵢ=qᵢ₊₁−qᵢ are monotone and are not all equal, the only dark coarse observables are constants. If they are all equal, the dark space has dimension 1+⌊(n−1)/2⌋. For stochastic rates 1±qᵢ also impose qᵢ≤1. The algebra only uses positivity. The native equal-half cone qᵢ=1/(2i+1) therefore has rank n(n+1)/2−1 for every n≥3. The n=2 case follows directly from its two endpoint averages.

The step supplied by the December 4 *Cofactor Sign: Hinge and Bessel Routes* report is to keep the diagonal addresses and see their equations as a signed electrical network. Passing from vertex potentials to square-face currents exposes the sign of the curvature directly. The argument below is over the reals.

## 1. The full vertex graph and its square faces

Use vertices (i,j), 0≤i≤j<n. Write σᵢⱼ=(−1)ⁱ⁺ʲ. Let E be the vertex-edge incidence matrix for edges pointing toward increasing indices. Give the present edges these conductances in the diagonal matrix W:

    (i,j) — (i,j+1)      −σᵢⱼ/qᵢ
    (i,j) — (i+1,j)       σᵢⱼ/qⱼ.

The signed Laplacian L=EWEᵀ has the same kernel as the native full paired equations. On a strict pair, multiply the native exterior-minus-interior row by σᵢⱼ/(qᵢqⱼ). The coefficients of the forward j and i neighbors become σᵢⱼ/qᵢ and −σᵢⱼ/qⱼ, respectively. The backward edges match by parity and the row sum supplies the clamped boundary term. At (k,k) multiply the native row by 1/(2qₖ²). Each neighbor then has coefficient +1/qₖ, also the off-diagonal entry of L. This specifies the row and Laplacian sign conventions throughout.

The bounded faces are the unit squares with lower index (i,j), 0≤i<j≤n−2. Their number is D=(n−1)(n−2)/2. Orient their boundaries consistently and collect their edge vectors as the columns of Z. These form a basis of ker E. For example, independence follows by propagating zero face coefficients inward from the exterior across shared edges. The dimension is the number of edges minus the number of vertices plus one, which is D. Edges incident to no square carry zero cycle current.

Define H=ZᵀW⁻¹Z. Then

    dim ker B on the coarse space = dim ker L = 1 + dim ker H.

Indeed Lf=0 precisely when the current WEᵀf belongs to ker E, so it is uniquely Zx. Conversely W⁻¹Zx is a potential gradient exactly when it is orthogonal to ker E, equivalently Hx=0. The graph is connected, so that gradient determines f up to a constant. This proves equality of nullities even at multiple degeneracies.

## 2. The face equation

Let S be diagonal with entry σᵢⱼ on face (i,j), and set K=SH. Its row is

    (Kx)ᵢⱼ = (tᵢ−tⱼ)xᵢⱼ
                + qᵢ xᵢ₋₁,ⱼ − qᵢ₊₁ xᵢ₊₁,ⱼ
                − qⱼ xᵢ,ⱼ₋₁ + qⱼ₊₁ xᵢ,ⱼ₊₁.

Omit nonexistent face variables, including i=j. To see the diagonal, sum the four reciprocal edge conductances and multiply by σᵢⱼ. The result is −qᵢ+qᵢ₊₁+qⱼ−qⱼ₊₁. Adjacent face boundaries traverse their shared edge oppositely. This gives the displayed neighbor coefficients; each reverses sign on transposition. Consequently

    xᵀKx = Σᵢ<ⱼ (tᵢ−tⱼ)xᵢⱼ².

For strictly increasing or strictly decreasing slopes this is definite, hence K is invertible. The identity also bounds the smallest singular value of K below by minᵢ<ⱼ |tᵢ−tⱼ| in strict curvature, in the Euclidean norm on these face coordinates. Physical noise in a receiver uses a different norm and observation map.

## 3. Weak curvature, including long affine stretches

If the slopes are monotone, every summand has one sign. A kernel vector can be supported only on pairs of equal slopes. Partition slope indices 0,…,n−2 into maximal constant intervals. Thus support lies inside strict-pair triangles belonging to individual intervals; a pair drawn from different intervals has value zero.

For an interval [a,b] with a>0, evaluate the zero equation in the neighboring row (a−1,j), for a<j≤b. Its diagonal variable and all neighbors except (a,j) are zero or absent, since their slope indices belong to different intervals. The coefficient of (a,j) is −qₐ≠0. This kills the entire first row of the interval triangle. After rows with first index below h have been killed in that triangle, the same equations at (h−1,j), h<j≤b, kill row h. For the first interval [0,b], nonaffineness ensures b<n−2. Start instead at (i,b+1), i<b, and sweep the second index down from b using the coefficient −qᵦ₊₁ of the neighboring face (i,b). Single-index intervals contain no face. Every possible support is eliminated. This proves the theorem for both signs of weak curvature.

## 4. Affine weights

When all tᵢ agree, K has zero diagonal. Conjugate it by the diagonal matrix with entries (−1)ⁱ. Forward neighbor coefficients in both index directions become +qₕ₊₁ and backward coefficients become −qₕ. Define the (n−1)-dimensional skew tridiagonal matrix J by Jₕ,ₕ₊₁=qₕ₊₁ and Jₕ₊₁,ₕ=−qₕ₊₁. On the basis eᵢ∧eⱼ, i<j, the conjugated matrix acts as

    u∧v ↦ (Ju)∧v + u∧(Jv).

Repeated indices disappear on the diagonal exactly as required by the face boundary. Over the complex numbers J is normal and diagonalizable. Its first-coordinate eigenvector recurrence fixes all coordinates, since each qₕ₊₁≠0. Hence every eigenvalue is simple. Real skew symmetry pairs the nonzero eigenvalues as +iλ,−iλ, with one unpaired zero only when the dimension is odd. Wedges of distinct eigenvectors form a basis, and their eigenvalues are the pairwise sums. Exactly ⌊(n−1)/2⌋ sums vanish. Real and complex nullities agree. Add the constant vertex potential to obtain the stated dark dimension.

## 5. Which cofactor and which sign?

The report works on the full graph; the earlier v5 certificate eliminated the diagonal first. The two polynomials can be related exactly. Write m=n(n−1)/2 and V=n(n+1)/2. Let C be the (0,1)-deleted principal minor determinant of 2M in the [earlier strict-pair convention](folding_curvature.py). The full diagonal-address block of L has pivots −bₖ/qₖ with bₖ=2 internally and 1 at the ends. Schur elimination leaves diag(σᵢⱼ/(qᵢqⱼ))M. Thus, after deleting (0,1),

    det L_minor = (−1)^[n+(n−1)m−1] 2^(−D)
                  · [C / (q₂⋯qₙ₋₁)] / (Πₖ qₖ)^(n−1).

The signed tree expansion also gives det L_minor=(Πₑ Wₑₑ) det H. Indeed each primal spanning tree has a complementary dual spanning tree, whose weights in H are the reciprocal primal weights. This is polynomial algebra and permits signed conductances. The horizontal edge (i,j)→(i,j+1) pairs in sign with the vertical edge (i,j+1)→(i+1,j+1), so the product is +(Πₖ qₖ)^(−(n−1)). These identities explain the missing factor, including its absolute normalization. [Chaiken's matrix-tree theorem](https://doi.org/10.1137/0603033)

For a convenient convex-positive convention take Fₙ=det(−K). For strictly convex q, −K has positive definite symmetric part. Its real eigenvalues are positive and complex conjugate pairs have positive products, hence Fₙ>0. The weak nonaffine result follows by continuity and the absence of a zero proved above. For concave nonaffine q the same argument applied to K gives sign(Fₙ)=(−1)ᴰ. This argument treats positive concave weights directly: homogeneity under q↦−q alone maps them outside the positive domain.

Reversing q permutes the faces by (i,j)↦(n−2−j,n−2−i); the face equation then gives the same determinant. The last weight qₙ₋₁ occurs in −K only as a positive diagonal term on the n−2 faces with j=n−2. Selecting all of them leaves exactly −K at size n−1. Thus the coefficient of qₙ₋₁^(n−2) in Fₙ is Fₙ₋₁, with F₂=1. In the report's convention with full matrix −L, its cleared cofactor is (−1)^(V−1+(n−1)D) Fₙ, since det S=(−1)^((n−2)D). This gives negative convex sign exactly for n≡3 mod 4 and the reported leading coefficient sign (−1)ᴰ. The leading term fixes the degree; it alone does not determine the sign inside the cone.

The reported Bessel-side telescoping identity also holds: with p₋₁=p₀=1, sₖ=1/qₖ, pₖ₊₁=sₖ x pₖ+pₖ₋₁, and eₖ=pₖ−pₖ₋₁, direct multiplication gives x sₖdₖ=eₖ₊₁²−eₖ². Summing yields Σsₖdₖ=hₙ²/x. Large prime factors in sampled evaluations do not rule out a product formula. The sign theorem is independent of that issue. Coefficientwise hinge positivity at arbitrary n remains a stronger open claim.

## Independent reproduction

A fresh reviewer given the claims and the earlier vertex stencil independently derived both all-size conclusions using mixed differences of the vertex potential. Its quantities are Xᵢⱼ=fᵢ₊₁,ⱼ₊₁−fᵢ₊₁,ⱼ−fᵢ,ⱼ₊₁+fᵢⱼ and dᵢ=fᵢ,ᵢ₊₁−fᵢᵢ, with the endpoint differences zero by reflection. For a dark potential the reviewer obtained

    0 = Σᵢ<ⱼ(tᵢ−tⱼ)Xᵢⱼ² + Σₖ₌₁,…,ₙ₋₂(tₖ₋₁−tₖ)dₖ².

Equal-slope blocks are coupled by nonzero tridiagonal links, eliminating nonconstant solutions when there is a change of slope. In the affine case the reviewer counted solutions by a polynomial commutant with endpoint constraints. The face proof above is self-contained. This second derivation used the vertex stencil independently. The [Lean theorem](../../Obelisk/Bridges/EqualHalfGrid.lean) covers the native equal-half weights and rational patterns; the general real curvature and affine results have the paper proof above.

## Scope and replay

Run `python reviews/research-frontiers/folding_dual.py` with SymPy and the existing python-flint folding checker available. The replay constructs vertex incidence and square cycles independently from the displayed face equation. It compares full and eliminated matrices, both cofactor conversions, and exact nullities for native weights, affine weights of both slopes and zero slope, and every one-kink position of either curvature sign at n=3,…,10. It also calls the basis-by-basis native equal-half host check. The complete eight-host rank replay at n=4 and 8 gave (9,35) on both cone conventions, (6,28) on the matched cylinder, and (0,0) on the other five hosts. The proof concerns this stencil; a flat two-rate rival can also have maximal rank, the integrated-area stencil has different diagonal rows, and finite-grid rank does not set a receiver's noise floor. [Matched host comparison](three-lanes.md)
