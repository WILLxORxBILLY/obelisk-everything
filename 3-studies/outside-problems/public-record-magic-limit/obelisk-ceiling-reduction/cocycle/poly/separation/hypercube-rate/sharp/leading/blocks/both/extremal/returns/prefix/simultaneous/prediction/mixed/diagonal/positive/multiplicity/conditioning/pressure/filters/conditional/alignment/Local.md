# The discarded four-bit differences determine the retained scale

Use the sign and trace conventions of [Proof §§1,4](Proof.md). Fix an odd dimension, $N=Mr$, $k=N$, and a signing maximizing $B=\|T\|$. Put
$$
 L=(k+M)/2,\quad X=T^{2L},\quad \rho=X/\operatorname{Tr} X,\qquad
 \pi(d)=\frac{|\tau(R_d^* X)|^2}{\tau(X^2)} .
$$
There is a distinction between how much a label **contributes** and what it **determines**. The balanced sum outside the retained set is exponentially negligible. Nevertheless, the ratios to its identity entry determine the leading root of the retained alignment.

## A local statistic of the balanced power

For incident edges $e=(i,j)$ and $f=(h,l)$ call the unordered pair far if neither $(i,l)$ nor $(h,j)$ is incident. Take $\mathcal F$ to consist of their masks $d=(e_i+e_h,e_j+e_l)$, with $e_i$ a coordinate unit vector. Define
$$
 J=\frac{2r}{N^2}\sum_{d\in\mathcal F}\sqrt{\frac{\pi(d)}{\pi(0)}} .
$$
Then for all sufficiently large odd $r$, with $t=(14r/M)^{1/3}$,
$$
 \boxed{2^{-2/(r+1)} B^2-\frac{3r-2}{M}\ \le\ J\ \le\ B^2+2rt.}
$$
The upper estimate uses the maximization over signings. The lower estimate holds for every signing with its own norm. In particular for maximizing signings
$$
 \left(\frac{\sum_{d\in\mathcal R}p_dq_d}{p_0}\right)^{1/M}
 = J + O(1/r).
$$
This is an additive error with uniform constants. By [Proof §4](Proof.md) the quantity under the root is eventually positive. It differs relatively from $G$ by $O(\exp(-0.003M/r))$, and $2^{-1/r}B^2\le G^{1/M}\le B^2$. Thus the unrestricted target is equivalent on the reduced odd components to $\limsup J\le 1/e$. No pointwise convergence of the maximizing signings is required.

## Proof and an alignment cost

The two cross nonincidences imply $P_eP_f=R_d=P_fP_e$. In multiplying $X_iZ^{A_j+e_i}$ by $X_hZ^{A_l+e_h}$ the first Z mask misses $h$. Moreover the endpoints determine the edges, since the only other pairing uses the two missing incidences. Writing $O_e=\sigma_e P_e$ gives
$$
 C_{ef}=\tfrac12\operatorname{Tr}\rho\{O_e,O_f\},\qquad
 C_{ef}=\sigma_e\sigma_f\frac{\tau(R_d^*X)}{\tau(X)}
 \quad(\text{far}).
$$
Consequently the summands in $J$ are precisely $|C_{ef}|$. For each edge, each cross incidence holds on $r^2$ partners. Both hold on $2r-1$ partners through its endpoints and $r-1$ opposite edges of squares. Just one cross incidence implies anticommutation and hence zero symmetric contribution. This proves the count $|\mathcal F|=N(N-2r^2+3r-2)/2$ and
$$
 \left|\operatorname{Tr}\rho T^2-\frac{2r}{N^2}\sum_{\{e,f\}\text{ far}} C_{ef}\right|\le (3r-2)/M .
$$
The trace on the left is a consecutive moment ratio, at least $(\tau T^{2L})^{1/L}\ge D^{-1/L} B^2$ by log-convexity, giving the lower estimate.

