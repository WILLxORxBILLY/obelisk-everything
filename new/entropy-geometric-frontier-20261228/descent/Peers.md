# When one shared context can simulate another

[Report](README.md) · [Checks](peers.py) · [Log](peers.log) · [Exact rows](peers.json)

A comparison must say what is retained. Here one latent value is held across preparations. A conditional simulation means one decoder, blind to that value, giving the requested law for **every** value. A decoder with randomized output is a supplied stochastic map. In particular the constructions below do not authorize a new actor, prior or clock.

## Two genuine six-dimensional first levels

Use [Observer 03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-03.md) and [04](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-04.md). The twelve designs are five-cycles on the five addresses. A table draws an edge $e$ uniformly among ten, giving the two positive addresses $e$ if $e$ belongs to the cycle and the complementary three otherwise. The whole table reveals the edge and its membership. The two complementary orbits of six designs arise under a uniform shared even permutation. Fresh tables given that same design use independent draws. Nothing requires the reader to see the permutation.

The vectors $u_i=(2[ e\in C_i]-1)_e$ of one orbit satisfy $u_i\cdot u_j=12[i=j]-2$. The other orbit is $-u_i$. Whole-table likelihoods span the constant and the five linear directions on these points. Squaring the inner product against each $u_i$ isolates the six opposite pairs, adding five dimensions. At degree three multiplying each pair indicator by a nonzero linear coordinate separates its signs. Thus the ranks through three tables are $1,6,11,12$. In individual passive calls the first, second and third increments occur at 3, 6 and 9. Up to two calls within any one table have constant likelihood. Three on the complement of $e$ realize a product with conditional mean $-2u_e/5$. The same bounds apply along adaptive leaves. This argument depends on admissible joint observations. [Observer 05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-05.md) derives the mixture under its exchangeable extendibility and exact tests. Its finite parity conditioning shows why a finite symmetric batch alone cannot license the multiplication.

For the [Beal request law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5681a51457015f5f4a78823277f66b2e5f3b2736/new/open-exploration-20261228/beal/Experiment.md) take two positive pairs and the [shared-count probe](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5681a51457015f5f4a78823277f66b2e5f3b2736/new/open-exploration-20261228/finster/support/mark/README.md). Each count $t$ includes silent requests. The block reports intersection dimension $J$ from one history and an axis-equality bit $H$ from two others. The three actor streams are independent given $t$, with the specified uniform actors and fresh axis choices. Exactly
$$
 L_t=(0,0,1)\left(\tfrac1{16}
 \begin{pmatrix}10&6&0\\8&6&2\\0&12&4\end{pmatrix}\right)^t,
 \qquad q_t=(1+2(25/64)^t)/15 .
$$
The six probabilities $P_t(j,h)=L_t(j)\Pr(H=h\mid t)$ use $\Pr(H=1\mid t)=q_t$. They span the sequences $v^t$ with nodes
$$
 \{1,3/8,-1/8\}\{1,25/64\}.
$$
The three eigenvalues in the first set are distinct and $L_0,L_1,L_2$ are independent, giving the first three sequences. Multiplication by $q_t$ supplies the other three.

For $k$ independent such blocks at **one** count, retaining each pair of outputs, the rank through cap $M$ is
$$
 \min\{M+1,(k+1)\tbinom{k+2}{2}\}.
$$
Indeed the nodes are $(3/8)^i(-1/8)^j(25/64)^l$ with $i+j\le k$ and $l\le k$. Reduced powers of 3, 5 and 2 recover $i,l,j$. Vandermonde independence on consecutive counts finishes. At $M=11$ the ranks are $1,6,12,12$. With one $J$ and $k$ relation bits, instead, the ranks are $3,6,9,12$ by the same argument. With a fourth independent history supplying one labelled axis at the same count, the [additional mode in Report 24](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5681a51457015f5f4a78823277f66b2e5f3b2736/new/open-exploration-20261228/finster/joint/mark/README.md) multiplies the six nodes by $5/8$, giving twelve in a single enriched observation. Independent redrawing of the count between blocks gives only products of unconditional marginals. None of these changes of access is implicit.

