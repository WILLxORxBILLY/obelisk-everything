# 02 · Price of a noisy site verdict

## The common installed game

The designer installs the preparation, gates, retention and one terminal measurement. The adversary can inspect that design, choose an admissible reality and choose the legal stopping challenge. It cannot see a private seed or force the machine to draw a different design. A row can specify an entire contingent adversary responding to the actual public history. Pay one exactly for the correct terminal label, zero otherwise. Unless separately priced, no earlier answer, timestamp, input, receipt copy, law, outcome flag or port identity reaches the decoder. The two implementations get identical classical inputs. One private blank may be mixed, followed by one permutation or unitary per physical input symbol. The closed part has no replacement state or discarded private tape. Costs are points and complex dimensions, respectively. A single final stochastic read or POVM is allowed.

For any installed transport let $\sigma_i$ be its final state on legal row $i$ after averaging the declared source noise. Let $l_i$ be the target, and $\pi$ range over finite adversarial lotteries. Specializing [14 §01](../report-14/01-price.md), the best worst success is
$$
 \inf_\pi\ \min_{Y=Y^*}\{\operatorname{tr}Y:\quad
       Y\succeq\sum_{i:l_i=l}\pi_i\sigma_i\quad\text{for every }l\}.
 \tag{1}
$$
Sum the dual values for genuinely supplied read interfaces. In the classical case maximize the competing weighted label masses at each point and sum. For fixed transport this is minimax over the convex read space followed by the measurement dual. Finite tests suffice in the supremum-of-error sense by compactness. Optimize transport **outside** (1). Path inner products including all reuses of a physical gate are preserved simultaneously, or equality of points is preserved and reflected. These constraints and the actual initial, joint and inverse obligations suffice by isometric or injective extension as in 14. Exact mandatory fields restrict supports before this read game. The opponent may use the legal distinguishing pair exposed by a particular installed design. A single universal choice of prior need not be as strong.

For bounded inputs this is also an exact decision method in unresolved finite cases. Enumerate wiring and point permutations or quantify common unitary matrices, blank, all reached states and positive read effects. For each actual edge impose its conjugation equation and for each legal stop its success inequality. Sum over actual noise branches with their specified weights before testing a row. Include time in the basis if the device uses time. With algebraic parameters this is a finite real closed field test, even for arbitrary private mixtures. Equation (1) and these feasibility conditions are characterizations, not efficient algorithms for all sizes.

## Theorem 15.1 · The blind-miss law

Use $m$ alternatives, one null and $m-1$ nonnull, with $m\ge2$. A true null always gives input zero. On a nonnull row $j$ the protected delivery gives $j$ except for a silent miss with probability $\rho$ giving that same zero. There is no fabricated positive. The adversary may instead choose an individual miss rate up to $\rho$ on each nonnull row. No other channel leaks whether a zero was a miss. This is an explicit observation kernel. A deterministic omission fault without a rate bound is addressed below.

For the full site service $m=64$. Any nonnull row can have different valid positive payloads. Use one input gate for every word, identical within a site in the upper construction. The converse fixes one admissible actor per site. Preparation is by those gates from one blank. The ten measured bits arrive at this interface and are not retained externally for the read. Their prior capture cost is separate.

Define
$$
 s_\infty=\frac{m-1-(m-2)\rho}{m-1+\rho},\qquad
 s_Q(d)=\min\left\{s_\infty,\frac{(1-\rho)d+\rho}{m}\right\}. \tag{2}
$$
The latter is the exact best quantum worst success at dimension $d\ge1$. For **every required success $s>1/2$**, either $s>s_\infty$ and both models fail at every size, or $\rho<1$ and the exact dimensions are
$$
  \boxed{D_C=m,\qquad D_Q=\left\lceil\frac{ms-\rho}{1-\rho}\right\rceil.} \tag{3}
$$
At $\rho=0$ the full classical curve is $1/\lceil m/d\rceil$ including the non-advantage region. At positive $\rho$ the general feasibility test covers lower classical targets too. At $d\ge m$ both models attain $s_\infty$.

**Converse and matching plays.** Write $r_j$ for the probabilities when input zero arrives and $p_j$ for the probability of correctly reporting $j$ on its delivered symbol. Take $p_0=r_0$. The required scores are $r_0$ and $(1-\rho)p_j+\rho r_j$. For any measurement $\sum_j p_j\le d$ because each state is bounded by identity. The uniform prior therefore gives the second upper bound in (2). Another prior puts weight $\rho/(m-1+\rho)$ on null and $1/(m-1+\rho)$ on each other row. At a zero input all weighted possibilities tie. Even observing the entire input directly gives Bayes success at most $s_\infty$. An attaining classical register at size $m$ reports every delivered nonzero correctly and at zero outputs null with probability $s_\infty$ and spreads the remainder uniformly. Realize each input by swapping the blank with its point.

