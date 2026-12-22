# Higher-order relational information and reliable predictive acquisition

Independent mathematical investigation • 15 November 2026

**Verdict.** The endpoint-restricted interaction hierarchy exists, is nonnegative, and extends uniquely and continuously to every finite-alphabet law, including exact parity laws. It is a specialization of information-projection theory, not a consequence of the cone metric. Reliable economical discovery is also possible, but only under additional, explicit statistical and instrument assumptions. An ordered address system alone cannot guarantee observability, predictive relevance, affordable conditioning, or detection before a deadline.

The strongest constructive result below recovers **all** predictive locations in a sparse, noisy, bounded-context pooled experiment, with a finite error guarantee and an explicit cost. A separate lower bound shows when no policy can meet the requested errors. Neither result identifies statistical order with physical departure, Fourier order, memory depth, or time.

This report uses the investigation brief as its scope and the supplied `obelisk_invariants_report.md` and `obelisk_verify.py` as research evidence. No historical repository material was accessed. No source input, canon, L2, L3, or V definition was changed. The mathematical quantities introduced below are analytical objects within declared models, not proposed canonical measurements.

## A. Corrections to the earlier report

### A1. Normalization endpoints: Theorem 4(a)

If $n:\mathbb R\to[-1,1]$ is strictly increasing and $n(0)=0$, then

$$

-1<n(x)<1\quad\text{for every finite }x.

$$

Indeed, $n(x)=1$ contradicts strict increase at any larger argument; the negative endpoint is analogous. Thus, when $n$ and $L2\in(0,1]$ vary, the attainable readings for a fixed finite gap difference are **$(0,1)$, $\{0\}$, and $(-1,0)$** according as the difference is positive, zero, or negative. Every interior value is attainable, for example by an appropriately scaled tanh normalizer with $L2=1$. The sign statement survives. With a fixed normalizer and positive difference, varying L2 gives $(0,n(\Delta G)]$, which is a different assertion.

### A2. Additivity on the attainable domain: Theorem 4(d)

Let $A\subseteq[0,\infty)$ be the attainable gap values, and let $\mathcal T\subseteq A^3$ contain the **permitted successive triples**. The exact condition is

$$

n(z-x)=n(y-x)+n(z-y),\qquad (x,y,z)\in\mathcal T.

$$

It is not automatically Cauchy's equation on all of $\mathbb R$, or even on all pairs of attainable differences. If every triple in an interval $A=[0,M]$, $M>0$, is permitted, monotonicity and this identity imply

$$

n(u)=ku\quad (|u|\le M),\qquad k>0.

$$

Proof: triples $(0,x,x+y)$ give restricted positive additivity; reversed triples give oddness; rational subdivision and monotonicity give linearity. Because the original $n$ is globally strictly increasing and bounded, **$kM<1$**, not merely $kM\le1$. Every $0<k<1/M$ permits strictly increasing bounded tails outside this interval. If all triples of an unbounded interval are permitted, nonzero additive $n$ cannot remain bounded.

Sparse attainable sets do not imply linearity. On $A=\{0,1,3\}$, set $n(1)=0.1,n(2)=0.25,n(3)=0.35$, use odd values on the negative differences, and extend monotonically to a bounded function on $\mathbb R$. All triples in $A^3$ satisfy the displayed condition, but the values are not proportional to their arguments. Restrictions on the temporal transitions weaken the conclusion further. The earlier report's unqualified “only additive choice” is therefore too strong.

### A3. Atomic angular endpoints: Theorem 5 and C2

Replace closed or open arcs by half-open arcs, consistently modulo $2\pi$:

$$

A_{\alpha,\phi}=[\phi-\alpha,\phi+\alpha).

$$

An antipodal pair then contributes exactly one atom to every half-circle, including orientations whose endpoints are atoms. Closed arcs can count both endpoint atoms; open arcs can count neither. The supplied script uses strict inequalities and random orientations, which almost surely avoid precisely this boundary problem. It does not establish the all-orientations atomic assertion.

For a Fourier coefficient normalized as $\widehat f(k)=(2\pi)^{-1}\int f(\phi)e^{-ik\phi}d\phi$ and measure coefficient $\widehat\mu(k)=\int e^{-ik\theta}d\mu$, the arc multiplier is $\alpha/\pi$ at zero and $\sin(k\alpha)/(\pi k)$ otherwise. The earlier factors $2\alpha$ and $2\sin(k\alpha)/k$ use an **unnormalized output transform**. Either convention is valid if stated. The zero set is unchanged. Exact pointwise atomic null spaces are proved in D3 below.

### A4. Trace versus complete-state remainder: Theorem 3

Write complete state as $X_t=(C_t,T_t,R_t)$, with $T_t$ the designated historical trace and $R_t$ any other hidden component. If past and future configurations are conditionally independent given $X_t$, then

$$

I(C_{<t};T_t,R_t\mid C_t)\ge I(C_{<t};C_{>t}\mid C_t).

$$

The bound is on the **whole remainder**. It applies to trace alone only if $(C_t,T_t)$ is already predictively sufficient for the target. The original theorem's proof bounds its $R_t$, defined there as every nonconfiguration component; its brief and assessment cards overstate this as a trace-only conclusion. A static hidden parameter can carry the required information while designated trace is constant. Markov configuration dynamics also do not make configuration complete for every other possible target.

Observer information $\mathcal H_{\mathrm{obs},t}$ is a sigma-field generated by acquired records. It is neither the system's trace nor automatically its complete state.

### A5. Scale-density argument: Section 8, candidate 2

The earlier outline alternates between $\omega(\alpha/\beta)$ and $\omega(d/r)$ without changing the function: these arguments are $1-d/r$ and (d/r), respectively. They require a reparameterization, which reverses monotonicity.

Here is a precise conditional statement. On the canonical cell domain $D$, let $M$ be a **countably additive**, locally finite, nonnegative Borel measure, absolutely continuous with respect to volume, rotation invariant, with continuous density away from the apex. Suppose

$$

M(\eta_\lambda E)=\lambda^pM(E),\quad0<\lambda\le1.

$$

Then, writing $u=d/r\in[0,1)$,

$$

dM=r^{p-3}\omega(u)\,dV,

$$

with $\omega\ge0$. Conversely this density has the stated covariance. This follows by substituting $r\mapsto\lambda r,d\mapsto\lambda d$, with volume scaling by $\lambda^3$. Both $u$ and $1-u$ are dimensionless; changing between them changes $\omega$. Finite additivity alone is insufficient for the Radon–Nikodym step.

Since $h=1-r+ru$, $dV=r^2\,dr\,du\,d\theta$, and $0<r\le1$,

$$

M(D)=2\pi\int_0^1r^{p-1}dr\int_0^1\omega(u)du.

$$

A nonzero such measure has finite total mass exactly when $p>0$ and $\omega\in L^1(0,1)$. Continuity on $[0,1)$ alone does not ensure integrability near 1. Nonnegativity implies set-inclusion monotonicity. Increasing $\omega$ implies increasing density with departure **at fixed radius**, but not arbitrary comparisons across radii, and establishes no compatibility semantics. This is a conditional measure theorem, not an identification with G or L3.

### A6. Shell construction: Proposition 8(a), plus C4

For finite $g(c)\ge0$, the supplied shell

$$

C\cup\{1\le r\le\sqrt{1+g(c)/\pi},\ 0\le h\le1\}

$$

has excess volume (g(c)). Its intersection with C is null. **That volume calculation is correct** under the sole measurable-superset requirement. The union is connected through the base circle, but for positive g its interior is disconnected and it is not convex. It does not establish confinement to the cell envelope or containment of a separate expressed configuration set. Such requirements cannot be presumed or silently dropped. A connected convex alternative under the same unrestricted ambient-domain assumption is $S(c)=a(c)C$, $a(c)=(1+3g(c)/\pi)^{1/3}$; its gap is exactly (g(c)). Neither construction chooses a canonical drawing rule.

C4 has two additional slips. A **full** dilation by $1+c$ gives gap $\pi(c+c^2+c^3/3)$; the reported $\pi(c+c^2)$ belongs to the dilated cone **truncated at $h=1$**. Also, using the report's own $\Delta G=G(t')-G(t)$, the transition X→Y has **negative** L3 under its dilation rule and **positive** L3 under its union rule when the ring volume is sufficiently small. Its printed signs are reversed. The existence of opposite signs survives.

### A7. Gauge domain: F4

The norm $N(x,y,h)=\sqrt{x^2+y^2}+|h|$ is defined on all $\mathbb R^3$. Its full unit ball is a double cone; C is its upper half. For canonical cells $0\le h<1, 1-h\le r\le1$,

$$

d=N-1=\sqrt2\operatorname{dist}(P,C).

$$

