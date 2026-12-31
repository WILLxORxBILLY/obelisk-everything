# 03 · A common decoder for the binding and the tour

## Declare what the step source actually says

There are six phases. From a known starting phase, or a supplied starting phase selected adversarially at preparation, each genuine advance gives one identical step symbol. It carries no phase or age. The device must report current phase sharply at every finite stop forever. Through age $T$ it must also report a bound receipt and whether six steps have occurred. The initial phase is unavailable to the terminal decoder. Any preparation port acts on the same blank. No private seed may change the installed gates.

In the **one-window** version the report names the unique actual site so far, or off. There is a protected opportunity before service, and optionally a sparse tap alongside subsequent steps, at most one effective contact in total. A delivered zero in a step carries no binding. Every binding, including off, is possible at entry followed by a completely unmarked step stream. The entry tap can be a prior service transaction. The continuing six-step mechanism runs even if that transaction was absent. This independence of admissible alternatives is a declared test. In the **repeated-site** version below the genuine step itself carries its site, there is no initialization message naming it and there is no step without a hit. The two protocols have different prices.

These sources count *actual* steps. If a controller or tap may counterfeit a step on a bypass, five actual advances and one fake can agree with six actual advances at the observed input. No read gives both completion decisions correctly above half, and a sharp phase can already fail. If phases are observable independently, a hidden whole lap retains the same phase while changing completion. A single isolated omission of a tap label is different from deleting the advance itself.

Let $m$ count receipt alternatives in the one-window game. Use $64$ for sites including off or $946$ for the entire ten-bit panel word including zero. A complete challenge asks for one joint answer, not separate error allowances added after the fact. Unless explicitly testing missing capture, assume reliable delivery.

## Theorem 15.2 · When a direct sum is forced

At $36\le T\le41$ with known start, **sharp receipt** and completion error $2/11$ through $T$, the prices are exactly $42m$ classical and $18m$ quantum. At zero error both cost $42m$. For $T=36$ with unknown start and zero error both cost $222m$. For unknown start with sharp receipt and completion error $2/11$, we obtain
$$
 60m\le D_C\le222m,\qquad 18m\le D_Q\le48m .
$$

**Proof.** Restrict to each entry binding and the common unmarked word. On this experiment take the reachable spans by phase over all unmarked times, using all entry bindings, or the corresponding sets of classical points. They separate sharply forever. The common step maps each into the next, so finite dimension around the cycle forces equality at every inclusion. Thus all six phases have equal size and the sixth power is a return on each.

Within the starting phase, for each label take just the span or union of supports at returns zero through six. Different labels have orthogonal or disjoint spaces by the **finite** receipt requirement. Each uses at least seven points classically, seven dimensions at zero error, or three quantum dimensions at error $2/11$. Indeed if it used less, at least one inclusion in the six successive cumulative spans or unions would be equality. The return maps the preceding cumulative space into itself and hence onto itself. Restrict to that space. [14 §05](../report-14/05-clock.md) proves the known-start return prices seven and three in the indicated range. In brief, a permutation of six points repeats by the sixth return. At zero error all seven dates separate by pulling overlaps back to date zero. Two quantum dimensions have a pair among seven relative angles separated by at most $2\pi/7$, hence a positive return within trace distance $\sin(\pi/7)<7/11$ of zero. Three dimensions with exponents $0,1,3$ modulo seven have squared return $2/9$ at each positive power through six. The unfinished effect is $9/11$ times the initial-ray projector. Seven classical points or seven orthogonal rays give perfect completion. Direct sums attain these prices by a receipt-controlled swap from the off sector preserving the entire running clock. That swap works on a late tap as well. A missing mark acts as identity. The construction requires no uncounted occurrence flag.

