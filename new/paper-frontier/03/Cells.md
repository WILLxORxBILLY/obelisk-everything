# X3 · a Gaussian law inside the endpoint kernel

[EndpointKernel](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/EndpointKernel.lean#L5-L17) uses triangular pairs $i\le j$ of setpoint bins. Zero radial and vertical totals characterize the span of alternating unit squares over the rationals. The same finite elimination works over $\mathbb C$ by scalar extension. [CellPermanent](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/CellPermanent.lean#L5-L24) expands the permanent on those cells around the all-ones matrix $J$. Both the permanent reading and a Gaussian law are extra structure. [PermanentCone](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PermanentCone.lean#L6-L25) fixes the actual two-level formula $2+2(s^2-p^2-q^2)$ and the meridian identification $s=1-h$, $r^2=p^2+q^2$. There is no large random circuit assertion in that sign computation.

**Construction.** Use $2N$ levels. All pairs between the first $N$ radial and last $N$ vertical levels are allowed. Put $Z=PXP$ in that rectangle, zero elsewhere, calling the result $T$. Here $P=I-J_N/N$ and $X$ has iid standard complex Gaussian entries. $Z$ is the orthogonal projection onto the zero-margin subspace of the rectangle, so $T$ is invisible to both totals on every draw. It is a signed complex perturbation, without a positivity promise.

**Exact survival.** Write $b_N=\mathrm{Per}(P)$. For every holomorphic polynomial $f$, $E[f(X)\mid Z]=f(Z)$ because the independent Gaussian orthogonal residual has all positive holomorphic moments zero. Hence

$$
\frac{\|\mathrm{Per}(Z)\|_2^2}{N!}
=\frac{\langle\mathrm{Per}(Z),\mathrm{Per}(X)\rangle}{N!}
=b_N^2,\qquad
b_N=\sum_{j=0}^N(-1)^j\frac{(N)_j}{N^j}\longrightarrow\tfrac12 .
$$

Indeed for permutations $\pi,\sigma$ and Wick pairing $\rho$ the product is $\prod_i P_{i,\rho(i)}P_{\pi(i),\sigma(\rho(i))}$. Sum first over $\sigma$ to get $b_N$, then over $\rho$ for another $b_N$, leaving $N!$ choices. Expand $I-J_N/N$ by chosen constant entries for the sum. Equivalently $b_N=\int_0^\infty e^{-x}(1-x/N)^N dx$. Up to $N$ the integrand is bounded by $e^{-2x}$ with the same pointwise limit. The absolute tail is $e^{-N}N!/N^N$. Thus the squared norm retained tends to one quarter. At $N=1$ it vanishes.

For circuits seeing $Z$, substitute the projection at affine inputs for free. Conditional expectation leaves the numerator against $\mathrm{Per}(X)$ unchanged, so the bound on cosine against $\mathrm{Per}(Z)$ is Xu's bound divided by $b_N$ for large $N$. This transfers to correlated singular inputs without an independent-phase hypothesis on $Z$. More generally the same argument works for any complex orthogonal projection, paying exactly the reciprocal retained norm fraction whenever nonzero.

## The actual all-ones background

**Theorem derived here, conditional only on [Xu Thm 1.1](https://www.alphaxiv.org/abs/2612.gaussian-correlation-permanent-circuits.pdf#page=1).** For fixed $p\ge1$ there exists $\epsilon>0$ such that for all large $N$, uniformly for $|\tau|\ge N^{3/2}$,

$$
\cos_{L^2}\left(Q(T),\mathrm{Per}_{2N}(J+\tau T)\right)\le2^{-N^\epsilon}
$$

for sums of at most $2^{N^\epsilon}$ circuits of size at most $(2N)^p$ each in Xu's model. Constants, including $\tau$, may be hardwired. One can also use the [conditional X2 bound](Xu.md) in choosing $\epsilon$.

**Proof.** Write $\sigma_j$ for the sum of all order-$j$ subpermanents on the rectangle, including $\sigma_0=1$. Choosing the $j$ perturbed entries and matching remaining rows freely gives
$F=\sum_{j=0}^N(2N-j)!\tau^j\sigma_j(Z)$.
Degrees are orthogonal by common phase, so $\|F\|\ge B b_N$ where $B=N!|\tau|^N\sqrt{N!}$. For $j=N-l$,

$$
R_l=\frac{(N+l)!|\tau|^{N-l}\|\sigma_{N-l}(X)\|}{B}
=\frac{(N+l)!}{N!}\frac{\sqrt{(N)_l}}{l!|\tau|^l}
\le\frac{(2N^{3/2}/|\tau|)^l}{l!}.
$$

Here distinct matchings are orthogonal, giving $\|\sigma_j(X)\|=\binom Nj\sqrt{j!}$. Conditional projection cannot increase the norm. Choose $0<\epsilon<\min(1,\delta(p+1))/3$ with Xu's exponent. For $l\ge\lceil N^\epsilon\rceil$, the $2^l/l!$ tail is $2^{-\Omega(N^\epsilon\log N)}$ by the ratio test and Stirling. This controls the normalized inner product with any unit test.

For smaller $l$, replace $\sigma_j(Z)$ in the numerator by $\sigma_j(X)$ by conditioning. For each fixed minor freeze all other entries of $X$. The composed circuits on that minor have size at most $j^{p+1}$ each eventually and count at most $2^{j^{\delta(p+1)}}$. Xu bounds the conditional inner product by $2^{-j^{\delta(p+1)}}\sqrt{j!}$ times conditional RMS of the test. Integrate by Cauchy. Summing the $\binom Nj^2$ minors by triangle therefore costs just an extra $\binom Nl$ relative to $R_l$. The entire head divided by $B\|Q\|$ is at most

$$
e^2\,2^{O(N^\epsilon\log N)-(N/2)^{\delta(p+1)}} .
$$

Divide head plus tail by $b_N\to1/2$. Both are smaller than required. This argument concerns actual sums, without asserting a closure theorem for a joint inhomogeneous format.

**Negative controls.** At every amplitude the $j$th term relative to $(2N)!$ has norm at most $(|\tau|)^j/\sqrt{j!}$ since $(2N)_j\ge N^j$. By orthogonality the constant test has cosine at least $e^{-|\tau|^2/2}$. Thus **every bounded amplitude** rules out vanishing correlation, and vanishing amplitude gives cosine tending to one. Even arbitrary amplitude is useless on the [border-hook level family](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/NullPermanent.lean#L5-L23), where the permanent stays factorial. That family illustrates a different restriction, not a claim that every hook has zero margins. Neither nonnegative cell weights, physical sampling, finite sign adjudication nor F18 enactment follows from X3. The open problem is the amplitude transition and which admissible laws actually reach it.
