# 04 · The sharp late-question game

Fix one fibre of $n\ge2$ spellings. Replace $n$ by the number of distinct answer profiles if the question set consists of every Boolean function of that profile. A code is installed **before** the question. The adversary knows the design but does not see the private draw. In the shared-randomness model a seed independent of both inputs selects a common code, known at both sites. Its cost is excluded only in that model. No output leaves the device before the terminal decision.

## Theorem 3 · Four different experiments

**Entire history.** For $1\le m\le n$ the optimal worst-case probabilities of a correct guess are as follows.

| Resource | Success |
|---|---:|
| $m$ classical messages, deterministic encoder and decoder | $1$ if $m=n$, else $0$ |
| $m$ messages, private coins allowed | $1/\lceil n/m\rceil$ |
| $m$ messages, shared random seed | $m/n$ |
| One $m$-dimensional quantum state and one measurement | $m/n$ |

For private coins replace any randomized message by the best message for this input against the decoder. Each message winning with probability at least $p$ can serve at most $\lfloor1/p\rfloor$ histories. Split into balanced blocks and guess uniformly inside each. For shared coins randomly permute the cases into a fixed partition with $m$ nonempty blocks. A uniform true history defeats every code to at most $m/n$. For quantum messages the same bound follows by summing POVM traces. It is attained using the $n$ unit vectors obtained from the first $m$ rows of a Fourier matrix by column normalization and the effects $m/n$ times their projectors. These sum to the identity. Under a specified Bayes law every randomized model here has optimum equal to the sum of the $m$ largest masses. In the quantum case the per-history successes lie between zero and one with sum at most $m$. A classical index attains the bound.

**A single Boolean question chosen after storage.** Without an external common draw, any $m<n$ classical messages give worst randomized error exactly $1/2$. Indeed the $n$ encoding distributions have a linear dependence with coefficients of both signs summing to zero. Normalizing the positive and negative parts gives mixtures with the same message law. Ask for the sign class. A fair guess attains the bound. For deterministic answers throughout the worst error is one on a collision. If the question is known to the encoder first, one bit suffices. This last per-question procedure cannot serve as a uniform compiler.

**An actual comparison menu.** For any finite list $s_j(h)\in\{-1,1\}$ use just the specified columns, even when closure of their products is not available as an operation. The quantum optimum with no common seed has exact bias
$$
 1-2e_d=\max_{\rho_h\in{\cal D}_d}\ \min_j\min_{\pi\in\Delta_n}
 \left\|\sum_h \pi_h s_j(h)\rho_h\right\|_1.
$$
For fixed states the binary output observable is an arbitrary Hermitian contraction. Maximizing its least signed expectation and using minimax against the adversary's case distribution gives the trace norm. Choose one observable per question after the common states are fixed. With a prescribed joint law of cases and requests use instead $\sum_j\|\sum_h p(h,j)s_j(h)\rho_h\|_1$. For classical private messages use diagonal densities. In the Bayes case convexity gives a maximizing deterministic classical encoder, equivalently a partition with best conditional answers. Shared coins cannot improve this Bayes average since they only average codes. For log-loss with an actual classical record use the conditional entropy given that record and request. A quantum posterior requires specifying its readout. Quantum dimension alone does not specify a classical conditional entropy.

For **all** late bits, the inner minima combine to $\min_{\|v\|_1=1}\|\sum v_h\rho_h\|_1$. Thus positive bias is possible exactly when $n\le d^2$. Necessity is real linear dependence, sufficiency follows by choosing linearly independent states, for example basis rays and the real and imaginary two-coordinate superpositions, and compactness. More quantitatively
$$
 (1-2e_d)^2\le d/n.
$$
Use independent random signs with coefficients $1/n$, bound squared trace norm by $d$ times squared Hilbert–Schmidt norm, and average. Thus **at any fixed required advantage** all late bits cost $\log_2 n+O(1)$ qubits. The exact finite value is the displayed optimization, decidable for fixed algebraic thresholds by simultaneous density and effect constraints over the reals. A closed scalar formula for every intermediate $d$ is not claimed. On the full three-word fibre of 02 constants, singleton tests and their complements exhaust the questions. Its optimal qubit error is $1/5$ by [08 Theorem 10](../report-08/10-commitment.md), attained on the trine. For comparison one bit with free shared coins gives $2/9$.

**Continual action.** Taking the XOR of one or more answers on a persistent working bit is a further experiment. Chapter 05 gives memory bounds that already differ at arbitrarily small positive bias. The terminal optimization in this chapter does not grant repeatable access to a quantum message.

## Theorem 4 · Exact shared-randomness minimax, including the large fibres

Use $m<n$ messages. Write $k=n-m$. An integer shape $a=(a_1,\ldots,a_n)$ has $a_b$ cells of size $b$, $\sum b a_b=n,\ \sum a_b=m$. For $1\le j<n$ let $H_b$ be hypergeometric, the number of positives in a sample of $b$ from $n$ with $j$ marked. Define
$$
 g_b(j,u)=\frac{n\,E\min(uH_b,b-H_b)}{(b-1)(n+(u-1)j)}\qquad(b\ge2).
