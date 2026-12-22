# What survives publication? Exact stabilizer costs and symmetric public channels

For independent bit noise of crossover $0<\epsilon<1/2$, the unlimited-memory stabilizer ceiling on interval contrast is **$4\epsilon^2$ in the limit**. Unrestricted storage reaches $4\epsilon(1-\epsilon)$ with enough memory. At 20% noise these limits are 16% and 64%. The finite three-qubit 23.80% witness is a different comparison.

[Imperfect.md](../../obelisk-v7/research/v7/record-future/Imperfect.md) already contains the fixed-noise result, including the construction, in a stronger theorem allowing readback errors. Below we give a finite histogram inequality, two-sided bounds uniform in the noise, a joint-limit separation, six exact LP certificates and a general symmetric-channel law. The latter explains exactly when the public and storage constraints compound. Section C compares the result with Zamora's random access code question.

## Operational model

Use the [record-future](../../obelisk-v7/research/v7/record-future/README.md) convention. The input basis consists of the $N=2^{n-1}$ even strings $x$ of length $n$. A storage instrument acts before the request. It must publish a classical output $y$ with exactly the specified product law on each basis input. The reader has the publication, unlimited private classical flags and the retained quantum register, with no other side channel. Require exact private basis readback unless explicitly relaxed. For rate $R$ the register has $k=2^{nR+o(n)}$ levels, e.g. $2^{\lfloor nR\rfloor}$ with $0\le R\le1$.

For each pair $i<j$ the desired observable is translation by $s=e_i+e_j$ over $\mathbb F_2$. We maximize a common visibility $V$ such that the binary reader pulls back to $V X_s$ on all states. The upper bounds apply already to the mean aligned entry over uniform $x,s$ and hence bound the worst entry. The constructions equalize entries and use fair signs on unmatched levels. They therefore also give the corresponding optimal worst operator-norm error $1-V$ (asymptotically for limits). Section B allows all shifts of any one fixed positive even weight $d$, with $d=2$ for intervals. With exact readback the swap readers can include prescribed Hermitian unit phases.

Only the **encoder** is restricted in the stabilizer class. It may use stabilizer ancillas, Cliffords, Pauli measurements, adaptive classical control, coins and discarding. Both classes allow arbitrary binary readers.

## A. An exact ceiling and a separation for every joint limit

### The finite LP

Here $y=x\oplus Z$, $Z\sim\mathrm{Bernoulli}(\epsilon)^{\otimes n}$. Write $L=|Z|$, $D=\binom n2$ and $h=n-\#\text{blocks}$. For a multiset $B$ of positive sizes and parities $(t_j,b_j)$ summing in size to $n$, define
$$
P_B=\sum_j\binom{t_j}2,\qquad
a_B(w)=2^{-h}[z^w]\prod_j\sum_{i\equiv b_j\pmod2}\binom{t_j}i z^i,
\qquad \pi_w=\binom nw\epsilon^w(1-\epsilon)^{n-w}.
$$
With unlimited memory ($n-1$ qubits suffice), [Public.md](../../obelisk-v7/research/v7/record-future/Public.md) gives
$$
D V_{\rm stab}^{\rm public}(n,\epsilon)
=\max_{\lambda\ge0,\ \sum_B\lambda_B a_B=\pi}\sum_B\lambda_B P_B
=\min_{f:\ \langle f,a_B\rangle\ge P_B\ \forall B}\langle f,\pi\rangle.
$$

Here is the reduction. Refine flags including the public value to pure stabilizer Choi terms. This follows by starting from Bell pairs, conditioning on all coins and Pauli outcomes and measuring discarded qubits in the computational basis. In the reference marginal the diagonal is uniform on an affine flat since only the reference-only $Z$ stabilizers contribute and their character sum imposes linear sign equations. Passing to even coordinates is linear. Translating by the report gives a uniform error flat with the same direction space $U$. Each branch's interference entry is bounded by the geometric mean of its two input probabilities by Cauchy–Schwarz. Averaging over uniform inputs gives at most the branch prior weight times $1_{s\in U}$. This converse also allows arbitrary mixtures of stabilizer Choi terms conditional on each flag and needs no readback requirement.

