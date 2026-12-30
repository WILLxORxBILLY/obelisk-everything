# 01 · Shrinking tolerance in a mixed classical register

## Theorem 1

Use exactly the [ten vertices, legal letters and stops](../report-05/05-critical.md) of Report 05. Start at $u$. Upper $a_0,a_1$ set $u,v$. Exit $x$ sends these respectively to $(0,L,0),(0,R,0)$. Lower $c_j$ sets position $j$ only. A gate $g_{hj}$ is enabled at left position 0 and right position 1 in either bank. It sets bank $h$ and position $j$, keeping the side. Only bank 0 on the left and bank 1 on the right have a terminal demand, respectively $A=|0\rangle\langle0|$ and $B=|+\rangle\langle+|$. The only error is trace distance of the actual terminal state at each legal stop. The device gets no side, tape, clock, receipt or extra port. Permutations act on the whole register. An initial distribution and a terminal preparation channel are allowed.

For $L=\log_2(1/\varepsilon)$, with infinity at zero, and any fixed $\varepsilon_*<1/\sqrt8$, uniformly for $0\le\varepsilon\le\varepsilon_*$ as $T$ grows,
$$
 \boxed{\log_2 D_C(T,\varepsilon)=
 \Theta_{\varepsilon_*}(\min\{T,\sqrt{TL}\}).}
$$
Thus exponential dimension sets in at exponential accuracy. Every $\varepsilon=2^{-T^\beta}$ with $0<\beta<1$ gives power $(1+\beta)/2$ in the bit cost. At and above $1/\sqrt8$ one point suffices. No uniform constant up to that endpoint is claimed. A definite classical start below that endpoint still costs $\Theta((4/3)^T)$ points. The lower argument extends to any fixed pair of targets whose supports intersect trivially, including nonorthogonal subspaces. The quantum conclusion is different, as shown in [02](02-coherence.md).

## A powered overlap with a gain even on the rare part

Put $n=\lfloor(T-1)/3\rfloor\ge1$, $d=\log_2 D$, $\delta=\min(1/4,\sqrt{L/n})$, $s=1-\delta$, $r=s/2$, $p=\delta/128$. Write
$$
 F(a,b)=(ab)^r,\qquad Q(P,R)=\sum_i F(P_i,R_i)\le D^\delta
$$
for probability vectors on the physical points. The last bound uses Cauchy and power concavity. Common permutations preserve $Q$. At each point divide each of two pairs of nonnegative masses by its own mean, obtaining $1+x,1-x$ and $1+y,1-y$. If either mean vanishes all cross products vanish there. Put $v=x^2+y^2$. Then
$$
 J=\tfrac12[F(1+x,1+y)+F(1-x,1-y)]\le1-3\delta v/16 .
$$
Indeed $F(a,b)\le(a^s+b^s)/2$, and the even mean of $(1\pm x)^s$ is at most $1-s\delta x^2/2$ by its binomial series, including the endpoints by continuity. Also for $|a|,|b|\le1$,
$$
 F(1+a,1+b)\ge1+r(a+b)-8(a^2+b^2).
$$
If one increment is below $-1/2$ the right side is nonpositive. Otherwise use the weighted harmonic mean with weights $r,r,1-2r$ on $1+a,1+b,1$. Expand $1/(1+a)=1-a+a^2/(1+a)$ and bound the reciprocal of the weighted sum below by its tangent at 1.

### Gate

For any input pair $P,R$ in the legal gate positions take both gate images indexed by bank 0 and 1 at output position zero. Average each side fairly. Denote the resulting distributions by $\bar P,\bar R$. Let $P_0$ and $R_1$ be the two images with terminal obligations. At point $i$ the fixed decoder prepares $\theta_i$. The two leakages $\operatorname{Tr}((I-\Pi_A)\theta_i)$ and $\operatorname{Tr}((I-\Pi_B)\theta_i)$ sum to at least $\kappa=\lambda_{\min}(2I-\Pi_A-\Pi_B)>0$, using the support projections. Their respective expectations under $P_0,R_1$ are at most $\varepsilon$. Split points by which leakage is at least $\kappa/2$, breaking ties arbitrarily. On one set $P_0$ has mass at most $2\varepsilon/\kappa$, on the other $R_1$ does. When both normalized deviations have magnitude below $1/2$, $\bar P_i\le2P_{0i}$ and $\bar R_i\le2R_{1i}$. Hence those points contribute at most
$$
 E=2 D^\delta(4\varepsilon/\kappa)^r
$$
to $Q(\bar P,\bar R)$ by Hölder. Everywhere else $1-J\ge3\delta/64$. Multiplying back by $F(\bar P_i,\bar R_i)$ and summing, the average of the two diagonal costs equals $Q(P,R)$. In particular
$$
 Q(\bar P,\bar R)\ge(1+\delta/32)Q(P,R)-(\delta/32)E .