$$
The exact worst-case error is
$$
 \boxed{ e_{\rm share}(n,m)=\frac{k}{n}
 \min_{\lambda}\max_{j,u}\sum_{b\ge2}w_b g_b(j,u),\qquad
 w_b=\sum_a\lambda_a\frac{(b-1)a_b}{k}. }
$$
Here $\lambda$ is a probability vector over the integer shapes. Take $u\ge1$ among $(b-i)/i$ for $1\le i\le b/2$, for cell sizes that can arise. The primal uses a single hidden choice of partition for **all** questions. The dual is a distribution of adversarial sizes and class odds. This also implies $1-2e_{\rm share}\le\sqrt{m/n}$ by testing independent random signs on a uniform case. For each partition the expected sum of the absolute block imbalances is at most $\sum\sqrt b\le\sqrt{mn}$. Thus shared coins too can save only a bounded number of bits at fixed positive advantage.

**Proof.** Absorb private draws into an independent plan seed. Revealing the chosen plan to both sites is permitted here. Split any cells until $m$ are used, retaining the option to ignore the split. Average a design over uniform simultaneous permutations of the histories. This cannot increase its largest error. A resulting encoder is specified by a mixture of shapes with a uniform labelling. Any information about the permutation itself is independent of the case before transmission. Fix a question of size $j$. The two possible kinds of true histories, inside and outside, are exchangeable separately. Against a mixture giving each positive weight $u$ and each negative weight one, the best decoder in a cell with $i$ positives loses weight $\min(ui,b-i)$. The normalization and random labelling give the formula. Dualizing just these two case classes yields the worst of their errors, with a single decoder for that question size. More explicitly, at a maximizing odds threshold use weighted majority in every cell. At ties interpolate between the limiting decoders on the two sides to equalize the class errors, since the expected loss is concave in the adversary's positive-class probability. In a flat region the two errors already agree. The two extreme class probabilities allow zero loss. This constructs the simultaneous decoder without telling it the case. Between breakpoints the fractional linear objective is monotone or constant. Complementation covers $u<1$ by also replacing $j$ by $n-j$. This proves the finite reduction. In the outer minimax the opponent may choose a random question of that size and a history from the stated conditional law. No independence of these two adversarial choices is imposed.

### The large games have a small certificate

For the six endpoint classes in 02 we solved two budgets each, $m=n/2$ and $m$ the largest power of two below $n$. At these twelve budgets the optimal $w$ is supported on sizes **3, 4 and 5**. The optimum need not involve merging just pairs. This support conclusion is certified for these instances. The general formula above makes no support assumption.

| $(N,t)$ | Endpoint | Messages $m$ | Worst error with common seed, rounded down to 12 places |
|---|---|---:|---:|
| 4, 8 | Same | 524,288 | 0.184837876018 |
| 4, 8 | Hit | 1,048,576 | 0.001967405156 |
| 4, 8 | Other silent | 1,048,576 | 0.009708921005 |
| 6, 10 | Same | 8,796,093,022,208 | 0.173249793465 |
| 6, 10 | Hit | 8,796,093,022,208 | 0.186726794326 |
| 6, 10 | Other silent | 8,796,093,022,208 | 0.187566270029 |

Each exact value lies between the printed decimal and that decimal plus $10^{-12}$. [Source certificates](certificates/minimax.json) contain all exact rational weights and values, including the half-alphabet results. On the largest rank-four fibre the three adverse pairs $(j,u)$ are $(537600,1),(437952,3/2),(374368,2)$. Write $A$ for the matrix of the three rows of $g$ against sizes 3, 4 and 5. The value after removing the factor $k/n$ is $v=1/(\mathbf1^\top A^{-1}\mathbf1)$. The primal and dual weights are $vA^{-1}\mathbf1$ and $vA^{-\top}\mathbf1$. The three equalities alone would only solve a subgame. The following are the full checks.

1. The weights are positive. The expected cell counts $kw_b/(b-1)$ are realized by at most four integer shapes, by rounding the count of 4-cells to neighbors of the parity of $k$, and the count of 5-cells to neighboring integers, then filling with 3-cells and singletons. Every resulting count is checked for nonnegativity, size and total.
2. For these shapes the only needed odds are $1,3/2,2,3,4$. For each, clearing the positive denominator leaves a polynomial of degree at most five in $j$. [The optimizer](game.py) isolates the real derivative roots of the ratio and checks neighboring integers. [A second verifier](dual.py) uses falling factorials instead of the original binomial calls, reconstructs the slack by differences, and certifies 846 integer intervals by subdivision and nonnegative Bernstein coefficients. Consecutive integer intervals need not include the real gap between them.
3. Against the proposed dual, every block size 2 through 15 costs at least $v$ per merge after scaling. Moreover at $b=15$ the checked cost multiplied by $14/15$ still exceeds or equals $v$. For any larger block, choose a uniform 15-subblock. Given the large block the expected subblock positive fraction equals its own fraction. Concavity of $x\mapsto\min(ux,1-x)$ thus makes the expected loss **per member** nondecreasing in block size. This proves the lower bound through $n$, including all shapes omitted from the small game.

For comparison, with one omitted symbol $k=1$ the only collision is one pair. The formula gives $\lfloor n^2/4\rfloor/(n\binom n2)$ as in Report 08. For the large games the random index of the labelled partition can itself be enormous. Its availability is precisely the extra access in this model. The $m$-message values are not claimed for a closed $m$-state device.