The pairs in $U$ form disjoint cliques by addition along paths. Split the flat uniformly into cosets of their span. This preserves every pair membership and the error law. The span consists of vectors even on each component, by a spanning tree, giving precisely the block polynomial above. Conversely, sample a partition and uniformly permute its coordinates. Measure the block parities on the input and keep the remaining free coordinates coherently. Publish uniformly from the coset whose block parities are the measured ones XOR the specified error parities. Thus for each input the error is uniform on the required flat. Permutation symmetry turns the histogram into the full law. Every internal pair survives and every other pair gets a fair sign. This realizes the primal with exact readback.

### A dual price valid for every size

For every $n\ge2$,
$$
\boxed{\quad
4\epsilon^2+\frac{2\epsilon(1-2\epsilon)^{n-1}}{n-1}
\ \le\ V_{\rm stab}^{\rm public}(n,\epsilon)\ \le\
4\epsilon^2+\frac{2\epsilon(1-\epsilon)^{n-1}}{n-1}.
\quad}
$$

**Upper bound.** Use $f(w)=2w(w-1)+1_{w=1}$. The first term counts four times the unordered pairs of errors. In a uniform parity block of size at least three any pair of bits is independent fair (each assignment has the same number of completions), paying exactly one per internal pair in expectation. An even doubleton pays two and an odd doubleton pays zero, leaving a deficit of one only on each odd doubleton. Distinct blocks are independent. If there are $m\ge2$ odd doubletons, the cross terms between them alone pay $4\binom m2\ge m$. If there is just one, it has exactly one error and any other block with positive expected weight has mean at least one, paying at least four across the two blocks. Otherwise $L=1$ surely, and the correction pays one. This proves every dual inequality. Substitution uses $\mathbb E L(L-1)=n(n-1)\epsilon^2$ and $\Pr(L=1)=n\epsilon(1-\epsilon)^{n-1}$.

**Lower bound.** Independently mark positions with probability $2\epsilon$. Publish the unmarked charges exactly and independent fair bits on the marks. Store the marked coordinates subject to their known parity. This is the construction in Imperfect.md. In the LP it puts one block on the marks with a fair parity when nonempty, fixing other errors to zero. The public law is exact and each pair survives with probability $4\epsilon^2$. Improve the mixture on the event of exactly one mark and odd error parity. This mass $n\epsilon(1-2\epsilon)^{n-1}$ has a uniform weight-one error and zero score. Replace it by a uniformly located odd doubleton with zeros elsewhere. Its error law is identical and it scores one. Dividing by $D$ gives the lower bound.

Thus $4\epsilon^2$ is a limit, generally **below** the finite optimum. The excess is exponentially small for fixed interior noise. The exact product-law construction matches all moments, including all Krawtchouk moments. No further variance or moment condition can lower the limit. The mean alone without concentration would be insufficient to upper bound a squared active fraction. For example a mixture of no errors and a fully fair string with fair-string probability $2\epsilon$ has the same mean error count and allows contrast $2\epsilon$.

### Quantum comparison, including shrinking noise

Write $H=H_2$ in bits, $p=H^{-1}(R)\in[0,1/2]$, $b(t)=2\sqrt{t(1-t)}$. At fixed parameters [Rates.md](../../obelisk-v7/research/v7/record-future/Rates.md) gives
$$
V_Q^{\rm public}(R,\epsilon)=4u(1-u),\qquad u=\min\{p,\epsilon\}.
$$
Section B rederives this. The ratio to the **unlimited** stabilizer limit is $u(1-u)/\epsilon^2$. With equal rates the stabilizer limit instead is $\min(R,2\epsilon)^2$ by Imperfect.md or Section B below. For every fixed $R>0$ and sufficiently small fixed $\epsilon$, both comparisons give $(1-\epsilon)/\epsilon$. At unlimited memory the quantum optimum is exactly $4\epsilon(1-\epsilon)$ for every $n$, by the diagonal square-root filter for the public report followed by the requested swap. The matching upper bound is the public column affinity.

