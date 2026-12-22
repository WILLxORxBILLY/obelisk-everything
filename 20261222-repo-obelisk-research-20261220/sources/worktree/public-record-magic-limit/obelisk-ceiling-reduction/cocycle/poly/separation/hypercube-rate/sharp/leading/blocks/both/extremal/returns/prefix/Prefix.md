# How much sign cancellation survives a long prefix?

## Setup

Take odd $r\ge3$, $M=2^{r-1}$, $N=Mr$. Label the two sides of the incidence cube by sites $i$ and centers $j$ with $B_j$ the neighboring sites. In the real gauge put $P_{ij}=X_i Z_{B_j\setminus\{i\}}$. In the equivalent original gauge the term is $iZ_i X_{B_j}$, with the first $i$ denoting the imaginary unit. Choose an incidence signing, $O_e=\sigma_eP_e$, $K=\sum_e O_e$ and $H=K/N$. Let $b=\max_\sigma\|H\|$. This is the unscaled uniform-edge optimum by the [previous reduction](../../README.md). The [earlier estimate](../../../../../../README.md) gives $rb^2\le3$. The one-component Hilbert dimension is $2^M$.

For a density matrix $s$, write
$$
 m_i(s)=\operatorname{Tr}s O_i,\quad
 C_{ij}(s)=\tfrac12\operatorname{Tr}s(O_i O_j+O_j O_i)
$$
where indices in these averages denote edges. Let $A=\mathbb E_{ij}|C_{ij}|$, $U=\mathbb E_i m_i^2$, $V=\mathbb E_{ij}(C_{ij}-m_i m_j)^2$. All averages are ordered, independent and uniform, including diagonal positions. In particular $\mathbb E_{ij}C_{ij}=\operatorname{Tr}sH^2$. For every $s$, $\mathbb E_i|m_i|\le b$ by realigning signs.

## A conditioning bound independent of the prefix

For a uniform random measured edge $i$, let $s'$ be the state after its two-outcome projective measurement, including randomness of its outcome. Define $D_{ij}=1$ on anticommuting pairs and zero elsewhere. Write $\delta=\mathbb E D$. For a given edge there are $2(r-1)(r-2)$ anticommuting partners. Indeed the two crossed-incidence conditions each select $r^2$ edges and their intersection has $2r-1$ edges through a fixed endpoint plus $r-1$ opposite edges on squares. Thus $\delta\le2r/M$.