The perpendicular foot lies on the sloping generator for this restricted domain. The formula is not true for arbitrary exterior points: at $r=2,h=0$, the distance is 1, whereas $(N-1)/\sqrt2=1/\sqrt2$.

On the **entire upper half-space**, $\{N\le1+c,h\ge0\}=(1+c)C$. Within the cell domain, $\{d\le c\}$ is only the intersection of that dilation with the exterior cell shell and envelope; it is not the full dilation. The dual norm is $N^*=\max(r,|h|)$; its full ball is the symmetric cylinder. The canonical envelope is its restricted upper portion.

### A8. Conditioning and access: Section 9

Write interval entropy as $H_{[i,j]}$, reserving S for the enclosing geometric region. A query reading ([l,r]) supplies no automatic observation of $U_{(r,n]}$. Estimating

$$

I(Y;U_{[l,r]}\mid U_{(r,n]})

$$

from ordinary data generally requires joint records of **Y, the interval, and the upper context**, including any necessary variables toward the apex. It also requires enough repetitions to estimate that functional. An entropy or mutual-information value is not the return value of an ordinary sensor. Sections C and E specify two distinct access models; their bounds must not be interchanged.

The old noiseless one-cell proposition remains a conditional oracle result. It supplies no noisy sample bound, no multiple-cell recovery theorem, and no predictive guarantee for an arbitrary Y. Its proposed universal support-count lower bounds also require a realizable class of supports and a bounded-information response alphabet.

## B. Endpoint-restricted hierarchy, including zeros

All logarithms below are natural; divide by $\log2$ for bits. Let an addressed interval have $m=j-i+1\ge2$ variables, relabeled $1,\ldots,m$, on a fixed finite Cartesian alphabet $\Omega$. Set $A=U_1,B=U_m,M=U_{2:m-1}$. Empty M is allowed.

### B1. Construction and theorem

For $q=1,\ldots,m$, define the downward-closed collection

$$

\mathcal A_q=\{J\subseteq[m]:\{1,m\}\not\subseteq J\}
\ \cup\ \{J\subseteq[m]:\{1,m\}\subseteq J, |J|\le q\}.

$$

Thus q=1 admits every interaction that does not jointly contain the endpoints, even if it involves $m-1$ variables. It is not an independence-of-all-variables baseline.

Let $V_q$ be the span of all functions depending only on $u_J$, $J\in\mathcal A_q$, including constants. On counting measure set

$$

\mathcal E_q=\{r_f(u)=\exp(f(u))/Z_f:f\in V_q\},\qquad
Z_f=\sum_{u\in\Omega}\exp(f(u)).

$$

Define the moment fiber and its maximum-entropy element by

$$

\mathcal L_q(p)=\{r\ge0:\sum_ur(u)=1, r_J=p_J\ (J\in\mathcal A_q)\},
\qquad p_q=\arg\max_{r\in\mathcal L_q(p)}H(r).

$$

The constraints are every cell indicator of every admitted marginal; any basis with the same span gives the same answer. Redundant parameters do not affect the law.

**Theorem B.** For every finite-alphabet p, including laws with zeros:

1. Each $p_q$ exists and is unique; $p_q\in\overline{\mathcal E_q}$, where closure is ordinary coordinatewise/total-variation closure.
2. $p_q=\arg\min_{r\in\overline{\mathcal E_q}}D(p\|r)$. The direction is **p in the first argument**. For strictly positive p, $p_q\in\mathcal E_q$.
3. $p_m=p$, and

$$

   p_1(a,m',b)=\begin{cases}p(a,m')p(b,m')/p(m'),&p(m')>0,\\0,&p(m')=0.\end{cases}

$$

4. Setting $\kappa_q(i,j)=D(p_q\|p_{q-1})$,

$$

   \boxed{I(A;B\mid M)=\sum_{q=2}^{m}\kappa_q(i,j)},\qquad
   \kappa_q=H(p_{q-1})-H(p_q)\ge0.

$$

5. For any sequence $p^{(v)}\to p$ on this fixed alphabet, $p_q^{(v)}\to p_q$ and $\kappa_q(p^{(v)})\to\kappa_q(p)$. Positive regularization is therefore independent of its path.

### B2. Proof: projection and telescoping

The moment fiber is nonempty (it contains p), compact and convex. Entropy is continuous and strictly concave, so its maximizer exists and is unique.

We first prove a finite-space projection lemma, including boundary faces. For a linear family $\mathcal L=\{r:Er[f]=t\}$, let $r^*$ maximize entropy and let F be the union of supports of its feasible laws. Then $r^*>0$ on F. Otherwise mixing it with a feasible law positive at a missing coordinate yields an entropy gain of order $-\epsilon\log\epsilon$, dominating all finite first-order losses. The first-order stationarity condition on the affine fiber restricted to F gives

$$

\log r^*(u)=a+\lambda\cdot f(u),\quad u\in F.

$$

Every feasible r is supported on F and matches those moments. Consequently

$$

-\sum r\log r^*=H(r^*),\qquad
D(r\|r^*)=H(r^*)-H(r).\tag{B.1}

$$

To establish membership in the exponential closure without assuming boundary multipliers on all coordinates, mix the target moment with that of uniform measure: $t_\epsilon=(1-\epsilon)t+\epsilon E_{\mathrm{unif}}f$. Its entropy maximizer $r_\epsilon^*$ is positive and is in the interior exponential family by the same stationarity argument. For any feasible r, $(1-\epsilon)r+\epsilon\mathrm{unif}$ is feasible at $t_\epsilon$. Any subsequential limit of $r_\epsilon^*$ is feasible at t and, by entropy continuity and this comparison, maximizes entropy there. Uniqueness gives $r_\epsilon^*\to r^*$. Thus $r^*$ is in the exponential closure.

For any interior exponential law s, moment matching gives

$$

D(p\|s)=D(p\|r^*)+D(r^*\|s).\tag{B.2}

$$

Taking an interior sequence converging to a closure law s extends this equality, with infinite divergences permitted. On a finite alphabet, $D(r\|s_v)\to D(r\|s)$ for fixed r and coordinatewise $s_v\to s$, including a divergent limit when s vanishes on its support. This proves the unique KL minimizer statement; equality requires $s=r^*$.

Apply (B.1) to $\mathcal L_{q-1}(p)$. Both p and $p_q$ lie in it, giving

$$

D(p\|p_{q-1})=H(p_{q-1})-H(p),\quad
D(p_q\|p_{q-1})=H(p_{q-1})-H(p_q).

$$

These are finite because supports of feasible laws are contained in the maximizing support. Summing the second identity telescopes to $H(p_1)-H(p)$.

Finally, $\mathcal L_1$ fixes p(A,M) and p(B,M). Conditional subadditivity gives

$$

H(A,M,B)\le H(A,M)+H(B,M)-H(M),

$$

with equality exactly at conditional independence on every positive-probability M fiber. Its maximizer is the displayed $p_1$, and direct substitution gives

$$

D(p\|p_1)=\sum p(a,m',b)\log\frac{p(a,b\mid m')}{p(a\mid m')p(b\mid m')}=I(A;B\mid M).

$$

This proves statements 1–4 without a positivity assumption on p.

### B3. Proof: arbitrary regularization paths

We need more than lower semicontinuity of KL. The entropy maximizer in a finite moment fiber is continuous in its attainable moment vector. Here is a direct argument.

The moment image of the simplex is a finite polytope P. Fix t in P and a feasible r at t. Triangulate P with t as a vertex, by subdividing its faces if necessary. Because there are finitely many simplices, every sufficiently nearby $t_v\in P$ lies in a simplex containing t. Its barycentric coefficient on t tends to one. Choose one feasible distribution over each other vertex of the triangulation, and lift this barycentric combination using r over t. This constructs feasible $r_v\to r$ with moment $t_v$.

Now let $r_v^*$ be the entropy maximizers at $t_v$. Any convergent subsequence has a feasible limit at t. Comparing $H(r_v^*)\ge H(r_v)$ for a lift of the maximizer at t shows that the limit is that unique maximizer. Compactness gives convergence of the full sequence. Apply this to each q. The entropy-difference formula in Theorem B then proves convergence of every increment. No general assertion of joint KL continuity at zeros is needed.

This result is restricted to a fixed finite alphabet and a fixed family. Changing the alphabet, constraints, or base measure during regularization is a different problem.

### B4. Exactly which orders can occur

With every variable having at least two possible values, the possible nontrivial endpoint-spanning orders are exactly $2,\ldots,m$. There is no order 1, and no subset can contain more than m variables. Each permitted order can occur alone.

Proof by construction: take independent reference signs $x_k\in\{-1,1\}$. For a subset $J\supseteq\{1,m\}$ with $|J|=q$, put

$$

p_\eta(x)=2^{-m}\left(1+\eta\prod_{k\in J}x_k\right),\quad0<|\eta|\le1.

