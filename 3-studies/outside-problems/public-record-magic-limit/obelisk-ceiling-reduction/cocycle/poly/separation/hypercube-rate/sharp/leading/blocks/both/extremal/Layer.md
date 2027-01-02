# A commuting entangling circuit on the entire component

**Written theorem.** Take odd $r\ge3$, one parity component of the cube, and the all-positive incidence signing in the real basis of [the reduction](README.md). Put $M=2^{r-1}$, $s=\sqrt{1-1/r}$, $t=1/\sqrt r$, $p_r=s^{r-1}$, and $\alpha=e^{-1/2}$. Label the $M$ physical qubits by even vertices of the original $r$-cube. Use the usual Pauli matrices $X,Y,Z$ in a local frame in which the product optimizer is $|0\rangle$. In that frame the two physical axes are

$$
Z'=sZ-tX,\qquad X'=tZ+sX.
$$

The normalized signed term for a star $H$ is
$$
K_H=\frac{1}{\sqrt r}\sum_{i\in H}X'_i\prod_{j\in H\setminus\{i\}}Z'_j.
$$
The scaled component observable is the average of $K_H$ over all stars. Let $A=(X+Y)/\sqrt2$ and set
$$
\psi_\theta=\exp\!\left(i\theta\sum_{\{i,j\}:\,d(i,j)=2} A_i A_j\right)|0^M\rangle.
$$
There is one term per **unordered** pair. They commute, including terms sharing a qubit. Translations by even vertices and coordinate permutations preserve the state and act transitively on incidences. Therefore the scaled uniform score is $|F_r(\theta)|$ where $F_r(\theta)=\langle\psi_\theta,K_H\psi_\theta\rangle$ for any fixed star. Copies on the two components give the same scaled uniform score on the full game.

For bounded $a$, uniformly on compact sets,
$$
 F_r(a/r^2)=p_r\left(1+\frac{a-a^2}{r}\right)+O(r^{-2}).
$$
Even allowing **all real angles**,
$$
\boxed{\max_\theta |F_r(\theta)|=p_r+\frac{p_r}{4r}+O(r^{-2}).}
$$
In particular $\liminf_{r\to\infty,\ r\text{ odd}} r(\sqrt r E_r-p_r)\ge\alpha/4$. This is a lower bound for uniform edges. The comparison with the optimized law does not transfer this subleading term.

![Nonzero finite gain and asymptotically optimal tuning](layer.png)

## Exact contraction

Use the $A$ eigenbasis $|b\rangle=(|0\rangle+b e^{i\pi/4}|1\rangle)/\sqrt2$ for $b=\pm1$. In a bra and ket pair on $H$ put $\delta_i=(b_{\rm ket}-b_{\rm bra})/2$. Write $P,N,d$ for the numbers of $+1,-1,0$ entries, $D=P-N$ and $P+N+d=r$. All internal pairs are present. The difference of their two quadratic phase sums is $2D$ times the sum of the common spins where $\delta_i=0$. An outside site interacting with $H$ differs from the star center in exactly three directions. It meets the corresponding triple of sites in $H$, and each triple occurs once. Averaging its independent uniform sign gives
$$
Q(\delta)=\prod_{i<j<k}\cos(2\theta(\delta_i+\delta_j+\delta_k)).
$$
All gates missing the star cancel since the circuit commutes. The remaining local contributions in the expansion, including the factors from $|0\rangle$, are

| $\delta$ | $Z_\delta$ | $X_\delta$ |
|---|---|---|
| $b=\pm1$ | $(s-ibt/\sqrt2)/2$ | $(t+ibs/\sqrt2)/2$ |
| $0$ | $-it\sin(2\theta D)/\sqrt2$ | $is\sin(2\theta D)/\sqrt2$ |

For instance the diagonal expectation of $X$ in $|b\rangle$ is $b/\sqrt2$ and its off-diagonal element $\langle-b|X|b\rangle$ is $ib/\sqrt2$. Consequently
$$
F_r(\theta)=\sum_{\delta\in\{-1,0,1\}^r}
 Q(\delta)\frac{1}{\sqrt r}\sum_i X_{\delta_i}\prod_{j\ne i} Z_{\delta_j}.
$$
All summands depend only on the three counts. [layer.py](layer.py) evaluates this expression grouped by multiplicities and checks small cases against state vectors. The two implementations do not share a contraction routine.

## Localization of every maximizing angle

Shifting the angle by $\pi/2$ multiplies the state, up to a global phase, by $\prod_i A_i^{\binom r2}$. If the degree is even this has no effect. For odd degree it multiplies each contraction term by $(-1)^{r-d}$. Reversing $\theta$ multiplies it by $(-1)^d$. The absolute optimum can therefore be folded to $[-\pi/4,\pi/4]$, with reflection when needed.

Write $R=r^{3/2}|\theta|$ and $Y_0=|D|/\sqrt r$. In each summand factor out the $Z$ entries. For $\delta=0$ interpret the ratio by $X_0=-(s/t)Z_0$, including when both vanish. For the two nonzero signs the ratios are conjugates with real part $O(t)$ and bounded imaginary part. Thus the distinguished-site sum divided by $\sqrt r$ after factoring has modulus at most $C(1+d+Y_0)$. We have
$$
|Z_\pm|\le1/2,\qquad
|Z_0|\le C\min(r^{-1/2},R Y_0/r^{3/2}).
$$

First discard terms with $d>r/4$ or $\min(P,N)<r/8$. Their total absolute contribution is $O(e^{-cr})$, uniformly in $\theta$, for some $c>0$ and all sufficiently large $r$. Indeed the crude bound sums over zero positions with weights $\binom rd (C/\sqrt r)^d$, whose upper tail past $r/4$ is superexponentially small. Conditional on the remaining positions the signs have fair counting weights. For $d\le r/4$ the event $\min(P,N)<r/8$ has exponentially small probability by the elementary moment generating function bound $\cosh u\le e^{u^2/2}$. The total zero-position multiplier is at most $e^{C\sqrt r}$.

