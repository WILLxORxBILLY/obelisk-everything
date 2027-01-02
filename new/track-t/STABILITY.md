# What can be recovered above noise?

Use a known linear generator with positive volumes and symmetric conductances. In amount coordinates let V be the volume diagonal. Use state norm ‖V⁻¹ᐟ²u‖₂ and sensor noise norm L²([0,T],ℝⁿ), with bin coordinates in the stated units. These are additional measurement conventions. No stochastic noise assumption is needed. Rates below are positive decay rates a=−λ, except that zero is allowed on finite windows. The clock is in arena generator units. In refine_hosts.py one comparison time unit equals (n/4)² generator units, so rates multiply by (n/4)² on that clock. Neither clock supplies seconds.

## 1. Exact separation, two modes and repeated rates

Diagonalize the symmetric negative semidefinite V⁻¹ᐟ² L V¹ᐟ². For orthonormal columns Q_a spanning a rate, put B_a=R V¹ᐟ² Q_a. Observations are Σ exp(−at) B_a z_a. On any positive time interval exact recovery is equivalent to full column rank of **each** B_a, including the stationary block. Indeed continuity and derivatives give a Vandermonde system across distinct rates. The converse follows by taking a kernel vector in one block. This is the diagonalizable PBH criterion. A repeat needs independent images on its *whole* eigenspace. With unrestricted scalar meters the minimum extra channel count is max_a nullity B_a. Necessity follows by restriction, sufficiency by choosing that many rows generically, avoiding finitely many proper minor zero sets. This counts new scalar traces, not physical access or bits. With a restricted menu the same simultaneous minor test on the chosen rows is exact.

Write h_T(s)=∫₀ᵀ exp(−st)dt=(1−exp(−sT))/s with h_T(0)=T. At infinity h(s)=1/s for s>0. Two unit-norm traces of pure modes have Gram off-diagonal

    ρ = cos θ · h_T(a+b)/√(h_T(2a)h_T(2b)).

The determinant is 1−ρ², least singular value √(1−|ρ|), and worst least-squares noise gain 1/√(1−|ρ|). At infinity this gives exactly

    sin² θ + cos² θ · ((a−b)/(a+b))².

At small T the rate-only determinant is (a−b)²T²/12 + O(T³) by Taylor expansion. At equal rates only the angle helps. For two blocks whiten each separately by its own Gram inverse square root when invertible. Replace |cos θ| by the largest singular value of the cross product of orthonormal sensor bases (cosine of smallest principal angle). The same minimum follows by SVD, with extra unpaired singular values one. Undo whitening to price weak amplitudes. At the n=4 taper witness from v6, the computed |cos θ|≈0.17557 gives normalized equal-rate noise gain ≈1.1013. This pair says nothing about the conditioning of all twenty coordinates.

## 2. Bounds for every finite size

The full Gram blocks are h_T(a+b) B_aᵀ B_b. If there are p distinct rates, set Δ=T/p, x_a=exp(−aΔ), and W_{ja}=x_a^j h_Δ(a)/√Δ, j=0,…,p−1. Project the output onto normalized interval indicators on these p disjoint time bins. Then

    σ_min(observation) ≥ min_a σ_min(B_a) · σ_min(W)
        ≥ min_a σ_min(B_a) · |det W| / ‖W‖_F^(p−1)
    |det W| = ∏_a (h_Δ(a)/√Δ) · ∏_{a<b}|x_a−x_b|.

Use zero for a noninjective block, and denominator one at p=1. The bound follows from orthogonal projection, the tensor product with identity and the singular-value product. This proves a sampled, time-integrated implementation with p n scalar outputs, including zero rate. The bound can be very pessimistic near distinct but close rates.

For a cluster partition, compute the exact local Gram blocks G_cc by the same h formula. If any is singular, so is the whole observation. Otherwise set W_cd=G_cc^−1/2 G_cd G_dd^−1/2 for c≠d. Put η=max_c Σ_{d≠c} ‖W_cd‖₂. Then

    max(0,1−η) min_c λ_min(G_cc) ≤ σ_min² ≤ min_c λ_min(G_cc),
    σ_max² ≤ (1+η) max_c λ_max(G_cc).

