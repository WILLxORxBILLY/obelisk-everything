# 27.2 · Optimal generation and the price of a freely reusable component

All information on this page is in **nats**. Divide by $\ln 2$ for bits. Fix $n\ge2$ and finite alphabets. Fix the source before taking the long-run limit. All small-signal claims then vary the source with $n$ and the alphabets fixed.

## The common experiment

A design is a finite positive-prior decomposition $P=\sum_w\pi_w Q_w$ with $Q_w=\bigotimes_i Q_{wi}$. One letter for every distinct supported law. **Every word** of these letters is legal. The controller supplies a letter each step. It may stop after any nonempty prefix. A single terminal channel must then return the entire joint law of the latest letter. No input label to that channel, clock, transcript, past output, reset or independent randomness released between updates. Use fixed permutations, or fixed unitaries, per letter on the full paid persistent space. Initial preparation may be mixed, terminal sampling is allowed, and the local factors are a restriction on the law, with no distributed hardware requirement. Error is worst-prefix total variation. The rate is the infimal asymptotic log dimension per update for vanishing error. With all letters faithful the same rate holds for exact answers. All auxiliary degrees of freedom count.

For a design define
$$
 G=\sum_w\pi_w D(Q_w\Vert P),\qquad
 E=\max_\nu I_\nu(W;X)=\min_C\max_w D(Q_w\Vert C).
$$
Here $X$ is the joint sample. The generation objective is Wyner's information under the specified product decomposition. It does **not** quantify one-shot seed size or entropy of the seed. Define
$$
 C_W=\min G,\quad R_*=\min E,\quad R_W=\min_{G=C_W}E.
$$
The minimizations run over designs for the same $P$. The radius identity follows from the divergence decomposition at any center and differentiation at a maximizing prior. Restrict to the union support. One can reduce a design to at most $|\mathcal X|$ components, where $\mathcal X$ is the joint alphabet, by optimizing its prior linearly for $G$ subject to the barycenter, then taking a basic solution. This never raises $E$. Compactness including zero weights, followed by dropping them, gives minima by continuity (take a fixed maximum alphabet for $E$ along a subsequence). This handles rare components with arbitrarily small prior.

### Why the kernel prices execution by E

Use [Principle A](../capacity/Principle.md) with scalar input. For preparation columns indexed by $r$, take a PSD Gram $K_{hr,ks}$ of all reached vectors, initial trace one, with
$$
 K_{ha\,r,ka\,s}=K_{hr,ks}
$$
for **all** common extensions even at unequal depths. The terminal effects are PSD sub-Grams $L^x$ summing to $K$, with diagonal sums over $r$ giving the required output probabilities. Minimum rank is exactly the paid horizon dimension. Necessity follows by taking effect square roots. Sufficiency follows by realizing the Gram, extending common-letter isometries to unitaries, and using $0\le L^x\le K$ to define effects on its span. Alternate late requests have separate splittings of the **same** Gram. Joint requests require a joint splitting.

Run any independent letter law $\nu$ on a feasible kernel realization. Each new mean entropy minus the old one is the Holevo information of the conjugated old means. Reading the terminal law bounds this below by $I_\nu-o(1)$ uniformly by finite-alphabet continuity. Sum, retain the initial entropy on the lower side, bound final entropy by log rank and **maximize**. The converse uses no independence of actual plays. Conversely the [latest command code](../capacity/Commands.md) simultaneously serves all histories with rate $E$. For diagonal targets the construction uses counting in one basis, keeping failed subspaces separately. All prescribed injections on basis indices extend to permutations, using an initially mixed index. For faithful letters the [fresh-block correction](../report-05/01-reset.md) also works classically. On one of $B$ internally selected blocks keep a literal tape and at a stop there emit $B Q_w-(B-1)\omega_{\mathrm{prefix}}$, positive for sufficiently small uniform error. Take block length large first, then $B$ large enough to amortize the one tape, with $B$ increasing slowly enough to preserve positivity. All branches and the position are charged. Thus both classical and quantum rates equal $E$. Boundary zeros in arbitrary designs require the vanishing-error convention unless separately proved. The optimal small binary construction below is faithful.