On the remaining terms at least $c r^3$ triples have sum $\pm1$, already by counting triples with two plus and one minus. Thus $|Q|\le e^{-c'R^2}$ on the folded interval. For fixed $d$ the fair assignments give $\Pr(Y_0>u)\le2e^{-u^2/2}$ uniformly. Let $Y_*$ be a common dominating nonnegative random variable with survival function $\min(1,2e^{-u^2/2})$. Summing the sharper zero-position bound over $d$ dominates the retained sum by
$$
 C e^{-c'R^2}\,\mathbb E[(1+Y_*+hY_*)e^{hY_*}],\qquad h=C R/\sqrt r .
$$
Here $\binom rd\le r^d/d!$ and all the bounding functions are increasing in $Y_*$. The expectation is at most $C'(1+h)^2 e^{C'h^2}$ by completing the square. This tends to zero after multiplication by $e^{-c'R^2}$ whenever $R\to\infty$ as $r\to\infty$. Hence all maximizers have bounded $R$, since angle zero gives $p_r\to\alpha>0$.

For bounded $R$ the terms with $d\ge1$ are $O(R/\sqrt r)$ by the same estimate with the constant term removed, now using $|Q|\le1$ throughout. When $d=0$,
$$
\sum_{i<j<k}(\delta_i+\delta_j+\delta_k)^2
=3\binom r3+(r-2)(D^2-r).
$$
Taylor expansion of $\log\cos$ with bounded fourth derivative near zero gives
$$
\log Q=-R^2+O\big(R^2(1+Y_0^2)/r+R^4/r^3\big).
$$
The error in $Q$ itself obeys the same bound since the exponential has derivative at most one on the negative half-line. The $d=0$ sum with $Q$ replaced by one equals $p_r$ exactly by evaluating at $\theta=0$. The preceding moment bounds therefore give
$$
 F_r(\theta)=p_r e^{-R^2}+O(R/\sqrt r+R^2/r)
$$
on every fixed bounded $R$ interval. Comparing absolute value to $p_r$ and using $1-e^{-R^2}\ge c R^2$ there forces $R=O(1/\sqrt r)$. Thus $a=\theta r^2$ stays bounded at every folded maximum.

## The first correction

At this scale $d\ge2$ contributes $O(r^{-2})$ by the preceding exponential series. The $d=0$ contribution is $p_r(1-a^2/r)+O(r^{-2})$. For $d=1$ we may set $Q=1$ at cost $O(r^{-2})$, because $|1-Q|\le C r^3\theta^2=O(1/r)$ and the absolute sum without that factor is $O(1/r)$. Linearize the single sine at zero. Since $|2\theta D|=O(1/r)$, the relative bound on its cubic error is $O(r^{-2})$ even using $|D|\le r$. So this part equals $\theta F'_r(0)+O(r^{-2})$.

To compute the derivative, $iA_iA_j|0^M\rangle$ has amplitude $-1$ at the double excitation $ij$. Only internal pairs couple to the vacuum under $K_H$. At each such pair the matrix element is
$$
 \frac{-2ts^{r-1}+(r-2)t^3 s^{r-3}}{\sqrt r}
 =-s^{r-3}/r.
$$
Hence $F'_r(0)=2\binom r2 s^{r-3}/r=r p_r$. This proves the claimed expansion. Since $a-a^2=1/4-(a-1/2)^2$, comparing to $a=1/2$ also gives $a=1/2+O(r^{-1/2})$ for every folded maximizer. The search in [angles.txt](angles.txt) is a numerical check only.

## A separate finite lower bound

For every odd $r\ge3$ choose $\theta=p_r/(16r^2)$. Then $F_r(\theta)\ge p_r+11p_r^2/(256r)$. Here is the analytic input to the scalar Lean lemma `pairLayer`.

Drop all commuting gates missing $H$. Write $G$ for the remaining generator and $L$ for its edge count, at most $r\binom r2\le r^3/2$. On the vacuum $u$, $\|Gu\|^2=L$ and $\|G^2u\|^2\le15L^2$. For the latter, in the $A$ basis count ordered quadruples of edges of even vertex degrees. Two paired edges contribute at most $3L^2$. The other case is a simple four-cycle. Pick two disjoint opposite edges in at most $L^2/2$ ways and join their endpoints in at most two ways. Each cycle has two such opposite pairs, leaving at most $L^2/2$ cycles with 24 orders.

Set $d=\theta\sqrt L$, $v=i\theta Gu$. Taylor's scalar inequality on the spectral decomposition gives $\|e^{i\theta G}u-u-v\|\le2d^2$. The norm of $K_H$ is at most $\sqrt r$, and $\|K_H u\|=1$. In fact up to a unitary and phase it acts as $\sum_{i\in H}Y_i/\sqrt r$ since $Z'X'=iY$. Acting on a weight-two vector, the raising and lowering parts have norms at most $\sqrt3$ and $\sqrt2$ by Cauchy–Schwarz. A target of weight three has at most three raising predecessors and each source at most $r$ successors. Each lowering target has at most $r$ predecessors and every source at most two lowering successors. Thus $\|K_Hv\|\le4d$. Expanding the quadratic form above its linear term bounds the loss by $8d^2+16d^3+4\sqrt r d^4$. Both $d$ and $\sqrt r d$ are at most $1/16$. [Probe.lean](Probe.lean) proves the resulting scalar inequality. The circuit calculation, moment count and all-angle argument are written proofs.
