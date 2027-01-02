# II · Exact sign repair in quiet

Why can a read drive the answer through zero without losing it? This section gives an exact basin theorem for the continuous, field-free v3 law. The nonzero field and discrete device are treated independently in [the port proof](PORTS.md).

Let g>0 be the loop coupling and T=tanh. Use the negative gradient flow of

    V(z) = Σ (zᵢ²−1)²/4 − g T(z₁)T(z₂)T(z₃).

Write F(t)=(t−t³)cosh²t and H(t)=F(t)T(t). Let s be the unique maximizer of H on [0,1]. Put

    g_c = F(s)/T(s)² = 1.341458706335770…
    s = 0.755910033512097…

The four code signs σ have product +1. Among them call a word the winner at z when it uniquely maximizes Σ σᵢzᵢ. This is equivalent to all three signed pair sums σᵢzᵢ+σⱼzⱼ being strictly positive, by comparing to each two-coordinate flip. It is also nearest in ordinary square distance to a common positive multiple of those four signs. This is a property of this already geometric implementation.

**Theorem.** For every starting vector with a winner, convergence to the corresponding aligned well holds **if and only if** the device parameter satisfies g≥g_c, in the sense of a uniform guarantee over all such starts. In that regime the basin of each aligned well is precisely its open winning region. Thus one reversed coordinate of magnitude below both intact magnitudes is repaired. Once its magnitude exceeds the smaller intact one, that particular answer is lost. Equality at the minimum gives a tie. No comparison tolerance is assumed.

This threshold differs from the earlier 0.562707… dark-write obstruction. The latter allows arbitrarily powerful sustained controls. Quiet self-correction has a higher price.

## Proof

The flow is bounded by coercivity, exists for all positive time and converges to a stationary point by the finite-dimensional analytic gradient convergence theorem of Łojasiewicz. Only convergence is needed from this result. The vector field is equivariant under permutations and flipping any two signs. Each hyperplane zᵢ=±zⱼ is invariant by symmetry, so trajectories preserve strict order across each of these walls by uniqueness. A trajectory on a tie wall separating two winners cannot reach either aligned well. A strict loser cannot converge to a different winner across a wall.

Turn the winner into (+++) by symmetry. For positive coordinates, the coupling points inward and every coordinate dominates the scalar logistic flow w′=w−w³ from that coordinate. A zero coordinate with both others positive enters the interior immediately. Any positive limiting equilibrium has all entries >1 and satisfies

    H(zᵢ) = −g Π T(zⱼ).

H is strictly decreasing for t≥1. Thus all three equal r>1, where −F(r)/T(r)²=g. The left side increases from zero to infinity, since both r³−r and cosh²r/tanh²r increase there.

The only difficult case is a single wrong sign that never crosses. Write the state as (−a,b,c), 0<a<b≤c. Use the increasing coordinate X(t)=sinh²(t)/2 on magnitudes. Each of A=X(a), B=X(b), C=X(c) obeys

    A′=J(A)−g T(a)T(b)T(c),     J=H composed with X inverse,

and the same equation for B,C. **The entire nonlinear common term cancels from every difference.** In particular (B−A)′=J(B)−J(A). If the limit has a=0, stationarity requires another zero. But J′(0)=2, so the positive gap B−A would eventually increase. This is impossible.

At a nonzero mismatched equilibrium all magnitudes are in (0,1), and H takes one common value. Its logarithmic derivative 1/t−2t/(1−t²)+2/tanh(2t) decreases strictly from positive infinity to negative infinity. Hence the two possible magnitudes straddle s. If the smallest two converge to the same t<s, their positive gap again eventually grows. All three equal to t>s would require g=F(t)/T(t)²<g_c, since F is already decreasing there. There remain two cases.

**Distinct smallest magnitude.** Here a<s<b=c and H(a)=H(b). We show g=F(a)/T(b)²<g_c. If b≥.78, then max F/T(.78)²<1.321, enough. Otherwise H(.72)<H(.78) forces a>.72. On [.72,.78] one has 5<−H″<8.2, and on [.72,s] one has (log F)′>−1. On [s,.78] one has (log T²)′>1.75. The elementary bounds are checked in analysis_checks.py by directed interval subdivision. Taylor expansion about s gives b−s≥√(5/8.2)(s−a). Hence

    log(F(a)/F(s)) ≤ s−a < 1.75(b−s) ≤ log(T(b)²/T(s)²).

This excludes all such equilibria for g≥g_c. Conversely the continuous curve parameterized by a∈(0,s), with b the decreasing-branch mate, has g tending to zero at one end and g_c at the other. For every 0<g<g_c it supplies a stationary counterexample (−a,b,b) with a strict winner. At g=0 the independent wells also fail.

**The critical equality.** If all three limits equal s then g=g_c and J′(X(s))=0, J″(X(s))<0. Write x*=X(s), δ=C−A>0 and y=(A+B+C)/3−x*. The difference equation gives δ′/δ→0. The common product is smooth and strictly increasing in every transformed coordinate at x*. By symmetry its linearization depends only on y. Consequently

    y′ = −λ y + O(y²+δ²)      for some λ>0.

In particular y=o(δ). Indeed (y/δ)′=−(λ+o(1)) y/δ+O(δ), whose solution tends to zero by integration with an exponentially decaying factor. Now C−x*≥δ/3+o(δ), so A+B−2x*≤−δ/3+o(δ). The divided difference of J at A,B equals J″(x*)(A+B−2x*)/2+O(δ²), eventually positive. Once again B−A would grow instead of approaching zero. This proves the critical case, completing the theorem.

## Limits of this interpretation

The winner calculation does not imply that the device observes its coordinates. The read below measures only the sign of a sampled port quadrature. Nor does the continuous theorem cover finite Heun steps or residual fields. The separate ball certificate encloses their joint return. A read can transiently drive the receiver positive when it stored a negative sign. The sign of the instantaneous receiver alone is therefore a bad choice of predictive state during the read.