$$

Every marginal not containing J is uniform. All constraints through level $q-1$ are therefore uniform, so their maximum-entropy law is uniform. For $|\eta|<1$, $\log p_\eta$ is a constant plus $\operatorname{atanh}(\eta)\prod_{k\in J}x_k$, hence $p_\eta\in\mathcal E_q$. At $|\eta|=1$, it is in its closure. Thus only $\kappa_q$ is positive, equal to

$$

\tfrac{1+\eta}{2}\log(1+\eta)+\tfrac{1-\eta}{2}\log(1-\eta).

$$

At pure parity this is $\log2$. For alphabets larger than binary, choose bounded, mean-zero contrasts under a positive product law and replace the product of signs with their product; sufficiently small nonzero $\eta$ gives a positive construction. Singleton-alphabet variables cannot contribute an interaction: if either endpoint is deterministic all increments vanish; otherwise the largest effective order is the number of nontrivial variables. Particular laws can have many additional zeros. A positive increment means that the added constraints improve the projection, not that a unique physical q-body mechanism has been identified.

### B5. Dependence on family and resolution

Uniqueness is **relative to the specified hierarchy**. Replacing sufficient-statistic spans or ordering the added interactions differently generally changes the allocation. A change of basis within the same span does not. The global all-order hierarchy with an independent-product baseline decomposes total correlation, not this conditional endpoint quantity. A hierarchy allowing all endpoint interactions at its first step would put everything there. These are different questions, not ambiguities in Theorem B.

| Operation | What is preserved | What can change |
|---|---|---|
| Marginalize variables outside ([i,j]) | Every $p_q,\kappa_q$, because the interval marginal is unchanged | Nothing for that fixed address; conditioning on the outside would be a new functional |
| Add independent sampled interior variables | Existing increments at their old orders; new orders zero | Sample count and instrument cost |
| General lattice refinement | No universal numerical invariance | Conditioning can raise or lower total $\kappa$, and change its order allocation |
| Subsampling inside an interval | No universal monotonicity | A mediator's removal can create endpoint dependence; a parity participant's removal can erase it |
| Merge consecutive variables into blocks | Total block $\kappa$ equals the sum of original $\kappa$ over the endpoint rectangle | The order-resolved pieces do not obey this blocking rule |

For refinement, let B=A with A fair, then insert M=A: endpoint information drops from $\log2$ to zero. Conversely, for independent fair A,B, inserting M=A XOR B raises it from zero to $\log2$. For blocking, a four-variable parity law has a pure order-4 endpoint term; grouping variables into two vector blocks makes their mutual information an order-2 block term. For subsampling, marginalizing any participant of pure parity destroys the relation. These exact examples rule out a resolution-invariant interpretation of q.

Physical departure $d=c_j-c_i$ fixes no sampled count without a lattice convention. On a uniform lattice of spacing $\Delta c$, $m=1+d/\Delta c$; this identity does not identify physical distance with statistical order.

### B6. Relation to established work; estimation warning

Amari's hierarchy uses nested exponential/mixture structures and KL Pythagorean decompositions. The present choice of spans makes the conditional-independence fiber its baseline; this is an endpoint-restricted specialization, proved above rather than inferred by analogy. General finite-space closure projections already have a rigorous theory. No priority claim is made for this specialization. See [Amari (2001), §§III–IV](https://people.csail.mit.edu/jrennie/trg/papers/amari-ig-hierarchy-01.pdf) and [Csiszár–Shields, §3](https://www.renyi.hu/~csiszar/Publications/Information_Theory_and_Statistics:_A_Tutorial.pdf).

