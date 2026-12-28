# When a mirror fold leaks every nonconstant observable

**Subsequent result.** The square-face dual proves the weak-curvature criterion and the affine multiplicity for every grid size. The finite certificates below record the earlier stage. [All-size proof and cofactor conventions](folding-dual-proof.md)

Independent audit of the December 4 folding report. A coarse observable assigns one value to each unordered pair of bin indices. A dark observable has identical instantaneous heat derivatives on both sides of every pair. Thus it lies in the kernel of the folding defect B on the coarse space. This condition concerns one derivative. For the sealed reversible cone the hidden contribution to the second derivative of the full folded propagator is B*B. [Lane and matched rivals](three-lanes.md)

**Finite-size result.** For every n from 3 through 7, take the equal-half, split-diagonal stencil below and any positive real sequence q. If q is nonaffine and its second differences are all nonnegative or all nonpositive, only constants are dark. This includes monotone and nonmonotone profiles, ties, and intervals of zero curvature. For physical rates require q ≤ 1. In particular the native cone qᵢ=1/(2i+1) has rank n(n+1)/2−1 on each of these grids. This is a computer-assisted polynomial proof on whole regions of parameter space. The replay also compares the stencil and the native heat generator on every individual coarse basis vector at these sizes. [Exact replay](folding_curvature.py) · [Cone builder](../../arena/hosts.py)

## Model and exact reduction

The native equal-half cone already has two sites at each diagonal address. The sealed host has no edge between these sites. Adding a conductance between mirror partners makes zero contribution to Lf for a fiber-constant f, at any coupling strength. It can affect later evolution after the derivatives on the two sides have separated. A grid with a single fixed diagonal instead has only n(n−1)/2 hidden directions, so its kernel on coarse inputs has dimension at least n. The integrated-area cone is a distinct convention.

Freeze the radial up and down rates at 1+qᵢ and 1−qᵢ, unit axial rates and the equal-half diagonal doubling of outgoing rates. General q here parametrizes this stencil. Regard f as a symmetric array and clamp out-of-range indices to the closest endpoint. At an interior diagonal the difference between the two outgoing derivatives is 2qₖ(fₖ,ₖ₋₁+fₖ,ₖ₊₁−2fₖₖ), with the same clamped formula at either end. Positive q therefore determines each diagonal as the average of its two neighbors, or its sole neighbor at an endpoint. On the m=n(n−1)/2 remaining strict pairs the equations are

    (Mf)ᵢⱼ = qⱼ(fᵢ,ⱼ₊₁ − fᵢ,ⱼ₋₁) − qᵢ(fᵢ₊₁,ⱼ − fᵢ₋₁,ⱼ) = 0,    i < j.

The constant vector belongs to the right kernel. A second identity gives an explicit left null vector for **every** n,

    wᵢⱼ = (−1)ⁱ⁺ʲ/(qᵢ qⱼ).

To verify it, group the terms of wᵀMf by 1/qₖ. Set uⱼ=fₖⱼ. The alternating sum over j>k of (−1)ʲ(uⱼ₊₁−uⱼ₋₁) telescopes to (−1)ᵏ(uₖ−uₖ₊₁). The sum over j<k telescopes to (−1)ᵏ⁻¹(uₖ−uₖ₋₁). Subtracting the second sum from the first and multiplying by (−1)ᵏ gives 2uₖ−uₖ₋₁−uₖ₊₁, exactly zero by the diagonal equation. Clamping gives the endpoint identities as well.

**Single-determinant criterion for all n ≥ 3.** Delete the row and column of address (0,1) from 2M and call the determinant Cₙ. An extra dark mode exists exactly when Cₙ=0. Indeed, if rank M=m−1, its adjugate is a nonzero multiple of the outer product of the constant vector and w. Every coordinate of both vectors is nonzero. If rank M<m−1, every such minor vanishes. This proves a single polynomial equation for degeneracy on positive weights. The dimension of the real zero set is a further question.

In fact Cₙ contains the factor q₂⋯qₙ₋₁. The adjugate rows are multiples of wᵀ at rank m−1 and are all zero at lower rank. Thus the signed cofactor obtained by changing the deleted row from (0,1) to (0,k) is ±q₁ Cₙ/qₖ for k≥2. It too is polynomial, hence each qₖ divides Cₙ by coprimality. Removing these forced factors gives a homogeneous polynomial of degree (n−1)(n−2)/2 whenever the cofactor is nonzero. Bounding its sign on admissible q is the remaining all-size problem.