If instead only the unconditioned law $P$ can be requested, one terminal sampler and a constant state suffice. Under the diagnostic $\pi$ alone the telescope gives $G$, generally weaker. A continuing source emitting each step, a distributed generator, and a controller constrained to a fixed type each change the problem.

## Theorem C · A sharp interaction norm for arbitrary finite product backgrounds

Let $U=\bigotimes_i U_i$ have full support and $V_i=L^2_0(U_i;\mathbb R)$. Take nonzero $T\in\bigotimes_i V_i$ and $P_t=U(1+tT)$ for sufficiently small positive $t$. Equivalently **every proper marginal** stays at background. Write $\gamma=\|T\|_\pi$ for the projective norm on these real Hilbert factors, the least sum of products of factor norms in a rank-one expansion. Then
$$
 \boxed{R_*(P_t)=\tfrac n2(\gamma t)^{2/n}+O(t^{3/n}).}
$$
The upper uses faithful products. The coefficient prices the best **worst letter**, even allowing asymmetric component alphabets, nonuniform priors, rare outliers and off-center radius minimizers.

**Construction.** Compactness of the convex hull of unit pure tensors gives a finite expansion with positive coefficients summing to $\gamma$, absorbing signs in factors. Draw a term proportionally to its coefficient and draw uniform signs with product $+1$. Set $r=(\gamma t)^{1/n}$. Use marginal densities $1+r\epsilon_i v_i$ for its unit factors. Proper signed products average to zero and the full term averages to $tT$. The center $U$ gives the upper bound by Taylor expansion uniformly over letters.

**Translated ball lemma.** Let $\Lambda$ be any real multilinear form of injective norm at most one. Let $y=(y_i)$ be random in the direct sum with $\sum\|y_i\|^2\le n$ pointwise, $\mu=\mathbb E y$, and all proper tensor moments equal to products of their means. Then
$$
 \mathbb E\Lambda(y)-\Lambda(\mu)\le1-\|\mu\|^2/(2n).
$$
Indeed $\|\nabla\Lambda(y)\|^2\le\sum_i\prod_{j\ne i}\|y_j\|^2\le n$ by Maclaurin's inequality. Euler gives
$$
 2n(1-\mathbb E\Lambda(y))
 \ge \mathbb E\|y-\nabla\Lambda(y)\|^2
 \ge \|\mu-\nabla\Lambda(\mu)\|^2
$$
$$
 =\|\mu\|^2+\|\nabla\Lambda(\mu)\|^2-2n\Lambda(\mu).
$$
The second inequality uses precisely the proper moments. Discard the nonnegative gradient square.

**Converse.** It suffices to test designs with radius $R$ no greater than our construction. Write $a_i=Q_{wi}/U_i-1$ and let $c_i$ be the analogous deviations of a minimizing center's marginals. By Pinsker each component is $O(r)$ from that center and hence from $U$ by averaging with $\pi$. Finite full support gives uniform density bounds. The Hessian of relative entropy at $U$ and orthogonal projection onto singletons give
$$
 \sum_i\|a_i-c_i\|^2\le 2R+O(r^3)=n s^2
$$
using a common positive remainder bound. Under $\pi$, all nonempty proper tensor moments of $a$ vanish and $\mathbb E\bigotimes a_i=tT$. Translation and division by $s$ give the lemma's hypotheses with $y_i=(a_i-c_i)/s$. A norming dual form exists by finite-dimensional separation. Thus
$$
 t\gamma/s^n\le1-\|c\|^2/(2ns^2).
$$
This proves the expansion and forces $c=o(r)$ at the optimal leading order. Merely bounding a diameter would lose the leading coefficient.

## Theorem D · All finite groups, including order-sensitive constraints

