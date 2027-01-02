# Noisy parity — proof audit and sharp optimizer theorem

**Verdict.** The formula survives the proof audit for every integer $n\ge2$ and $|\lambda|\le1$. The manuscript's upper bound on auxiliary size is sharp on the intermittent branch. The two errors I found concern attribution and the operational meaning of entropy in the introduction. Neither enters the proof. Prior work contains both the general symmetry reduction and the scalar phase transition. I did not locate a source combining them to evaluate this noisy parity family.

Reviewed [parity-wyner.tex](file:///Users/will/ArkenOS/obelisk-v7-ship/papers/parity-wyner/parity-wyner.tex), SHA-256 `64e7ef1c843b8e81e1149bba4cfae3aff3f206eb69e0da1ea23da81c9abaf546`. Line references below use that version. All logarithms are natural unless a value is labeled in bits.

## Proof and pressure points

Write $t=|\lambda|$, $f(a)=((1+a)\log(1+a)+(1-a)\log(1-a))/2$, with $0\log0=0$. For $n\ge3$ take the unique interior solution $a_n$ to $a\operatorname{artanh}a=nf(a)$ and put $z_n=a_n^n$, $\kappa_n=nf(a_n)/z_n$. Then

$$
C_n(\lambda)+f(t)=
\begin{cases}
\kappa_n t & n\ge3,\quad 0\le t\le z_n,\\
nf(t^{1/n}) & \text{otherwise}.
\end{cases}
$$

1. **Entropy and feasibility, lines 44–69 and 154–245.** Walsh inversion gives $P_\lambda(s)=2^{-n}(1+\lambda\prod_i s_i)$, including the degenerate parity classes. The joint entropy is $n\log2-f(t)$. For conditional means $A_i=E[S_i\mid W]$, independence gives $Z=\prod_i A_i$ with $EZ=\lambda$ and $I(S;W)+f(t)=E\sum_i f(A_i)$. This also works for arbitrary auxiliaries using conditional expectations. The barycenter of the compact image of product laws under the free $2^n-1$ probabilities and entropy lies in its convex hull, so $2^n+1$ atoms suffice to preserve this pair of constraints. Zero-probability values are immaterial.
2. **Equality in the scalar reduction.** For nonzero product, $v\mapsto f(e^v)$ is strictly convex on $(-\infty,0]$, since its second derivative is strictly positive on the interior and continuity at zero rules out an affine interval ending there. Jensen forces equal magnitudes. At zero product, equality forces *every* bias to vanish by positivity of $f$ away from zero. The lower cost is $g_n(Z)=nf(|Z|^{1/n})$. Each prescribed $Z=z$ is realizable at that cost by uniform signs of the prescribed parity and magnitude $|z|^{1/n}$. Flipping one sign inside any nonempty proper subset and one outside cancels its moment. Mixing such laws preserves affinity in $z$ and requires recording both the selected strength and pattern. Thus the lower convex envelope is exact.
3. **Global contact, lines 284–365.** For $a>0$ let $r(a)=\operatorname{artanh}(a)/a^{n-1}$, $H=a\operatorname{artanh}(a)-nf(a)$ and $Q=H'$. Direct differentiation gives $a^nr'=Q$ and $Q'=(na^2-n+2)/(1-a^2)^2$. For $n\ge3$, $Q$ starts at zero, dips negative and then crosses zero once at $c$, diverging to positive infinity. So $H$ has exactly one positive interior zero $a_n>c$. The chord slope has derivative $nH/a^{n+1}$. For $b\ge a_n$ in the interior, $D_b(a)=nf(a)-r(b)a^n$ decreases strictly on $(c,b)$ and increases strictly on $(b,1)$. Its only possible interior extremum on $(0,c)$ is a strict maximum, because $r$ decreases there. Hence $D_b$ minimizes only at $b$ when $H(b)>0$, and only at $0,b$ when $H(b)=0$. For $n=2$, $Q>0$ gives unique contact at every interior $b$. Every supporting slope used here is positive, so equality in $E|Z|\ge|EZ|$ excludes opposite-sign cancellation. At $t=1$ the mean forces the endpoint almost surely. At $t=0$ the entropy identity forces all optimal biases to vanish.
4. **Comparisons and limit, lines 417–501.** Grouping into *any* $k\ge2$ nonempty blocks gives $C_k(\lambda)$ by projecting each block to its parity and restoring the independent uniform internal strings given the block parities. For $n>k$ and $t>0$, $g_n(z)>g_k(z)$ off zero. Applying this to an attaining scalar law proves strict ordering. The derivative check in the manuscript is correct. A uniform version of the large-system limit follows from the origin chord lower bound and the feasible mixture at $0,\operatorname{sgn}\lambda$. For all $n\ge3$,
$$
0\le t-\frac{C_n(\lambda)}{n\log2}
\le t\left(1-\frac{\kappa_n}{n\log2}\right)+\frac{f(t)}{n\log2}
\le 1-\frac{f(\sqrt{1-2/n})}{\log2}+\frac1n\longrightarrow0.
$$
In particular the estimate remains valid along any sequence of correlations.

## Stronger conclusion — every optimizer and its minimum size

The following is an additional written deduction. For $t>0$ let $(\alpha,a)=(t/z_n,a_n)$ on $n\ge3,\ 0<t<z_n$ and $(1,t^{1/n})$ elsewhere. Every optimizer induces **the same distribution of conditional mean vectors**. Its mass at zero is $1-\alpha$. For each $r\in\{-1,1\}^n$ of product $\operatorname{sgn}\lambda$, its mass at $ar$ is $\alpha/2^{n-1}$.

Indeed the contact analysis forces the scalar support and weights. Even at $t=z_n$, the mean forbids residual mass at zero. Equal magnitudes force $A=aR$ on the active event. Every nonempty proper subset $J$ then satisfies
$$
0=E\prod_{j\in J}S_j=\alpha a^{|J|}E\left[\prod_{j\in J}R_j\mid\mathrm{active}\right].
$$
The empty and full moments are one and $\operatorname{sgn}\lambda$ respectively. Walsh inversion now forces the uniform parity class. For $t=0$ only the zero vector occurs. Since each auxiliary label gives just one such vector, counting distinct vectors gives the exact minimum positive support among optimizers.

| Parameters | Minimum optimizing support |
|---|---:|
| $t=0$ | $1$ |
| $n\ge3,\ 0<t<z_n$ | $1+2^{n-1}$ |
| Every remaining $t>0$, including $n=2$ | $2^{n-1}$ |

Splitting a label into several identical conditional laws preserves optimality, so the label space itself is nonunique. The count concerns optimizers only. For example, conditioning on the first $n-1$ outputs always yields a feasible representation using $2^{n-1}$ labels, strictly cheaper in support on the intermittent branch.

## Operational corrections and a strict separation

- **Lines 70–72.** The cited Witsenhausen paper explicitly studies Wyner's quantity. Move it to the Wyner sentence and retain Gács–Körner as a distinct notion. [Witsenhausen, abstract](https://epubs.siam.org/doi/10.1137/0131026).
- **Lines 72–74.** Replace the single-letter claim with “For two terminals, minimizing $H(W)$ gives the common entropy. Its regularization over independent blocks gives the exact common information rate.” The authors distinguish these quantities and show the single-letter bound can be strict. [Kumar, Li and El Gamal, Eqs. 1–2 and Sec. III](https://arxiv.org/pdf/1402.0062#page=4).
- **Lines 35–42 and 118–132.** The law is sampled exactly, while the optimized objective measures $I(S;W)$. The applicable multivariate operational interpretation uses an asymptotic common index with vanishing normalized $D(P^{\otimes m}\Vert Q_m)$, where $m$ is block length. [Liu, Xu and Chen, Eqs. 15–17 and Theorem 1](https://arxiv.org/pdf/1010.3613#page=3). Change “exact minimum is 1.045 bits” to “minimum Wyner common information is approximately 1.045 bits.”

For **every** $0<t<1$ the one-shot common entropy strictly exceeds $C_n$. For finite auxiliaries, minimize entropy for any fixed list of product laws over its feasible weight polytope. Concavity gives a minimum at an extreme point with at most $2^n$ positive weights by linear dependence of the probability columns. Compactness over these bounded lists gives global attainment. Countable auxiliaries cannot lower the infimum, since replacing a tail of mass $\epsilon$ by a mixture of at most $2^n$ point masses preserving its output law increases entropy by at most $\epsilon n\log2$. Equality would force a Wyner optimizer with $H(W\mid S)=0$. Every active conditional law of an optimizer has full support because $a<1$, and there are at least two active labels. This contradicts determinism of $W$ given $S$. The argument gives no strict separation for the regularized exact rate.

**Numerical check.** Independent 48-digit decimal arithmetic with 138 bisections on $(\sqrt{1-2/n},1)$ reproduced all rounded entries of Table I for $n=2,\ldots,6$, including $\kappa_4=2.755205495795\ldots$. At $n=3,t=0.4$ the root is $0.9480592069075$, $z_3=0.8521310304236$, activation probability $0.4694113765593$. Information is $1.044826964672$ bits versus $1.195886862777$ for fixed product and $0.504770662577$ for grouping. The displayed source's label entropy is $h(\alpha)/\log2+2\alpha=1.936121311259$ bits. This last value is an upper bound on minimum one-shot entropy.

## Closest prior work and the surviving claim

1. **Exact methodological overlap.** Vollbrecht and Werner give the invariant convex hull identity in full generality. Take the probability simplex as $K$, product laws as $M$, cost $n\log2-H(P)$ on $M$, and even sign flips as the group. Their projection maps each product law to $P_z$. Their restricted minimization is precisely the fixed-product problem and their convex hull is the manuscript's scalar envelope. This is a direct specialization of their theorem. [Sec. IV A, Eqs. 38–39](https://arxiv.org/pdf/quant-ph/0010095#page=10).
2. **Exact scalar overlap.** The zero-field $p$-spin Curie–Weiss variational function is $\beta x^p-f(x)$. Set $p=n$, restrict to $x\ge0$ by symmetry or dominance, and set $\beta=m/n$ for a supporting slope $m\ge0$. Then $\inf_{0\le z\le1}(g_n(z)-mz)=-n\sup_{|x|\le1}(\beta x^n-f(x))$. Consequently their critical $\widetilde\beta_n$ equals $\kappa_n/n$ and the nonzero positive critical maximizer is $a_n$. Their interaction order plays the role of terminal count. This identifies an existing variational transition without identifying the two physical source models. [Mukherjee, Son and Bhattacharya, Eqs. 2.4–2.5](https://arxiv.org/pdf/2005.03631#page=5).
3. **Closest source-specific cases.** Perfect three-terminal XOR is explicit in [Sula and Gastpar, Sec. 7.1, Lemma 4](https://www.mdpi.com/1099-4300/23/2/151). The three-terminal noisy binary example of [Liu, Xu and Chen, Eqs. 19–21](https://arxiv.org/pdf/1010.3613#page=3) has nonzero pair correlation away from its independent case. The two-terminal DSBS is classical. Searches across web and arXiv full-text results for Wyner common information with parity, noisy XOR, modulo addition, multivariate binary sources, conditional independence and symmetry did not yield an earlier evaluation for $n\ge3,0<t<1$. This targeted search leaves priority open.

The strongest defensible contribution is the exact noisy parity evaluation with explicit attainable values, classification of all optimizing conditional laws, and sharp support at the transition. A priority claim for the abstract symmetry method or scalar transition would be vulnerable.

## Formal scope

Static inspection of the shipping [source](file:///Users/will/ArkenOS/obelisk-v7-ship/palomar/parity-wyner/ParityWynerTangent.lean) confirms that the internal namespace is `ParityWyner`, including `per_variable_limit` at line 563 and `finite_attainment` at line 712. The [seven comparator targets](file:///Users/will/ArkenOS/obelisk-v7-ship/palomar/parity-wyner/comparator.json) are wrappers in `NoisyParity`. They include the slope limit, with the per-variable limit present separately in the source. The paper at lines 512–544 already excludes the cardinality bound and equality classification from its formal claim. This audit did not rerun a build or kernel replay. The sharp support theorem, strict common-entropy gap, and uniform bound above are written arguments.
