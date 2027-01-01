# 146 · A computable bracket for the actual transition and a finite collision test

[Physical endpoint and notation, 142](../phase/README.md) · [Grassmannian proof, 26](../../joint/cutoff/README.md) · [Finite obstruction, 75](../../realization/order/README.md) · [Earlier two tests, 93](../../population/door/README.md) · [One-table stopping, 140](../../contact22/single/README.md) · [Scalar verification](Collision.lean)

**Result.** The true lower multiplier $\lambda$ is a computable real with explicit algebraic enclosures. One can approximate it from **both** sides using only actual finite minimizations. There is no division by a presumed slope at a new phase, or by the tiny isolation width of Report 51. A different use of the same partition gives a finite exact sign and uniqueness certificate involving a single collision correction. It works at the two known equality laws, where the unconstrained finite distinct-slot test fails at every depth.

Use Report 142 throughout. On compact shapes write
$$
 D_k(z,y)=P_k(z,y)-(16/5)(1+9k)t_z^2t_y^2,\qquad I_k(q)=E_{q^2}D_k .
$$
These are unscaled excesses, so $I_{k_*}$ is $200/43$ times I of 72. In the notation of 26 let $a$ be the smaller positive magnitude and b the larger negative magnitude after zero padding. The core is $a-b>r(a+b)$, the tail is the closed complement. Grouping is spectral, with no assumption on trace, orientation, splitting, or dependence within a single site. Put
$$
 N_r=\left\lfloor\frac{101}{[(1-\sqrt{1-r^2})/2]^4}\right\rfloor,\qquad
 N_{.68}=318989,\quad N_{.63}=648740 .
$$

## 1. Compress the core against the entire tail

Take a finite law, freeze the tail and minimize $I_k$ over just the core weights at fixed mass, $k_*\le k\le U$. Among minimizers keep one with least support. On the retained core $D_k$ is positive definite on nonzero zero-sum masses by two-sided variation and sliding to a boundary along a flat direction. For points incident to the same Haar two-plane in 26, the products have nonnegative real spectrum, also on defective or singular boundaries. There the price is
$$
 (3/4+k)\langle\operatorname{Sym}^2 z,\operatorname{Sym}^2 y\rangle
 -(5/4-k)\langle\wedge^2z,\wedge^2y\rangle .
$$
Subtracting the baseline only subtracts another PSD term. The positive index is at most 100. Thus at most 101 retained sites have that incidence, and integrating over the plane gives the stated count. The cross interactions with the tail are a linear term, so this does not require stationarity on the tail.

For any probability q, write p for its tail mass. The conclusions below for fixed p pass from finite laws by weak approximation of each conditional distribution separately. No continuity of the partition across its boundary is required.

## 2. A certified multiplier interval from one finite optimum

Let $\lambda_n$ be the first k in $[k_*,U]$ winning against all populations of at most n points. This is a real algebraic number by the semialgebraic encoding in 72, compactness and quantifier elimination. Any finite numerical approximation to it would require certification. We have not computed a large $\lambda_n$.

Use $r=.68$, $n=N_r+m$, $m\ge1$. Then
$$
 \boxed{\lambda_n\le\lambda\le
 \frac{m\lambda_n+C_n U}{m+C_n},\qquad C_n=2^{22}(12+16\lambda_n)\le58\,720\,256 .} \tag{1}
$$
In fact the upper expression is a winning multiplier. For a certified finite upper bound $l\in[\lambda_n,U]$ one may replace $\lambda_n$ by l on the right. Also intersect with Report 139.

To see this, compress the core at l. Replace the tail probability h by the empirical probability on m iid samples from h, keeping mass p. The expectation of the resulting price is exactly the compressed price plus
$$
 \frac{p^2}{m}\sigma_l(h),\qquad
 \sigma_l(h)=E_h D_l(z,z)-I_l(h)\le12+16l .
$$
Indeed $P_l\ge0$, $\sum r_i=4$ on a compact diagonal, $\sum r_i^2\le16$, and the baseline contributes a nonpositive variance. Hence $I_l(q)\ge-(12+16l)p^2/m$. This uses all empirical diagonals and only actual product trials.

On the other side $I_U(q)\ge2^{-22}(2p-p^2)$. In fact every tail point lies outside the local box of 120. In the coordinates of 142 the relative gap before taking the positive part is $(w-z_0)/(h-d)$ when defined. In the box $w>.6971$, $z_0\le\sqrt3/100$ initially, hence $h>.999$, $z_0<.01002$ and the ratio exceeds $.68$. Use the exterior floor $2^{-24}$ against $Ydq$ twice, $Y\ge2$, and the PSD integral. Interpolating these two bounds proves (1). More precisely for any $k>l$ and $I_k(q)\le0$ with $p>0$, one must have
$$
 \frac{k-l}{U-k}\le\frac{2^{22}(12+16l)}{m}\frac{p}{2-p}\qquad(k<U).
$$
Thus even a fraction of the uncertainty in (1) forces a quantitative tail population. This is a constraint on all trials. It does not assume the new optimizer is finite.