## Exact sign certificates

In each sector below write q as a nonnegative sum of elementary sequences. For a convex q choose any minimizing index s. Use a constant, the left hinges (k−i)₊ for 1≤k≤s, and the right hinges (i−k)₊ for s≤k≤n−2. On either side of s these reconstruct the first outward slope and each subsequent increase of slope. For a concave q use a constant equal to its smaller endpoint, an affine ramp rising toward its larger endpoint, and the tents min(i(n−1−k), k(n−1−i)) at interior k. The tents have second difference −(n−1) at their apex and zero elsewhere. They reconstruct the deviation from linear interpolation of the endpoints.

In either representation the constant coefficient is positive. At least one curved hinge or tent has a positive coefficient if q is nonaffine. The checker expands the cofactor after removing its common monomial factor. In each sector all nonzero polynomial coefficients have one sign. For each curved generator, at least one monomial uses only that generator and the constant generator. It survives even if every other generator coefficient vanishes. These two properties certify the entire closed curvature sector with the affine profiles removed.

| Bins | Reduced degree | Monomials before changing variables | Sectors certified |
|---:|---:|---:|---:|
| 3 | 1 | 3 | 5 |
| 4 | 3 | 14 | 6 |
| 5 | 6 | 92 | 7 |
| 6 | 10 | 758 | 8 |
| 7 | 15 | 7,550 | 9 |

For example, at n=3 the reduced polynomial is proportional to q₀−2q₁+q₂. At n=4, on q=(1/3,1/4,1/5,t), the unscaled M cofactor is t(30t²+28t−3)/18000. Its positive quadratic root has opposite curvature signs at the two interior sites and really is dark by the adjugate criterion. The finite proofs permit that example. The affine multiplicity formula and the sign result for arbitrary n remain open here. A plausible proof route is a uniform sign expansion for the normalized cofactor in the hinge and tent coordinates. The raw expansion in arbitrary q coordinates has cancellations.

## What classical mathematics supplies

The Bessel boundary identity in the report follows at every degree from the generalized Bessel polynomial coefficients. Put pₙ=yₙ(x;2). For 1≤j≤n the coefficient of xʲ in pₙ−pₙ₋₁ equals 2j(n+j−1)!/[2ʲ j!(n−j)!], with the absent top coefficient of pₙ₋₁ taken as zero. This is n times the coefficient of xʲ⁻¹ in yₙ₋₁(x;3). The constant terms cancel. Hence hₙ=nx yₙ₋₁(x;3) for every n≥1. The separate spanning condition imposed by the fold still requires proof. Likewise the solutions to Af=fAᵀ for this cyclic tridiagonal A have the form p(A)S₀ for an invertible intertwiner S₀. Cyclicity and the intertwiner both matter. [DLMF 18.34.1](https://dlmf.nist.gov/18.34#E1) · [Taussky and Zassenhaus](https://msp.org/pjm/1959/9-3/pjm-v9-n3-p25-s.pdf)

For the interior continuum operator Bf=((z/r)∂ᵣf−∂𝓏f)/(r+z), substituting f=φ(r²+z²) gives zero. Smooth φ supported inside 0<r²+z²<1 already supply infinitely many examples compatible with the reflecting outer walls. The report fits a small singular-value cluster at finite resolution. A bounded order-zero spectral result on a closed smooth manifold does not establish an h² asymptotic or noise threshold for this grid with a boundary and singular coefficients. The report's referenced fold_audit scripts were unavailable with the supplied Markdown. Its singular-value estimates have not been independently reproduced here. [Continuum comparison](https://arxiv.org/abs/1804.03367)

## Consequence for Obelisk

Within the certified family, changing q while preserving the sign of its curvature and keeping some curvature leaves every nonconstant coarse drive coupled to hidden state. Rank alone cannot distinguish the native cone from the two-rate flat rival. The all-size determinant now gives a precise algebraic target. The physically separate question is how much of B*B a specified preparation and receiver can resolve at a fixed noise and time budget. That is where the memory lower bound becomes relevant to a usable predictive state. [Exact flat rival and receiver scope](three-lanes.md)

Replay with Python and python-flint 0.9 using `python reviews/research-frontiers/folding_curvature.py`. This is a research-branch result pending independent reproduction and ratification.