Let $q=|G|\ge2$, $U$ uniform on $G^n$, and $T=q\,1_{\{g_1\cdots g_n=e\}}-1$. Use the audited scalar inequality and equality characterization in [Groups](../capacity/Groups.md), dependent on the original qary, group and join chapters. Write $f_q(u)=D((1-u)U_1+u\delta_e\Vert U_1)$, $\phi$ the greatest convex minorant of $v\mapsto f_q(v^{1/n})$, and $\tau=a^n$ the positive first contact $a f'_q(a)=n f_q(a)$, with $\tau=0$ for the binary pair. Then
$$
 C_W(t)=n\phi(t)-f_q(t),\qquad R_W(t)=C_W(\max(t,\tau))\quad(t>0).
$$
All three prices vanish at zero. For $t\ge\tau$ they coincide. For $0<t<\tau$,
$$
 C_W(t)<R_*(t)\le n f_q(t^{1/n})-f_q(t)<R_W(t).
$$
Indeed every Wyner optimizer has the full uniform set of valid active centers at radius $a$ below contact, plus the uniform component. The active weight $t/\tau$ is compulsory for generation. At arbitrary active prior mass $\beta$, uniform active centers maximize output entropy by uniformity within the two parts of the product test at fixed event probability. This gives $\beta n f_q(a)-f_q(\beta\tau)$, increasing up to one by tangency and $a>\tau$. Without intermittency the all-active construction at radius $t^{1/n}$ has exactly the middle upper cost, strictly increasing by differentiation. Equality on the left would by attainment force a Wyner optimizer with smaller radius than its compulsory support permits. At $t=1$ the letters are sharp and literal storage realizes the price. These conclusions about Wyner rigidity use the cited scalar and group theorems as inputs.

**New evaluation of the execution coefficient.** Decompose the real group algebra as $\bigoplus M_d(\mathbb F)$, with $m=\dim_\mathbb R\mathbb F=1,2,4$ for real, complex or quaternionic type. Count real simple summands once. Then
$$
 \boxed{\gamma=\sum_{\text{nontrivial blocks}} m^{n/2} d^{1+n/2}.}
$$
Choose orthogonal representations in this decomposition (invariant real, complex or quaternionic inner products). The regular trace of left multiplication on a block is $md\Re\operatorname{tr}$. The real rows of all group matrices in all blocks, flattened into real coordinates and scaled within each block by $\sqrt{md}$, have inner products $q\,1_{g=h}$ by applying the trace to $g^{-1}h$. There are $q$ coordinates. Thus their coordinate functions are orthonormal for uniform measure, and removing the trivial block removes the constant. In this basis $T$ has only equal-block terms, each $(md)^{1-n/2}\Re\operatorname{tr}(X_1\cdots X_n)$. Matrix units with standard real unit bases of $\mathbb F$ give $d^n m^{n-1}$ nonzero entries, each of absolute value one before scaling, by the cyclic index constraint and the unique last unit up to sign. The entrywise expansion proves the upper bound. The dual sum of the unscaled real traces has injective norm at most one by Frobenius submultiplicativity, Cauchy and sequence Hölder with $n\ge2$. Pairing attains that upper bound. No commutation of group elements was used.

For $n>2$ the isotropic coefficient corresponds to $(q-1)^{n/2}$ in place of $\gamma$. The new coefficient is strictly better if there are multiple nontrivial blocks or any $d>1$, since $\sum md^2=q-1$. In particular $V_4$ gives $3$, $C_4$ gives $1+2^{n/2}$, and $S_3$ gives $1+2^{1+n/2}$. **Same-order groups need not have the same execution cost**, even though the two Wyner prices depend only on order. For $n=3$ compare $V_4$ with $C_4$ for all sufficiently small $t$. At $n=3,t=1/24$ in $V_4$, choose one of three nontrivial real characters and an even sign triple. Marginal densities $1+\epsilon_i\chi/2$ give 12 faithful letters. Each has the correct product-test probability, hence the center $P_t$ equalizes divergences and attains the capacity $3 f_2(1/2)-f_4(t)$, strictly beating the isotropic construction. This finite upper is not asserted optimal.
## Theorem E · Exact local law and rigidity for binary parity