Expand the whitened quadratic form and use 2xy≤x²+y². Restriction proves the upper bound on the minimum. A large η is inconclusive. Alternatively collapse each cluster to a centre μ_c, retaining all columns [B_a] there. The error in either extreme singular value is at most

    ( Σ_a ‖B_a‖_F² |a−μ_c|² ∫₀ᵀ t² exp(−2 min(a,μ_c)t)dt )^1/2.

This is the mean value theorem followed by a Hilbert–Schmidt bound. It makes near-dependence at a common rate a quantitative obstruction, without artificially penalizing independent sensor columns.

## 3. Exponential weak directions on the actual grid

**Theorem.** For n≥7 and g=0 put N=n(n+1), p=⌊(⌈N/8⌉−1)/(n−1)⌋, q=(√5−1)/(√5+1). At every finite T>0 there is a unit state supported only on decaying modes whose output has norm at most

    √N √(n+1) q^p / 2.

The same state works for all windows, including the infinite window on the decaying subspace. Thus any exact linear left inverse in these norms has exponentially growing worst noise gain up to polynomial factors, or no inverse exists. This is an asymptotic bound, not an estimate of the v6 empirical base for a different Krylov inversion.

Proof. Every off-diagonal exit rate is ≤4. A diagonal E exit is at most 14/3 (at i=1), I at most 4. Hence every rate lies in [0,10] by column Gershgorin. There are n(n−1) links of each type. Each contributes ≥2 to tr(−L), since for a radial link the arithmetic mean times the sum of reciprocals is ≥2 and halving volumes only increases this. Thus mean rate ≥4(n−1)/(n+1)≥3. At least N/8 rates counting multiplicity lie in [2,10]. Call their number M.

Project each time factor on the half-line onto the first p orthonormal Laguerre functions √(2c) exp(−ct) L_j(2ct), c=√20. The ordinary Laguerre expansion by the binomial formula and integration of monomials gives coefficient √(2c)(a−c)^j/(a+c)^{j+1}. Orthonormality follows by Rodrigues and j integrations by parts. Subtract the first p squared coefficients from 1/(2a). The residual norm is |(a−c)/(a+c)|^p/√(2a) ≤ q^p/2. All nonstationary sensor columns sum to zero by conservation. Therefore the projected rank is ≤p(n−1)<M. Choose a unit vector in this projected kernel. Its residual is bounded by the Frobenius sum of column errors, since ‖R V¹ᐟ²‖₂ ≤ √(n+1) by row and column sums and max V≤1 in hosts.py units. Restricting time cannot increase the norm. This also works for any band [l,h]⊂(0,∞) using c=√(lh), q=(√h−√l)/(√h+√l) and p(n−1)<M. Signed perturbations can be added in sufficiently small amounts to a strictly positive reference preparation. Exact ambiguity and finite noise are distinct.

## 4. Low-order alternative with an error budget

For n=4,8 the pinned equal-total half-mass preparations (depth,radius) [(0,2),(1,3)] versus [(0,3),(1,2)] give Qδ=QLδ=0. In order of the four coarse bins, QL²δ equals (−1/15,1/12,1/30,−1/20) and (0,1/1120,−1/1120,0) respectively in generator time. These are second derivatives. The Taylor coefficients are half those numbers. No asymptotic uniform sensitivity follows.

For a single bin with second derivative s, the absolute contrast at τ is at least |s|τ²/2 − 2·10³τ³/6. Indeed the column 1-norm of L is ≤10 by the exit bound, ‖δ‖₁≤2, Q has norm one, and exp(tL) is a nonnegative column contraction by uniformization. Integrate the third derivative remainder. For τ≤3|s|/4000 this conservative lower bound is ≥|s|τ²/4. Errors bounded by ε per preparation allow a sign decision if 2ε is smaller than this margin. A less pessimistic certified protocol uses the actual rational terms QP^jδ, P=I+L/10, weighted by exp(−10τ)(10τ)^j/j!, with absolute error ≤2 times the omitted weight sum. No numerical differentiation of noisy data is required. The clock, two controlled preparations, a common sensor gain and bounded drift are physical premises. This is a distinct two-preparation task, with no full-state reconstruction claim.
