# How a new rung reaches the sensor

Throughout, g=0. Use the amount convention of [the certificates](COUNTEREXAMPLE.md). The following are hand proofs. The new part of the prefix result is the simultaneous span of the arriving signals. Propagation of individual plaquettes and the first two grid rungs already appear in v6.

## 1. Face cancellation and the lost scalar

Write A and B for the total radial and depth marginals, d_i for the amount of E minus I on diagonal i. At a cut between i and j=i+1 sum the right-going currents over both ensembles of links. The two currents are exactly

    U_i = f_i ((A_i+d_i)/r_i − (A_j−d_j)/r_j)
    V_i = B_i−d_i − B_j−d_j.

Indeed E alone exits the diagonal towards larger radius with twice the ordinary rate. I alone enters it from smaller radius in the reverse accounting. Depth exchanges their roles. Twice the derivative of the prefix sensor is −U_i−V_i. When the current reading vanishes, B=−A, so

    U_i + V_i = (r_j−r_i)/2 · ((A_i+d_i)/r_i + (A_j−d_j)/r_j).     (1)

The face mean is essential here. For arbitrary faces the two prefactors would be f_i−r_i and r_j−f_i. Thus order one adds n−1 for any strict rings, by taking pure diagonal differences (A=B=0), since the remaining map is a scaled first difference of d/r.

For a blind eigenmode with λ≠0 introduce t_i=(A_i+d_i)/r_i=−(A_j−d_j)/r_j at the internal cuts. Then U_i=2f_i t_i. Take exterior currents zero. At interior bins

    (λ r_i + 4 f_i) t_i = (λ r_i + 4 f_{i−1}) t_{i−1}.           (2)

This follows from λ A_i=U_{i−1}−U_i and 2 A_i=r_i(t_i−t_{i−1}). The n−2 equations have nullity **exactly one**, including exceptional local rates. All eigenvalues are real by positive diagonal symmetrization. For λ≥−4 propagate forward (coefficient on the left positive), otherwise backward (coefficient on the right negative). Recover A by current divergence and d by either neighbouring cut at every site. This leaves just one scalar of marginal and diagonal-difference data at any shared rate. It need not vanish. At λ=0 the two stationary readings are independent. Twice their successive bin differences, for unit density on the respective sheet, are (i+1)Δr_i and (n−1−i)Δr_i. For n≥3 their ratios vary, and n=2 is in the minimality proof.

### Exact joint test with the scalar retained

Use the welded rectangle X (add diagonal halves). The map u ↔ (X,d) is invertible, with diagonal halves (X_ii±d_i)/2. In these coordinates write the generator

    X' = C X + D d,       d' = J X + H d.

C is exactly the unsplit rectangle, the Kronecker sum of the free radial and depth chains. At d=0 both halves have the same density and all links are present once. D,J,H are obtained simply by applying the link rule to (0,d) and (X,0). This construction includes the diagonal return, absent from a free-chain mode ansatz.

For any candidate λ≠0 take a nonzero solution of (2), form A,d as above and X₀=(A 1ᵀ−1 Aᵀ)/n. Sum A=0. On the subspace Z of zero row and column sums, set

    h = (C−λ)X₀+Dd ∈ Z,         b = J X₀+(H−λ)d.

Membership follows from (1) and radial divergence. Diagonalize C on Z by products of the nonstationary one-dimensional modes (detailed balance, with the inverse-volume inner product for amounts). Let P project there onto the resonant products whose rates sum to λ, and G invert C−λ on the rest, zero on resonance. The full joint condition at λ is **exactly** injectivity of

    (s,w) ↦ (s Ph,  s(b−J G h) + J w),        w ∈ image P.         (3)

Indeed the only possible X is s(X₀−G h)+w and the split is s d. Substitution gives both directions, and these parameters are faithful by (1)–(2). Thus off rectangle resonances the sole test is whether one explicit n-vector vanishes. At resonance check J on that product eigenspace and whether the scalar column survives modulo it. There are at most n−1 resonant products since each free chain is irreducibly tridiagonal with simple spectrum (one endpoint determines the recurrence). A zero scalar cannot simply be discarded. This is an all-size necessary and sufficient test, with no hypothesis excluding shared sheet rates. It does not prove nonvanishing on the unit grid at every n.

## 2. A growing exact prefix on every positive affine taper

**Theorem.** If r_i=c(i+α) for c,α>0 with mean faces, then for every k≤⌊n/2⌋ the stacked rank is n+k(n−1). This includes the actual odd rings and all nonflat affine tapers. The same conclusion holds for geometric rings r_i=c q^i, q>1. More generally the proof gives a local interpolation test below.

