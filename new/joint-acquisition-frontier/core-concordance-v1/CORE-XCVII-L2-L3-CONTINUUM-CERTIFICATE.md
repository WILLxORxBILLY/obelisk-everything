# Core XCVII — Exact dynamism is not a finite spectral/field certificate

**Scope:** R-046's adopted dynamism equation, not a replacement for the original chart law or a claim of physical realization from bare otherness. The result is an obstruction *and* a sufficient regularity bridge for the currently declared quantum/field interface. It uses the actual source formula and actual default Galerkin polynomial family; its explicit two-mode cone fixture is a mathematical test of that interface, not a claim that the deployed mode bank has these states or that a native F18 execution has prepared them.

## Source pins

- Historical engine [l3_mpc.py at 243185ca](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-v3/engine/coherent_bridge/l3_mpc.py), lines 39–78 (energy pinch), 129–177 (smooth angular–radial basis), 180–240 (density and Galerkin), 242–265 (MPC product).
- [Core XIII](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7469d688144cb1906e6d43c0a1ffcd49762502ad/new/joint-acquisition-frontier/core-concordance-v1/L2-L3-STATE-LAW-AND-NATIVE-INTERFACE.md), original L2/L3 restoration.
- [Core XCVI](https://github.com/WILLxORxBILLY/obelisk-everything/commit/0f60df922373f753bc5f53b53bc2b1c1dc02f915), curvature reconstruction. Exact curvature and geometric chart information do not by themselves certify the energy pinch or a weighted continuum gap.
- Existing mathematics used: [Audenaert entropy continuity](https://arxiv.org/abs/quant-ph/0610146); [Payne–Weinberger convex Poincaré inequality](https://doi.org/10.1007/BF00252910). Variational Galerkin upper bounds and weighted bottleneck obstructions are standard; the contribution here is the explicit simultaneous failure and repair of the native project's R-046 interface, not a priority claim for these theorems.

## 1. Adopted definitions, fixed throughout

With positive load \(\ell=L_2\), density matrix \(\rho\), running Hamiltonian \(H\), normalized spatial density \(p\), and exact spectral pinching \(\mathcal D_H\), the historical factorization gives

\[
D=\ell(1-L_3)=\ell\kappa(p)\,[e^{-S(\rho)}-e^{-S(\mathcal D_H\rho)}],\qquad
\kappa(p)=\lambda_{\max}(\operatorname{Cov}_p)\mu_1(p).
\]

Natural logarithms; \(\mu_1=\inf_{\operatorname{Var}_p f>0}\int|\nabla f|^2p/\operatorname{Var}_p f\), with the infimum over smooth or weighted-energy-admissible functions. Coordinate linear tests give \(0\le\kappa\le1\). The field interface uses \(p(x)=F(x)\rho F(x)^*/\int F\rho F^*\). No L3 value assigned at zero load. The adopted formula is not identified with the earlier signed-gap product, nor with Core XCV's discrete integrated displacement.

## 2. Energy-resolution obstruction: even exact field geometry is insufficient

Fix \(\rho=|+_d\rangle\langle+_d|\) and its field density with \(\kappa>0\). At \(H=0\), exact pinching is identity and \(D=0\). For arbitrarily small Hermitian \(H_\epsilon\) with all eigenvalues distinct in the equal-amplitude basis, the pinched state is \(I/d\), so \(D=\ell\kappa(1-1/d)\), independent of the spectral scale. This is sharp for pure states since entropy is at most \(\log d\). Splitting an r-dimensional degenerate block gives the same jump with d replaced by r. The exact observable is discontinuous; the implemented relative spectral grouping is a separate finite-resolution rule and not a proof of uniform continuity.

Even granting perfectly calibrated coherent access to the unknown generator and arbitrary known controls, a total evolution time at most T cannot uniformly estimate exact D with error less than half this jump. Indeed if \(\|H-H'\|\le\eta\), Duhamel gives \(\|U_H(t)-U_{H'}(t)\|\le t\eta\). Telescoping the calls, purifying controls and applying trace-distance contractivity gives output TV at most \(T\eta\) for fixed-time or bounded-total-time controlled protocols (including deferred measurements). Two-point testing with both error probabilities at most e requires TV at least \(1-2e\). Thus T ≥ (1−2e)/η. This is an ideal access lower bound, not an authentication or laboratory receipt.

## 3. Fixed-mode, smooth-density counterexample on the 45-degree cone

Use the normalized uniform volume measure \(m\) of \(0<z<1, x^2+y^2<z^2\). Its z-marginal is \(3z^2 dz\); \(a=E_m z=3/4\), \(v=\operatorname{Var}_m z=3/80\). The following two smooth modes are orthonormal in this measure:
\[
\phi_0=1,\quad \phi_1=(z-a)/\sqrt v.
\]
Use strictly positive load and the same fixed field row \(F=(\phi_0,\phi_1)\), state \(\rho_\epsilon=\mathrm{diag}(\epsilon,1-\epsilon)\), and fixed running Hamiltonian \(H=X\) (off-diagonal Pauli matrix). The normalized field density relative to m is exactly
\[
p_\epsilon=\epsilon+(1-\epsilon)(z-a)^2/v.
\]
For \(\epsilon=0\) it has a single interior nodal plane. For \(\epsilon>0\) it is positive everywhere. Exact energy pinching for *all* these states is I/2, so the entropy factor is \(e^{-h(\epsilon)}-1/2\), tending to 1/2. Neither energy degeneracy nor changing the field basis is involved.

For \(0<\delta<1/4\), choose the clipped ramp f equal to 0 below a−δ, equal to 1 above a+δ, linear between. Its variance is at least the product of the two outer masses A and B, by the independent-pair variance identity. In the slab, \(p_\epsilon\le\epsilon+\delta^2/v\); its m-mass is ≤ 6δ. Hence
\[
\mu_1(p_\epsilon)\le \frac{6\delta(\epsilon+\delta^2/v)}{4\delta^2 A B}.
\]
A,B tend to strictly positive limits. Choose δ=√ε for ε small; the true gap is O(√ε), hence true D tends to zero. At ε=0 take δ→0, yielding exactly zero gap, positive covariance, nonvanishing quantum entropy factor. Piecewise-linear ramps are valid Sobolev functions and may be smoothed with arbitrarily small energy/variance loss. The two-mode state is within the declared density mapping, rather than an independently invented density input.

Now fix *any* finite-dimensional linearly independent smooth trial space containing constants, including the engine's default 117 functions \(r^{2i}z^j\operatorname{Re/Im}(x+iy)^k\) (i,j=0,1,2; k=0..6). Its exact mass matrix at ε=0 is positive definite because the density is positive almost everywhere. Its gradient form has precisely the constants as kernel because the domain is connected and gradients are continuous. Therefore its smallest nonconstant generalized eigenvalue is strictly positive. All matrix entries depend continuously (in fact affinely) on ε. Consequently the finite-dimensional gap has a positive limit, and so does its reported dynamism. This holds even with exact quadrature and no roundoff. Numerical rank truncation is an additional approximation, not the cause of the variational failure proved here.

**Consequence:** a finite positive computed connectivity, even using smooth modes, verified state purity and exact energy pinching, is not a certificate for nonzero continuum dynamism. More precisely, at the nodal limit it reports positive dynamism while exact D is zero, and its *absolute* error stays positive as strictly positive densities approach the limit.

The replay integrates every polynomial moment exactly as a rational, exploits angular orthogonality into seven 9×9 blocks (sine/cosine duplicates), and uses numerical generalized eigenvalues only at the final step. It also computes a rigorous rational ramp upper bound; positivity of the finite-space limit is analytic, not based on numerics. For ε=2^-40, the exact continuum κ upper is 0.00000366912, while the exact-moment finite basis estimates κ≈0.531968613. At the pure limit the finite-space D/ℓ≈0.265984306. This computation does not assert the engine's particular floating-point quadrature/cutoff produces the same numerical value.

## 4. Stronger instability when only TV of arbitrary densities is known

Start with uniform cone density. Downweight the slab |z−1/2|<δ by δ² and normalize with Z. The original slab mass is \(s=3\delta/2+2\delta^3\), Z=1−(1−δ²)s. This sequence converges in TV to uniform; its covariances converge. The ramp energy is s/(4Z), and outer masses are bounded below. The gap tends to zero while uniform has positive gap (diameter 2 and Payne–Weinberger). Any fixed finite smooth trial space converges to its positive uniform gap. This is true discontinuity in the density-to-gap map on general densities. Unlike §3, no assertion is made that this particular thinning sequence is obtainable from the fixed two-mode bank.

## 5. Sufficient regularity bridge, without changing R-046

For probability densities with pointwise \((1-\delta)p\le q\le (1+\delta)p\), δ<1, compare variances using \(\operatorname{Var}_p f=\inf_c\int(f-c)^2p\), then compare energies. This yields
\[
\frac{1-\delta}{1+\delta}\mu_1(p)\le\mu_1(q)\le\frac{1+\delta}{1-\delta}\mu_1(p).
\]
Applying the variance bound to linear functions gives the covariance eigenvalue comparison. The resulting κ ratio is bounded below by (1−δ)^2/(1+δ) and above by (1+δ)^2/(1−δ), or both κ values vanish if κ(p)=0. More generally if \(a p\le q\le b p\), use a²/b and b²/a. For the same fixed mode row F, the Loewner comparison \((1-\delta)\rho\le\sigma\le(1+\delta)\rho\) implies normalized density bounds a=(1−δ)/(1+δ), b=1/a, even if mode masses are not already normalized. Hence full-rank reference state with eigenvalue minimum λ and operator perturbation ≤δλ gives an explicit modulus. This is a sufficient certificate of stability, not a guarantee of a positive lower gap without a lower-gap input.

For energy, suppose the distinct eigenvalues of H are separated by γ, H' is within operator norm η<γ/2, and multiplicities are retained within each uniquely matched cluster (no exact within-cluster splitting). For spectral projectors P_j,P'_j, on the complement of P_j the operator H−λ'_j has inverse norm ≤1/(γ−η); applying it to P'_j proves \(\|P_j-P'_j\|\le\eta/(\gamma-\eta)\), using equal ranks. For s clusters, use Stinespring isometries \(V=\sum_j P_j\otimes|j\rangle\). Their norm difference is ≤√s η/(γ−η), hence half diamond distance between pinch channels is ≤ that quantity (capped by 1).

With input trace distance t and \(u=\min(1,t+\sqrt{s}\eta/(\gamma-\eta))\), Audenaert gives entropy modulus \(F_d(x)=h(x)+x\log(d-1)\) up to x=1−1/d and log d thereafter. Since entropies are nonnegative, inverse-purity differences are bounded by \(1-e^{-F_d(x)}\). Thus differences of the entropy bracket are at most
\[
\min(1,2-e^{-F_d(t)}-e^{-F_d(u)}).
\]
Combining with density bounds and varying load gives
\[
|D-D'|\le |\ell-\ell'|+|\kappa-\kappa'|+\min(1,2-e^{-F_d(t)}-e^{-F_d(u)}).
\]
The fixed-cluster condition is essential by §2. The pointwise/Loewner condition is sufficient, not necessary, and no blanket continuity is inferred at rank-deficient states.

## 6. Concordance and next obligation

- Entropy orthogonality/F09: equal recorded measurement evidence does not imply equal future operational behavior; here even exact state entropy and its energy pinch fail to certify dynamics without spatial connectivity.
- Curvature/five velocities: a reconstructed smooth cone and covariance do not exclude an interior nodal separator. The counterexample holds on the same cone and under a nonzero fixed generator.
- Ports, fusion, pure Markov expressions, physical continuation: nonzero formal connectivity of a finite algebraic graph is distinct from nonzero weighted continuum gap. Any claimed bridge must derive a lower bound under the actual native-to-field map; no arbitrary interface supplied as a primitive.
- Immediate implementable research acceptance criterion: carry independently bounded spectral gaps/multiplicities, a field-density regularity or certified weighted-gap lower bound, and numerical error/rank-truncation certificates through the common native execution fixture. A Galerkin upper bound alone cannot close the physical measurement claim.
- No new Lean build, native interpreter run, hardware experiment or worldwide novelty claim. Exact analytic theorem plus deterministic rational-integral/numerical-eigensolve replay. The original engine and definitions are unchanged.