$$
Here one may use $Q(\bar P,\bar R)\ge Q(P,R)$ in the gain term. Keeping the factor $\delta$ on the leakage is essential for slowly vanishing errors.

### Position reset and legal forcing

Use the opposite bias of [Report 05 §07](../report-05/07-stretched.md). With probability $p$ force $c_0,c_1$ respectively on the two sides, then perform the fair gate above. Otherwise mix the two reset images on the left with weights $(1-\eta,1+\eta)/2$ and on the right with the reversed weights, where $\eta=p/(1-p)$. There is no gate on this branch. Only trial types are retained in the proof tree. Mixtures are over actual words and the terminal decoder never sees the tree.

Normalize the two reset images on each side as above. Before the gate gain the normalized expected contribution is
$$
 (1-p)F(1-\eta x,1+\eta y)+pF(1+x,1-y)
 \ \ge\ 1-8p v/(1-p)\ \ge\ J+\delta v/10.
$$
The first derivatives cancel. Including the gate adds $p\delta F(1+x,1-y)/32$ apart from the global additive error. If $v<1/4$ that $F$ is at least $1/2$. Otherwise $\delta v/10\ge p\delta/64$. As $J\le1$, multiplying back and summing yields
$$
 \mathbb E[Q_{\rm next}\mid P,R]\ge(1+p\delta/64)Q(P,R)-p\delta E/32 .
$$
The incoming $Q$ here uses the diagonal invariance under each reset. This argument keeps track of small shared masses after ordinary Hellinger distance has saturated.

### Start and finish

For the specified qubits $\kappa=1-1/\sqrt2>1/4$. For $L\ge32$ we claim the explicit bound
$$
 d\ \ge\ n\delta/65536 .
$$
Suppose otherwise. Fair upper resets through $n$ steps have a step of entropy gain at most $d/n$. Its conditional pair after $x$ has ordinary affinity at least $1-2(\ln 2)d/n$ by Report 05 §07. Thus $Q_0\ge3/4$. Also $\delta d\le L/65536$ and $r\ge3/8$ imply $E\le1/8$ (use $E=0$ at zero). Iterating on $Q-2E$ gives $\mathbb E Q_t\ge 2E+(1+p\delta/64)^t(Q_0-2E)$. To avoid losing a constant at small $n\delta^2$, start instead with the stronger $Q_0\ge1-2(\ln2)d/n$. Since the expected cost stays above $1/2$, each step multiplies it by at least $1+p\delta/128$. All words fit in $3n+1$ steps. Consequently
$$
 (\ln2)\delta d\ge -4(\ln2)d/n + n\delta^2/32768 .
$$
For $n\delta\ge4$ this implies the claim. Otherwise $d\ge1$ once both distinct demands are reachable, which holds already at $T=4$. For general disjoint support intersections increase the fixed lower cutoff on $L$ as needed. On the remaining compact tolerance interval below the midpoint the Hellinger bound in Report 05 §07 supplies the result.

## Construction and explicit leading upper constant

Let $\gamma=D_{\rm tr}(A,B)$ and $l=\ln(\gamma/(2\varepsilon))>0$. Log up to $K$ bank bits and sample $q$ distinct times uniformly in advance. On a sampled predecessor of a gate freeze successfully with the known side. Freeze unsuccessfully after $K$ misses and return the midpoint. Keep all sampled bits, count, clock and freeze marker exactly as in Report 05 §07. For any word reaching $K$ gates the missed fraction in the full population of plans is
$$
 f={T-K\choose q}/{T\choose q}\le \exp(-qK/T)
$$
with zero numerator when appropriate. For any $0<\xi\le1$ choose $K=q=\lceil\sqrt{T(l+\xi)}\rceil$ when this fits. A list of $N=\lceil 32(T+1)e^l/\xi^2\rceil$ plans suffices. Draw independently and apply the binomial upper tail at fraction $e^{-l}$ with mean fraction at most $e^{-l-\xi}$. The exponent is at least $Ne^{-l}(\xi-1+e^{-\xi})\ge Ne^{-l}\xi^2/3$, paying for all $\le9^{T+1}$ stops. Only the uniform list index is random. Thus
$$
 d\le 2\lceil\sqrt{T(l+\xi)}\rceil +\log_2 N+O(\log T).
$$
For fixed interior error or $l=o(T)$ bounded away from zero, take $\xi=1/T$ for a leading upper coefficient 2 in units $\sqrt{Tl}$. Use the deterministic allocation otherwise or whenever cheaper. The coefficient is an upper bound, not an optimality claim. The lower bound prices dimension even with arbitrary preparation entropy. The list uses only $\log_2 N$ initial entropy and admits coherent preparation with zero entropy.