It suffices to give n−1 fresh independent images at k=m+1 for m≥1 and n≥2m+2. Choose an initial rectangle X with zero row and column sums supported on |i−j|≥m, d=0. Before the first diagonal arrival the evolutions agree with the rectangle after welding, and C preserves zero marginals. Thus through time order m the reading vanishes, including at arrival. At order m+1 equation (1) reads the first differences of the arriving d_i/r_i, up to invertible cut scalings. Here time orders mean powers of L, not time samples.

A unit at (p,q), p=q+m, first reaches diagonal i∈[q,p] at order m with weight

    E: binom(m,i−q) ∏_{l=i}^{p−1} f_l/r_{l+1},
    I: binom(m,i−q) ∏_{l=q}^{i−1} f_l/r_l

for the transposed start in I, which contributes with minus sign. Only shortest paths enter. Self terms cannot appear, and every radial step crosses the indicated faces once. More distant entries are therefore free for balancing.

For q=1,…,n−m−2 each such start can be balanced individually using only entries at distances >m. In the bipartite graph of rows and columns the E edges of distance >m connect all rows ≥m+1 and columns ≤n−m−2 via row n−1 and column 0, and likewise for I. The endpoints of the desired edge are connected, so close an alternating cycle. For n≥2m+3 the two graphs overlap and the boundary starts also work individually. At n=2m+2 instead take the two E boundary starts (m,0) and (n−1,n−1−m) with coefficient 1 each. They go between the two components in opposite directions and can be closed by paths within them. Their arrival has unequal endpoint values after division by the rings, because

    ∏_{l=0}^{m−1} f_l/r_{l+1} > r₀/r_m > r₀/r_{n−1}.

So it suffices to span every interior diagonal coordinate using interior starts. Together with the boundary vector these give all n−1 differences, since the kernel on d is the line spanned by r.

Define w₀=v₀=1 with w_{i+1}/w_i=r_{i+1}/f_i and v_{i+1}/v_i=f_i/r_i. The two arrival families, up to column factors, are consecutive binomial windows weighted by w_i and v_i respectively. Any annihilator h on the n−2 interior sites must satisfy

    (−1)^i w_i h_i = P(i),      (−1)^i v_i h_i = Q(i)

for polynomials of degree <m, by vanishing consecutive m-th differences. Hence Q(i)=c_i P(i), c_i=v_i/w_i. **The precise interior test is absence of such a nonzero interpolating pair.** In the affine case c_{i+1}/c_i=(i+α+1/2)²/((i+α)(i+α+1)). Consequently

    (x+α)(x+α+1) Q(x+1)P(x) − (x+α+1/2)² P(x+1)Q(x)

vanishes at n−3 consecutive integers. Its highest possible degree cancels: products have equal leading coefficient, and at total degree deg P+deg Q+1 the difference is proportional to deg Q−deg P. Thus degree ≤2m−2 even when degrees differ. Since n−3≥2m−1 it vanishes identically. But a nonzero rational function Q/P has shift quotient with total zero order minus pole order zero in every integer-translation orbit (telescope multiplicities). The half-integer translate of −α has excess two. Contradiction. If either polynomial vanishes identically both do by sample count. For geometric rings the ratio is constant >1, and the polynomial identity of degree ≤2m−2 already contradicts leading coefficients. This proves the theorem.

## 3. Exact late-rung and exception criterion

Here is a finite criterion valid even outside the prefix theorem. It uses only free rectangle motion and returns to the split. Define product-chain propagation C^j using the binomial expansion of the two commuting one-dimensional generators. Let T X be the pooled marginal. For arbitrary X,d set

    d₀=d
    d_{j+1}=H d_j + J C^j X + Σ_{i<j} J C^{j−1−i} D d_i
    y_j=T C^j X + Σ_{i<j} T C^{j−1−i} D d_i.                       (4)

These follow by iterating the welded equations. Start with a basis B of all (X,d), and at step j evaluate y_j on B. Its rank is the gain. Replace B by B times a kernel basis of those outputs. This is exactly the least linear repair for the next reading, since every surviving pair of alternatives differs in that space. A stall is permanent by invariance. Equivalently after order n+1 the survivor space must be **a line**, and its generator must give **nonzero** y_{n+2}, for the full conjectured staircase. These two tests are necessary and sufficient for n≥2 since 1+n−1=n initial rows and at most n−1 fresh rows per further block leave at least one dimension after n+1. A line with zero next reading is invariant and the unique terminal exception. All four certified examples realize precisely this case. Higher losses are classified by (4), without asserting that the two tests always pass on the affine family.
