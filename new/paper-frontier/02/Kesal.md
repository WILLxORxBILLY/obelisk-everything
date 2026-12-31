# K · One cut suffices for an exponential estimate

[Stronger uniform rate](Tail.md) · [Report index](README.md) · [Mathematical plate](entropy.svg) · [Paper](https://arxiv.org/abs/2612.45513v1)

**Derived here, written proof.** With Kesal's hypotheses and natural logs, for *every* entropy difference,

$$
0<S-F_\Delta\le(\log 2+\tfrac12)\sqrt2\,e^{-m/2},\qquad m=\log\Delta-\max h_i.
$$

The paper's (37) remains better at equality for large $m$. The advance relative to (32) is an exponential rate uniform in the difference. Neither the exponent nor its constant is claimed optimal. The proof uses the paper's bounded-support real EPI, so it cannot replace the independent heat argument in a derivation of that EPI.

## K1 · A tunable stronger statement

Scale to length one, arranging $h_X=-m\ge h_Y=-m-r$. Write $\lambda=(1+e^{-2r})^{-1}$, $\mu=1-\lambda$, $c=H_b(\mu)/2$. Then $S=\lambda h_X+\mu h_Y+c$. For every $0<b\le1$,

$$
 S-F_1\ \le\ b\log2+\mu\log\left(1+\exp\frac{c-\lambda(m+\log b)}{\mu}\right). \tag{K}
$$

**Proof.** Work with the symmetric decreasing rearrangements. By [(17), p.4](https://arxiv.org/pdf/2612.45513v1#page=4) this suffices for a lower bound. Split only $Y$ by clipping its density at its value at radius $b/2$, using a monotone version. The excess inside gives a narrow component $N$ on the central arc of length $b$. The clipped part has mass $q$ and normalized law $V$ of density at most $1/b$, since the clipped mass is at least $b$ times the cutoff. Use zero cutoff at $b=1$. Omit absent components or take harmless finite-entropy placeholders. Domination by a constant times the original density gives integrability for each positive component. Thus
$$
 h_V\ge\log b,\qquad (1-q)h_N+qh_V\ge h_Y-H_b(q).
$$

The essential resource is **where ambiguity is possible**. The real sum $X+N$ lies within $\pm(1+b)/2$. Only the two end strips of total length $b$ in the residue can have two lifts. Their probability is at most $b$ because the circular output is symmetric decreasing. Indeed layer-cake reduces this assertion to the convolution of centered arc indicators, the clipped tent on [p.9](https://arxiv.org/pdf/2612.45513v1#page=9). Its average on those strips cannot exceed its average on the circle. Hence $H(J\mid W)\le b\log 2$ without an extra logarithm. This uses the conditional entropy identity in [(33)](https://arxiv.org/pdf/2612.45513v1#page=6) and avoids estimating just the probability of a carry.

Apply the ordinary EPI to $X+N$ with the **original** weights (log-sum-exp tangent), then subtract this loss. For $X\oplus V$ condition on $X$. Concavity and the mixture inequality give
$$
\begin{aligned}
h(W)&\ge (1-q)(\lambda h_X+\mu h_N+c-b\log2)+q h_V\\
&\ge S-b\log2+q[\lambda(m+\log b)-c+b\log2]-\mu H_b(q).
\end{aligned}
$$
Dropping the last positive term inside the bracket and minimizing over $q$ gives (K) by Bernoulli duality. Retaining it improves (K) by adding $-b\log2$ to the numerator in the exponential. For $b=\exp(c-\lambda m)\le1$ the exponential in (K) equals $b$, so the error is at most $(\log2+\mu)b$. If $b>1$ use conditioning, $S-h_X\le(\log2)/2$. Since $c\le(\log2)/2$ and $\lambda\ge1/2$ the displayed uniform result follows, including $m=0$. Scaling adds $\log\Delta$ to both entropies. Strict positivity is Kesal's (26).

For example at $m=20,r=0.5$, (K) with that choice costs less than $6\cdot10^{-7}$ nats, versus over $6\cdot10^{-4}$ from the scalar carry equation. See [recalculation](checks.log). This compares guaranteed errors, not actual extremizers.

## K2 · A finite bridge with an exact correction

In [Report 27, lines 8–32](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ebea478a02a6784dce2297aaf19917e2d0de0818/new/entropy-geometric-frontier-20261228/mass/Free.md#L8-L32) phase conditioned on address is on $\mathbb Z/512$. A fixed advance is a translation. **Introduce explicitly** an independent random delay $D$ on the same group, hidden at readout, and hold the installed address and phase coordinate fixed. The new conditional law is $s=p_A*d$. For any $N$, the continuous theory applies to independent $X+U,D+V$ on a circle of length $N$ with independent unit-cell uniforms. Their entropies are $H(p_A),H(d)$. The output has entropy
$$
 H(s)+J(s),\quad J(s)=\int_0^1 [H(t s+(1-t)\tau s)-H(s)]\,dt,\qquad
 0\le J(s)\le\tfrac12\operatorname{TV}(s,\tau s).
$$
Here $\tau$ shifts by one. Indeed the fractional part is uniform and the conditional carry has probability $1-t$ at fraction $t$. The integrand is the information about that Bernoulli label. Split the two laws into common mass and their disjoint residuals. Revealing the independent split flag bounds the information by $\operatorname{TV}\,H_b(t)$, with integral $\operatorname{TV}/2$. Disjoint neighbors attain $1/2$. Thus subtract $J$ from any continuous guarantee, or prebound it by half the smaller input shift TV by contraction. One may minimize that penalty over all cyclic generators by relabelling **both** inputs with the same automorphism. The exact correction works even for a composite period.

Without correction a uniform subgroup of order two summed with itself has zero gain while $m=\log256$ and (37) guarantees positive gain on densities. Mixing each input with a small uniform law retains the violation by continuity on positive support. This pinpoints why neither an observed sign entropy nor an atomic phase is a direct input to the theorem.

## K3 · Exact disk criterion under hidden delay

Write $M_A(j)=\sum_i p_A(i)f(i+j)$ with [the installed four-slide sign](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ebea478a02a6784dce2297aaf19917e2d0de0818/new/entropy-geometric-frontier-20261228/mass/mass.py#L32-L43). Put $U_j=a(1-\mathbb E_A M_A(j)^2)$, so the folded area is $\pi U_j$ at the specified signed observation. For the primed hidden-delay experiment,
$$
 U'_j-\mathbb E_D U_{j+D}=a\mathbb E_A\operatorname{Var}_D M_A(j+D).
$$
This is expansion of the square. Average over uniform test delay $j$. If $a>0$, equality holds iff **all** positive-weight address laws are invariant under the subgroup generated by differences of supported delays, iff $\mathbb E_A[H(p_A*d)-H(p_A)]=0$. Indeed variance zero gives equality of the shifted mean strings. The translates of $f$ span the mean-zero space, verified by all nine cyclotomic orders in [checks.py](checks.py), so the shifted probability vectors agree. Strict entropy concavity gives exactly the same criterion. For two consecutive possible delays this forces conditional uniformity. For an always-even delay it can miss alternating bias.

There is also a quantitative direction in nats. Pinsker on each shifted law versus its mixture bounds the squared difference of any sign means by twice their divergence. Averaging gives
$$
 \mathbb E_A[H(p_A*d)-H(p_A)]\ \ge\ ([U']-[U])/(2a).
$$
The bracket is the arithmetic mean of tests. A revealed delay gives only the translated disks. No storage, enactment or crossing calibration follows from hiding it. For the paper's own two-lift law the conditional sign variance $4p_w(1-p_w)$ vanishes exactly at unique lift, and $H_b(p_w)\le\log 2$ on the ambiguous strip. This is the binary projection calculation behind K1.

## Reconstruction and proof boundaries

* [§§I–III, (1)–(15)](https://arxiv.org/pdf/2612.45513v1#page=1). Finite absolute entropy integrals, densities and independence are essential here. Fig. 1 locates the seam. A cosine survives convolution with coefficient $a^2/2$, defeating clipping at uniform entropy. Scale to Haar probability, with deficits $x,y,z$. Jensen gives $z\le\min(x,y)$. At heat variances $\lambda t,\mu t,t$, periodic integration by parts and conditional scores identify minus twice the derivative of the entropy difference with a squared residual. Compact positive time permits differentiation. Approximate identity, Fatou and Jensen give the initial limit. Relative entropy of translated kernels costs at most squared distance divided by twice variance, also immediate by data processing Gaussian lifts. This leaves the two unknown moments in (13).
* [§§IV–VI](https://arxiv.org/pdf/2612.45513v1#page=4). The appendix's Pollard induction translates to overlap $ab$, then replaces by union/intersection or disjoint differences, reducing the smaller length by $>\epsilon^2$ away from the endpoints. Clipping at the tent's threshold gives set rearrangement. Layer cake and increasing tangent truncations give entropy order. Fig. 3 samples heights with length bias. For arc length $L$, deficit is bounded by $\min(-\log L,y)$. Its mean dominates $z^\star$, so the exponential chord bounds $\mathbb E L^2$ by $1-Q(y)z^\star$. Substitute both inequalities and solve. Gaussian wrapping costs conditional lift entropy. Factor the log-sum by offsets, rescale at $j/2$, integrate by parts to $2\pi$, and sum using $j^2\ge1+3(j-1)$. Entropy weights cancel $c$, yielding (22). Wrapped Gaussian score is a conditional mean with strictly positive residual variance, so $e^{2H(s)}/s$ decreases strictly. Matching variances gives $F<S$, with uniform inputs handled separately. The two limits follow by fixing heat time first, using conditioning for large entropy difference.
* [§§VII–IX](https://arxiv.org/pdf/2612.45513v1#page=6). Large period removes wrapping on bounded support. Truncations have $p_n\le4p$ eventually, with $p_n\log p_n$ dominated by $4p|\log p|+16p$ in the finite case. Jensen controls the other case, allowing $+\infty$. Fig. 4 gives the two corner triangles of total probability $(a+b-1)_+^2/(4ab)\le ab/4$. The first-moment chord yields (29), then Bernoulli duality and a decreasing right hand side give (30). Convexity and $s=1/(3t)$ dominate the heat bound. Split at $r=\log m$ for (32). Splitting **both** densities at a half period and using mean entropy on the narrow pair gives (37) at equality.
* [§§X–XI and appendix](https://arxiv.org/pdf/2612.45513v1#page=8). Fig. 2 is a numerical comparison. The bounds at deficit 2 in (40) are separately certified by time intervals and an affine carry test. No minimizer classification. [Verification scope](README.md) distinguishes the submitted Lean audit from this session's deductions. K1–3 are written proofs. The paper's Table I contains no K1–3. The nearby results in [6]–[10] concern different guarantees or settings. No priority claim.