**Joint limit.** Fix any positive quantum rate and let $0<\epsilon_n\to0$ arbitrarily. Choose constant $0<a<1/2$ with $H(a)<R$. Keep the diagonal filter row for each report only on inputs within distance $\lfloor na\rfloor$, packing them injectively into the register. The ball has at most $2^{nH(a)}$ points. Use singleton rows with the original report for every omitted probability. This preserves publication and readback exactly. By Cauchy–Schwarz the lost overlap per pair is at most $2\sqrt{\Pr(L>na)}\le2\cdot 2^{n/2}\epsilon_n^{na/2}=o(\epsilon_n)$, since eventually $na/2-1\ge na/4$ and $\epsilon_n\to0$. The loss is uniform over edges. Hence
$$
\frac{V_Q^{\rm public}(n,R,\epsilon_n)}{V_{\rm stab}^{\rm public}(n,\epsilon_n)}
\ \ge\ \frac{4(1-\epsilon_n)-o(1)}{4\epsilon_n+2/(n-1)}
\ \longrightarrow\ \infty.
$$
For $n\epsilon_n\to\infty$ the ratio is asymptotic to $1/\epsilon_n$. For $n\epsilon_n\to0$ the two finite bounds instead give a ratio asymptotic to $2(n-1)$. Both contrasts vanish. This is a multiplicative separation in contrast, with no divergent success-probability ratio.

**Separate fixed-budget comparison.** Without a prescribed public transcript, set $n=2^r$, store $r\ge1$ qubits and require perfect readback. [Stabilizer.md](../../obelisk-v7/research/v7/record-future/Stabilizer.md) gives the ratio
$$
\frac{(2^r-1)/D}{\binom{r+1}2/D}=\frac{2^r-1}{\binom{r+1}2}.
$$
A row on at most $2^r$ inputs has adjacency norm at most $2^r-1$, attained by the clique of neighbors of an odd center, symmetrized over centers. A stabilizer flat has at most $r$ free bits, so concentrating all of them in one block maximizes its pair count. This ratio grows as $r$ grows along the specified family.

### Exact finite certificates at the witness noise $\epsilon=1/5$

| $n$ | Parity multisets | Optimal contrast | Decimal |
|---:|---:|---:|---:|
| 8 | 185 | 13148/78125 | 0.168294400000 |
| 10 | 481 | 71985244/439453125 | 0.163806421902 |
| 12 | 1165 | 2170393668/13427734375 | 0.161635135711 |
| 16 | 5822 | 5506101219644/34332275390625 | 0.160376822014 |
| 20 | 24842 | 4015980142189555844/25086879730224609375 | 0.160082887365 |
| 24 | 94235 | 15204546240549616114132/95016181468963623046875 | 0.160020598655 |

[verify.txt](verify.txt) gives every price in order $0,\ldots,n$ in **pair units**, all positive primal masses and both objectives. In these six solutions the even prices equal $2w(w-1)$. The odd prices in increasing weight order are

~~~text
 8    1 11 45 55
10    1 57/5 41 401/5 981/5
12    1 57/5 41 401/5 981/5 1
16    1 57/5 41 1219/15 789/5 457/5 20189/5 1
20    1 53451/4615 37283/923 76951/923 134443/923 196383/923 131643/355 5 25314271/41535 1952340459/4615
24    1 269755/23103 6504265/161721 1934491/23103 1113301/7701 1679689/7701 7430447/23103 7950715/23103 240279/151 5 11 41
~~~

At eight positions, the unrestricted three-qubit construction of Public.md has $0.23799973<C<0.23799975$. The checker recomputes all 28 overlaps by integer square-root brackets. For error $z$ the private center $c$ is a neighbor selected in squared amplitudes by removing a one with probability $9/10$ or adding one otherwise, uniformly within the chosen class and falling back to the other class if empty. For each report and center, a surviving input is labeled by the unique flipped index. Swapping indices $i,j$ gives twice the geometric mean of the two joint masses, summed over centers. The row is injective, so readback is exact. This supplies a finite lower bound only.

