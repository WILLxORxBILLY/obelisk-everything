# 09 · A spectral converse matching the slot construction

We prove the lower bound of Theorem 6. The argument allows arbitrary unitaries, dimension depending on the horizon, a mixed start and any fixed terminal channel. All large-$T$ errors below are uniform over machines. Use the six future-test forms of 03, dividing them all by 4 so each lies in $[0,I]$. These will be called the six forms. Primes denote the following layer. Each pair $P,Q$ of positions of one bank, or the upper pair, dominates the same discounted pullback of **either** of its two reset targets. Put $S=(P+Q)/2$ within a pair. For a form $P$ write $x_i(P)=-\ln\lambda_i(P)$, in decreasing order of $x$, with $+\infty$ allowed. For a scalar function $W$ write $[W:P]=\sum_i W(x_i(P))$.

## 1. Two intervals sharing a right endpoint

Use $f_{a,u}(v)=(\min(v,u)-a)_+$, $0\le a\le u$. For a reset target $P'$ and $b\le u$ we claim
$$
 [f_{a,u}:P']+[f_{b,u}:S]\ \ge\
 [f_{a,u}:Q]+[f_{a+b,u}:P]-\text{errors}.                 \tag{1}
$$
Use zero for an empty interval. The errors can be bounded by an absolute constant times
$$
 \sum_{Z=P,P'}\sum_i\big({\bf1}_{a\le x_i(Z)+T}+e^{-T}\big)
$$
for large $T$. This form of the error, in particular its localization at the left endpoint, will matter.

Raise the eigenvalues of $P,Q$ to at least $e^{-u}$, obtaining $P_c,Q_c$, and let $R=(P_c^{-1}+Q_c^{-1})^{-1}$. Each raised matrix dominates both $e^{-u}I$ and the common discounted pullback $\beta U^*P'U$, where $\beta=1/16$. Hence $R\ge(e^{-u}I+\beta U^*P'U)/4$. With $z=e^{-a}$ consider
$$
 \ln\det(I+zR^{-1})-\ln\det(I+z Q_c^{-1})
 =\ln\det(P_c+zM)-\ln\det P_c,\qquad M=Q_c(Q_c+zI)^{-1}.
$$
This follows by factoring the determinant and interchanging the order of the two factors inside $I+AB$. On the left the first term is at most $[f_{a,u}:P']$ plus the stated errors, by $\ln(1+64e^w)\le w_++\ln65$ and the exponential tail for $w<-T$. The subtracted term is at least $[f_{a,u}:Q]$.

On the right $M\ge Q_c/2$. Thus $P_c+zM$ dominates both $P_c$ and $zS$. Comparing the ordered eigenvalues separately in these two inequalities bounds the right side below by
$$
 \sum_i(\min(x_i(P),u)-a-x_i(S))_+ .
$$
A summand with $x_i(S)=+\infty$ means zero. Adding $[f_{b,u}:S]$ covers $[f_{a+b,u}:P]$ term by term. This proves (1) even with just the $P'$ error. No common eigenbasis was used. We can swap $P,Q$ and average the two estimates.

**Gate payment.** Write $S_0,S_1$ for the two lower averages. Each of the four next gate forms $G'$ satisfies
$$
 [f_{b,u}:G']\ge\sum_{j=0,1}[f_{b,u}:S_j]-\text{errors},                \tag{2}
$$
where the same error convention uses $b,S_0,S_1$. Indeed if $x\ge C$ for a sufficiently large absolute constant, the spaces of the two averages with eigenvalues at most $e^{-x}$ have concatenation minimum singular value at least $1/2$ by the common present answers, as proved in 03. Each average dominates a fixed multiple of the same gate pullback by the complementary legal positions. The gate form on the transported sum is at most $e^{C-x}$ by the squared triangle inequality. Thus the sorted concatenation of the two lists, above $C$, fits in the next list with an additive shift $C$. Shorter entries, or the shift itself, cost at most $C$ per entry with $x_i(S_j)\ge b$. For the upper average $S_U$ the exit similarly pays $[f_{b,u}:S_U]$ from the single next lower target $P'_{00}$, since $S_U$ dominates half its discounted pullback. This last payment needs no angle estimate.

## 2. Choose the value of a precision

Fix a large integer $K>2$ and a finite uniform mesh $\mathcal M$ of $[0,K]$ including 0, 1 and $K$. These stay fixed as $T$ grows. Write $\omega$ for the modulus of continuity of $g$ on this compact interval at one mesh step. Use $k=T^{1/3}$, $N=T^{2/3}$. With $n$ remaining steps define for $v>0$
$$
 W_n(v)=\left(\sum_{s\in\mathcal M}
    \exp(-((n+N)g(s)+s\ln v)/k)\right)^{-k}.
$$
Set $W_n(0)=0$ and extend by continuity at infinity. Its log differs from the minimum affine expression by at most $k\ln|\mathcal M|$. In particular $W_0$ is at most $\exp(o(T))$ even at infinity. Let $\sigma$ be the weighted mean slope $s$ with weights proportional to the summands. Then
$$
 W'_n(v)=\sigma W_n(v)/v,\qquad
 d\sigma/d\ln v=-\mathrm{Var}(s)/k,\qquad
 \partial_n\ln W_n=\mathbb E g(s)\le g(\sigma)+\omega+o(1).
$$
For the last bound, the mean of the affine expressions exceeds their minimum by at most $k\ln|\mathcal M|$ by the entropy identity. Compare that minimum to the interpolation at $\sigma$ between its two mesh neighbors and divide by $n+N$. The slopes vary by $O_K(1/k)$ in one time step by the covariance formula. Since $|\partial_n\sigma|\le 2\|g\|_\infty\sigma/k$, the positive derivative $W'_n$ has upper ratio $W'_{n+1}(v)/W'_n(v)\le e^{g(\sigma)+\omega+o(1)}$. Integrating this **derivative** inequality from zero gives
$$
 W_{n+1}(v)\le e^{\omega+o(1)}\int_0^v e^{g(\sigma(y))} W'_n(y)\,dy .                 \tag{3}
$$
This includes infinity by monotone convergence. The estimates are uniform in $v$ and $0\le n<T$.

## 3. Pair the intervals by height

Suppress $n$. For $\sigma\ge1$ put $p=p_\sigma$, $q=1-p$, and choose $\alpha$ by
$$
 \alpha p^{\sigma-1}=2(1-\alpha)q^{\sigma-1}.
$$
For $\sigma\le1$ use $p=1/3,q=2/3,\alpha=2/3$. Define the reset and gate densities
$$
 A(v)=\alpha W'(v),\qquad B(v)=2(1-\alpha)W'(v).
$$
Thus $A+B/2=W'$ and $A\ge B$. All coefficients and $p,q$ stay positive and bounded away from zero for fixed $K$. We show that paired intervals underneath the densities pay, through (1), a combined density at least
$$
 (1-o(1)) e^{g(\sigma(v))} W'(v) .                                  \tag{4}
$$

There is a unique $v_*$ at which $\sigma=1$, since the endpoint slopes are $K,0$. On $[v_*,\infty)$ the densities coincide and decrease to zero. For each height $0<h<A(v_*)$ take the two connected intervals at height at least $h$ containing $v_*$ under $A$ and $B$. Denote them by $[a,u],[b,u]$. The right endpoints coincide. The left endpoints are finite and positive for large $T$, since the slope near zero exceeds one. Integrating over $dh$ uses no more than the available densities.

Here are details verifying coverage. On $0<y\le v_*$,
$$
 \frac{d\ln W'}{d\ln y}=\sigma-1-\frac{\mathrm{Var}(s)}{k\sigma}.
$$
The log derivatives of the two coefficient functions in $y$ are $O_K(1/k)$ by implicit differentiation on $[1,K]$. Thus both densities increase when $\sigma\ge1+k^{-1/2}$ for large $T$. Through the remaining segment up to $v_*$ they can drop by at most a factor $1-o(1)$ from **any** earlier point on that segment. Indeed $W(y)/y$ increases, while $\sigma$ and both coefficients change by $O_K(k^{-1/2})$. Consequently the height range of reset intervals covering $v$ has length at least $(1-o(1))A(v)$, also for $v\ge v_*$ by monotonicity on the right.

To pay the extra density at $v$ it suffices to cover $pv$ by the reset interval, $qv$ by the gate interval, and have $u\ge v$. On each bounded log displacement $\ln p,\ln q$, the relative changes of $\sigma$ are $O_K(1/k)$ since $\mathrm{Var}(s)\le K\sigma$. Thus $A(pv)/A(v)=(1+o(1))p^{\sigma-1}$ and $B(qv)/B(v)=(1+o(1))q^{\sigma-1}$ uniformly. If $v\le v_*$, coverage extends up to height $(1-o(1))\min(A(pv),B(qv))$ by the preceding increase estimate. For $v>v_*$ also take the minimum with $A(v)=B(v)$, covering both right segments. The ratios in the latter case are at least $1-o(1)$. In all cases these intervals give $a+b\le v\le u$. When $\sigma\ge1$ the total coefficient is at least
$$
 (1-o(1))\big(\alpha+\alpha p^{\sigma-1}\big)
 =(1-o(1))(1+p^\sigma),
$$
using $1+p^\sigma=2q^\sigma$ and the balancing identity. For $\sigma\le1$ it is at least $(1-o(1))4/3$. This proves (4) for density integration. Endpoints of individual intervals have zero length.

## 4. Sum and iterate

The integrated error for any spectral entry $x$ used in (1) or (2) is at most
$$
 o(1) W_n(x)+\exp(Tg(K)+o(T)).
$$
Indeed the measure with $a\le x+T$ is at most $\sup_{v\le x+T}A(v)$ and likewise for $b,B$. For $v\le T^2$ bound $W'(v)$ by $K e^{(n+N)g(K)}v^{K-1}$ from the last mesh point. For $v>T^2$ use $W'(v)\le K W(v)/T^2$ and $W(x+T)/W(x)\le(1+T/x)^K$ when $x\ge T^2-T$. The $e^{-T}$ tail is harmless since the peak is at most $\exp((T+N)\ln(4/3)+o(T))$ by the same split. For an average $S$ one has $x_i(S)\le x_i(P)+\ln2$, which gives the same estimates in terms of $P$.

At layer $t$ use weight one for the four lower forms and $\eta>0$ for the two upper forms. Let $Z_t$ be their weighted sum of $[W_{T-t}:P]$. Set $n=T-t-1$. Within each pair apply (1) in the two orientations, averaging over the two reset targets, so each next reset target pays one reset interval and each source receives its baseline plus extra. This requires twice the gate interval per average. The four lower targets each pay half a gate interval by (2), providing precisely two for each lower average. For the upper pair charge an additional $2\eta$ gate intervals to $P'_{00}$ via exit. Thus the integrated next cost is at most $(1+4\eta)Z_{t+1}$ by $A+B/2=W'$. Equations (3)–(4) and the integrated errors give
$$
 (e^{-\omega}-o(1)) Z_t\le(1+4\eta+o(1)) Z_{t+1}+D\exp(Tg(K)+o(T)).
$$
Constants here may depend on the fixed mesh and $\eta$. No term depending on the number of spectral scales is charged per update.

Finally $Z_T\le D\exp(o(T))$ and $Z_0\ge\eta W_T(L)$ from the initial future test. Iterate and take logarithms. For $r/T\to c$,
$$
 \liminf\frac{\ln D}{T}\ \ge\
 \min_{s\in\mathcal M}(g(s)+sc)-\omega-\ln(1+4\eta)-g(K).
$$
Take the mesh size and $\eta$ to zero at fixed $K$, then $K\to\infty$. Since $p_K<1/2$, $g(K)\to0$. This gives exactly the required converse.
