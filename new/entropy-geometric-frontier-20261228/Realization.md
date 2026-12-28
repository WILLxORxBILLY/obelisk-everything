# Which records attain an entropy reading?

This chapter works on attained fibres. The simple upper bound, its simultaneous optimum and a **reported** sharp lower bound changing at $U=1-d$ belong to the [recovered arc](history/README.md). Below are fresh proofs, including the lower formula, and additional results on minimum support, the two sharp bounds **after a prescribed record must survive**, and occurrence costs. “New” means derived in this investigation, without a literature priority claim.

## Admitted class and force

The [register](../../1-obl-language/20261222-repo-obelisk-obl-foundations/obl-final-20261220/register.json) and [D7](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) keep recovery external to the expression. In the construction below a decoder may use a supplied one, as in the dictionary. No expression consults a recovery verdict, a weight or an entropy oracle.

Fix a finite nonempty case table, a Boolean comparison $Y$, a list of authorized visible readings $R$ and, when specified, deterministic partial continuations. Use $X=(-1)^Y$. A table can be literal input, or reached by composing the given terms and `turn` actions. A finite table over distinguishable authorized input words can be expressed by XOR of the disjoint satisfying minterms, with `change` for conjunction and `other` with 1 for complement. If input words coincide, realizability is exactly constancy on those collisions. This does **not** license a new read, supply an execution order, or make a signed count a probability. The [dictionary](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L55-L85) and [algorithm](../../algorithm-20261223/ALGORITHM.md#L222-L330) specify the underlying test.

On a fibre, the possible answer set is empty, $\{0\}$, $\{1\}$ or $\{0,1\}$. These give infeasible, forced zero, forced one, free. A resource-limited unknown verdict is separate. `covers` holds exactly when every attained fibre forces an answer. The twin relation $R^\perp$ consists of pairs with equal readings. $Y\in R^{\perp\perp}$ means it respects every such pair. `derive` can then synthesize a decoder. The executable `perp` test for a separating bank asks if *any distinct cases* remain twins, a stronger requirement than covering a particular target. The worst conditional entropy on fair opposite-answer pairs is exactly 1 if coverage fails, otherwise 0 (empty maximum set assigned 0). One colliding pair proves necessity.

For entropy calculations only, give the attained cases a **specified** full-support law. With zero masses everything below applies to the support, while an excluded case may still refute a native force claim. Distinguish three questions throughout.

* In a fixed finite experiment only partitions made from authorized readings are possible.
* In a counted construction, distinct occurrence labels can be introduced **as declared inputs**. Uniform counting realizes precisely rational joint tables by clearing denominators. A fixed finite Boolean product with no conditioning is stricter.
* In weighted constructions arbitrary positive masses are allowed. A refinement can split an atom into labelled subcases only in a class admitting those extensions. The existence statements do not assert that an unextended machine can split its inputs.

## One comparison and the smallest carrier

On real $L^2$ of this law let $P$ be conditional expectation on $R$, $K=\operatorname{ran}P$, $T$ multiplication by $X$, $J=2P-I$. The last two are self-adjoint involutions. Writing $m=PX$, $\mu=EX$, $d=|\mu|$, one has

$$
X=\mu+(m-\mu)+(X-m),\qquad
1=d^2+V+U,\quad V=E(m-\mu)^2,\quad U=E(1-m^2).
$$

The three parts are mutually orthogonal by centering and conditional expectation. Define $q=E m^2=1-U$ and use the proposed scalar reading $t=r^2=d^2+U=1-V$. In particular the joint feasible moment region is $d^2\le q\le1$. Every point is realized below. This scalar correspondence discards sign, individual records and directions.

On $K$, $PTP$ multiplies by $m$ and

$$
D=PT^2P-(PTP)^2=PT(I-P)TP=L^*L,\qquad L=(I-P)TP .
$$

So $D$ multiplies by $1-m^2$, and $U=\langle1,D1\rangle$. In each record let $e$ be its normalized indicator. On a free fibre put $s=\sqrt{1-m^2}$ and $f=(T-m)e/s$. On $(e,f)$,

$$
T=\begin{pmatrix}m&s\\s&-m\end{pmatrix},
\qquad JT=\begin{pmatrix}m&s\\-s&m\end{pmatrix}.
$$

Forced records contribute just $e$. This direct sum is $K+TK$, invariant under $P,J,T$ and contained in every invariant carrier containing $K$. Its additional signed dimension is $\operatorname{rank}D$, one per free record. Any self-adjoint involutory dilation with this compression must also factor $D$ through its extra coordinates, giving the matching lower bound. Independent conditional redrawing of the sign fails to return the mark with probability $(1-m^2)/2$. Reusing the original sign never fails. For a signed exponential tilt at zero the log partition has second derivative $1-m^2$. In the interior this is reciprocal to both the binary Fisher information in $m$ and the negative entropy Hessian in nats.

Write $C=H(X\mid R)=E g(m)$ in bits. Full support gives

$$
C=1\ \Longleftrightarrow\ PTP=0\ \Longleftrightarrow\ D|_K=I_K
\ \Longleftrightarrow\ JT=-TJ\ \Longleftrightarrow\ (JT)^2=-I .
$$

Indeed each $\lvert m\rvert$ must be zero. The last two statements concern $K+TK$, by the matrices and the involution identities. On the whole space $D$ annihilates $K^\perp$. On an unused invariant complement $J=-I$, which cannot anticommute with an involution there. A fair bit with two indistinguishable copies of each sign and a constant record is a four-row counterexample to the unrestricted claim. Commutation holds iff $TK\subseteq K$, equivalently $X$ is recovered ($T1=X$), iff $D=0$ iff $C=0$. Recovery survives every weighting.

Thus $t=d^2$ means complete recovery and $t=1$ means $m=\mu$ everywhere, exactly independence for binary $X$. On the balanced disk these specialize to center and circumference. Two independent fair signs give the same balanced comparison by multiplication whether the record stores their product or only the first sign. The two records put it at opposite ends of the disk.

## The full entropy fibre at fixed geometry

Flip $X$ if necessary so $E m=d$. Put $f(v)=g(\sqrt v)$ and $h(x)=g(x)/(1-x)$ for $x<1$. At $d=1$ only $q=1,C=0$ occurs. Else the exact interval is

$$
\boxed{
\begin{aligned}
L(d,q)&\le C\le f(q),\\
L(d,q)&=\begin{cases}
1-q & q\ge d,\\
(1-d)h\big((d-q)/(1-d)\big) & d^2\le q<d.
\end{cases}
\end{aligned}}
$$

**Upper boundary.** $f'(v)=-\operatorname{atanh}(\sqrt v)/(2\sqrt v\ln2)$ is strictly decreasing by the power series of $\operatorname{atanh}$, with the continuous limit at zero. Strict concavity and Jensen give equality exactly when $|m|=\sqrt q$ everywhere. Use biases $\pm\sqrt q$ with probabilities $(1\pm d/\sqrt q)/2$, or just zero at $q=0$. Conditional on a bias $x$, assign sign probabilities $(1\pm x)/2$. Omit zero weights in all constructions.

**Lower boundary.** The chord of $f$ gives $g(x)\ge1-x^2$ with equality only at $0,\pm1$. Thus for $q\ge d$ take masses $(q+d)/2,1-q,(q-d)/2$ on $1,0,-1$. These are forced aggregate masses for equality. For $q<d$ put $a=(d-q)/(1-d)\in(0,d]$. On $[0,1)$,

$$
h'(x)=\frac{-\ln((1+x)/2)}{(1-x)^2\ln2},
\qquad h''(x)>0\quad (0<x<1).
$$

For the sign, set $y=(1-x)/(1+x)\in(0,1)$ and use $2\ln(1+y)>y$ by differentiation. The tangent at $a$ is below $h$ with contact only at $a$ on the nonnegative interval. For $x<0$ it lies strictly below $1+x$, the tangent at zero, which is itself below or equal to $h(x)$ by the chord. This avoids a false global convexity assumption. Multiply the tangent by $1-x$, including $x=1$ by continuity. Its slope term vanishes on averaging since $E[(1-m)(m-a)]=0$. Equality requires $m\in\{a,1\}$, with mass $(1-d)/(1-a)$ at $a$. At $q=d$ the descriptions coincide. Mixing the two extremizers on disjoint tagged records leaves both moments fixed and realizes every intermediate entropy.

**Simultaneous equilibrium.** Since $t+q=1+d^2$,

$$
g(r)+C\le f(t)+f(q)\le 2 f((1+d^2)/2).
$$

Equality requires and suffices that $t=q$ and $|m|=\sqrt q$ throughout. Equivalently $U=V=(1-d^2)/2$ **and** the bias condition. The same point uniquely maximizes the smaller entropy by strict decrease of $f$. At $d=0$ each is $0.6008760367\ldots$ bits at $r=1/\sqrt2$. The record of a fair bit revealed on half the cases and erased on half has the same $U,V$ but $C=1/2$. This is a static extremum of two specified objectives.

**Counted attainment.** Necessarily $d,q$ are rational for finite uniform occurrences. Conversely rational $d,q$ in the region give rational lower extremizers. The upper boundary is attained exactly when $\sqrt q$ is rational, by the forced magnitude. For fixed rational moments and $q>d^2$, approximate the upper law by a two-point law using a rational right endpoint approaching $\sqrt q$ in the feasible interval below. Rational mixtures with the lower endpoint give a dense set throughout the closed interval. At $q=d^2$ there is only one entropy. A countable collection of finite tables cannot realize an entire nondegenerate real interval. At fixed row count $N$ the exact set is obtained by all finite integer pairs $(A_i,B_i)$, $A_i+B_i>0$, totaling $N$, with
$$
Nd=\sum_i(A_i-B_i),\quad
Nq=\sum_i\frac{(A_i-B_i)^2}{A_i+B_i},\quad
NC=\sum_i(A_i+B_i)g\left(\frac{A_i-B_i}{A_i+B_i}\right).
$$
Duplicate each authorized row exactly as indicated, or test partitions of the already supplied rows if their labels cannot be changed. Entropy equality between two rational tables is decidable by clearing the denominators in the log sums and comparing integer products. This criterion assumes unrestricted finite Boolean synthesis on the case identifiers.

An exact finite simultaneous optimum requires rational $d$ and rational $\sqrt{(1+d^2)/2}$. Example $d=1/7$, magnitude $5/7$, positive and negative record masses $3/5,2/5$ give counts $(18,3),(2,12)$. On the balanced disk exact equilibrium on the envelope needs irrational bias, though the radius alone is attainable with counts. For normalized rational signed occurrence products $d$ has odd denominator and even numerator [by the crossing parity test](native/README.md). Then $(1+d^2)/2$ has reduced denominator with exactly one factor of two and cannot equal the squared radius of a rational signed product, which has odd denominator. The original unit rim is a degenerate exception. This obstruction is separate from weighted operational feasibility.

## Minimum number of attained records

Here the law may use arbitrary real weights. A constant bias suffices exactly at $q=d^2$. At $q=1>d^2$ two opposite deterministic records suffice and are necessary. In the interior $d^2<q<1$, set $c=(d-q)/(1-d)$ and
$$
C_2=(1-q)\frac{g(c)}{1-c^2}.
$$
Exactly two records suffice for $C\in[C_2,f(q)]$. Otherwise exactly three are needed. Thus even the minimal number of visible labels can change while the scalar cylinder point stays fixed.

To prove this, write a two-point law on $\alpha<d<\beta$. Its moments force $\alpha=d-(q-d^2)/(\beta-d)$ and $\beta\in[(q+d)/(1+d),1]$. Use masses proportional to $\beta-d,d-\alpha$. Differentiating its entropy with respect to $\beta$ gives
$$
\frac{d-\alpha}{\beta-\alpha}
\left[g'(\alpha)+g'(\beta)-2\frac{g(\beta)-g(\alpha)}{\beta-\alpha}\right].
$$
The bracket equals $\int_\alpha^\beta (x-\alpha)(\beta-x)g'''(x)\,dx/(\beta-\alpha)$ by two integrations by parts. The odd, strictly decreasing $g'''(x)=-2x/((1-x^2)^2\ln 2)$ gives sign opposite to $\alpha+\beta$ by reflection about the midpoint. Thus the minimum is at an endpoint and the maximum at opposite equal magnitudes. Endpoint entropies are $(1-q)g(x)/(1-x^2)$ with $x=c$ or $(q+d)/(1+d)$. The ratio increases with $|x|$ by strict concavity of $f$ and $f(1)=0$, and $|c|\le(q+d)/(1+d)$. This proves the threshold. If $q>d$, moving $x$ from $c$ to zero in the three-bias family $\{-1,x,1\}$ with middle mass $(1-q)/(1-x^2)$ reaches the missing segment. The remaining mass has first moment $d-x(1-q)/(1-x^2)$, compatible with the two endpoints precisely for $c\le x\le(q+d)/(1+d)$. No fourth label is needed.

## New theorem for refinements of an existing record

An observation may already be committed to later use. Suppose its nonempty fibres have masses $w_i$, signed biases $m_i$, and $b_i=|m_i|$. Set $q_0=\sum w_i b_i^2$, $B=\sum w_i b_i$. A refined record keeps the old label and adds a reading. Denote the new bias by $m'$ and the new second moment by $Q$. With admissible weighted splitting, precisely $q_0\le Q\le1$ occurs. Indeed $E[m'\mid i]=m_i$ is necessary and sufficient. Assign joint masses $w_i\lambda_{ij}(1\pm m'_{ij})/2$ for child weights $\lambda_{ij}$. Equivalently the old sign masses must be partitioned into these amounts. For fixed rows use integer subcounts, and for constrained probes require the partition to be induced by the authorized reads.

In particular
$$
Q-q_0=E(m'-m)^2,\qquad t_{\rm old}-t_{\rm new}=Q-q_0 .
$$
The case $Q=q_0$ means exactly that the child bias decodes from the old record, equivalently no new information about **this** comparison (strict entropy concavity). The extra label may still be indispensable for a later operation.

**Maximum residual entropy at $Q$.** Choose $c\in[0,1]$ with $\sum w_i\max(b_i,c)^2=Q$. Then
$$
C_{\max}(Q)=\sum_i w_i g(\max(b_i,c)).
$$
Equality requires precisely the child magnitudes $\max(b_i,c)$ on parent $i$. Continuity gives a threshold. Local moments $v_i=E[(m')^2\mid i]$ must lie in $[b_i^2,1]$. Remove deterministic parents from the slope calculation since their local moments must stay at one. Strict concavity of $f$ puts each entropy below $f(v_i)$. At the proposed allocation, the tangent slope is $f'(c^2)$ on raised coordinates and no larger on the others, where feasible changes can only be positive. Summing proves optimality and uniqueness of the moments. Handle $Q=1$ directly. For raised coordinates split into opposite signs of magnitude $c$ in the required proportions. One auxiliary bit is sufficient and, for $Q>q_0$, necessary. In particular the **unconstrained** ceiling at $Q$ survives iff $\max_i b_i\le\sqrt Q$. A single already forced fibre rules it out below $Q=1$.

**Minimum residual entropy at $Q$.** If $Q\ge B$, the minimum is $1-Q$, with precisely the $0,\pm1$ child laws and local moments $v_i\in[b_i,1]$ averaging to $Q$. If $q_0\le Q<B$, take $\lambda\in[0,1]$ satisfying
$$
a_i=\min(b_i,\lambda),\qquad v_i=b_i-(1-b_i)a_i,\qquad \sum w_i v_i=Q.
$$
Then
$$
C_{\min}(Q)=\sum_{b_i<1} w_i(1-b_i)h(a_i).
$$
At equality each parent uses the lower extremizer above with its own orientation. Keep deterministic parents intact. For proof, the local lower function $L(b_i,v)$ has derivative $-h'((b_i-v)/(1-b_i))$ below $b_i$, joining slope $-1$ above. It is strictly convex up to that join. The common supporting slope $-h'(\lambda)$ works at every unsaturated coordinate. At $a_i=b_i$ the slope may be more negative than the right derivative, which still gives a valid support at the left endpoint. The case $Q=q_0$ follows directly. For $Q<B$ strictness on the curved parts forces the stated allocation. Tagging mixtures of refinements fills the whole interval at fixed $Q$.

**Exact bit cost on the lower boundary.** Below $B$, a changed moment needs exactly one additional binary read. Above or at $B$, one bit suffices iff
$$
Q-B=\sum_{i\in S}w_i(1-b_i)
$$
for some subset $S$. Indeed with only two child labels the $0,\pm1$ law must have either no zero or only one nonzero sign, yielding $1$ or $b_i$. Conversely choose just these alternatives. Otherwise some parent needs three labels, and two extra bits suffice. At $Q=q_0$ no bit is needed. For instance, starting from a single unbiased record, $Q=1/2$ requires three labels at the lower endpoint and two at the upper. This is an alphabet cost. For computing a required label with a restricted probe menu and discarding raw readings afterward, the exact extra probe count is the least allowed set separating every pair that the required partition separates, or impossibility if any such pair survives the whole menu. If the probes themselves must remain, test the resulting partition directly. Over-refinement can destroy an entropy equality.

**Exact counted version of the upper construction.** Write a required magnitude as $(u-v)/(u+v)$, $u\ge v\ge0$ coprime integers. For a freely partitionable parent with $A,B'$ plus/minus rows, the criterion is
$$
(A,B')=j(u,v)+k(v,u),\qquad j,k\in\mathbb N.
$$
Each child has one of these primitive ratios. Pool like orientations to obtain at most two. When $u>v$ the coefficients are unique. For $u=v=1$ the criterion reduces to balance. This tests the same fixed table, without replacement or invented weights. See [Counts.lean](formal/Counts.lean), [Refinement.lean](formal/Refinement.lean) and [Sharp.lean](formal/Sharp.lean). The [matching lower envelope](formal/Lower.lean) is also checked. The minimum-support and subset-sum cost arguments are written proofs.

## Reuse through every admitted continuation

Give a deterministic partial action alphabet and observable questions. Include the empty continuation and a distinct undefined outcome. Preserve $R$ at every step if it is part of the reusable contract. Define the signature of a case as the complete table of resulting permittedness and observations under all words. Equality is a right congruence by prefixing a letter. A reusable implementation must separate unequal signatures (run the witnessing word), and can keep just the signature class (successor well-defined). For finite tables refine by the current partition and labelled successors until stable. Horizon $j$ gives exactly signatures to length $j$ by induction.

For this cost statement include $R$ in the updated observations at every step. An initial record alone need not be successor-stable. For old fibre $i$ let $N_i$ be its number of distinct signatures. The least unrestricted supplemental width is $\lceil\log_2\max_i N_i\rceil$, using locally reused codes. The least extra linear dimension for the **whole simultaneous algebra of these distinctions** is $\sum_i(N_i-1)$ by the parity argument below. The coarsest reusable refinement maximizes conditional entropy of any fixed binary target among reusable refinements. Apply the preceding threshold theorem starting at those signature classes for the full finer-record range **when further labels can be retained with the required updates**. For instance an immutable auxiliary label can be carried along a trajectory on an extended case space. On an unchanged system arbitrary subdivisions need not be right congruences. Test successor stability separately. If the target itself is in the signature it is already determined. Entropy then vanishes whatever the memory cost.

For a $k$-bit answer on one record let $\chi_s$ be its signed XORs and $a_s=E\chi_s$. The Gram matrix of centered characters is $D_{st}=a_{s\oplus t}-a_sa_t$. Walsh inversion gives the indicator of any word as $2^{-k}\sum_s\chi_s(w)\chi_s$. Thus the joint carrier has dimension equal to the number $N$ of positive words, with defect rank $N-1$. Direct sum gives the assertion above, by coding finite signatures as words. The action is multiplication by their parity characters. No assertion is made that arbitrary partial transitions are unitary. Full joint entropy is equivalent to vanishing of **every** nonzero $a_s$ on each record, since inversion then gives precisely the uniform cube. With $n$ records this requires $n(2^k-1)$ extra signed dimensions. For two fair coordinates and a third Boolean output of three fair inputs, there are $70,18,16,16$ functions passing respectively single, through pair, through triple and uniformity tests. The XOR of the first two coordinates and its complement are the pairwise survivors discarded by the last test. The missing third independent fluctuation is visible only to the three-way character.

The rank of a *particular* binary comparison alone can be one even when the continuation signature needs an arbitrarily large alphabet. Conversely a covering record has zero residual entropy but can require costly synthesis. [The historical and later selector results](history/README.md) distinguish probe acquisition, affine width, paid `change` count and recurrence.