For classical advantage, the null probability exceeds half. Every other $r_j$ is then below half. So $p_j$ must exceed half too. There must be a point giving each label probability above half. No two labels can use the same point. This includes arbitrary private mixed blanks. Without misses, more generally a point supports at most $\lfloor1/s\rfloor$ labels at success $s$. Partition the labels into balanced groups, prepare their group points and guess uniformly inside each group. This proves the stated full noiseless curve.

**Quantum attainment.** For $1\le d\le m-1$ put $s=((1-\rho)d+\rho)/m$. Take the pure zero state $|0\rangle$, null effect $s|0\rangle\langle0|$, and the first $d$ rows of the unitary Fourier matrix of order $m-1$. Scale its first row by $\sqrt{1-s}$. For each resulting column $v_j$ use the effect $v_jv_j^*$ and prepare the normalized column by a fixed unitary on the blank. These effects sum to $I-s|0\rangle\langle0|$. Each $p_j=(d-s)/(m-1)$ and $r_j=(1-s)/(m-1)$. The score on every row is $s$. A lower individual miss rate can only increase it. This also proves that the trace bound is the smaller bound in this range. Larger dimensions use the classical construction. No seed, branch index or lifted measurement space is retained. The Fourier matrix describes an allowed terminal POVM.

For example at miss rate $1/10$ and required success $4/5$, the exact prices are 64 points and 57 dimensions. The entire measured word, if required as output, changes $m$ to 946. The full actor field is already lost at the panel.

## What is being authenticated?

* With a fixed known requested site and only a binary fulfilled verdict, use $m=2$ by mapping wrong-site hits to a rejection together with off. The two-row adversary uses fulfilled versus omission. Success is at most $1/(1+\rho)$, attained with two points when positive advantage is possible. Giving the actual address to the evaluator is insufficient to let the machine use that comparison. The authorized address must reach the comparator. A late-selected site query on an old state is a different random-access problem. Exact answers for all such queries force orthogonal labels.
* With an available authorization and three required answers (fulfilled, wrong site, absent), use $m=3$ by comparing on arrival. One row of each kind gives the converse. Exact reporting of **which** wrong site uses the full label alphabet. For adversarially selected substitutions between the slot and a compromised tap, no numerical miss formula applies.
* If $h$ nonnull sites are completely uncaptured and otherwise perfect, the worst success with enough storage is exactly $1/(h+1)$. The null cell and those sites have identical inputs and uniform guessing there is optimal. An unrestricted single dropped event can already destroy positive advantage. A flagged erasure, an authenticated negative and an unobserved gap require different rows.
* For binary sign prediction under a supplied prior, let a zero cell contain fulfilled mass $u$ and rival mass $v$. Its contribution to the December squared defect is $4uv/(u+v)$ when the cell has positive mass, whereas its minimum decision loss is $\min(u,v)$. Indeed projecting multiplication by the sign onto the measured cells gives $L=(I-P)TP$ and $L^*L=P-(PTP)^2$. Here the conditional mean is $(u-v)/(u+v)$. A fabricated echo leaves this defect unchanged if it refines no observations. The [actual omission filter in Entropy 30](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fda174cd/new/entropy-geometric-frontier-20261228/capture/Rig.md) uses its own calibrated population and live control. We do not import a miss probability from that fixture.

## Repeated delivery

For a known block length $T$ take the full ordered site-or-off string as target and one observation per position. With independent misses conditional on the truth string, optimal unrestricted success is $(s_\infty)^T$. The product of the tying priors above makes the full-observation Bayes bound factor by maximizing the product likelihood. Independent terminal guesses attain it. Worst per-position rates bounded conditionally by $\rho$ also admit the same lower guarantee by induction on the actual prefix. A product source at the bound is an allowed adversary. A fixed common per-site marginal bound alone does not give conditional independence.

At any required whole-string success above half and at most $(s_\infty)^T$, the classical minimum is exactly $m^T$. Every truth must have some point favoring it above half. Store the delivered sequence by cyclically visiting $T$ registers, using a single fixed rotation after each incoming-symbol swap with blank on the next unused register. After $T$ steps the orientation is known. The same permutation for each letter works at every position. For quantum dimension the necessary uniform-prior inequality is
$$
       m^T s \ \le\ \sum_{k=0}^T {T\choose k}(1-\rho)^k\rho^{T-k}
                                    \min(d,m^k). \tag{4}