For unknown starts and exact answers, fix a final phase. Every age $0,\ldots,T$ occurs at it from a suitable start. For $i<j$, pull the two preparations back by the common $i$ unitary steps, then advance by $\max(0,6-j+i)$. The actual earlier stops used for comparison distinguish completion within the horizon. This argument compares overlaps, and introduces no inverse operation into the legal language. All $T+1$ states there must be mutually orthogonal, or disjoint. Current phase and age modulo $T+1$ suffice. This recovers the [Origin 39](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8dcd68c/new/relational-origin/REPORT-39.md) count also for quantum mixtures.

**Unknown starts at nonzero error.** At any common phase the 37 distributions in one sharp sector for $T=36$ must have pairwise total variation distance at least $7/11$ by the same pullback. In the classical model all are permutations of one blank. Write $p_1\ge p_2\ge\cdots$ for its sorted masses. Assume at most nine points at this phase.

1. If $p_1>4/11$, no two can share that top point. If $p_2>2/11$, no two can share the top unordered pair. There are only 9 points and 36 pairs.
2. Otherwise $p_1\le4/11$ and $p_2\le2/11$. Draw two of the 37 rows independently uniformly. Their expected overlap (sum of coordinatewise minima) is at most $(1+36\cdot4/11)/37$. At level $t$ every row occupies $k(t)=\#\{j:p_j\ge t\}$ points. The expected intersection is at least $k(t)^2/9$ by Cauchy. Integrating yields at least $\sum_j(2j-1)p_j/9$. Filling the earlier positions first gives the minimizing vector $(4,2,2,2,1)/11$, so the lower bound $43/99$ contradicts the upper bound.

The exact quantum witness uses an age register independent of the sharp phase. Take the [48 integers](certificates/phase8.json) in units $10^{-8}$. The first eight are angles $w$, the next eight are amplitudes $v$, and the remaining entries are consecutive real and imaginary parts of an eight-by-two matrix $A$ in row order. Start at $v/\|v\|$, update by the diagonal $\exp(-i w_j)$ **on every step**, and measure unfinished by $P=A(A^*A)^{-1}A^*$. Together with the six-state phase permutation this costs 48. [Directed interval arithmetic](game.py) certifies positive Gram determinant and error below $9/50<2/11$ at every age zero through 36. Its largest error is strictly between 0.1792309663885257 and 0.1792309663885258. The [search](search.py) selected the parameters. The existence proof uses the fixed integers and intervals. The lower bound restricts to a known start. The numerical search gives no minimality argument.

If the adversary also demands a permanent sharp report of the original phase, the start sectors split by the same proof. The price is then exactly six times the known-start price given actual access to the start at preparation. Without such access even initial sharp current phase fails on identical inputs.

## Theorem 15.3 · Noise on the joint answer

Now require sharp current phase forever and only **joint** receipt-and-completion success $s=9/11$ through $T=36$. No exact recovery of the label, even at the entry cut, is imposed. For known start
$$
 \boxed{D_C=42m,\qquad
    6\lceil m L\rceil\ \le\ D_Q\ \le\ 18m}
$$
where $a=(1+5\cdot0.7714)/6$ and $L=s+1+(s-a)/(1-a)$. At $m=64$ the prices are **2,688 classical** and **720 to 1,152 quantum**. The quantum advantage is strict even at the certified upper bound. For the unknown start use the same lower bounds and upper bounds $222m$ and $48m$. For the noisy unknown-start joint task these intervals overlap.

### Classical converse without a sharp tag

Restrict again to the unmarked suffix. Phase is sharp, so it suffices to lower bound one return sector. On it write $U$ for the common permutation, $P_i$ for the distribution after binding $i$, and $A_i,B_i$ for the nonnegative decision probabilities for unfinished and finished with label $i$. Their sum over all answers is one at each point. The constraints are
$$
 P_i A_i\ge s,\qquad (U^k P_i) B_i\ge s,\quad k=1,\ldots,6 .
$$
Use $U$ acting on distributions by pushforward. Every $P_i$ is a permutation of **the same** private blank on this subexperiment, since the adversary can choose one fixed delivered word for each label. Let $r$ be its largest point mass, $e=2/11$.