The cell decomposition of total correlation and Gaussian partial correlations is aligned with D-vine representations. A scalar conditional mutual information is much less than a conditional pair distribution, and in non-Gaussian settings a pair copula can depend on conditioning values. A simplified vine assumption is additional. See [Bedford–Cooke's publication record](https://pureportal.strath.ac.uk/en/publications/vines-a-new-graphical-model-for-dependent-random-variables/).

The hierarchy is a **law-level result, not an efficient estimator**. Its baseline fixes two $(m-1))-variable marginals. Computing all projections can still require exponentially many constraints/cells. With (D=|\Omega|$, ordinary histogram estimation obeys the elementary bound

$$

P(\operatorname{TV}(\widehat p,p)>\epsilon)\le 2^{D+1}e^{-2n\epsilon^2}.

$$

Proof: TV is the maximum discrepancy over subsets of the D symbols; apply Bernoulli Hoeffding and a union bound. Thus $n\ge[(D+1)\log2+\log(1/\delta)]/(2\epsilon^2)$ suffices. If $\epsilon\le1-1/D$, continuity of the four marginal entropies gives CMI error at most $4[h_2(\epsilon)+\epsilon\log(D-1)]$. This is a conservative sufficient bound, not a minimax claim. Hierarchy estimates can instead optimize their extrema over the multinomial confidence set; continuity guarantees eventual identification of a fixed nonzero margin, but gives no dimension-free economical guarantee. An exact-zero versus arbitrarily small-positive decision cannot have a uniform finite sample guarantee.

## C. Relevance to a future response and accessible context

Fix horizon H, target $Y=Y_{t+H}$, and observer sigma-field $\mathcal H=\mathcal H_{\mathrm{obs},t}$. Query q has an observation kernel $K_q(do\mid X_t,\mathcal H)$. Its ex ante incremental information is $J(q)=I(Y;O_q\mid\mathcal H)$; after a particular history h, the relevant value uses the conditional law given h. Query selection itself is measurable from the prior observation history and private randomization.

Under unrestricted Bayes prediction and logarithmic loss, the expected optimal-risk improvement is exactly J. Under squared loss it is an expected reduction of conditional variance; under 0–1 loss it is a reduction of Bayes classification error. Those losses are not interchangeable. For example, a binary Y whose posterior moves from 0.8 to either 0.7 or 0.9, with equal probabilities, has positive information gain but unchanged optimal 0–1 error, 0.2.

If an observation is already determined by $\mathcal H$, its incremental J is zero. Conversely, synergy can make unconditional relevance zero and conditional relevance positive. None of these predictive quantities proves causal influence; interventions or a defensible causal model would be additional.

### C1. Upper-conditioning theorem and its limits

The chain rule is

$$

I(Y;U_{[l,r]}\mid U_{(r,n]})
=\sum_{b=l}^r I(Y;U_b\mid U_{(b,n]}).

$$

It concerns one joint law; it does not specify which records a sensor can acquire. In the required example $Y=U_1\oplus U_4$ with independent fair endpoints and irrelevant independent $U_2,U_3$,

$$

I(Y;U_1,U_2)=0,\qquad
I(Y;U_1,U_2\mid U_3,U_4)=\log2.

$$

Even unlimited repeated samples of $U_1,U_2,Y$ cannot reveal the unavailable conditional relationship with U4 in an unrestricted model class.

Let B denote the interval vector and let the upper context be Z=(T,R), with T an accessible bounded context. The exact discrepancy is

$$

I(Y;B\mid T,R)-I(Y;B\mid T)
=I(Y;R\mid B,T)-I(Y;R\mid T).\tag{C.1}

$$

Thus **joint sufficiency** $(Y,B)\perp R\mid T$ is a sufficient condition for replacement by T. So are the two individual independences making the right side zero. Mere $Y\perp R\mid T$ is insufficient, since conditioning on B can introduce dependence. If both terms on the right are at most $\epsilon$, the absolute discrepancy is at most $\epsilon$.

For an order-b chain along the boundary, the block $T=U_{r+1:r+b}$ separates lower and remote upper boundary variables. To include Y in that separation requires an assumption about **the augmented law containing Y**, for example a generative model where $(B,Y)$ has no remote-upper parents after T. Finite Markov order of U alone is insufficient: the XOR example has independent U, yet Y directly uses the remote U4. A finite-dimensional predictive state can summarize unbounded history; it need not be a bounded window. [Littman–Sutton–Singh (2001)](https://papers.neurips.cc/paper_files/paper/2001/file/1e4d36177d71bbb3558e43af9577d70e-Paper.pdf) supplies the predictive-state context, not a free bounded-memory assumption.

If a bounded context has b finite-alphabet variables, its per-record acquisition, synchronization, precision and storage must be charged. Having a b-variable context also does not eliminate its potentially large joint alphabet or the cost of learning sufficiency.

### C2. Observational nonidentifiability

Two models are indistinguishable for a query family if all their history-conditioned observation kernels agree under every permissible query. Induction on an adaptive transcript proves that every policy then has the same transcript distribution under both models. No adaptive ingenuity repairs this failure.

For example, full parity and an independent fair-bit law have identical proper-subset marginals. An instrument restricted to fresh independent samples of proper subsets cannot distinguish them. The restriction to **fresh replicates** matters: separately reading all coordinates of the same retained specimen could assemble a full joint observation and would be a stronger experiment.

More generally, if a generic experiment simulates each organized query by a parameter-independent kernel, with identical costs and timing, it simulates every adaptive policy. This is the operational comparison underlying [Blackwell (1953)](https://doi.org/10.1214/aoms/1177729032). No geometry-specific advantage follows in that comparison.

## D. Statistical reliability: angular structure and predictive orientation

### D1. A finite-sample structural test

Let $\theta_1,\ldots,\theta_n$ be iid from $\mu$, $m_k=E e^{ik\theta}$, and choose weights **before looking at these data** with $w_k\ge0$, $W=\sum_{k\ge1}w_k<\infty$, $W>0$. Define

$$

T_w=\sum_{k\ge1}w_k|m_k|^2,\quad
h(x,y)=\sum_{k\ge1}w_k\cos k(x-y).

$$

Rotating the sample changes only the phases of $m_k$, so T is rotation invariant. The raw statistic is biased:

$$

E\sum_kw_k|\widehat m_k|^2=T_w+(W-T_w)/n.

$$

For $n\ge2$, its unbiased version is

$$

\widehat T_U=\frac1{n(n-1)}\sum_{a\ne b}h(\theta_a,\theta_b)
=\sum_kw_k\frac{n|\widehat m_k|^2-1}{n-1}.

$$

It can be negative although its population target is nonnegative. Let $g(x)=Eh(x,\theta)$, $\zeta_1=\operatorname{Var}g(\theta)$, and $\zeta_2=\operatorname{Var}h(\theta,\theta')-2\zeta_1$. Hoeffding decomposition gives

$$

\operatorname{Var}\widehat T_U=\frac{4\zeta_1}{n}+\frac{2\zeta_2}{n(n-1)}.

$$

Under continuous uniformity, $\zeta_1=0$ and the exact variance is $\sum_kw_k^2/[n(n-1)]$.

For a fully explicit conservative finite-sample test, put $a_n=\lfloor n/2\rfloor$. Since $|h|\le W$, the pairing argument for bounded U-statistics gives

$$

P(\widehat T_U-T_w\ge t),\ P(\widehat T_U-T_w\le-t)
\le \exp[-a_nt^2/(2W^2)].

$$

To see this, average over all permutations of disjoint sample pairs and apply the exponential-moment bound to each independent-pair mean; Jensen's inequality transfers it to the U-statistic. Consequently reject uniformity when

$$

\widehat T_U>W\sqrt{2\log(1/\alpha)/a_n}.

$$

Type I error is at most $\alpha$. Power is at least $1-\beta$ whenever

$$

T_w>W\sqrt{2/a_n}\,[\sqrt{\log(1/\alpha)}+\sqrt{\log(1/\beta)}].

$$

This sufficient bound sacrifices the favorable null degeneracy. Exact null simulation with a valid Monte Carlo rank p-value, or sharper degenerate-U bounds, can be substantially more powerful. Simulation must include the actual rounding/noise kernel. Continuous-uniform calibration is not automatically valid for discretized angles.

The population null space is exactly $m_k=0$ for every positively weighted k. All strictly positive weights give an omnibus population discrepancy, because Fourier coefficients determine a probability measure. A finite harmonic set misses alternatives such as $(1+\epsilon\cos L\theta)/(2\pi)$ for an unweighted L. Tiny weights can make even detectable fixed alternatives expensive at finite n.

### D2. Circular tests and broader symmetry

Rayleigh uses the first harmonic. It is not a consistent omnibus test against first-harmonic-zero alternatives, such as an equal antipodal mixture. Testing after $\theta\mapsto q\theta$ targets the qth harmonic, but loses other harmonics; choosing q after inspection requires calibration.

For the modified Hermans–Rasson statistic discussed by Landler et al., let $d_c(x)\in[0,\pi]$ be circular distance from zero. Its pair kernel can be written

$$

h_{HR}(x)=\pi/2-d_c(x)-c(|\sin x|-2/\pi),\quad c=2.895.

$$

Direct Fourier expansion gives weights $4/(\pi k^2)$ for odd k and $4c/[\pi(k^2-1)]$ for even k. They are all positive and summable. Thus this version has no nonuniform population null space, including multimodal and higher-harmonic alternatives. This says consistency for fixed alternatives, not uniformly high finite-sample power. The original HR construction and modified implementations must be distinguished. The cited study compares power across specified alternatives; it does not establish universal dominance. [Landler–Ruxton–Malkemper (2019)](https://link.springer.com/article/10.1186/s12898-019-0246-8); [Hermans–Rasson (1985), publication record](https://doi.org/10.1093/biomet/72.3.698).

Uniformity differs from symmetry. q-fold rotational symmetry means $m_k=0$ whenever q does not divide k; it allows large harmonics at multiples of q. A discrepancy using positive weights only on nonmultiples tests this broader null, but its null variance is not the uniform-null variance. The bounded-U threshold above still applies when its population discrepancy is zero. Reflection about a declared axis $\phi_0$ instead requires every $\operatorname{Im}(e^{-ik\phi_0}m_k)=0$. An unknown axis is a nuisance parameter requiring an appropriate composite-null procedure. None of these functionals is Shannon entropy.

### D3. Exact aperture null space, with atoms

Let q≥2 be an integer and $A_q\nu(\phi)=\nu([\phi,\phi+2\pi/q))$ for a finite signed measure $\nu$. Then

$$

\boxed{A_q\nu\equiv0\quad\Longleftrightarrow\quad
\nu(\mathbb S^1)=0\text{ and }R_{2\pi/q}\nu=\nu.}

$$

Proof: Fourier transformation in $\phi$ has a nonzero zero-mode multiplier and vanishes at precisely the nonzero multiples of q. A zero output therefore forces zero total mass and all Fourier coefficients outside qℤ to vanish, which is equivalent to q-fold invariance by uniqueness of measure Fourier transforms. Conversely, q-fold invariance makes the masses of the q translated half-open arcs equal. They partition the circle exactly, even with atoms, so each mass is $\nu(\mathbb S^1)/q=0$. This also upgrades the Fourier a.e. conclusion to exact pointwise equality.

Thus uniform measure and the uniform measure on q equally spaced atoms produce the same count $1/q$ at every orientation. Smoothly, densities $(1+\epsilon\cos q\theta)/(2\pi)$ and uniformity are indistinguishable by that aperture. A single fixed-orientation count loses still more. Multiple rational apertures with denominators $q_1,\ldots,q_a$ still lose harmonics at multiples of their least common multiple. An irrational fractional aperture is injective on finite signed measures, but its Fourier inverse is unbounded and finite precision destroys uniformly stable recovery without regularity assumptions.

If the actual count-noise law depends only on this aperture mass, adaptive scans cannot distinguish measures in the null space. Knowing only the mean would not establish this if other features of the response law also varied. Fourier order k is an angular frequency; it is unrelated to the subset size q in Theorem B despite the conventional reuse of letters.

### D4. Predictive orientation: two valid selection procedures

Declare a finite orientation grid $\Phi$, $|\Phi|=L$, query kernels $K_\phi$, a baseline predictor $f_0$, candidate predictors $f_\phi$, and a loss $\ell\in[0,1]$. Predictors must be fixed before their evaluation sample, for example trained on an earlier independent sample. A labeled episode yields

$$

D_\phi=\ell(Y,f_0(\mathcal H))-\ell(Y,f_\phi(\mathcal H,O_\phi))\in[-1,1],\quad
\Delta_\phi=ED_\phi.

$$

A positive $\Delta_\phi$ certifies predictive improvement over this baseline. It equals improvement over optimal baseline risk only if $f_0$ is Bayes optimal (or an approximation bound is supplied). Estimating a bad baseline and beating it does not prove that its information was insufficient.

**Procedure 1: discovery and independent validation.** Select any $\widehat\phi$ using discovery data, then freeze the chosen predictor. On $n_v$ fresh validation episodes reject $\Delta_{\widehat\phi}\le0$ if

$$

\overline D_{\widehat\phi}>\sqrt{2\log(1/\alpha)/n_v}.

$$

Conditioning on discovery, Hoeffding gives Type I error at most $\alpha$, without a validation factor L. If the selected population gain is at least $\Delta>0$, validation miss probability is at most $\beta_v$ when

$$

n_v\ge\frac{2}{\Delta^2}
\left(\sqrt{\log(1/\alpha)}+\sqrt{\log(1/\beta_v)}\right)^2.\tag{D.1}

$$

Selection can still miss every useful direction. For example, if the best grid gain is at least $2\Delta$, empirical maximization selects a gain at least $\Delta$ with probability $1-\beta_d$ when each direction has $n_d\ge8\Delta^{-2}\log(2L/\beta_d)$ discovery evaluations. The total miss bound is $\beta_d+\beta_v$. If one record does not supply every $O_\phi$, those evaluations cost L separate measurements per repetition, not one.

**Procedure 2: simultaneous and anytime inference.** With fixed per-direction sample size n, the bands

$$

\Delta_\phi\in\overline D_\phi\pm\sqrt{2\log(2L/\alpha)/n}

$$

hold for all grid directions with probability at least $1-\alpha$, by a union bound. Choose and report any positive lower bound after inspecting all of them. For adaptive repeated sampling, suppose each newly selected direction yields a fresh bounded score with constant conditional mean $\Delta_\phi$. With $n$ now the number of observations of that direction, set

$$

r_{\phi,n}=\sqrt{\frac2n\log\frac{2L\pi^2n^2}{6\alpha}}.

$$

Applying Hoeffding at the nth draw of each direction and allocating $6\alpha/(L\pi^2n^2)$ proves simultaneous coverage for **all directions and all n**. Stop whenever a lower bound is positive. This simple confidence sequence pays $\log n$; sharper mixture/stitching constructions can reduce that time cost. The stopping guarantee requires the conditional-mean assumption, not merely identically named sensors. [Howard et al. (2021), version 6](https://arxiv.org/html/1810.08240v6) gives the broader theory.

Split validation avoids a direction multiplicity penalty on its held-out test but uses data for selection and can miss the signal during discovery. Uniform inference uses all eligible evaluation data and allows continued selection but pays for the grid; sequential allocation can focus later data on promising directions. Neither dominates uniformly. A fixed rotation-invariant omnibus statistic does not pay an orientation-scan penalty. Data-dependent weights, harmonics, bandwidths or apertures create their own selection problem.

A continuum of orientations requires additional structure. If $\Delta_\phi$ is L₀-Lipschitz in circular distance and the grid covering radius is $\eta$, its best gain is at most $L_0\eta$ below the continuum optimum. Without a regularity assumption, an arbitrarily narrow informative direction defeats any fixed finite grid. A uniquely identifiable orientation also needs a separation margin: gain certification alone does not identify a unique maximizer.

Finite sensor noise is part of $K_\phi$. Additive independent circular noise multiplies $m_k$ by its own kth coefficient, possibly erasing a harmonic. Precision bias $e$ in estimated gain must be subtracted from confidence lower bounds; it cannot be treated as additional sample size.

## E. A consequential-discovery theorem with explicit instruments

### E1. The stable pooled predictive experiment

There are N ordered candidate locations and an unknown fixed set $A_*\subseteq[N]$ of size at most s. A location may represent a predeclared boundary observation, local relational witness, or orientation-grid candidate. It does **not** automatically represent every possible higher-order subset. Assume $N=2^h$, padding with known inactive locations otherwise.

Each query chooses a contiguous interval B. It acquires one **fresh labeled episode** $(C,O_B,Y)$, where C is an accessible b-variable context. Let $\chi(C)$ be a known binary function. The experiment is:

$$

Y\sim\mathrm{Bernoulli}(1/2),\quad C\perp Y,

$$

$$

O_B=\begin{cases}
Y\oplus\chi(C)\oplus E,&B\cap A_*\ne\varnothing,\\
F,&B\cap A_*=\varnothing,
\end{cases}

$$

where $P(E=1)=1/2-\gamma$, $F\sim\mathrm{Bernoulli}(1/2)$, and fresh noise is independent of Y,C. Here $0<\gamma<1/2$ is a known lower signal margin; taking equality makes all formulas explicit. The target Y is generated from a latent state bit at the prescribed horizon, not by the observer's action. Episodes are independent and completed labels are available for discovery. Current-episode prediction later uses $(C,O_B)$, without its future label.

The kernel returns **bits and context, not an information functional**. A physical realization is a gated bus: persistent activity flags in X determine whether the selected interval couples the latent future bit into the readout; otherwise the readout is independent noise. The gate is part of the stipulated instrument, not inferred from geometry. Its hardware, calibration and internal access costs must be included. It can be unrealistic for a particular system; the theorem is conditional on its availability.

The Bayes baseline given C has 0–1 risk $1/2$. The fixed candidate predictor $\widehat Y=O_B\oplus\chi(C)$ has risk $1/2-\gamma$ for an active pool, and $1/2$ otherwise. Thus the predictive gain is exactly $\gamma\mathbf1\{B\cap A_*\ne\varnothing\}$. Its conditional information is $\log2-h_2(1/2-\gamma)$ for an active pool. If $\chi(C)$ is fair and unobserved, unconditional $I(Y;O_B)=0$ even for active pools. The context is operationally indispensable.

Score $V_B=\mathbf1\{O_B\oplus\chi(C)=Y\}$ is Bernoulli with mean $1/2$ or $1/2+\gamma$. This is a noisy **predictive** pool test. An observation can be useful without estimating a joint distribution or computing a hierarchy projection.

A prewired local parity transducer can similarly make its readout depend on q constituents whose proper-subset observations have no predictive information. Its inputs and processing are charged to the kernel cost. This illustrates how higher-order features can be queried; it does not assume an economical universal detector of unknown parities.

### E2. Full support recovery

Define the deterministic cap

$$

Q_s(N)=\min\left\{2N-1,\ 1+2\sum_{d=0}^{h-1}\min(2^d,s)\right\},\quad Q_0(N)=1.

$$

For $s\ge1$, this is $O(s[1+\log(N/s)])$. Fix error budget $\delta_d$ and use

$$

m_d=\left\lceil\frac2{\gamma^2}\log\frac{Q_s(N)}{\delta_d}\right\rceil
\tag{E.1}

$$

fresh episodes for every tested pool. Declare it active if its mean score exceeds $1/2+\gamma/2$.

**Algorithm.** Test the root interval. Discard a negative node. Report a positive singleton. For every other positive node, test **both** children and recurse. If the number of queries would exceed $Q_s(N)$, abort with no certification. Also abort if more than s singleton locations would be reported. The cap handles error paths; it is not assumed that the error-free combinatorial bound holds after a false positive.

**Theorem E.** With probability at least $1-\delta_d$, the algorithm reports exactly $A_*$, uses at most $Q_s(N)m_d$ labeled episodes, and certifies that each reported location has 0–1 predictive gain $\gamma$ in this experiment. Its procedure-level probability of any false location and its probability of missing any location are each at most $\delta_d$.

**Proof.** Each fresh test, conditional on the whole preceding adaptive history and on the selected B, has misclassification probability at most $e^{-m_d\gamma^2/2}\le\delta_d/Q_s(N)$, by Hoeffding. A union bound over at most $Q_s(N)$ tests controls the probability of any error. On the no-error event, the positive nodes at depth d are disjoint intervals each containing an active leaf; there are at most $\min(2^d,s)$. Testing their two children gives exactly the displayed cap. Every active leaf is reached, and no inactive leaf is reported. Thus the cap is not reached prematurely on the no-error event. This proves full support recovery, not merely the first active index.

For one active location known to exist, follow one positive branch and infer its sibling when appropriate: h binary decisions suffice. If existence is unknown, add a root test. A monotone prefix search by itself finds only the first active index; recovering the rest requires the full tree or another proved enumeration procedure.

The model's calibrated signal premise already proves usefulness after exact recovery. If independent empirical confirmation is required and s is positive, validate each reported predictor with new episodes and (D.1), allocating false-positive probability $\alpha_v/s$ and miss probability $\beta_v/s$ per predictor. Then all reported active predictors validate with failure probability at most $\delta_d+\beta_v$; any false validation occurs with probability at most $\alpha_v$ (and false locations are already controlled by $\delta_d$). Taking $\delta_d\le\min(\alpha/2,\beta/2)$, $\alpha_v\le\alpha/2$, $\beta_v\le\beta/2$ meets separate overall tolerances. Validation is an additional cost, not a reuse of discovery evidence.

The combinatorial mechanism is standard binary splitting; the contribution here is the explicit predictive kernel, context charge, error-path cap and validation accounting. This is not a novelty claim over [the group-testing literature](https://arxiv.org/abs/1902.06002v2).

### E3. What ordinary raw-window access changes

An alternative kernel returns one raw joint vector $(Y,U_{[l,r]},T)$. Its cost scales with the recorded width and context, and its predictive functional may require high-dimensional estimation. It does **not** satisfy E1 merely because information is nonnegative. XOR can make every singleton uninformative while a pair is informative, defeating the active-singleton OR model. Opposing physical responses can also cancel in a pooled sensor even when the sum of information weights is nonnegative.

One can nevertheless complete the old **ideal-oracle** combinatorial argument for multiple cell weights. Suppose a query explicitly returns whether a triangle $\{(i,j):i,j\in I,i<j\}$ or an ordered interval rectangle $I\times J$ has positive $\sum\kappa(i,j)$. Split a triangular node into its two half-triangles and their cross rectangle; split a rectangle along a longer side until it is a single cell. Every node has at most three children and every path has length at most $2\lceil\log_2 n\rceil$. With s active cells, at most s positive nodes occur at each level. Hence at most

$$

1+6s\lceil\log_2 n\rceil

$$

oracle tests suffice, capped also by the finite tree size. Nonnegative sums guarantee no active cell is pruned. This proves full enumeration, including multiple cells, **for that oracle**. A noisy functional oracle with error at most $\kappa_{\min}/3$ per query can be calibrated by a union bound if every nonzero cell is at least $\kappa_{\min}$. Raw samples do not provide such an oracle for free. These cell weights also need not matter to Y.

### E4. Resource accounting and break-even conditions

For a query B with m repetitions, use a declared accounting function, for example

$$

\mathsf C(B,m,b,\varepsilon)=c_{\rm setup}(B)
+m[c_{\rm sensor}(B,\varepsilon)+c_{\rm context}(b,\varepsilon)
+c_{\rm label}(H)+c_{\rm process}(B,b,\varepsilon)]
+c_{\rm memory}(B,m,b,\varepsilon).

$$

Here $\varepsilon$ is measurement precision. Monetary, energy and memory units require explicit weights if combined into a scalar; latency remains a separate feasibility constraint. Pool-formation work, synchronization, decoding, repeated calibration, holding specimens and obtaining future labels belong in these terms. A context shared within one episode can be paid once only if the instrument actually provides shared simultaneous measurements; E1 used fresh episodes.

Streaming Bernoulli scores require one count per current node, $O(\log m_d)$ bits, a depth-first stack $O(h)$ addresses, and $O(s\log N)$ output bits. The raw context must still be acquired and decoded each time. The instrument may internally access many variables despite its one-bit readout. Unknown-context training and unknown predictor training are separate costs; E1 assumes them known.

Under constant total per-episode pool cost $c_P$, singleton cost $c_1$, adaptive overhead $C_{\rm adapt}$, and validation cost $C_{\rm val}$, a conservative comparison is

$$

C_A=Q_s(N)m_dc_P+C_{\rm adapt}+C_{\rm val},
\quad C_I=Nm_Ic_1+C_{\rm val},

$$

$$

m_I=\left\lceil2\gamma^{-2}\log(N/\delta_d)\right\rceil.

$$

Adaptive pooling beats this predetermined individual procedure exactly when

$$

Q_s(N)m_dc_P+C_{\rm adapt}<Nm_Ic_1.\tag{E.2}

$$

For any specified predetermined pooled design $\mathcal B$ with calibrated repetition counts $m_B$, replace the right side by $\sum_{B\in\mathcal B}\mathsf C(B,m_B,b,\varepsilon)$. There is no universal advantage over every nonadaptive pooled design.

**Numerical example.** N=1024, s=4, $\gamma=0.2$, $\delta_d=0.025$ give $Q_s=71$, $m_d=398$, and $m_I=532$: 28,258 versus 544,768 episodes before validation. With negligible adaptive overhead, pooling wins if $c_P/c_1<19.28$. Large context cost can make both expensive, even when their ratio favors pooling. Width-dependent dilution of $\gamma_B$ must also enter the repetition count; a shrinking margin can erase all savings.

For a predetermined design restricted to **interval** pools, even the noiseless one-active-location problem needs at least $(N-1)/2$ distinct intervals: each interval's membership pattern has at most two transitions along the ordered positions, whereas all N locations must have different membership vectors, hence every adjacent pair needs a transition. Noise and repetition cannot separate identical vectors. Arbitrary subset pools escape this restriction and can encode one active index in $\lceil\log_2N\rceil$ noiseless tests. The gain over predetermined interrogation therefore depends on its admissible pool shapes.

Full joint reconstruction is another comparator, not a required preprocessing step. For an unconstrained D-symbol snapshot distribution, the histogram bound in B6 gives a sufficient sample count $m_R=[(D+1)\log2+\log(1/\delta_R)]/(2\epsilon^2)$, rounded upward, at snapshot cost $c_{\rm snap}$. Explicit storage of the full table costs D cells. Against that particular reconstruction method, the break-even condition is

$$

C_A<m_Rc_{\rm snap}+C_{\rm reconstruction}.

$$

The estimation accuracy $\epsilon$ must actually suffice for the intended predictive decision, using a signal margin and entropy/risk continuity. This is not a universal lower bound for every structured reconstruction method. Sparse Gaussian or otherwise parametric laws may be learned far more cheaply. A fair strongest comparator also predicts directly from snapshots without reconstructing the full law.

## F. Transient signals, deadlines and necessary information

### F1. Observation regimes and time definitions

In the stable regime, the same joint law produces independent labeled episodes. In the transient regime, the observation kernel may change over time and a feature is informative only during $[t_0,t_0+\tau_{\rm sig}]$. Specify the sampling times $t_a$, concurrent channels, per-query duration, and rate $\lambda(t)$. Independent parallel observations can accumulate information without extending elapsed duration; correlated replicates cannot simply be counted as independent.

Let $\tau_{\rm acq}$ include collection, label availability, processing and certification latency. Let $\tau_{\rm act}$ be action delay and $t_{\rm dead}$ the latest useful action time for the target $Y_{t+H}$. The relevant requirement is

$$

t_{\rm decision}+\tau_{\rm act}<t_{\rm dead},

$$

with signal-bearing observations collected while their kernel is informative. Neither $\tau_{\rm sig}<\tau_{\rm acq}$ nor its converse settles feasibility. A captured signal can be processed after it vanishes if its record still predicts the target and the deadline permits. A signal can persist indefinitely yet reveal no distinguishable information through the available instrument.

Crucially, the label for an observation at t predicting $Y_{t+H}$ is not normally available before t+H. One cannot validate that same prediction using its outcome and then claim to have acted before it. Live transient acquisition needs earlier completed comparable episodes, a previously established predictive model, available independent labeled units, or an explicit delay allowance. This is a real additional assumption in transferring E1 to a live signal.

### F2. Finite-transcript impossibility theorem

Let $P_0^\pi,P_1^\pi$ be transcript laws under two candidate systems and any permissible adaptive policy $\pi$, up to a fixed deadline. Include observations, context, instrument noise, labels when available, and the policy's choices. By the chain rule for relative entropy,

$$

D(P_1^\pi\|P_0^\pi)
=E_1\sum_{a\le T}D\bigl(P_1(O_a\mid\mathcal F_{a-1},q_a)
\|P_0(O_a\mid\mathcal F_{a-1},q_a)\bigr).\tag{F.1}

$$

The choice kernels cancel because the policy uses the same rule under both models. A bounded deadline makes this a finite chain rule; stopping can be represented by padding with deterministic no-observation symbols. For unbounded stopping, additional integrability/limit conditions are needed.

If a decision event E has false-positive probability at most $\alpha$ and miss probability at most $\beta$, with $\alpha+\beta<1$, data processing to $\mathbf1_E$ gives the necessary condition

$$

\boxed{D(P_1^\pi\|P_0^\pi)\ge
\operatorname{kl}(1-\beta,\alpha).}\tag{F.2}

$$

Also,

$$

\alpha+\beta\ge1-\operatorname{TV}(P_1^\pi,P_0^\pi)
\ge1-\sqrt{D(P_1^\pi\|P_0^\pi)/2}.\tag{F.3}

$$

Proof: E separates the two distributions by at least $1-\alpha-\beta$; apply the definition of total variation and Pinsker. These inequalities apply to orientation selection and validation too: every sample contributing information must occur in the transcript. Related adaptive change-of-measure bounds are established in [Kaufmann–Cappé–Garivier (2016), Lemma 1](https://jmlr.csail.mit.edu/papers/volume17/kaufman16a/kaufman16a.pdf).

If every available informative observation contributes at most d nats and there are at most $\Lambda=\int_{t_0}^{t_0+\tau_{\rm sig}}\lambda(t)dt$ such observations, then total KL is at most $\Lambda d$, assuming no extra informative side channels. This supplies a necessary sample-rate/lifetime condition. It is not sufficient: identifiability, an achievable test, context, labels and deadlines remain necessary.

For a realizable family of M possible supports and transcript information $I(A_*;\mathcal F_T)$, Fano gives

$$

I(A_*;\mathcal F_T)\ge(1-\delta)\log M-\log2

$$

for average support-recovery error at most $\delta$ under a uniform prior. A binary pool output supplies at most $\log2$ conditional nats per episode if its context and label are themselves support-independent. No such universal binary-output bound applies to an ideal real-valued information oracle, an unrestricted vector snapshot, or a support class not shown to be realizable.

### F3. Two explicit transient polarity examples

**Detectable brief signature.** Let latent Z∈{0,1} be equally likely, and let the future target be Y=Z. For a short interval $\tau_{\rm sig}=1$ ms, independent sensors output $\theta\in\{0,\pi\}$. Under Z=0, $P(\theta=0)=1/2$; under Z=1, it is 0.9. Outside the interval, all sensor laws coincide. The model relating Z to the future Y is assumed calibrated beforehand.

Take 38 independent parallel observations during the 1 ms and decide Z=1 when the fraction at zero exceeds 0.7. Each conditional error is at most

$$

\exp[-2(38)(0.2)^2]<0.05.

$$

The predicted Y has average error below 0.05, compared with prior-only error 0.5. If processing requires 5 ms and action another 1 ms, this still succeeds for a target/action deadline 20 ms away, despite signal lifetime being shorter than acquisition-plus-processing latency. The captured record remains consequential. If the deadline instead precedes processing completion, the same statistical detection is too late.

The null here is the specified two-atom symmetric sensor law, not continuous angular uniformity. A continuous version can use two disjoint narrow arcs with identical within-arc distributions; the same bit test and errors apply.

**Undetectable signature at the available rate.** Keep the same setup but use $P_1(\theta=0)=0.51$, $P_0(\theta=0)=0.5$. Suppose the lifetime and observation rate permit only ten independent observations and there are no other informative channels. Then

$$

D(P_1^{10}\|P_0^{10})
=10[0.51\log1.02+0.49\log0.98]
\approx0.00200013.

$$

Equation (F.3) forces $\alpha+\beta\ge0.968376$. The requested $\alpha=\beta=0.05$ is impossible, whatever the decision rule. Making the unobserved signal persistent would not help if the total observation budget remained ten. A kernel identical under both states gives zero KL and impossibility even with unlimited duration.

### F4. Fixed-window, sequential and parallel methods

| Method | Valid guarantee and advantage | Additional cost or limitation |
|---|---|---|
| Predeclared fixed window | Finite-sample threshold, simple sample budget | Unknown onset can dilute the feature; searching many windows needs calibration |
| Classical CUSUM/change detection | Controls a specified false-alarm criterion and delay under its model | Average run length is not a global probability of ever making a false alarm; persistent-change results do not automatically cover transient changes |
| Anytime-valid test/confidence sequence | Valid at data-dependent stopping times | Requires conditional null bounds; does not manufacture power or validate a drifting estimand |
| Parallel or cross-sectional observations | Can gather many informative records during a short lifetime | Needs independent or correctly modeled dependence, hardware capacity and aggregate cost |
| Independent post-selection validation | Separates discovery from evidence of predictive gain | Extra samples and labels must arrive before the decision deadline; drift can invalidate transfer |

For a concrete anytime-valid change test, specify likelihood ratios $L_{k,t}$ for a change beginning at k, using the actual predictable query kernels. Under the null each $L_{k,t}$, set to 1 before k, is a nonnegative martingale. Choose nonnegative prior weights $\pi_k$ summing to one. Then

$$

E_t=\sum_{k\ge1}\pi_kL_{k,t}

$$

is a nonnegative null martingale, and stopping when $E_t\ge1/\alpha$ controls the probability of ever rejecting under the null by $\alpha$. To model transience, mix over declared start/end pairs, freezing each likelihood ratio after its interval. A true component with log evidence at least $\log(1/(\alpha\pi_k))$ forces the mixture to cross; this exhibits the cost of unknown onset without asserting universal power. Harmonic or orientation alternatives can be included in a predeclared mixture with their own weights.

Classical sequential-detection results use different false-alarm criteria and assumptions; [Veeravalli–Banerjee](https://arxiv.org/abs/1210.5552) reviews these distinctions. The original Lai information-bound paper is bibliographically located below, but its full text was not needed for the self-contained finite-deadline proof.

For nonstationary predictive scores, the simple constant-mean confidence sequence in D4 is not automatically valid for the **current** gain. Bounded martingale concentration can estimate the average conditional mean over the collected observations. To infer current gain requires a drift budget: if each evaluation mean differs from current gain by at most $\rho$, subtract $\rho$ from the lower bound. No bounded drift assumption follows from the address geometry.

## G. Required comparison models and negative conclusions

1. **Sparse Gaussian process.** Let $U_{k+1}=aU_k+\sqrt{1-a^2}Z_k$, $|a|<1$, in stationary unit variance, with independent standard Gaussian innovations. Then adjacent cells have $\kappa(k,k+1)=-\tfrac12\log(1-a^2)$, and every more distant cell has zero conditional information by the Markov property. For any nonsingular Gaussian interval, $\kappa(i,j)=-\tfrac12\log(1-\rho_{ij\cdot M}^2)$. This is a continuous comparison model outside Theorem B's finite-alphabet hypothesis. Pairwise Gaussian log densities do not require a finite-alphabet higher-order hierarchy; quantization changes the model and may create log-linear interactions. If $Y=U_{n+1}$, the last state is predictively sufficient. If Y is independent noise, the same boundary geometry and dependence have zero future relevance.

2. **Pure finite-alphabet parity.** The laws in B4 have every lower-order marginal equal to a product and all endpoint information at the chosen order. At $|\eta|=1$ they have exact support zeros. If proper-subset snapshots are the only permitted observations, independence and full parity are observationally indistinguishable. If Y is the parity of observed independent input bits, the informative observation is their joint vector; each proper subset has zero information about Y.

3. **Strong pairwise dependence irrelevant to Y.** Let $U_2=U_1\oplus E$, with U1 fair and $E\sim\mathrm{Bernoulli}(\epsilon)$, and let Y be independent of every boundary variable. Then $\kappa(1,2)=\log2-h_2(\epsilon)$ can approach one bit, while every permitted boundary observation has J=0. Ranking large $\kappa$ is not a future-relevance theorem.

4. **Identical present configuration, different memory-conditioned futures.** Let complete state be $X_t=(C_t,T_t)$, $C_{t+1}=C_t+T_t$, $T_{t+1}=T_t$, where trace records a past sign ±1. States $(0,+1)$ and $(0,-1)$ have the same configuration and any configuration-only G, but opposite next configurations. An observer ignorant of trace faces uncertainty; an observer who has acquired it does not. Renaming an arbitrary static parameter “trace” is unnecessary for this example; its initial sign can explicitly be written by an earlier event.

5. **Detectable transient polarity.** F3's parallel 38-sensor example satisfies a finite-sample 5%/5% guarantee and improves prediction of a declared future target after a 1 ms signal.

6. **Undetectable transient signature.** F3's ten weak observations have insufficient total KL for those same errors. No rotation scan or adaptive policy changes that information bound when all available channels have the stipulated laws.

7. **Full snapshot with no acquisition advantage.** Suppose a snapshot at cost c supplies the complete state variables needed to generate every query response, with their joint law and timing preserved, and any query also costs at least c. Acquire one fresh snapshot per query episode and simulate the adaptive response by its parameter-independent kernel. The snapshot policy exactly reproduces every transcript at no higher acquisition cost, and may additionally evaluate many candidates from a single snapshot. This proves no acquisition advantage; differing computation/storage costs can still matter. Merely claiming “snapshot of U” is insufficient if the query can access additional hidden variables absent from that snapshot.

8. **Constrained access with genuine savings.** E1's bounded-context, constant-cost interval gate and E2's sparse support model give the explicit reduction in E4. Predetermined interval tests require linearly many distinct pools even in the one-active case. The same saving is available to any generic ordered system with that gate; the cone's angle is not its cause.

These examples also show why no single combined theorem follows by putting the hierarchy, Fourier test, predictive scores and group testing on the same diagram. They describe different experiments. Their assumptions must be jointly verified before their conclusions can be used together.

## H. Optional configuration-only structural connection

No information interpretation of canonical G, L3, L2 or V is established here. A candidate configuration-only statistic requires a declared map $c\mapsto p_c$, or $c\mapsto E(c)$, and a declared functional. If a conditional law instead depends on hidden trace $p_{c,t}$, a functional $F(p_{c,t})$ descends to configuration alone **if and only if it is constant over every set of admissible traces at fixed c**. Necessity is immediate from being a function of c; sufficiency defines that function unambiguously.

This criterion applies to a weighted information profile, remaining predictive entropy or symmetry defect, but does not choose any one of them. The scale-density theorem in A5 is a separate conditional result about a measure. It neither supplies the needed configuration map nor gives compatibility meaning to its weights. Rescaling an arbitrary quantity to a desired range cannot provide either missing argument.

## I. Verification, research coverage and status

### I1. Exact and numerical boundary checks

The supplied verification script was inspected as evidence. Its random angular orientations miss the endpoint issue; its printed checks do not cover the global normalization endpoint or attainable-domain additivity claims. The following new checks were run using deterministic finite-state enumeration and iterative marginal fitting, independently of the supplied script:

| Check | Result |
|---|---|
| Four binary variables, pure endpoint-spanning order 2, with zero support | Increments $(\log2,0,0)$ |
| Same, order 3 | $(0,\log2,0)$ |
| Same, order 4 | $(0,0,\log2)$ |
| All four variables identical, so interior determines endpoints | $(0,0,0)$ despite strong marginal endpoint dependence |
| Nonuniform positive regularization of parity, $\epsilon=0.1,0.01,0.001,0.0001$ | Highest increment $0.501637,0.662466,0.688928,0.692610$, approaching $\log2$; lower increments approach zero |
| Every one of 256 supports on eight locations | Full tree recovers every support; exact worst counts by s=0…8 are 1,7,11,13,15,15,15,15,15, within the stated caps |
| q-fold atomic apertures q=2,3,4, including endpoints | Exactly one atom in every tested half-open fundamental arc |
| Weak transient | Total KL 0.002000133; error-sum lower bound 0.968376169 |
| Resource arithmetic | Q=71; 398 repetitions per adaptive pool; 532 per individual test |

Floating-point residuals around $4\times10^{-16}$ in entropy differences are numerical error, not negative theoretical increments. These checks support implementation and boundary arithmetic; the proofs establish the general results. One regularization path was checked numerically; independence of **every** path is proved in B3.

### I2. Sources and access limits

Research was conducted on 15 November 2026, targeting primary papers on hierarchical projections, vines, comparison of experiments, predictive state, circular tests, group testing and time-uniform/adaptive inference. This is a focused mathematical investigation, not an exhaustive novelty review. Queries included “Amari 2001 information geometry hierarchy probability distributions,” “Bedford Cooke vines partial correlation,” “Blackwell equivalent comparisons experiments,” “Hermans Rasson Fourier coefficients,” “predictive representations state,” “time uniform confidence sequences,” and “quickest change detection information bounds.”

Direct arXiv and Semantic Scholar API calls failed in this environment and were not treated as empty searches. Accessible arXiv pages and primary author/publisher copies were used instead. An Emergent Mind public record for the confidence-sequence paper was inspected as a discovery cross-check; its generated summaries were not used as proof evidence. Some publisher pages and a vine PDF link were unavailable. Version metadata and document headers were not always consistent, so version-specific links are retained and no latest-version or comprehensive-priority claim is made.

| Work | Role and read depth |
|---|---|
| [Amari, 2001, Information Geometry on Hierarchy of Probability Distributions](https://people.csail.mit.edu/jrennie/trg/papers/amari-ig-hierarchy-01.pdf), IEEE TIT 47, 1701–1711, DOI 10.1109/18.930911 | Primary full-text PDF, relevant hierarchical sections inspected; established projection framework |
| [Csiszár–Shields, 2004, Information Theory and Statistics: A Tutorial](https://www.renyi.hu/~csiszar/Publications/Information_Theory_and_Statistics:_A_Tutorial.pdf), §3 | Authors' full-text exposition; finite-space closure and Pythagorean statements checked |
| [Csiszár–Matúš, Closures of exponential families](https://arxiv.org/abs/math/0503653) | Abstract/metadata only; broader closure context, not needed for the finite proof |
| [Bedford–Cooke, 2002, Vines](https://pureportal.strath.ac.uk/en/publications/vines-a-new-graphical-model-for-dependent-random-variables/), DOI 10.1214/aos/1031689016 | Institutional publication record and indexed paper excerpts; full PDF link failed on direct access; no new result rests on uninspected vine details |
| [Blackwell, 1953, Equivalent Comparisons of Experiments](https://doi.org/10.1214/aoms/1177729032), Annals of Mathematical Statistics 24, 265–272 | Bibliographic record checked; publisher full text unavailable; simulation direction proved directly in C2 |
| [Littman–Sutton–Singh, 2001, Predictive Representations of State](https://papers.neurips.cc/paper_files/paper/2001/file/1e4d36177d71bbb3558e43af9577d70e-Paper.pdf) | Primary conference paper, representation and memory distinction inspected |
| [Hermans–Rasson, 1985, A new Sobolev test for uniformity on the circle](https://doi.org/10.1093/biomet/72.3.698) | Publisher metadata; original full text inaccessible |
| [Landler–Ruxton–Malkemper, 2019](https://link.springer.com/article/10.1186/s12898-019-0246-8) | Primary simulation study, full HTML methods/statistic inspected; Fourier weights in D2 derived directly from that displayed kernel |
| [Howard–Ramdas–McAuliffe–Sekhon, 2021](https://arxiv.org/html/1810.08240v6) | Primary full-text v6; confidence-sequence definition and mixture/stitching sections inspected |
| [Aldridge–Johnson–Scarlett, Group Testing: An Information Theory Perspective, v2](https://arxiv.org/abs/1902.06002v2) | Authors' monograph; binary-splitting sections inspected; version-page and PDF-date mismatch noted, not treated as a new publication date |
| [Kaufmann–Cappé–Garivier, 2016](https://jmlr.csail.mit.edu/papers/volume17/kaufman16a/kaufman16a.pdf) | Primary JMLR paper; adaptive change-of-measure Lemma 1 inspected |
| [Veeravalli–Banerjee, Quickest Change Detection](https://arxiv.org/abs/1210.5552) | Authors' survey; false-alarm criteria and delay sections inspected; used for comparison, not a substitute for the finite proof |
| [Lai, 1998, Information bounds and quick detection of parameter changes in stochastic systems](https://profiles.stanford.edu/tse-lai?tab=bio), IEEE TIT 44, 2917–2929 | Author publication record located; full-text theorem not relied upon |

### I3. Status of the conclusions

| Classification | Result |
|---|---|
| Established information theory/statistics | Chain rules; maximum-entropy projection geometry; experiment simulation; bounded-loss concentration; Fourier convolution; group testing; adaptive KL bounds |
| Exact coordinate specialization | Endpoint-restricted hierarchy and its interval addresses; conditional-information cell sums |
| Fully proved conditional models here | Finite-alphabet zero-support/continuity theorem; explicit noisy predictive pool recovery; conservative uniform/sequential tests; finite-deadline KL obstruction; aperture null space with half-open atomic conventions |
| Potential research contribution, priority unestablished | A unified cost/deadline analysis for a **specified real instrument** and target, with audited context and validation costs |
| Not proved and not inferred | Generic economical recovery of arbitrary higher-order laws; bounded hidden memory; a physical pooling channel from setpoints; causal influence; any information identity for L3/L2/V |

The least additional structure supporting an actual advantage is an identifiable predictive model at a specified horizon, accessible sufficient context (possibly empty), sparse or otherwise compressible candidate structure, a noncancelling economical pooled observation kernel with a detectable margin, and enough statistically valid data before a declared decision deadline. The ordered boundary provides useful addresses and interval queries. It does not supply these conditions.

## J. One most promising next theorem

**Cost- and deadline-optimal support recovery for a calibrated predictive interval instrument.** Keep E1's actual bit-valued observations and accessible context, but allow a known interval-dependent signal $\gamma_B\in(0,1/2)$, a known per-repetition resource cost $c_B$, setup/processing times, b-variable context costs, and explicit label delays. The active set is fixed over a declared interval, has size at most s, and no independent side channel reveals it. Fresh eligible episodes are conditionally independent; their null score law is Bernoulli(1/2), their hit law is Bernoulli$(1/2+\gamma_B)$. Pools are contiguous intervals. The future-prediction link and context decoder are calibrated in advance. Measurement bias is either zero or bounded and smaller than the testing margin. Fix $\alpha,\beta$, the action deadline, and the number of parallel channels.

The next theorem should characterize, up to logarithmic factors, the **minimum resource budget permitting full support recovery plus predictive certification before that deadline**, with a constructive adaptive policy and a matched lower bound. A necessary starting family of constraints, for every alternative support $A'\ne A$, is

$$

\sum_B E_A[N_B]D(P_A^B\|P_{A'}^B)
\ge\operatorname{kl}(1-\delta,\delta),

$$

for a $\delta$-correct support procedure. Minimize $\sum_Bc_BE_A[N_B]$ subject to these information constraints and the actual scheduling/label-delay constraints. The lower bound is established by F2; attaining it within controlled factors for this cost/time-restricted interval family remains the proposed work. Expected counts alone are insufficient for a high-probability deadline, so the upper theorem must also control the stopping-time tail.

This is the most useful next target because it tests whether the instrument's measured pooling savings survive noise, context, label delay, and transience. It would turn the conditional possibility shown here into a quantitative economic decision without reconstructing the whole dependency structure. It is not a claim that a new cone-specific law has already been discovered.