For every fixed $n\ge3$ there exists $r_n>0$ such that for $0<r=t^{1/n}<r_n$,
$$
 \boxed{R_*(t)=n f_2(r)-f_2(t).}
$$
The only minimizing design, up to splitting identical letters, has biases $r$ times the even sign tuples, uniformly. For three bits one can take $r_3=10^{-6}$ (conservative). Combined with Theorem D this gives the three respective orders $t,t^{2/n},1$ as $t\downarrow0$. At $n=2$ the binary contact is zero, and the asserted three-way separation would be false.

**Proof.** Put $f=f_2$, $f'(x)=\operatorname{atanh}x$. The even design attains $C_0=n f(r)-f(r^n)$ since the barycenter equalizes divergences. Test any competing designs of capacity at most $C_0$ along a sequence $r\downarrow0$. Denote a component by $Q_y$ with biases $r y_i$ and write $z=\prod y_i$. Under its generation prior $\mathbb E z=1$ and nonempty proper square-free moments vanish. Expectations below are in this prior unless otherwise marked.

By the converse of C, the $y$ are uniformly bounded, the radius center $C$ has biases $o(r)$ and $\|y\|^2\le n+o(1)$ uniformly. Thus $z\le1+o(1)$. The prior concentrates near the even sign tuples by equality in AM–GM and compactness. Hence $\mathbb E yy^t\to I$ by the vanishing pair moments ($n\ge3$). Choose the center as the output at a maximizing prior, hence in the hull of components. In density relative to $U$ its higher Walsh coefficients are $O(r^2)$. Put
$$
 d=D(P_t\Vert C)/r^2=o(1),\qquad
 p(y)=\mathbb E_{Q_y}\ln(C/P_t)/r^2 .
$$
We have $\mathbb E p=-d$, $\sup|p|=o(1)$ and $\mathbb E p^2\le(2+o(1))d$. For clarity, Taylor with both densities uniformly near one gives $\|\ln(C/P_t)\|_{L^2(U)}^2\le(2+o(1))r^2d$, including when $d$ is tiny. Subtract the mean $-d$ by testing against $(Q_y-P_t)/(rU)$ and dividing the log by $r$. The test vector has singleton coordinates $y$ and all others uniformly $O(r)$. Its second moment operator has norm $\le1+o(1)$, proving both estimates.

The radius condition gives $(D(Q_y\Vert P_t)-C_0)/r^2\le p(y)$. For $z$ near one the left side is bounded below by
$$
 F(z)=n[f(r z^{1/n})-f(r)]/r^2-r^{n-2}\operatorname{atanh}(r^n)(z-1)
$$
by convexity of $u\mapsto f(e^u)$ and the two-valued log density of parity. Here $F(1)=0$, $F'(1)\to1$, $F''(1)\to-(n-2)/n$ with uniform smooth convergence near one. Invert locally. For all letters
$$
 z\le1+p/F'(1)+\big((n-2)/(2n)+o(1)\big)p^2 .
$$
Indeed if $z$ is below the local increasing branch the bound is automatic, and above one $z\le1+o(1)$. Apply Taylor to the inverse at the small argument $p$. Averaging gives $1\le1-(2/n-o(1))d$. Thus eventually $d=0$, $p=0$, all $z=1$ and equality in the strict convexity forces $|y_i|=1$. The proper Fourier coefficients force the uniform law on the even tuples. Any sequence of counterexamples would contradict this conclusion.

### Explicit three-bit interval

For $0<r\le10^{-6}$ use $f(r)\le r^2/[2(1-r^2)]$. By Pinsker $\|Q_y-C\|_1\le2r$, so $|y_i|\le4$. All density deviations from one for components, their convex combinations and $P_t$ are $\le16r$. Write $b$ for the center bias vector divided by $r$. Taylor on that density interval yields
$$
 \|y-b\|^2\le2(1+16r)C_0/r^2\le3s^2,\quad s^2=1+20r.