If $r>2e$, follow a heaviest point of each row. It must give its demanded answer probability strictly above half at all seven dates. Its seven images are distinct since a repeated image would return to the initial point at a positive tested time. Across different rows all images must be disjoint by the same strict majority. This uses $7m$ points.

Suppose $r\le2e$. Fix a row and drop the index. Then $\sum_x A(x)\ge s/r\ge9/4$. We show $\sum_x B(x)\ge19/4$. For each $j=1,\ldots,6$ the total mass on cycles dividing $j$ is at most $2e$, since the input distribution and its $j$th shift agree there while the two required answers differ. Write $w$ for the combined mass of lengths one and two, so $w\le4/11$. At a point let $c(x)=\sum_{k=1}^6(U^kP)(x)$. On cycles of length one or two, the sum of all such $c$ is $6w$. For lengths three to five each starting point appears at most twice in this window and the whole cycle has mass at most $2e$. For lengths at least six it appears at most once. Thus on the remaining points $c\le h=\max(4e,1-w)$.

Let $b=\sum B$. The short cycles contribute at most $6w\min(1,b_{\rm short})$. The rest contribute at most $h(b-b_{\rm short})$. Since $6s>6w$, we obtain
$$
 b\ge\min\left\{6s/h,\ 1+6(s-w)/h\right\}\ge19/4 .
$$
For the last inequality the first term is at least $6s$. The second decreases up to $w=4/11$, checked separately on either side of $w=3/11$, and equals $19/4$ there. Therefore the two effects together consume at least seven units of trace for each row. Summing over the joint read proves the converse. The upper construction of 15.2 works unchanged. Mixtures depending arbitrarily on the unknown label, beyond the common reversible preparation, would break the shared maximum-mass step.

### Quantum converse and a strict failure of multiplication

Within one return sector, $\operatorname{tr} A_i\ge s$. The six finished states for the same label are pairwise at trace distance at least $7/11$ by pulling back to time zero and their difference. Their pairwise root fidelities are at most $\sqrt{1-(7/11)^2}<0.7714$ by the trace-distance/fidelity inequality. The mean state has largest eigenvalue at most $a$. Indeed concatenate their six positive square roots divided by $\sqrt6$. The resulting block Gram matrix has diagonal block norms at most $1/6$ and off-diagonal norms bounded by root fidelity divided by six, so its operator norm is at most the stated row sum.

A positive effect bounded by identity with trace $b$ giving mean success at least $s>a$ must have $b\ge1+(s-a)/(1-a)$. For $1\le b\le2$, put one unit on the top eigenvalue and at most $b-1$ on the next, giving score at most $a+(b-1)(1-a)$. Smaller trace fails and larger trace already suffices for the inequality. Sum over labels and round per phase. We have no matching optimal quantum lower bound here.

At joint error **one quarter** the same multiplication would already give a false quantum minimum. Encode the observed label into the Fourier frame in $\lceil 11m/12\rceil$ dimensions by the one tap gate from an initial off ray. Combine with the qutrit clock, charging the full tensor product. Joint success is at least $(11/12)(9/11)=3/4$ at every stop. At 64 labels the price is at most 1,062, strictly below $18m=1,152$. Calling an independent optimizer twice cannot justify a product converse. Both the 9/11 and 3/4 constructions also work if the tap arrives after service begins by swapping or rotating only the receipt subsystem, with no application on an idle.

**Silent miss during the joint game.** If the single optional mark has miss probability $\rho$, the trace/POVM estimates for reliable capture remain lower bounds when the adversary can choose rates through $\rho$ including zero. Even with a perfect clock, $s\le s_\infty$ is necessary. At known start a sufficient joint region is $s\le (9/11)s_Q(d)$ in dimension $18d$, or $s\le s_Q(d)$ in $42d$ by the exact clock. These are constructions using independent read subsystems, without a product converse. Under deterministic total loss of some binding the collision test applies. A missed **step** requires a different source model.
