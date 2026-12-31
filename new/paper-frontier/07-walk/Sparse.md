# D · A delayed design for every fixed Q

**Theorem.** For each fixed integer $Q\ge2$, a deterministic schedule on the original installed cuts with exactly $r$ scalar readings is injective on the continuous space and separates every pair of distinct equal-profile $1/Q$ preparations by at least $n^{-O_Q(1)}$ in maximum norm. The deadline is $O_Q(n^2\log n)$. Thus $\Theta_Q(\log n)$ fractional bits suffice and are necessary. At constant error the start count lies between $\Omega(n^8)$ and $n^{O_Q(1)}$ in the Bernoulli model of B. This replaces the deadline, keeps the generator, and requires no joint observable or phase sensor.

## A sparse preparation has a detectable slow mode

Let $W,H$ be as in A. Write $B$ for the matrix with columns $e_j-e_{j+1}$ on bins. Then $W=BHB^T$. For $p=1,\ldots,n-1$ let
$$ c_p(j)=\sqrt{2/n}\cos(\pi p(j+1/2)/n),\quad
u_p(i)=\sqrt{2/n}\sin(\pi p(i+1)/n). $$
The difference identity $B^Tc_p=2\sin(\pi p/2n)u_p$ gives
$$ c_p^TW c_q=4\sin(\pi p/2n)\sin(\pi q/2n)u_p^THu_q.$$
There are at most $4Q$ distinct occupied bins in the support of $W$ and some entry is at least $1/(2Q)$ in magnitude. On $k$ such bins restrict the cosine matrix to degrees zero through $k-1$, including the constant. It is evaluation of Chebyshev polynomials on distinct cosine nodes separated by at least $c/n^2$ by the sine difference formula. The determinant is their Vandermonde times the leading coefficients and normalization factors. Cofactor inversion gives an inverse bounded by $n^{O_Q(1)}$. Apply it on both sides. The constant components vanish by the margins. Thus some $p,q\le4Q$ have $|u_p^THu_q|\ge n^{-O_Q(1)}$.

At cut 0 the time series is a sum of exponentials $\lambda_{pq}^t$ with $\lambda_{pq}=(\cos(\pi p/n)+\cos(\pi q/n))/2$. On unordered pairs the coefficient is
$$ b_{pq}=(2-\mathbf1_{p=q})u_p(0)u_q(0)u_p^THu_q.$$
The selected coefficient still has magnitude at least $n^{-B_Q}$ for a fixed $B_Q$ and all sufficiently large $n$. Its eigenvalue is at least $1-C_Q/n^2$ with $C_Q=8\pi^2 Q^2$.

## Resolve near coincidences in time

Take a fixed $R>2C_Q+32Q^2$. Keep all unordered pairs with $p^2+q^2\le R$ and their simultaneous reflections under $p\mapsto n-p$. Call their number $L$. For large $n$ they have pairwise gaps at least $c_R n^{-4}$. The Taylor coefficients at orders two and four distinguish the sums of squares then sums of fourth powers, which together determine the unordered pair. Reflections change the sign. Every other eigenvalue has absolute value at most $1-R/n^2$ by the cosine bound of C on the appropriate side.

Read cut zero at $T,\ldots,T+L-1$, $T=\lceil A_Q n^2\log n\rceil$. To lower bound the maximum gap, apply to the record at $T$ the shift polynomial
$$ \prod_{\lambda'\text{ kept},\ \lambda'\ne\lambda}(E-\lambda'),\qquad Ey_t=y_{t+1}.$$
Its coefficient one-norm is at most $2^{L-1}$. The selected contribution is at least
$$ n^{-B_Q}(c_R n^{-4})^{L-1}\exp(-2C_Q T/n^2) $$
in magnitude. The discarded part is at most $O(2^L n^3)\exp(-RT/n^2)$ by the bounded entries of $H$. Choose $A_Q$ large enough that $(R-2C_Q)A_Q>B_Q+4(L-1)+5$. Thus at least one late reading separates the pair by an inverse polynomial. The proof uses a different shift polynomial for different witnesses. The **schedule is common** to every preparation. No spectral promise on $H$ was imposed.

## Keep the read count

Pool the late rows with A. Start with the early basis. While a pool row has an expansion coefficient larger than two in absolute value, replace that basis row by the pool row. Absolute determinant more than doubles. The initial determinant is at least $4^{-r(m-1)}$ and entries are at most one, so polynomially many swaps suffice by Hadamard's inequality. Exact rational arithmetic has polynomial bit cost at fixed $Q$ by minors and the polynomial horizon. Every pool value is then bounded by $2r$ times the largest basis value. This preserves the polynomial separation and full rank. For bounded exceptional sizes use A and adjust constants.

For an implementation independent of the unspecified constants, pool **all** cut-zero times through $\lceil n^2\log^2 n\rceil$ and use the same rule. Or double the constant in the horizon until a desired separation is verified by enumeration. The first variant adds a logarithmic factor. [exchange](late.py) accepts any explicit pool. Exact differences can be simulated with $O(T+\log Q)$ bits per stored probability. Quantized acquisition needs only $O_Q(\log n)$ fractional bits via nearest feasible record. Hoeffding and a union bound over the acquired rows give polynomial starts. Waiting alone gives no such bound without sparsity.

The corner with one unit swap and $Q-2$ common atoms gives an upper bound $2G_m/Q$ on the achievable gap. For sampling one may even reveal whether a common atom was used. The remaining conditional experiment is C, proving the lower bound. For $Q>2$ these arguments leave the optimal polynomial exponents open. The large constants of the separation proof should not be used to choose laboratory settings at small $n$.
## What to use at finite sizes

For two atoms use C directly. [Exact schedules and gaps](late.json) include every size from 4 through 17 bins. These entries are rounded here. The early column uses A including the skipped taps. The peak column uses the optimal pair and a full-rank extension. The last column divides the two gaps.

| Bins | Cut | Ticks | Early gap | Peak gap | Factor |
|---:|---:|---|---:|---:|---:|
| 4 | 1 | 1, 2 | 0.0312500 | 0.0625000 | 2.00 |
| 6 | 2 | 3, 4 | 0.0078125 | 0.0117188 | 1.50 |
| 8 | 3 | 9, 10 | 0.0018311 | 0.0035248 | 1.93 |
| 10 | 4 | 15, 16 | 0.0004272 | 0.0014150 | 3.31 |
| 12 | 5 | 21, 22 | 0.0001001 | 0.0006746 | 6.74 |
| 15 | 6 | 36, 37 | 0.0000128 | 0.0002696 | 21.09 |
| 17 | 7 | 46, 47 | 0.0000030 | 0.0001635 | 54.57 |

To certify the peak, propagate both reflected corners forward. The square walk is substochastic so once the largest entry anywhere is no larger than the best diagonal entry seen, no future read can improve it. This eventually happens because the spectral radius is below one. The implementation also propagates the center backward and checks the two parity inequalities at every simulated time.

At 15 bins with two candidates from the supplied margins, simulate the two peak readings for both and choose the more separated cut-time query. If its probability difference is $g$, choose the side of their midpoint on which the empirical frequency falls. The one-sided Hoeffding bound gives error at most $\exp(-N g^2/2)$ for $N$ fresh starts. Here $g\ge G_{14}$, so 83 million starts suffice for risk 0.05 even in the worst case. This deliberately conservative guarantee prices a statistical experiment. The full basis still has 91 exact readings, and only one of those needs to be sampled for this two-candidate decision.