$$
Apply the translated lemma to $(y-b)/s$ with scalar product tensor to get $\|b\|^2\le6s^2(1-s^{-3})\le200r$. Hence $\|y\|\le\sqrt3\,v$ with $v=1.01$. AM–GM on the other two coordinates gives
$$
 v^3-z\ge (|y_i|-v)^2(|y_i|+2v)/2 .
$$
By averaging and Minkowski, $\mathbb E y_i^2\le(v+\sqrt{(v^3-1)/v})^2<1.42$. Cross moments vanish. The higher Walsh coordinates of $(Q_y-P_t)/(rU)$ have norm $\le28r$ (three bounded by $16r$, one by $65r^2$). Taylor now gives
$$
 d\le(200r+(28r)^2)/(2(1-16r))<0.0002,
$$
$$
 \|\ln(C/P_t)\|_2^2\le 2(1+16r)r^2d/(1-16r)^2\le2.001r^2d .
$$
Thus $|p|\le d+(\sqrt3 v+28r)\sqrt{2.001d}<0.05$ and $\mathbb E p^2\le d^2+(\sqrt{1.42}+28r)^2 2.001d\le3d$. On $[0.9,1.1]$, $F'\ge0.95$ and $F''\ge-0.41$. Indeed the first series term gives $z^{-1/3}$ before subtracting $r\operatorname{atanh}(r^3)$, and the second derivative's remaining power-series terms are nonnegative after $-z^{-4/3}/3$. The inverse exists throughout $[-0.05,0.05]$, has quadratic Taylor upper coefficient at most $0.41/(2\cdot0.95^3)<0.24$, and $F'(1)\le1.01$. As $v^3<1.1$ the averaging contradiction is strict for $d>0$.

## Corollary · Pricing interaction on stable sectors

Use [Sectors](../capacity/Sectors.md) and [Weighted](../capacity/Weighted.md) with **all** their restrictions. Either the stabilized sharp algebra has the required unital star-endomorphic pullbacks with generating tests and all-input promise, or a directly readable deterministic partial graph has all starting vertices allowed. In the former case let $N^a_{ij}$ be the destination-$j$ multiplicity in source $i$ under $a$, in the latter the legal transition indicator. There must be arbitrarily long paths. In addition to $a$ allow an independently chosen fresh local symbol for **every destination** and the terminal joint law for the current sector's symbol, with the sector readable. There is no origin dependence. For a fixed finite choice of local source designs, in nats the vanishing-error price is
$$
 \ln\max_{a(\cdot)}\rho\left([e^{E_j}N^{a(j)}_{ij}]_{j,i}\right).
$$
The selector belongs to the bound, not to the controller's observations. Independent local design and monotonicity allow simultaneous replacement by the minima $R_{*,j}$ or, under the Wyner constraint, $R_{W,j}$. Suppose all the local sources have the form of C with common $n,t$. For every maximizing unweighted selector and positive critical irreducible diagonal block normalize left and right Perron vectors by $l^t v=1$. If the unweighted maximum is $\lambda_0$, optimal execution costs
$$
 \ln\lambda_0+t^{2/n}\max_{\mathrm{tied}}\sum_j l_jv_j\, n\gamma_j^{2/n}/2+o(t^{2/n}).
$$
Indeed each irreducible block has a simple positive Perron root even in the periodic case. Differentiating row weights gives the displayed log derivative. There are finitely many selectors and blocks and all strict losers stay below the maximum for small $t$. A complete two-state reset graph has price $\ln(e^{E_1}+e^{E_2})$ when each destination has a constant reset command. This illustrates the failure of simply adding the largest local price to the sharp price. Hidden-edge signals as in §27.1 break the independent-destination premise. No scalar weight derived here replaces the transport problem there.