**A stronger separation.** No bijection identifies the first spans. The sum at each opposite pair of designs must be constant across the six pairs for every first-level observer function. Even four distinct count values violate that identity for $(3/8)^t$. A relation of two pair sums would give a monic integer polynomial up to sign with root $3/8$. This excludes even a linear dictionary preserving the twelve evaluation points. Nor do the orbit priors produce the Beal target. Put the counts $0,\ldots,11$ in any bijection with the designs, and mix the two uniform orbits in any proportions. The least TV from $(3,3,1)/7$ on $J$ is exactly
$$
 \frac{12791356881157}{35803811587031040}.
$$
The checker tries all 924 six-subsets and the endpoints and sign changes of all three affine errors. The subset $(0,2,3,9,10,11)$ with mixing weight $2554439168/8536293885$ attains the minimum.

## A positive correspondence using the actual path statistic

A narrower operational reduction does work. Denote the product of the observer's nine signs on the three complementary triples to $01,12,23$ by $Z$. Its two orbit means are $-16/375$ and $16/375$ under the prescribed uniform shared even turn. A fresh uniform even relabelling of the probe itinerary per trial gives these same means for each fixed design in its orbit. This extra randomization, when used, is explicit. Without it the means concern the two orbit mixtures. The following reductions give observable laws by **additional postprocessing**.

* **Two exact Beal selectors.** Start with the reported cap-four selector [2a](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5681a51457015f5f4a78823277f66b2e5f3b2736/new/open-exploration-20261228/finster/support/mark/selectors.csv)
$$
 p=(16329,9984,56532,335872,9984)/428701 .
$$
Given $Z$, draw a count with distribution $p+Zv/200000$ where
$$
 \sum_{i=0}^4 v_i x^i=(x-1)(8x-3)(8x+1)(64x-25).