For an absolute width $\epsilon>0$ one may use
$m=\lceil58\,720\,256(U-k_*)/\epsilon\rceil$. These are very large **sufficient** discovery budgets. They measure allowed distinct sites, not bit operations in quantifier elimination. Translation from an absolute action error via the jump of 142 would instead introduce a factor exceeding $10^{1032}$ if using just that conservative jump guarantee.

## 3. Exact sign test without a Gram constraint, probe or missing diagonal

Change r to $.63$ so W and D both belong strictly to the core. Set
$$
 \Gamma(k)=\inf_{q:p>0} I_k(q)/p^2 .
$$
By homogeneity this is the infimum on measures of **tail mass one**, with arbitrary nonnegative core mass. Define $\Gamma_m$ by allowing at most $N_r$ core sites of arbitrary masses and m tail slots each of mass $1/m$, repetitions allowed. The compression and sampling proof above gives
$$
 \Gamma_m(k)-(12+16k)/m\le\Gamma(k)\le\Gamma_m(k).
$$
The inequalities include the possibility of minus infinity. Infima use unrestricted finite core mass and may require limits. Each finite strict threshold test is first-order over real closed fields. For the lower estimate one can instead use the infimum of the following corrected value on the same lists, for $m\ge2$:
$$
 I_k(Q)-\frac{\sigma_k(h_m)}{m-1},
$$
where Q is the whole measure and $h_m$ the empirical tail alone. Indeed this replaces only the tail square by the average over distinct tail slot indices. Its expectation under the above sampling is exactly the compressed price. Its infimum lies between $\Gamma_m-(12+16k)/(m-1)$ and $\Gamma$. Coincidences of values at different indices count. The ratio $1/(m-1)$ is forced if the correction must be linear in this measured scatter and unbiased for every tail, since $E\sigma_k(h_m)=(1-1/m)\sigma_k(h)$. The scalar bound with denominator m is often simpler.

**Equivalence at the conjectured crossing.** W and D alone minimize iff both tests pass:

1. On the core through $648740$ sites, all probability prices $I_{k_*}$ are positive except the two model orbits, which give zero.
2. For some finite m, $\Gamma_m(k_*)>(12+16k_*)/m$.

This trades the probe in 93 for the homogeneous price per squared tail mass. No unspecified tolerance occurs in either test. A strict negative finite price still falsifies the crossing directly. We have not passed the two tests.

For sufficiency the second test rules out all laws with positive tail. Core compression gives nonnegativity on the rest. If a core law ties, $D_{k_*}$ is PSD on its support with zero mean in its Gram representation by first and second variations as in [140](../../contact22/single/README.md). Its rank on the full-mass core is at most $\lfloor100/[(1-\sqrt{1-r^2})/2]^4\rfloor$ by the same cap count on independent Gram vectors. In finite dimension zero is a convex combination of at most rank plus one actual core vectors. To see this even without closedness, a supporting hyperplane through the mean forces the random vector into that hyperplane almost surely. Reduce dimension until the mean is relatively interior, then apply Carathéodory. Thus the first test makes this a model. Every original supported site has zero price against it, so [strict insertion](../../boundary/probe/README.md) and the model table force the same law.

For necessity suppose the conjecture holds. If $\Gamma(k_*)=0$, take probabilities with the ratio tending to zero. A weak limit on compact shapes has price zero, hence is W or D up to unitary. The tail is closed and misses both spectra, so $p\to0$ and the conditional core law has that same limit. Against the limiting model the compact tail has uniformly positive insertion cost by 34, including zero trace by homogeneity and continuity. The core potentials converge uniformly on the tail by uniform continuity of the kernel. Both internal prices are nonnegative. The cross term is therefore at least a positive constant times $p(1-p)$, contradicting a vanishing ratio. Thus $\Gamma(k_*)>0$ and the second test eventually passes.

One can equivalently use strict positivity of the corrected infimum in test 2. Keeping the whole core square is essential. If one deletes all diagonal slot terms on an equally replicated n-slot W or D, the compact excess becomes respectively $-(160/43)/(n-1)$ or $-(7500/2107)/(n-1)$ at $k_*$ in the present units. These come from the actual compact self costs. Both laws have zero tail in test 2. This explains why the finite obstruction from 75 need not persist in this formulation.

## 4. Observations and cost

The price table and the membership bit at each site suffice for the correction. For a specified list of s distinct core sites and m labeled tail slots, a dense symmetric table has $(s+m)(s+m+1)/2$ independent positions before coincidences or symmetries. With the supplied masses, the exact linear correction removes the m tail diagonal coefficients, retaining every other position when every mass is positive. In the oracle model of arbitrary symmetric tables this count less m is necessary as well, since varying a single unread nonzero coefficient changes the result. Actual spectral tables can have additional dependencies. This is a cost of evaluating a given test, without charging for selecting the population or searching all orientations.

[Threshold budgets](budget.csv) · [Arithmetic](check.py) · [Independent replay](replay.py) · [Lean scalar steps](Collision.lean).
