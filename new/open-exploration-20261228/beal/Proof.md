# The independent count problem has an exact solution for every m

[Experiment and sources](Experiment.md) · [Finite matches](Certificates.py) · [Uniform positivity check](Windows.py) · [Independent identities](Cross.py) · [Budget obstruction](Budget.md)

**Theorem.** For every m≥1, using precisely the independent uniform actors and independent request count of the [experiment](Experiment.md), there is a rational probability distribution on counts 0 through 2m giving exactly τ, the infinite reference conditioned on J≤m. In particular

    d(m) = π(J>m)
    −log₂ d(m) = (m+1)(m+2)/2 + log₂(P∞/C) + O(2^(−m)),

where Pₐ=∏_{s=1}^a (1−2^(−s)) and P∞ is its positive limit. Both the first omitted term's relative error and the relative difference between Pₘ₊₁ and P∞ are O(2^(−m)). This implies the recovered sharp leading exponent with a linear correction and the constant. The general argument is a **computer-assisted proof**, with finite rational inequalities in the last step. It is independent of the missing original proof.

The strategy is to match every spectral value simultaneously. Simply interpolating with consecutive powers can produce signed coefficients. We choose powers spaced by four, use neighboring odd powers to control the opposite signs, and certify positivity by local estimates on the resulting matrix. This supplies a probability law before any actors are drawn.

## 1. The exact target polynomial

Let n=m+1, q=2^(−m), and P the one-step kernel acting on column functions of j. Define

    λᵣ = 2^(−r) − 2^(r−n) + 2^(−n),        r=0,...,m
    pᵢ(x) = ∏_{s=0}^{i−1} (x−λ_{m−s})
    A(x) = Σ_{i=0}^m 2^(i(i+3)/2) pᵢ(x).

For z nonzero the function z^j transforms to

    (1/z + q(1−z)/2) z^j + ((1+z)/2 − 1/z) (z/2)^j.

Taking z=2^r triangularizes P on a Vandermonde basis. Its distinct eigenvalues are λᵣ. Thus matching A at all these nodes matches A(P). For z=−2^s, s≥1, the first coefficient is λ_{m+1−s} and the second vanishes at s=1. It follows that pᵢ(P) annihilates (−2^s)^j for s=1,...,i.

Write δₘ for the initial row measure and dᵢ=∏_{h=0}^{i−1}(1−q2^h). The reverse generating polynomial of δₘ pᵢ(P), using powers y^(m−j), is

    dᵢ ∏_{s=1}^i (y+2^(−s)).

Indeed its degree is at most i, it has the i roots just proved, and its leading coefficient is the probability of i consecutive downward steps. Therefore the reverse polynomial G of q δₘ A(P) is

    G(y)=Σ wᵢ Eᵢ(y),    Eᵢ(y)=∏_{s=1}^i (1+2^s y),
    wᵢ=q 2^i dᵢ=dᵢ−dᵢ₊₁.

Here d₀=1 and dₘ₊₁=0. Telescoping gives G=1+Σ_{i=1}^m dᵢ 2^i y Eᵢ₋₁. Substituting dᵢ=dᵢ₋₁(1−q2^(i−1)) and using (1+2y)Eᵢ(2y)=(1+2^(i+1)y)Eᵢ(y) yields

    (1+2y)G(2y)=1+(2y/q)G(y).

Its coefficient of y^r in G is Dₘ/Dₘ₋ᵣ by induction, in the notation of [Experiment](Experiment.md). Thus δₘ A(P)/A(1)=τ exactly. The wᵢ above are weights on Newton basis polynomials, not a distribution on enacted lengths.

## 2. A positive expression for the right hand side

We will scale each spectral equation to avoid near cancellation. Fix r, let L=m−r and D=L−r. Then

    bᵣ = A(λᵣ) · 2^(2r(n−r)−m(m+3)/2)
       = Σ_{u=r−L}^r 2^(−u(u−1)/2) P_L / P_{r−u}.                 (1)

Each new Newton factor including its power of two is 2(1−2^(s−L))(1+2^(s+1−r)) for s starting at 0. It vanishes at s=L. Thus

    A(λᵣ)=Σ_{i=0}^L 2^i (P_L/P_{L−i}) ∏_{s=1}^i (1+2^(s−r)).

Use the Gaussian binomial [i choose j]₂ defined by the coefficient of z^j in ∏_{s=1}^i(1+2^s z) divided by 2^(j(j+1)/2). The sum over i of 2^(i−L) P_L/P_{L−i} times this binomial equals 2^(j(L−j)) P_L/P_{L−j}. To see this, divide by P_L and take the coefficient of z^L in

    z^j / ∏_{s=0}^j (1−2^s z)  ·  1 / ∏_{s≥1} (1−2^(−s) z).

The first factor generates the binomials by adjoining the factor of lowest degree in the original product and shifting the rest. The second has coefficients 2^(−a)/Pₐ by shifting its argument by two. Combining both products gives z^j times the latter series evaluated at 2^(j+1) z. Consequently

    A(λᵣ)=2^L Σ_{j=0}^L 2^(D j−j(j−1)/2) P_L/P_{L−j}.

Set u=j−D and use L+D(D+1)/2=m(m+3)/2−2r(n−r). This proves (1).

## 3. The positive columns