## B. Exact allocation for binary-input memoryless symmetric channels

### The reliability variable

Assume a binary-input output-symmetric memoryless channel (BMS) $W$, with a measurable involution exchanging its two output laws. Finite alphabets suffice for sums below. For standard Borel outputs allow general classical records, replace sums by integrals and use conditional probability kernels. Let $\mu=(W_0+W_1)/2$, and let
$$
T(y)=\tfrac12\min\{dW_0/d\mu(y),dW_1/d\mu(y)\}\in[0,1/2].
$$
This is the posterior error of the more likely input for an equiprobable bit. Let $G$ be that hard decision, using an independent fair coin on ties. Write $T$ for the random variable under $\mu$. Small $T$ means a precise report.

Equivalently, draw $T$ independently of the input, then draw $G$ by a BSC of crossover $T$. Indeed, symmetry exchanges the two decisions at fixed $T$ under $\mu$, and the density given input $x$ equals $2(1-T)$ for $G=x$ and $2T$ otherwise. This proves the claimed kernel, including ties. One can regenerate the original output from $(T,G)$ by its conditional law under $\mu$, independent of the input given these statistics. Conversely $(T,G)$ are obtainable from the original output and a tie coin. Such coins may be private. Neither conversion changes the optimization with unlimited labels. In particular the $T_i$ are iid even for **each fixed input string**, and conditional on them the decision errors are independent Bernoulli variables of parameters $T_i$. The single-bit affinity is
$$
Z_W=\int\sqrt{(dW_0/d\mu)(dW_1/d\mu)}\,d\mu=\mathbb E b(T).
$$

### The law and its equality cases

Set $S=H(T)$, $F(v)=b(H^{-1}(v))$, $s_-=\operatorname{ess\,inf}S$, and $\bar s=\mathbb E S$. Choose $c\in[0,1]$ with
$$
\mathbb E\min(S,c)=\min(R,\bar s).
$$
Such a level exists by continuity. Use $c=1$ when $R\ge\bar s$. For unrestricted encoders with exact readback the limiting worst visibility is
$$
\boxed{\quad V_Q^{\rm public}(R,W;d)=A(R)^d,\qquad
A(R)=\mathbb E F(\min(S,c))
=\max_{0\le v(T)\le S,\ \mathbb E v(T)\le R}\mathbb E F(v(T)).\quad}
$$
The average is taken **before** the power. The separate memory and publication bounds are $F(R)^d$ and $Z_W^d$. In particular,

| Rate | Exact outcome |
|---|---|
| $0\le R\le s_-$ | $A(R)=F(R)$, publication is free |
| $s_-<R<\bar s$ | $A(R)<\min(F(R),Z_W)$, strict compounding |
| $\bar s\le R\le1$ | $A(R)=Z_W$, storage costs nothing further |

If the end regions touch, the formulas agree there. Thus when storage alone gives the tighter bound (including equality), it is free to publish **iff $T\ge H^{-1}(R)$ almost surely**. Equivalently $W$ is an output postprocessing of $\mathrm{BSC}(H^{-1}(R))$. Sufficiency follows by adding independent noise conditional on the sampled reliability and regenerating the output. Necessity for that postprocessing follows also because the posterior given the output is an average of posteriors in $[p,1-p]$ for $p=H^{-1}(R)$.

The minimum rule at **all** rates, or freeness whenever storage is strictly tighter, holds iff $T$ is almost surely constant. These channels are BSCs up to equivalent classical outputs, including the perfect and useless endpoints. For nonconstant $S$, strict concavity gives
$$
s_- < F^{-1}(Z_W)<\bar s.
$$
Thus there is a nonempty interval of strictly memory-limited rates that incur a further loss, and also an interval of strictly publication-limited rates that incur a further loss.

