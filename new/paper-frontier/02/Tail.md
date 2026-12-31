# K1b · Recover the full exponential rate uniformly

[One-cut proof and notation](Kesal.md) · [Report index](README.md) · [Plate](entropy.svg)

**Written theorem.** Under [Kesal v1, §I](https://arxiv.org/pdf/2612.45513v1#page=1), for every entropy difference $r\ge0$ and deficit $m\ge0$,
$$
0<S-F_\Delta\le12e^{-m}.
$$
Thus the exponential order of the equal-entropy guarantee (37) holds uniformly, with a larger constant. This bounds the gap from above. No matching lower bound on the gap is asserted.

**Proof.** Use the unit circle, the two symmetric decreasing rearrangements and the weights of K1. Put $L=\log2$, $c=H_b(\mu)/2$, $\lambda=1-\mu\ge1/2$ and $G=h(W)-S$ for the rearranged output. Only $G<0$ needs attention. For $m<2$ use $-G\le L/2<12e^{-2}$. Henceforth $m\ge2$.

### Step 1. Negative gap forces a small outer density

Clip **both** input densities at radius $1/4$ as in [§IX, p.7](https://arxiv.org/pdf/2612.45513v1#page=7). Let $p,q$ be the broad mixture weights, $V_X,V_Y$ the broad entropies, $N_X,N_Y$ the narrow entropies. Then $V_i\ge-L$. For the narrow pair the ordinary EPI applies without wrap. Use the broad entropy for a mixed pair and the weighted mean for two broad inputs. This gives
$$
 h(W)\ge(1-p)(1-q)(\lambda N_X+\mu N_Y+c)
 +p(1-q)V_X+(1-p)qV_Y+pq(\lambda V_X+\mu V_Y).
$$
Substitute $(1-p)N_X\ge h_X-H_b(p)-pV_X$ and its partner. The coefficients of $V_X,V_Y$ remaining are $\mu p,\lambda q$. Thus
$$
 G\ge \mu p(V_X-h_Y)+\lambda q(V_Y-h_X)-c(p+q-pq)
 -\lambda H_b(p)-\mu H_b(q).
$$
Dropping $r$ and $cpq$ gives
$$
 0>G\ge \lambda(pA-H_b(p))+\mu(qB-H_b(q)),\qquad
 A=\frac{\mu(m-L)-c}{\lambda},\qquad B=\frac{\lambda(m-L)-c}{\mu}.
$$
Here $B-A=(\lambda-\mu)(m-L-c)/(\lambda\mu)\ge0$. Bernoulli duality on $q$ and $H_b(p)\le p(1-\log p)$ imply
$$
 p(\log p+A-1)<(\mu/\lambda)e^{-B}\le e^{-A}
$$
when $p>0$. Since $4(\log 4-1)>1$ and $s(\log s-1)$ increases above 1, $p<4e^{-A}$, also true for $p=0$. Set
$$
 C=4\exp((c+\mu L)/\lambda),\qquad P=C e^{-\mu m/\lambda}.
$$
Consequently $p\le P$. In particular the rearranged $X$ density outside the central half is at most $2P$ almost everywhere. This is the cutoff estimate itself, independent of the entropy of the discarded part.

### Step 2. Control the ambiguous strip and optimize

Now **use the original rearranged X**, and split only $Y$ afresh at length $b\le1/4$. With $Y$ narrow, a residue in the ambiguous end strips requires $|X|\ge1/2-b\ge1/4$. Conditional on any narrow input value the allowed set of $X$ has length $b$, so the strips have probability at most $2Pb$. Thus in (K) the first term improves to $2PbL$. The other term is unchanged. Choose
$$
 b=e^{c-\lambda m}(2P)^{-\mu}.
$$
It is admissible because
$$
 \log(4b)=(1-\mu/\lambda)((2-\mu)L+c-m)\le0.
$$
Then $\exp((c-\lambda(m+\log b))/\mu)=2Pb$. Using $\log(1+s)\le s$ gives
$$
 -G\le 2Pb(L+\mu)
 =(L+\mu)8^\lambda\,2^\mu e^{2c}e^{-m}.
$$
Finally $2c-\mu\log4=H_b(\mu)-\mu\log4\le\log(5/4)$ by the same Bernoulli comparison. Hence the coefficient is at most $10(L+1/2)<12$. Rearrangement can only decrease the output entropy. Take the infimum, restore scale and use Kesal's strict upper comparison for the other side. ∎

**Checks.** At equality $\lambda=\mu=1/2$ the chosen length is exactly $1/4$, not a limit from outside the allowed interval. As $\mu\downarrow0$ the proof uses $B\ge A$ and the symbolic equality of exponents before evaluation. This avoids a numerical division by a tiny loss weight. The inputs have finite entropy, so $\mu=0$ is never required. The interactive plot uses the displayed coefficient before rounding to 12 when $m\ge2$, and conditioning elsewhere, taking the better of this and K1. For equal entropies the paper's own constant 4 remains preferable.

## K1c · Faster decay at equality and at each fixed difference

The same method yields the stronger **equal entropy** conclusion
$$
 0<S-F_\Delta\le [1+1024m(1+m)]e^{-2m}.
$$
More generally for fixed $r$ it gives $O((1+m)^2 e^{-(1+e^{-2r})m})$ as $m\to\infty$. These are upper rates only. Keep K1b for uniformity when $r$ grows.

**Proof.** Continue under $G<0$ and $m\ge2$. Write $\alpha=\mu/\lambda=e^{-2r}$. Let $p_s$ be the clipped mass for $X$ with narrow arc length $0<s\le1/2$. Repeat Step 1 with that length for $X$ and length $1/2$ for $Y$. The narrow sum still has no wrap. Now $A$ decreases to $(\mu(m+\log s)-c)/\lambda$ while $B$ is unchanged, so
$$
 \Pr(|X|>s/2)\le p_s\le4 e^{c/\lambda}e^{-\alpha m}s^{-\alpha}\le 8e^{-\alpha m}/s.
$$
For $s>1/2$ bound the probability by its value at $1/2$. Thus $p_{1/2}\le16e^{-\alpha m}$ and $E|X|\le8(1+m)e^{-\alpha m}$ by integrating $\min(1,16e^{-\alpha m}/s)$ for $0<s<1$ and dividing by two. The corresponding tail density on $|X|\ge1/4$ is at most $2p_{1/2}$.

Write $P_*$ for the probability of a carry in the centered real sum, $T=H_b(P_*)$ and $q_s$ for the analogous clipped mass of $Y$. A carry requires one absolute input at least $1/4$. Conditional on the other input $y$, the carry interval for $X$ has length $|y|$. Hence
$$
 -G\le T,\qquad P_*\le2p_{1/2}E|Y|+2q_{1/2}E|X|.
$$
The first inequality uses the real EPI and the two possible lifts at each residue. At equality of entropies both estimates on $X$ apply to $Y$ as well. Thus $P_*\le512(1+m)e^{-2m}$. Using the affine entropy bound $T\le2mP_*+e^{-2m}$ gives the claimed explicit result. For $m<2$ it follows by conditioning (the right side is at least one on that interval, by $e^{2m}-1\le2m e^4$).

For unequal entropies use the one-sided mixture inequality of K1 with the *actual* weighted carry entropy on the narrow branch. It is at most $T$, by concavity of binary entropy applied to the two conditional carry probabilities. For each $s\le1/2$,
$$
 q_s[\lambda(m+\log s)-c]-\mu H_b(q_s)<T.
$$
Subtract $q_s$ on the left and minimize the remainder by Bernoulli duality. This gives
$$
 q_s\le T+\mu\log\left(1+(s_0/s)^{1/\alpha}\right),\qquad
 s_0=\exp((1+c)/\lambda-m).
$$
Use 1 below $s_0$ and $T+s_0/s$ above, and extend the tail bound by monotonicity past $1/2$. Consequently $q_{1/2}=O(T+e^{-m})$ and $E|Y|=O(T+(1+m)e^{-m})$. Substitution gives
$$
 T\le 2mP_*+e^{-2m}
 \le O(m(1+m)e^{-\alpha m})T+
 O((1+m)^2 e^{-(1+\alpha)m}).
$$
For fixed $r$, $\alpha>0$ so the coefficient on $T$ eventually falls below $1/2$. Absorb it. This absorption is the exact point at which the estimate loses uniformity. ∎