$$
Both distributions are strictly positive. The four zeros preserve normalization, the entire law of $J$ and the $H$ marginal. Now run the three actor histories. The two orbit hypotheses give joint $(J,H)$ laws separated by TV $1941927/327680000000$. The difference comes from the two cross modes. Fresh independent counts for the two probes erase it.
* **Two original named operators.** Put $u=-1/100$ on the original seven-sphere section of [Report 19](../signed/README.md#12-what-the-sphere-parametrizes). Let $q$ be its active second moment and $s=\sqrt{q-u^2}$. Exact crossing residual signs at $1318/10^6,1319/10^6$ bracket $q$. At address $i$ take the already defined highest parity bit, with sign $\sigma_i=(-1)^{\lfloor i/4\rfloor}$. A random binary read with conditional mean $u+\sigma_i(375s/16)Z$ is feasible since $|u|+375s/16<1$. It realizes the two arrays $u\pm\sigma_i s$. With the counted uniform names, original flats and uniform completion among 256 ranks per sign, all 4,382 words remain possible. All unlabelled moments agree. The named matrices differ. This is a conditional occurrence construction, with no claim that a waiting clock emits these signs.

Nine passive calls are necessary and sufficient to produce either specified pair of different output laws from the two orbit hypotheses with one hypothesis-blind randomized postprocessor. Any shorter transcript agrees under both hypotheses, and independent processing preserves equality. The supplied processors differ between these two tests. Neither the Beal count nor the named sign is a hidden observer field.

## Exact simulation for every latent value

Here is a different comparison. Assign the twelve individual designs bijectively to counts $0,\ldots,11$ in **any** order. Use $k$ complete independent tables conditional on the design and up to $b$ extra independent fair bits. A deterministic decoder can output one sample with exactly the corresponding six-entry conditional law $P_t$ for every design iff
$$
 \boxed{k\ge6,\qquad k+b\ge97.}
$$
This prices whole tables and additional binary randomness. Reading five addresses per table suffices. The bound does not optimize the total number of adaptively chosen addresses.

**Necessity.** For every design there are five others with six common tables, five with four and one with none. This follows from the opposite simplex Gram matrix. Any transcript possible at count zero must return $J=2$. For each of the five six-overlap designs this event therefore costs at least $(3/5)^k$. At least one is assigned $t\ge5$. For $5\le t\le11$ the largest $L_t(2)$ is $1165/16384<(3/5)^5$. Also all probabilities produced must be multiples of $1/(10^k2^b)$. At $t=11$, $L_{11}(2)$ has reduced denominator $2^{32}$ and $q_{11}$ has denominator $5\cdot 2^{65}$, both with odd numerator. Their product requires 97 binary factors.

**Sufficiency.** A tuple of tables determines the subset of designs compatible with it. For a tuple compatible with several counts, output $(2,0)$ if zero is compatible, otherwise $(1,0)$ if one is compatible, otherwise $(0,0)$. The ambiguous mass for any true count is at most
$$
 B=5[(3/5)^6+(2/5)^6].
$$
For $t=0$ the first assigned cell has mass $4/5>B$. At other counts the ambiguous cases including zero occupy at most $(3/5)^6<\min_t P_t(2,0)$. Every $P_t(1,0)$ for $t\ge1$ and every $P_t(0,0)$ for $t\ge2$ exceeds $B$, directly by the twelve rows. Thus all remaining requirements are nonnegative. Each is a multiple of $1/(10^k2^b)$ under the two bounds, by the exact six-entry denominators. The remaining tuples are private to one design, so allocate them with the seed values in any fixed order. This gives six tables with an unrestricted stochastic decoder or 97 with no extra randomness.

**Reverse direction.** Every count admits the same event $(2,0)$. At every finite number of blocks this leaves a common transcript, whereas complementary designs have disjoint whole-table supports. Exact reverse simulation is impossible, even with arbitrary independent decoder randomness. This argument uses support, while the first-level obstruction used a linear relation.

## A sharp error exponent for the reverse problem

For arbitrary finite experiments with source rows $P_i$ and desired rows $Q_i$ on common latent indices, write $A_i=\operatorname{supp}Q_i$. Give the postprocessor $k$ conditionally iid source observations, allowing arbitrary stochastic processing. Let $\epsilon_k$ be the minimum worst-index TV error in one simulated output. Then
$$
 \lim_{k\to\infty}-\frac{\ln\epsilon_k}{k}=\min\{E_1,E_2\},
$$
$$
 E_1=\min_{A_i\not\subseteq A_j}D(P_i\Vert P_j),\qquad
 E_2=\min_{S:\,\bigcap_{i\in S} A_i=\varnothing}
       \inf_R\max_{i\in S}D(R\Vert P_i).
$$
Here the $P_i$ are distinct. Identical sources with different targets give a positive error floor by the triangle inequality. Duplicate equal tasks can be merged. The relative entropy uses natural logs, $R$ ranges over source-alphabet probabilities and a missing obstruction contributes infinity. An infinite answer is equivalent to exact simulation at some finite $k$.

**Upper bounds on the exponent.** For $E_1$ take an output positive at $i$ but forbidden at $j$ with finite $D(P_i\Vert P_j)$. Its probability under $i$ stays bounded away from zero if the errors vanish. A set of $P_i$ probability tending to one has likelihood ratio against $P_j$ at most $\exp(k(D(P_i\Vert P_j)+o(1)))$ by the law of large numbers. The forbidden probability under $j$ gives the bound, including randomized decoders.

For a conflicting $S$, any output is forbidden for some member, so
$$
 |S|\epsilon_k\ \ge\ \sum_{x^k}\min_{i\in S}P_i^{\otimes k}(x^k).
$$
Grouping strings by empirical distribution gives the exponent $\inf_R\max_i D(R\Vert P_i)$. Indeed a type class of law $R$ has between $(k+1)^{-a}\exp(kH(R))$ and $\exp(kH(R))$ members on an alphabet of size $a$, by multinomial bounds. All strings in it have likelihood $\exp[-k(H(R)+D(R\Vert P_i))]$. There are at most $(k+1)^a$ types, and types approximate any distribution supported on the common input alphabet. With no common input atom the sum vanishes.

**Construction.** Take disjoint typical regions $T_i$ of types within $k^{-1/4}$ in $\ell^1$ of $P_i$. Their probabilities tend to one in the correct row and zero elsewhere. Outside all regions, order indices by decreasing likelihood and take the longest prefix with a common allowed output. Use one such output. For a true row excluded from the prefix, its likelihood is bounded above by the minimum over a conflicting set, namely the prefix plus its first excluded member. Summation gives at most a sum of the preceding overlap bounds, with exponent at least $E_2$.

On $T_i$ choose a constant randomized output supported on $A_i$. Its leakage to forbidden outputs under row $j$ can only matter if $A_i\not\subseteq A_j$. The type bound gives exponent at least $E_1$, and $T_i$ is eventually impossible under $j$ if the divergence is infinite. We still have to fit the allowed masses. Choose one anchor in each $A_i$ and vary all remaining conditional probabilities on $T_i$, the anchor taking the balance. Require every nonanchor allowed output in each true row to equal its prescribed probability. The resulting square affine map converges to the identity as $P_j^{\otimes k}(T_i)\to[i=j]$ and the unassigned-region mass vanishes. The exact solution tends to the target inside each relative simplex interior. Hence for all sufficiently large $k$ every probability is valid. Each anchor loses precisely the leakage, giving TV equal to it. When both exponents are infinite all these leakages vanish eventually. This proves the law.

**For the twelve counts.** Let $P_i$ be the six-entry $(J,H)$ rows and $Q_i$ the full observer tables under the chosen bijection. Only the last two counts can set the exponent. For every other pair the checker certifies
$$
 \sum_x \frac{(P_i-P_j)^2}{4(P_i+P_j)}
 >10^{-8},\qquad
 \sum_x\frac{(P_{10}-P_{11})^2}{2\min(P_{10},P_{11})}<6\cdot10^{-9},
$$
omitting common zeros in the first sum. The first bounds the two-row information radius from below since the maximum divergence exceeds or equals the average, whose minimum is $-\ln\sum_x\sqrt{P_iP_j}$. Apply $-\ln z\ge1-z$ and rationalize each squared root difference. The second bounds both directed divergences above by Taylor's formula for $x\ln x$. The radius never exceeds either directed divergence by using an endpoint. Thus, if the last two designs are complementary, the exponent is exactly their two-row information radius. Otherwise it is the smaller of $D(P_{10}\Vert P_{11})$ and its reverse. Indeed all distinct observer supports are incomparable and only opposite pairs are disjoint. Every larger conflicting set contains an earlier pair.

## Which comparison survives a change of contract?

[Integration 05 on profile saturation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8870d122d40866769816af8286df8cfd1f970e9f/new/integration/report-05/02-profiles.md) propagates simultaneous obligations of a physical state through further commands. Its [rank test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8870d122d40866769816af8286df8cfd1f970e9f/new/integration/report-05/06-rank.md) uses common target support for each demanded test. That same necessity underlies $E_2$. Here $E_1$ also charges outputs with positive required mass. Neither test counts closed memory for repeated resets. For example take $P_{10},P_{11}$ as **targets** of a hypothetical two-letter last-command device. Their diagonal matrices are faithful on the same six outcomes. All output supports agree, yet the [faithful reset theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8870d122d40866769816af8286df8cfd1f970e9f/new/integration/report-05/01-reset.md) gives strictly positive asymptotic bits per update by strict entropy concavity. This is a comparison under that device's hypotheses only.

The [Fork–Beal commitment study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d73485ac1d33f158869169a05c4d806cc44bfd5f/new/fork-beal/after/witness/FIX.md) requires a common witness for all suffix fixes. It supplies no shared count or sampling law. Conjunction, a shared value with conditional redraws and a single unitarily updated state have distinct operational requirements.

The proofs here are written. The finite checker reconstructs the twelve cycles, both orbits, exact cross-mode and signed transfers, support counts by inclusion and exclusion at both endpoints of the resource frontier, and exact comparisons for the reverse exponent. Run `python3 -I peers.py` for the arithmetic and add `--git` for eleven source digests at the pinned heads.
