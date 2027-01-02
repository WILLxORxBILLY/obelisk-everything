# Scalar evaluation of the global period germ

This gives a second algorithm for [S](YANG-AUDIT.md). It uses no Gram matrix and gives a uniform analytic error bound. The answer is local on a comb, with the global continuation law of S. The computation operates in the mathematical realization.

**Proposition.** For $n=d+3$, $d\ge1$, the first null equation at the finite sites determines every regular coefficient of every admissible comb channel from its leading coefficient. Put $K=1+d(d+6)$. With leading coefficient one, the absolute value at multi-index m is at most $K^{|m|}$, with $|m|=\sum_i m_i$. Thus [pivot.py](pivot.py) has a certified domain $\max |t_i|<1/K$ in the coarse ratios. This is a sufficient bound. It need not be the radius of convergence.

## Triangular equations

Keep the last finite position variable before fixing it at one. There is also an insertion at zero. Write $x_1,\ldots,x_{d+1}$ for the other finite positions, and $t_i=x_i/x_{i+1}$. In a legal channel let $\epsilon_i$ be the vacuum indicator, with zeros at 0 and $d+1$. Put $m_0=m_{d+1}=0$. Including the common scalar and using the scaling law, the monomial of order m is
$$
 x_{d+1}^{(d+1)/5}\prod_{i=1}^d t_i^{(i+\epsilon_i)/5+m_i}.
$$
Its exponent at site k is $b_k=e_k/5+u_k$, with $e_k=1+\epsilon_k-\epsilon_{k-1}$ and $u_k=m_k-m_{k-1}$. Use $E_k=x_k\partial_{x_k}$, $h=-1/5$ and $r_{kj}=x_k/(x_k-x_j)$. Eliminate the derivative at zero by translation, keeping its double pole. The first null equation multiplied by $x_k^2$ becomes
$$
 \tfrac52 E_k(E_k-1) f=
 \left(h-E_k+\sum_{j\ne k}(h r_{kj}^2+r_{kj}E_j)\right)f.
$$
The sum is over the other nonzero finite sites. Indeed the combined derivative coefficient for j is $(x_k^2/(x_k-x_j)-x_k)/x_j=r_{kj}$.

Write $T$ for the product of the intervening t variables. For $j<k$ one has $r_{kj}=1/(1-T)$ and for $j>k$ it is $-T/(1-T)$. The constant-in-T terms moved to the left give the diagonal
$$
 \tfrac52 b_k^2-\tfrac32 b_k-kh-\sum_{j<k} b_j
    =D_k/2,\qquad D_k=u_k(5u_k+2e_k-3)-2m_{k-1}.
$$
The constant term cancels by the three possible ordered pairs of adjacent vacuum indicators. For every $p\ge1$ subtract p from each entry of m along the intervening interval of edges, obtaining $m'$. Discard negative entries. In the next formula the prime depends on j and p, and each sum includes all such p.
$$
 \tfrac12 D_k C(m)=
 \sum_{j<k,p}\big(b_j(m')-(p+1)/5\big)C(m')
 +\sum_{j>k,p}\big((1-p)/5-b_j(m')\big)C(m').
$$
Every predecessor has lower total order. At the first nonzero entry k one has $m_{k-1}=0$, $u_k\ge1$, $e_k\ge0$, hence $D_k\ge2$. This proves uniqueness. Existence follows directly from the commutator and reverse pivot in [U](FORCE.md). The earlier proof via S is independent.

## A quantitative choice of equation

Let $M=\max_k|u_k|$ including the last site. At each nonconstant coefficient use the first nonzero entry when $M<d+2$. Otherwise choose a site with $|u_k|=M$. Since $m_{k-1}\le d M$ and $0\le e_k\le2$, that equation has
$$
 D_k\ge5M^2-3M-2d M\ge 2M^2 .
$$
In either case the absolute multiplier on the right after division by $D_k/2$ is at most $d+2+2p$. Indeed $|5b_j(m)|\le5M+2$, and the numerator in fifths is bounded by $5M+3+6p$ after substituting the predecessor. Use $2M\le D_k(d+1)$ and $D_k\ge2$. Induct on total degree. A predecessor has lost at least p, so the normalized sum for each coefficient is bounded by
$$
 d\sum_{p\ge1}(d+2+2p)K^{-p}
 =d\left(\frac{d+2}{K-1}+\frac{2K}{(K-1)^2}\right)\le1 .
$$
This proves the estimate. [Pivot](Pivot.lean) checks the diagonal identity, both pivot inequalities, uniqueness from the triangular dependence, the multiplier and final rational estimate. [Theorem W](BRIDGE.md) verifies the Euler action, coefficient estimate and convergence to an analytic germ in Lean. Matching the unscaled pointwise derivatives and continuing the germ remain paper steps.

After factoring out the leading monomial, let $\rho=K\max_i|t_i|<1$. Truncation after total order N has absolute error at most
$$
 (1-\rho)^{-d}-\sum_{j=0}^N\binom{d+j-1}{j}\rho^j .
$$
At nine take $s_i=1/10$, so $t_i=10^{-5}$ and $K=73$. Using $N=4$ gives a strictly positive lower bound for every regular coordinate. Multiply by the leading monomial in s and divide the intervals by the positive all-active interval. Every ratio has width below $10^{-13}$ in the three-point-normalized basis. For the symmetric F gauge multiply the individual intervals by the exact complex factor $g^{|A|}$ of [T](SEWING.md). The real inequalities describe the original basis. They are unrelated to positivity of a polarization.

## Independent checks

The tests compare the direct recurrence to the Virasoro contraction at all 4410 channel coefficients through total degree four and at 42 higher coefficients exercising both signs of a peak. They check both null equations at all seven nonzero finite sites at these orders. For the second multiply the equation in S by $5x_k^3$. Each source monomial contributes on the left
$$
 5 b_k\left(h-b_k+1+\sum_{j\ne k}(h r_{kj}^2+b_j r_{kj})\right)
$$
and on the right
$$
 -2h+b_k+\sum_{j\ne k}\left(-2h r_{kj}^3-b_j(r_{kj}+r_{kj}^2)\right).
$$
Here $b_k-1$ occurs because the source has already been differentiated at k. Expanding the powers of r and comparing coefficients tests equations unused by the solver, including the simple-pole null relation that drives the dimension proof. These finite checks do not establish the analytic continuation theorem.