The [direct certificates](certificates.log) handle m≤9. Assume m≥10. Pair rows r=k and r=n−k for k=0,...,K=⌊n/2⌋, dropping the out-of-range r=n and taking a repeated middle row only once. Write d=n−2k. The node is 2^(−k) times

    y = ±(1−2^(−d)) + 2^(−k−d),

with plus for r=k. In particular |y|≤1. For columns j=0,...,K put tⱼ=2n−4j and use polynomials

    C(j,a) = 2^(−2j²+ja) x^(tⱼ+a).

Use just C(0,−2) at j=0. Otherwise use C(j,0) and one odd column. That odd column is C(1,1) at j=1 and [C(j,−1)+C(j,1)]/2 at j≥2. If tⱼ=0 keep only C(j,0). These are positive multiples of the corresponding columns in [Certificates.py](Certificates.py).

Seek a combination of these columns equal to A(x)2^(−m(m+3)/2) at every node. Multiply each equation by 2^(2k(n−k)). Its right side is (1). The matrix entry for C(j,a) becomes, with h=j−k,

    2^(−2h²+ha) y^(2d−4h+a).                                    (2)

Thus the system Mx=b is square. Neighboring columns remain relevant, while the tails decay quadratically in the exponent. Once x>0, normalize the resulting polynomial by its value at one. All coefficients on its support are positive rationals and the normalized law gives τ by §1.

## 4. Why finitely many inequalities suffice

We will build one approximate left inverse row for **each** column index c in **each** dimension. Only the 11 blocks on either side of its block are used. Keep all rows there, including both signs where applicable. In each such row keep entries with |h|≤5, **including columns outside the 11-block window**. Ignoring those boundary residuals would invalidate the argument.

Let a,b' be the distances in blocks from the central block to the left and right ends. Replace these distances by min(a,35) and min(b',23), keeping e=n mod 2. This produces a representative with n'=2(min(a,35)+min(b',23))+e. Identify all indices by their offsets from the center. The window, its row types and the retained column types coincide. In particular, a change on the left leaves every local row with k≥24 and every retained column j≥19. A change on the right leaves every local row with d≥24. The two distances can be changed separately.

Compute (1),(2) on the representative and truncate each entry toward zero in units of 2^(−42). Denote these arrays by M̂,b̂. Compared with the unbounded problem, each row has total absolute matrix error below ε=2^(−14), and its right side has error below ε as well. Here are explicit bounds.

* The sum of the prefactors in (2) is below 6. For j>0 bound by twice the sum over integer h of 2^(−2h²+|h|), and add at most one for j=0. The omitted |h|≥6 tail is less than 2^(−58), using 2^(−2h²+2|h|) for the exceptional column. At most 22 retained entries incur rounding error each below 2^(−42).
* Changing k while fixing d affects y by at most 2^(−24−d). All retained exponents are at most 2d+22. Powers of numbers in [−1,1] are Lipschitz with constant the exponent. Thus the factor change is at most 22·2^(−24). Changing d with both values at least 24 changes a power from its limiting sign to within 2(2d+22)2^(−d) at each endpoint. Both powers have the same sign and their magnitudes lie in [1−140·2^(−24),1], including the case of exponent zero. Total matrix error is below 6(22+140)2^(−24) plus the tail and rounding, less than ε.
* Write f(u)=2^(−u(u−1)/2). Its sum on the integers is below 4 by geometric tails, and Σ 2^u f(u)=2Σ f(u)<8. For fixed d, increasing k keeps the lower endpoint of (1) fixed. The product there lies between 1−2^(u−r) and 1. Missing terms u>r may be given product zero with the same bounds. Hence the change for k≥24 is at most 8·2^(−24). For fixed k and d≥24 the positive row's lower limit is 1−d, and changing the upper product index L costs at most 4·2^(−23), plus the omitted u≤−24 tail. The negative row starts at d+1 so its entire sum is smaller than 2^(−290). These estimates plus rounding suffice.

## 5. The integer check

For each desired coordinate c choose a row z supported in the window. [Windows.py](Windows.py) obtains trial values from a floating point inverse of the representative window, then rounds them to integers in units of 2^(−42). **Only the following integer inequalities certify the result.** The trial inverse can be arbitrarily inaccurate without creating a false certificate. In ordinary units form

    η = ‖z M̂ − e_c‖₁ + ε ‖z‖₁,   v = z b̂,   ρ = ε ‖z‖₁.

The checker includes every representative pair of distances and both e with n'≥11. It checks η<1 and the following bounds for all 3,317 rows, clearing denominators.

    |v|+ρ < 7(1−η),             v−ρ−7η > 0.044.

If Mx=0, choose c of maximal |x_c|. Then |x_c|≤η‖x‖∞ forces x=0. Thus M is invertible. For Mx=b we have |x_c−v|≤ρ+η‖x‖∞. Applying this first at a largest coordinate bounds ‖x‖∞ by 7. Applying it everywhere gives x_c>0.044. This proves positivity for every m≥10 and completes the construction.

[Reproduction output](proof.log) gives the margins and independent finite transformations. The cutoff argument and the matrix identities are written proofs. The integer program certifies the finite inequalities, with no assumption that testing consecutive m extrapolates.

[Bounds.lean](Bounds.lean) checks the implication from the residual inequalities to trivial kernel and strict positivity after clearing denominators. In that formulation S is the common scale of the inequalities, D the denominator of the solution, and a any index achieving the maximum absolute value. It does not formalize the spectral or clipping arguments or certify the Python execution.
