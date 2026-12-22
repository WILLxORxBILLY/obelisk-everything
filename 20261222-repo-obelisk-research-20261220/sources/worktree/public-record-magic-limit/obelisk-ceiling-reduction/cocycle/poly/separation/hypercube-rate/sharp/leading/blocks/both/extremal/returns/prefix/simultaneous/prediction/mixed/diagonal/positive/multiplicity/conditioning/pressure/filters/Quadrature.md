# Exact positive filters from signed returns

## 1. Optimal global majorant of a single step

Let $\mu$ be the counting measure of a real spectrum, with moments through order $2d$. A filter here is a real polynomial of degree at most $2d$ that majorizes $1_{[a,\infty)}$ on the **whole real line**. This is stronger than enforcing the inequality only on a known compact spectrum. A minorant is required to stay below the step everywhere. Odd degrees cannot improve either problem since a nonconstant odd polynomial is unbounded on both sides.

For the symmetric spectra here, let $p_0=1,p_1=x$ and $p_{j+1}=xp_j-(h_j/h_{j-1})p_{j-1}$, where $h_j=\int p_j^2d\mu$. These are the monic orthogonal polynomials by symmetry and orthogonality of multiplication by $x$. Assume $h_j>0$ through $d$ and $p_d(a)\ne0$. Put
$$
 F(x)=p_{d+1}(x)-\frac{p_{d+1}(a)}{p_d(a)}p_d(x).
$$
This is the characteristic polynomial of a real tridiagonal matrix with adjacent entries $\sqrt{h_j/h_{j-1}}$ and zero diagonal except for the last entry, the displayed ratio. All eigenvalues are simple since the initial component determines the eigenvector by recursion. One node is $a$. Divide any polynomial of degree $\le2d$ by $F$. The quotient has degree at most $d-1$, so the integral of the multiple of $F$ vanishes. Interpolation of the remainder yields exact quadrature. Each cardinal polynomial $l_i$ at a node $x_i$ has
$$
 w_i=\int l_i=\int l_i^2
 =\left(\sum_{j=0}^d p_j(x_i)^2/h_j\right)^{-1}
 =\frac{h_d}{F'(x_i)p_d(x_i)}>0.
$$
For the kernel identity, integrate $l_i$ against each orthogonal basis vector and use quadrature. For the last equality telescope the three-term recurrence at two variables, then take the diagonal limit. The kernel also minimizes squared norm with the single interpolation constraint $q(x_i)=1$ by Cauchy–Schwarz.

The **least upper trace** is $\sum_{x_i\ge a}w_i$. The **greatest lower trace** is $\sum_{x_i>a} w_i$. For any competitor these inequalities follow by exact quadrature, positivity and continuity at $a$. To attain the upper value, interpolate the step at each node, with derivative zero at every node except $a$. If all nodes lie at or above $a$, use the constant one. Otherwise the derivative has its $d$ stipulated zeros and one interior zero between consecutive equal values, another $d-1$. These exhaust its degree, are simple and exclude any zero in the transition interval. That interval has positive slope. To its left the zero-valued nodes are local minima, with one maximum between each pair. To its right each node after $a$ is a local minimum at one, with a maximum between consecutive unit values. This also controls the unbounded tails. Reflecting at $a$ and subtracting the corresponding majorant from one gives the minorant. The difference of the two filters is the square of the cardinal polynomial at $a$ by uniqueness. When $a$ is the largest node the majorant itself is that square.

This is a proof of optimality for linear polynomial trace bounds using the supplied real-line inequalities. Integer spectral counts are obtained by rounding after integration. Inferences using extra eigenvalue data, a support promise or nonlinear integer feasibility need not have the same optimum.

## 2. The test for all bins incurs only constant log error

Return to the normalized operator $H$ and set $t=2Mr$, $P=\operatorname{Tr}e^{t(H-I)}$, $L=M\ln2$, $s=M(\ln r)^{1+\gamma}/r$ with $0<\gamma<1/10$. Write $U_d(a)$ for the infimum of the upper traces in §1 even when the recurrence is singular. Put $d=\lceil3M\sqrt r\rceil$. For $0\le w\le L$,
$$
 C(w)=\#\{t(1-x)\le w\}\le U_d(1-w/t)\le 16 e^w P.
$$
Indeed the [Poisson walk expansion](../Moments.md) at time $t/2$ truncated at $d$ gives a polynomial $q$ for $e^{t(x-1)/2}$ with uniform error $\epsilon\le2e^{-9M/4}$ on $[-1,1]$. The Chernoff parameter $d/t$ is at most one for odd $r\ge3$. For $x\ge1$, $q(x)\ge q(1)$ since all Chebyshev weights are nonnegative and $T_j(\cosh u)=\cosh(ju)$. Thus $4e^w q^2$ is globally admissible since $\epsilon< e^{-L/2}/2$. Its trace is at most $8e^w(P+D\epsilon^2)\le16 e^w P$. It has sup norm $\le4e^w$ on $[-1,1]$. This is the explicit family to which the bounded-envelope conclusion in [the barrier proof](Barrier.md) applies.

For the grid $m=\lceil r/(\ln r)^{1+\gamma}\rceil$, $h=L/(m+1)$, let $J=\max(0,\max_{1\le i\le m}(\ln U_d(1-ih/t)-ih))$. The [count brackets](../Cutoffs.md) now give
$$
 J-\ln16\le\ln P\le J+h+\ln(m+1).
$$
Thus the desired pressure scale is equivalent to $J=O(s)$. The constant error concerns the replacement of the weighted count test by the polynomial test relative to pressure. The grid still contributes $h+\ln(m+1)$. No conclusion of $J=O(s)$ has been assumed or derived.

## 3. Signed polynomial checks at three directions

The [two-sided transfer](engine_test.py) evaluates every coefficient before contraction. On all 32 gauge representatives the fourth moment separates four classes. Cases 5 and 6 share every raw moment through degree five, with normalized fourth moment 264. The nonnegative filter $(x^3-29x)^2$ has normalized traces 1404 and 1788. The gap is 384 for every real replacement of 29 because the lower moments agree. Any filter of degree at most five is blind to that pair. One degree-six reading resolves it. Across all 32 representatives that same reading has six distinct values corresponding to the six spectral classes. With the fourth moment already available, one binary distinction within each ambiguous fibre suffices.

Obelisk [local](filter-native/resolve.out.json) and [core](filter-native/counts-replay.out.json) verify the one-bit repair. The chosen bit is the index in the sorted list of distinct attainable answers within the fibre. It is a supplied refinement. For a physical expectation check, use $I/16$ and the six effects $(K^3-29K)^2/2^{23}$, valid since $\|K\|\le12$. Local tests the full matrices. Core exceeded its 127-bit rational limit testing the dense effects, so it tests all eight two-coordinate principal compressions per effect on $I/2$. Averaging their readings recovers the specified trace exactly, since the pairs partition all coordinates. This does not certify equality of the measurement processes on general states. [Receipt](engine_test.txt)