**Why the allocation is optimal in the scalar problem.** $F$ is continuous, increasing and strictly concave. For $0<t<1/2$ put $u=1-2t$. Then
$$
F'(H(t))=\frac{(\ln2)u}{\sqrt{1-u^2}\operatorname{atanh}u}.
$$
Its derivative in $u$ has the sign of $\operatorname{atanh}u-u>0$. Hence the slope strictly decreases with entropy. For $0<R<\bar s$, $0<c<1$ and $\lambda=F'(c)$ gives the pointwise maximizer $\min(S,c)$ of $F(v)-\lambda v$ over $[0,S]$. Integrate and use the budget. The endpoint cases follow by monotonicity. For $s_-<R<\bar s$, the allocation is nonconstant (there is positive mass below $R$ and its mean is $R$), and falls short of $S$ on a positive measure set. Strict Jensen and strict increase give both strict inequalities. Outside that interval a constant allocation or the entire available entropy is feasible. The formula is continuous in $R$ by continuity of the defining averages and strict increase of $\mathbb E\min(S,c)$ until saturation.

### Converse for arbitrary instruments

**Rows.** Write $w_f(x)$ for the square root of the probability of classical flag $f$ (including $y$) on basis input $x$. For continuous flags use densities against a common dominating measure, for example the uniform input mixture. Exact readback requires the conditional output states for all supported $x$ to be perfectly distinguishable within each flag, hence orthogonal in support. Thus $|\operatorname{supp}w_f|\le k$ almost everywhere. Extend by zero to the full cube. Let $D_d$ be the average translation by a weight-$d$ vector. The Kraus Cauchy–Schwarz bound from Section A, valid also without stabilizer structure, gives
$$
C\le N^{-1}\int\langle w_f,D_dw_f\rangle\,df,\qquad
\int\|w_f\|_2^2\,df=N.
$$
Merging flags down to the public output by Cauchy–Schwarz already gives $Z_W^d$ since product affinities multiply. For the stronger bound we use the public record to control many coordinate groups in the same row.

**Localize typical pairs of input and report.** Fix a finite partition of $[0,1/2]$ into intervals with upper endpoints $t_j$ and masses $\alpha_j$. Ignore null bins. For each flag let $I_j$ be its positions in bin $j$ and $m_j=|I_j|$. Delete an entry if any
$$
|m_j/n-\alpha_j|>n^{-1/4}
\quad\text{or}\quad
|\{i\in I_j:x_i\ne G_i\}|>m_jt_j+n^{3/4}.
$$
Conditional on each input, the first test fails with probability $o(1)$ by concentration of counts. Given the reliabilities the second fails with probability $o(1)$ by the mean bound $m_j t_j$ and variance at most $n/4$ per bin. Finitely many tests suffice. These statements concern the actual public marginal, regardless of the private refinements. The deleted integrated squared norm is $o(N)$, so by Cauchy–Schwarz and $\|D_d\|\le1$ the normalized quadratic form changes by $o(1)$.

**Bound the spectrum on an enlarged support.** For a nonzero remaining row enlarge its support to $K$ by all cube walks of length at most $d$. Then $|K|\le k(1+n)^d$ and each projection to $I_j$ lies within radius $m_jt_j+n^{3/4}+d$ of the decision string there. Let $A_1$ be normalized one-bit adjacency on the full cube. For *any* unit vector $a$ supported on $K$, put $X\sim |a|^2$ and
$$
v_j=\frac1{m_j}\sum_{i\in I_j} H(X_i\mid X_{-i}).
$$
For fixed bins all retained $m_j$ grow linearly. Conditioning and the chain rule give
$$
\sum_j (m_j/n)v_j\le H(X)/n\le R+o(1),\qquad
v_j\le H(X_{I_j})/m_j\le H(t_j)+o(1).
$$
The last inequality uses the ball bound $\sum_{i\le ma}\binom mi\le2^{mH(a)}$ for $a\le1/2$ (weight each term by $a^i(1-a)^{m-i}\ge2^{-mH(a)}$), and the full cube bound otherwise. All errors are uniform in the row and vector for this fixed partition.