For completeness the [earlier sparse conditioning inequality](../../../../../../../../../../../Prefix.md) applies here to **every** state. For ordered uniform edge pairs write $A=\mathbb E|C|$, $U=\mathbb E m_e^2$, $V=\mathbb E(C_{ef}-m_e m_f)^2$, $m_e=\operatorname{Tr}\rho O_e$. The anticommutation density $\delta$ is at most $2r/M$. At a maximizer of $A+tU$, measuring a random edge increases expected $U$ by at least $V-5\delta$ and decreases expected $A$ by at most $2\delta$. For commuting pairs the first gain follows from conditional variance of a binary outcome, and the second from preservation of the pair mean whenever both commute with the measured operator. Thus $tV\le(2+5t)\delta\le t^3$ once $t\le1$. Cauchy–Schwarz and sign realignment give $A\le (\mathbb E|m|)^2+\sqrt V\le B^2/r+t$ there. Paying at most $t$ to remove the penalty proves $J\le rA(\rho)\le B^2+2rt$ for our power state. No small-covariance assumption on that state enters.

In particular the genuinely negative far products satisfy
$$
 \frac{4r}{N^2}\sum_{\{e,f\}\text{ far}}(-C_{ef})_+
 \le (1-2^{-2/(r+1)})B^2+2rt+(3r-2)/M .
$$
They cannot supply a fixed deficit at this normalization. This says nothing similar about the sign of each original $p_d q_d$ at a macroscopic mask.

## Information and experimental cost

There are only $1+|\mathcal F|$ entries, polynomial in the number of edges, exponential in $r$. For large $r$ every one is excluded by the total-weight rule. By the individual coefficient bound in [§4](Proof.md), even together they carry at most $\exp[-(0.02839-o(1))M]$ probability. Estimating these ratios by naive sampling of $\pi$ requires seeing rare events. The reduction gives neither an efficient preparation of $\rho$ nor a polynomial-time search for maximizing signs. Alternatively direct measurements of commuting products on $\rho$ read the summands without estimating the tiny denominator.

[shadow.py](shadow.py) recomputes every such coefficient for the all-positive examples. At three directions the integer result is $J=0.07574979955749\ldots$ from six masks. At five directions the 1,720 masks bound $0.36224280<J<0.36224388$. None has negative sign. The latter uses the [fixed-point Frobenius bound](../Certificate.md) at degree 96 with the independent 1.014 norm cap, applied to each numerator and denominator before division. The three-direction degree is 16. These finite examples illustrate the readout only. In particular five-direction optimality is not assumed or asserted. The four-bit masks are still retained at these small sizes.

In [Lean](Probe.lean), anchor and sparseRead check the identity normalization and passage from a signed estimate to the two-sided statistic given the stated budgets. The lemmas wrongSigns and localToRetained prove the finite negative-part bound and comparison with the rooted target from those budgets. The operator identification, counting, sparse conditioning application and limiting equivalence are written arguments.

## A stronger control for overly weak models

Even requiring a common classical probability space with independent site signs does not get the target **if the only specified tests are the cross correlations and off-edge zeros**. Draw independent fair site signs $s_i$ and set $t_j=\operatorname{sgn}\sum_{i\sim j}\epsilon_{ij}s_i$ for any edge signs. Off-edge correlations vanish by independence. Conditioning on all but one incident sign gives
$$
 \mathbb E s_i t_j=\epsilon_{ij}\binom{r-1}{(r-1)/2}2^{1-r}.
$$
Only a tie among the other signs matters. This is optimal for that relaxation since for each realized site string the best center response to the linear objective is the sign of its sum. Taking the maximum over test signs gives the absolute objective as well. Stirling yields scaled amplitude $\sqrt{2/\pi}>e^{-1/2}$. The center signs are correlated functions of the sites. They are not the stipulated noncommuting Pauli products. This is a collision for a proposed relaxation, **not** an advantage in the physical model.