The following calculation works on any finite menu of pairwise commuting or anticommuting Hermitian involutions.
$$
 \mathbb E U(s')\ge U(s)+V(s)-5\delta,\qquad
 \mathbb E A(s')\ge A(s)-2\delta.
$$
For a commuting pair, let $p$ be the chance of the positive outcome and $u,v$ the two conditional means of $O_j$. Then $pu+(1-p)v=m_j$, $pu-(1-p)v=C_{ij}$ and $m_i=2p-1$. The gain in the mean square is $p(1-p)(u-v)^2$, at least the squared covariance $4p^2(1-p)^2(u-v)^2$. A noncommuting pair can cost at most $1+4$ in this inequality. For the second estimate a measurement commuting with both target operators preserves the signed pair mean on averaging. Absolute value is convex. Otherwise charge one, then use a union bound. These facts establish the Menu hypotheses in [Conditioning.lean](Conditioning.lean). Zero-probability successors can be arbitrary.

For $t>0$, take a maximizer of $A+tU$ among all density matrices. It exists by continuity and compactness. Applying the estimates to it gives $tV\le(2+5t)\delta$. Cauchy–Schwarz gives $A\le(\mathbb E|m|)^2+\sqrt V$. If $(2+5t)\delta\le t^3$, then on **every** state
$$
 A(s)\le b^2+2t .
$$
The second $t$ pays for replacing the maximizer of $A$ by the penalized maximizer. This step does not claim that the original state has small covariance. In fact the even prefix can have all $m_i=0$.

## Specialize to the long prefix

Take a signing attaining $b$ and $\rho=K^{2k}/\operatorname{Tr}K^{2k}$, $k=Mr$. The spectrum is symmetric by conjugation with the product of all $Z$ in the real gauge. Every one-edge mean vanishes by the same symmetry. The squared eigenvalues of $H/b$ form a list $x$ in $[0,1]$ containing a one. Define $q=\operatorname{Tr}\rho H^2$. Then
$$
 b^2\ge q=b^2\frac{\sum x^{k+1}}{\sum x^k}\ge (1-1/r)b^2.
$$
For $c=1-1/r$, one has $2^M c^k\le1\le\sum x^k$. Sum $(k+1)c x^k\le k x^{k+1}+c^{k+1}$ over the spectrum. [Power.lean](Power.lean) proves this lower estimate. For any nonmaximizing signing the spectral estimate still holds with its own norm, but the bound on $A$ uses the global $b$.

Take $t=1/r^2$ when $14r^7\le M$, which holds eventually. Since twice the mean negative part is $A-q$, the result is
$$
 \boxed{r\,\mathbb E_{ij}(-C_{ij}(\rho))_+\le 1/r+b^2/2\le 5/(2r).}
$$
In particular let $F$ be the set of pairs $e=(i,j),f=(h,l)$ with $i\notin B_l$ and $h\notin B_j$. They commute. Put $W=r\mathbb E[1_F C]$ and $L=r\mathbb E[1_F |C|]$. These averages have denominator $N^2$, with no renormalization by the probability of $F$. Then
$$
 0\le L-W\le 5/r,\qquad
 |W-rb^2|\le 3/r+(3r-2)/M.
$$
The second bound uses the [two-step count](../Paths.md) for the diagonal and squares. Hence the leading squared constant is equivalently the maximum of $r\operatorname{Tr}s H^2$, the maximum over states of $r\mathbb E[1_F |C(s)|]$ up to $o(1)$, or the signed far sum in a maximizing long prefix up to $o(1)$. The absolute objective is invariant under the incidence signing. Its upper bound is the all-state estimate above, and the maximizing prefix supplies its lower bound. No independence of individual pairs follows. This proves that cancellation among the final pair entries cannot lower their aggregate at leading order. Cancellation within each entry can be substantial.

## The missing sign

Write $J$ for the symmetry reversing $K$. The positive and negative spectral sectors of $\rho$ have equal weight. Their mean $H$ values are $\pm m$, with $m=\operatorname{Tr}\rho |H|$. Both sectors have the same even correlations as $\rho$. The mean square deficit $b^2-q$ implies $0\le b-m\le b/r$ and $0\le q-m^2\le b^2-q$. In particular a single bit, the sector sign, gives a decomposition in which the signed connected average of the whole menu is $O(1/r^2)$. Restricting to far pairs changes a scaled average of bounded entries by $O(r^2/M)$ since at most $2r^2$ partners per edge are excluded. This claim concerns an average with signs. The state is not asserted to be a product after conditioning.

There is also a polynomial tilt. The normalized positive state $s=(I+H/b)\rho$ has exactly the same even correlations and mean $q/b$. Its variance of $H$ is $(q/b)(b-q/b)$. This needs no spectral sign function. For a nonzero signing, the same formula works with its own norm. These are algebraic choices of states, not free operations added to the original game.

## How many anonymous outcomes reveal the sector?

Supply one sector with equal priors. Choose $m_0$ edges uniformly with replacement, reject the whole tuple and redraw if any pair anticommutes, measure the commuting signed observables and forget the labels. Repeated edges are allowed. For a fixed signing use its own norm $b_0=\|H\|$. The outcome string in either sector is within total variation
$$
 m_0(m_0-1)\delta+\frac{m_0 b_0}{2r}
$$
of independent signs of mean $\pm b_0$. This is a statement about this particular restricted sensor.

To prove it, first omit the rejection and measure sequentially. Start in an eigenvector of $H$ with eigenvalue $a$. Use unnormalized branch vectors $v$ and keep the random choices of labels in the history for the proof. Let $R_n$ be the root mean square of $\|(H-a)v\|$ over the history, summing over outcomes and averaging over labels using their original uniform weights. The corresponding sum of squared vector norms is one. Each projector $P_\pm=(I\pm O_e)/2$ has $\|[H,P_\pm]\|\le\delta$ by regular anticommutation degree. From
$(H-a)P_\pm v=P_\pm(H-a)v+[H,P_\pm]v$
and the triangle inequality in the direct sum, $R_{n+1}\le R_n+\sqrt2\delta$. Given a history, the next anonymous sign has mean given by the conditional $H$ expectation. Averaging its absolute deviation from $a$ costs at most $R_n$ by Cauchy–Schwarz. Convexity also bounds the deviation after discarding the previous labels. The conditional total variation cost is at most $R_n/2$. Telescoping with the weaker drift $2\delta$ gives $m_0(m_0-1)\delta/2$. Conditioning the labels on pairwise commutation costs at most another $\binom{m_0}2\delta$. Finally mix over the sector eigenvalues. Changing the coin parameter costs at most $m_0\mathbb E(b_0-|a|)/2\le m_0b_0/(2r)$ by the spectral lower estimate.

For maximizing signings on any subsequence where $\sqrt r b\to B$, if $m_0/r\to t\in(0,\infty)$ then the optimal equal-prior success probability tends to $\Phi(B\sqrt t)$, where $\Phi$ is the standard normal CDF. The independent coins have majority as likelihood-ratio rule with fair tie-breaking, and the bounded triangular-array central limit theorem applies as their variances approach one. Total variation transfers the optimum. For $m_0=o(r)$, comparison of the product coin to the fair coin gives chi-square divergence $(1+b^2)^{m_0}-1=o(1)$, so success tends to $1/2$. For $m_0/r\to\infty$ with polynomial sample size, retain only $\min(m_0,\lfloor r^{5/4}\rfloor)$ observations. The rejection cost for the whole tuple still vanishes, the approximation error on the retained part tends to zero and majority succeeds by Chebyshev and the product lower bound. Thus order $r$ observations are necessary and sufficient for fixed positive distinguishing advantage in this sensor. Direct access to the spectral sector, retained labels and designed collective measurements are different models.

The Lean files verify the abstract conditioning inequality, spectral moment estimate, sign-loss combination, sector and sampling arithmetic, and the majority comparison. The physical measurement identities, the trace interpretation, Hilbert-space telescoping and limiting statistics are written proofs.