Group the two ends of each one-bit edge. For coordinate $i$ the overlap of $|a|$ with its flip is the expectation of $b(\Pr(X_i=1\mid X_{-i}))$. Applying Jensen within each bin gives
$$
|\langle a,A_1 a\rangle|\le\sum_j(m_j/n)F(v_j).
$$
Consequently the compression $A_K$ of $A_1$ to $K$ has norm at most $A_{\rm bins}(R)+o(1)$, the scalar optimum for caps $H(t_j)$ of masses $\alpha_j$. Indeed any violating subsequence admits a converging subsequence of the finitely many $v_j\in[0,1]$ with a feasible limit. This step bounds the norm on **all** vectors of the enlargement, even though the original row lives only in the even sector.

For the truncated row $w$, all walks contributing to $\langle w,A_1^d w\rangle$ stay in $K$, so this equals $\langle w,A_K^d w\rangle$. With probability $(n)_d/n^d=1-O_d(1/n)$ the walk chooses distinct coordinates and its conditional kernel is $D_d$. The remaining contribution on nonnegative $w$ is nonnegative. Hence
$$
\frac{(n)_d}{n^d}\langle w,D_dw\rangle
\le \|A_K\|^d\|w\|^2.
$$
Sum over rows and take the upper limit at fixed bins. This walk argument is essential since a bound on one expectation by itself does not bound its higher moments.

Finally refine to mesh $\eta\to0$. Rounded caps exceed $S$ by at most the modulus of continuity $\omega_H(\eta)$. Clip each bin allocation back to $S$ pointwise. This keeps the budget and loses at most $\omega_F(\omega_H(\eta))$ in the scalar objective. Thus the upper limit is at most $A(R)^d$ for arbitrary reliability distributions.

### Achievability with exact publication

Take $0<R'<\min(R,\bar s)$ and solve the scalar problem at $R'$. Write $q=H^{-1}(c)$ and $a(t)=\min(t,q)$. Draw the reliabilities as above. Conditional on them use a private center string $C$ with independent crossovers $a(T_i)$ from $x$. Pass $C_i$ through a second independent flip of probability
$$
s(t)=\frac{t-a(t)}{1-2a(t)}
$$
to generate $G_i$ and then regenerate $y_i$. The second flip lies in $[0,1/2]$ and the composite crossover is exactly $t$. If using $a=t=1/2$ directly one may simply copy the center. This specifies **squared amplitudes**, without measuring the input.