$$
Couple the kernel to independent drop indicators even on null inputs. Condition on their subset for the converse only. There are at most $m^k$ distinct delivered strings and the trace bound is $d$. A cyclic tensor register of dimension $r^T$ attains at least $s_Q(r)^T$ by the same rotation using the one-shot unitaries and product read. At zero misses this is exact at every such dimension $r^T$, $1\le r\le m$. For positive misses (4) and this construction may differ. We give no general tensorization assertion for intermediate quantum dimensions.

If instead there are $T$ copies of **one** unchanged truth and the question only concerns that truth, full delivery collapses to (2)'s unlimited price with miss rate $\rho^T$. A captured nonzero identifies it, and only the all-zero transcript is ambiguous. Achieving that inference from a closed stream still requires a loader. An archive implements it. The one-shot dimension formula with $\rho^T$ is automatically a lower bound by averaging the conditional nonempty output states and using the same trace argument. A protected upstream first-capture latch would make the one-shot construction applicable directly, with the latch priced separately. If a window instead contains at most one nonzero opportunity at an unknown position, the one-shot prices are exact directly. Use identity on zero and one unitary or permutation from the blank on the unique delivered hit. The converse fixes its position. No clock is supplied by this promise.

## Theorem 15.7 · Exact cost of attaining the repeated-contact ceiling

Fix $T\ge1$. The truth is off throughout or **the same** one of $m-1$ sites throughout. The machine receives one letter at each of the $T$ paid opportunities. Only the final answer matters. Each genuine positive independently becomes an unflagged zero with probability $0<\rho<1$. Off always gives a zero. Every site admits repetition of a common input word, as realized in [04](04-service.md). Then the least closed size achieving the optimal full-observation score is
$$
      s_*=\frac{m-1-(m-2)\rho^T}{m-1+\rho^T},
      \qquad
      \boxed{D_C(s_*)=D_Q(s_*)=1+(m-1)T.}
$$
This remains true for the robust class also allowing lower conditional miss probabilities. In particular at six opportunities on the full panel the answer is **379** even for an arbitrarily small strictly positive miss rate. This is an exact endpoint claim.

**Proof.** Use the tying prior with rate $\rho^T$. The prior has full support. At the optimum the adversarial average must equal the full-observation Bayes score. Thus **every nonempty delivered subword must be classified without error**. It is unambiguous and has strictly positive prior mass. At the all-zero transcript the null effect must have positive probability since the true off row has score at least $s_*$. A reported zero is an actual common symbol here, so the decoder cannot tell why it was sent.

For a fixed positive label $i$ let $V_i(t)$ be the span of supports after length-$t$ transcripts over $0,i$ containing at least one $i$. Write $Z(t)$ for the all-zero support. At the terminal time, the $V_i(T)$ are pairwise orthogonal inside the respective unit eigenspaces of the read effects. They are annihilated by the null effect. $Z(T)$ is not contained in their sum. At every earlier $t$, appending only zeros is legal and gives a common isometry. Hence the same orthogonality and noncontainment hold there, even though no intermediate report is required. The gate for $i$ must send $V_i(t)+Z(t)$ into $V_i(t+1)$. This raises dimension by at least one. Start with zero positive dimension at time zero and sum the final bounds, adding one for the all-zero span outside the sum. The argument uses no pure-state or flag assumption. The classical version uses unions and injectivity.

Conversely use one common blank and $T$ private points per site. Each $i$ cycles the blank and its own points. Zero acts identically. Read the exact site on the private points and use the optimal null lottery at blank. No wrapping can occur during the block. Lower conditional miss probabilities only decrease the probability of the all-zero failure branch. No clock or count is delivered to the decoder. This protocol charges every opportunity, including a missed one, to the source.

**Why this does not price all tolerances.** For $T=6$ a seven-cycle within 64 points can land on any specified site from blank after six identical pulses. Install one such permutation for each site, with zero the identity. It guarantees at least $(1-\rho)^6$ and is classically optimal in size for every target in $(1/2,(1-\rho)^6]$ by the majority-point argument. At $\rho=1/100$, for example, $9/10$ costs 64 classical points, while the exact ceiling costs 379. At zero miss the nonempty strict subwords disappear. At total loss a constant uniform guess suffices. For general interior targets the common finite feasibility criterion applies. The continuous performance of a fixed device should not be confused with continuity of the minimum dimension at an exact optimum.