Before enforcing the register size, the full flag overlap on a shift is $\prod_{i\in\operatorname{supp}s} b(a(T_i))$ conditional on the reliabilities, summing over the centers and subsequent outputs. The latter are postprocessings of the retained center, so their conditional probabilities sum to one. Averaging gives $A(R')^d$ for every edge.

For each center and reliability vector retain only inputs with
$$
-\log_2 \Pr(C\mid x,T^n)\le n(R'+\gamma),\qquad 0<\gamma<R-R'.
$$
Zero-probability entries are omitted. For fixed $C,T^n$ the likelihoods summed over the **whole** input cube equal one by the BSC symmetry. Thus at most $2^{n(R'+\gamma)}\le k$ inputs survive per row for large $n$. For each input the random information on the left is a sum of iid integrable terms with mean per position $\mathbb E H(a(T))=R'$. Its tail is $o(1)$ by the law of large numbers, uniformly since its distribution does not depend on $x$. By Cauchy–Schwarz the loss of overlap is $o(1)$ on every edge.

Map each retained input in a flag to a distinct register level with the square root of its original probability as amplitude. Restore every discarded probability in a separate singleton row with its original public value. Orthogonality inside each row and column normalization give a trace-preserving instrument with exact public POVM and perfect private readback. In a row read the requested disjoint swaps on matched levels and give fair signs elsewhere. Pairwise attenuation within those disjoint swaps can equalize to the common lower bound. Send $R'$ up to $\min(R,\bar s)$ and use continuity. When $R=0$ or $\bar s=0$, direct basis measurement and publication suffice for the zero limit.

### Examples and the stabilizer analogue

* **BSC$(\epsilon)$.** $T=\epsilon$ surely. The result is $b(\min(p,\epsilon))^d$.
* **BEC with erasure probability $e$.** $T=0$ on revealed positions and $1/2$ on erasures. For $e>0$ the result is
  $$
  V_Q^{\rm public}=e^d F(\min(1,R/e))^d.
  $$
  For $0<e<1$ and $0<R<e$ this is strictly below both $e^d$ and $F(R)^d$. Indeed $F(R/e)<1$ and $eF(R/e)<F(R)$ by strict concavity and $F(0)=0$. At $R=0$ the storage bound is already zero. For $e=0$ visibility is zero and for $e=1$ there is no penalty. In the question's notation $e=1-\epsilon$ if the BEC argument is the erasure probability. This confirms the proposed law in [VERDICTS.md, lines 15 and 179–183](../../obelisk-week-rundown-2026-12-16/verification/dec16-evening/VERDICTS.md#L179) with the strictness endpoints made explicit.
* **Two reliability levels.** Suppose $T$ is $1/10$ or $1/2$ with equal probabilities and the level is reported. Publication is free through $R=H(1/10)$. At $R=(H(1/10)+H(1/5))/2$ the optimal crossovers are $1/10$ and $1/5$. Pair visibility is $((3/5+4/5)/2)^2=49/100$, strictly below both separate bounds. Thus even a channel with no perfectly revealing outputs can incur a compound penalty.

There is also a simpler **stabilizer** law in the same BMS model,
$$
V_{\rm stab}^{\rm public}(R,W;d)=\min\{R,2\mathbb E T\}^d.
$$
For the upper bound refine as in A, including the hard decision. In a branch of affine dimension $h$ let $M$ count nonconstant input coordinates. They are unbiased, so $M/2\le\mathbb E[|x\oplus G|\mid\text{branch}]$. The error count $|x\oplus G|$ has unconditional binomial law with parameter $\mathbb E T$ by the representation above. Conditional Jensen gives $\mathbb E(M/n-2\mathbb E T)_+=o(1)$. Exact readback implies $h\le\log_2 k$. A weight-$d$ direction lies on the active positions and projects injectively to a word of weight at most $d$ on $h$ pivot coordinates. The number of such directions is at most $\min\{\binom Md,\sum_{j=0}^d\binom hj\}$. Divide by $\binom nd$ and average to get the claimed upper bound, using fixed $d$ and the bounded slope of $x^d$ on $[0,1]$.

For equality sample the reliabilities and mark independently with probabilities $2T_i$. Publish fair decisions on the marks and the true bit off them, then regenerate the public outputs. Keep a uniform subset of up to $\lfloor\log_2 k\rfloor+1$ marks coherently, measuring all other charges privately. Parity removes one bit when the subset is nonempty. The total marks are binomial with parameter $2\mathbb E T$, and every request inside the kept subset survives. Exchangeability and concentration give the formula. Thus the compound regime in B concerns unrestricted storage. The stabilizer benchmark has a minimum rule throughout.

## C. What the comparison with Zamora establishes

Source supplied locally as [Santiago Zamora, *Certification of non-stabilizerness in multi-qubit systems via worst-case random access codes*, arXiv:2611.26705, main.tex](/Users/will/.gemini/antigravity/brain/a65eb859-5c74-404d-b267-f29538b8ef87/scratch/arxiv_2611_26705/main.tex#L614), SHA-256 `7c015e4f2bc1c1ade27d96c1d7f0de9da91be7852a0b868c0d65cc89d62d1091`. The following are verbatim from this copy.

**End of the quantum benchmark, line 614**

> Whether this remains true for non-Pauli measurements is an open question, and our results suggest that measurements beyond the stabilizer formalism should be considered to obtain a larger separation.

**Discussion, line 623**

> Operationally, this means that by considering the full set of Pauli measurements, magic in the preparations yields at most a constant-factor advantage over stabilizer mixtures. Whether non-Pauli measurements are needed to obtain a larger separation requires further investigation.

The benchmark fixes $m$ qubits, dimension $d_Z=2^m$, and all $D_Z=4^m-1$ distinct nonidentity Pauli observables. For a classical string $x\in\{0,1\}^{D_Z}$, Alice chooses a state $\rho_x$. The bias is $\min_{x,j}(-1)^{x_j}\operatorname{Tr}(\rho_x P_j)$. Both optimized biases scale as $2^{-3m/2}$ and the stated asymptotic ratio bound is $\sqrt{\pi/(2a_*)}\simeq1.85$ for $a_*\simeq0.4583$.

**Algebra check.** The finite ratio display immediately before the asymptotic bound has $D_Z$ where division of the paper's own inequalities requires $\sqrt{D_Z}$. Specifically,
$$
\frac{1/(D_Z\mu_{d_Z})}{\sqrt{a_*/[D_Z(d_Z-a_*)]}}
=\frac{\sqrt{d_Z-a_*}}{\sqrt{a_*}\sqrt{D_Z}\,\mu_{d_Z}}.
$$
Using $\mu_{d_Z}\sim\sqrt{2/(\pi d_Z)}$ recovers the quoted asymptotic constant. The full-family qualification matters. The paper's earlier calibrated anticommuting examples (lines 380–419) already compare $1/\sqrt{n}$ and $1/n$ biases for the specified families under their existence assumptions.

| Feature | Zamora's full-family comparison | Public-record problem |
|---|---|---|
| Input and freedom | One freely chosen preparation for each classical string of independent signs | One linear instrument acting on an unknown quantum input, including superpositions |
| Message | An $m$-qubit state | Register plus unlimited classical flags, including a compulsory public output |
| Constraint | Mixed stabilizer preparations versus arbitrary states | Stabilizer storage operations versus arbitrary operations, with a converse also covering conditional stabilizer Choi mixtures |
| Question | Guess one input bit with a fixed Pauli observable | Reproduce a coherent transition after storage, with arbitrary flag-dependent binary readers |
| Menu | All nonidentity Paulis, including incompatible tests | Commuting pair translations in the plain frame, with only $n-1$ independent generators |
| Extra obligations | No prescribed public channel or private basis recovery | Product publication on every basis input and exact readback for the constructions |
| Quantity and limit | Worst signed bit bias, growing message dimension and complete Pauli family | Visibility on all states, tested by balanced relative signs, growing charge count and vanishing noise |

In particular, the target translations themselves are Pauli $X$ strings in gap coordinates. The reader may use non-Pauli measurements, but even the unlimited-register quantum construction can use plain Pauli translation readers after a non-stabilizer filter. Commuting translation eigenvalues obey product relations, so they cannot carry every assignment of independent RAC signs. A Choi representation also imposes a fixed reference marginal and ties all inputs to one instrument. The unbounded advantage in A is for **storage operations under a specified public channel**. It neither contradicts the complete-Pauli bound nor resolves the open non-Pauli preparation question.

## Reproduction and scope

Run in this directory with Python 3.9 or later and no third-party packages.

~~~sh
python3 verify.py > verify.txt
python3 verify.py 8 1/5
~~~

The default run solves all six LPs by rational simplex with Bland's pivot rule. It uses unnormalized histogram columns of mass $2^h$ and objective $2^h P_B$, then converts the solution to mixture probabilities. The optional arguments solve one size at any rational crossover in $[0,1/2]$. The output notation `2o^5` means five odd doubletons and `1e^8` means eight even singletons.

[verify.py](verify.py) enumerates each multiset in sorted order, checks uniqueness and the independent count $[z^n]\prod_{t=1}^n(1-z^t)^{-2}$, checks every dual inequality by clearing denominators and checks the general moment price as well. It rebuilds positive primal columns by direct products, verifies positivity, normalization, all histogram entries, complementary slackness and exact objective equality. Only decimal display uses floating point. The eight-position witness check follows [public_check.py](../../obelisk-v7/research/v7/record-future/public_check.py). The BMS example checks the degradation and overlap arithmetic. The limit proofs and the reduction from instruments are written mathematics. The finite checks do not constitute a formal proof of those steps.

The entropy and public-affinity arguments follow Rates.md. The supplied December verification credits Samorodnitsky (2008, Theorems 1.2 and 1.4) and Kiukas, McNulty and Pellonpää (2022, Proposition 1) for the separate bounds and proposes the erasure case and reliability allocation. The proof here includes the joint converse and exact construction. No priority claim or independent literature survey is intended.
