# 2. How far must an enabled replacement move?

[Report 06, bounded certificates and seed retention](../glue/FILTERS.md) · [Circuit and CNF convention](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization)

## 2.1 Statement and domain

Let $E\subseteq\{0,1\}^n$ be the enabling seeds of a fully disclosed circuit, with $\mu=|E|/2^n\ge 1/2$. A valid $r$-hop goes from one element of $E$ to another at Hamming distance at most $r$. Only the endpoints of a hop must be enabled. Write $G_r(E)$ for this undirected graph. We measure distance on the original seed variables. Derived circuit wires are recomputed and do not count as seed flips.

Consider a sampler with a uniform starting seed. It may inspect the entire syntax, use extra coins, stop with blank, or return a seed **reachable from its enabled start** by any number of valid hops. There is no time or path-length limit in the lower bound. This is a restriction on a proposed replacement method. The original promise imposes no such restriction. All the fractions below count strings on specified finite cubes.

**Theorem.** The scale $\sqrt{n/\log n}$ is sharp for the obstruction from component sizes.

1. For every integer radius $1\le r(n)=o(\sqrt{n/\log n})$ computable in time polynomial in $n$, a uniform family of polynomial-length dense circuits has superpolynomially many **equal-sized** components. Any polynomial number of possible returned seeds captures a smaller than inverse-polynomial fraction of starts. This persists with polynomially many uniform starting trials.
2. For $r(n)=\Omega(\sqrt{n/\log n})$, for every fixed $0<\eta<1/2$, some polynomial number of components of any such $E$ cover at least $(\mu-\eta)2^n$ seeds. The polynomial can depend on $\eta$ and the lower bound on the radius. This gives an existential cover. It supplies neither efficient component recognition nor short paths.

The scale concerns coverage of a nonvanishing fraction. A requirement to handle **every** starting seed is a different question.

## 2.2 Explicit equal components and the first connecting hop

Use $b$ blocks, each with $s=2M$ bits, where $M=2^q\ge2$ and $bs\le n$. The extra bits are unconstrained. In each block, index positions by $(a,c)$ with $a\in\mathbb F_2^q$ and $c\in\{0,1\}$. Write $y_{a,c}=(-1)^{x_{a,c}}$. For $j\in\mathbb F_2^q$ let
$$
 \sigma_j(a,c)=(-1)^{j\cdot a},\qquad S_j(y)=\sum_{a,c}y_{a,c}\sigma_j(a,c).
$$
These are the rows of a Walsh–Hadamard matrix repeated twice. Distinct rows agree in exactly half the positions. Set $u=\lfloor r/2\rfloor+1$ and assume $s\ge8u$. A block passes if one score beats all others by **strictly more than $2r$**. Enable iff every block passes. Use constant payload 1. Density will be proved below.

For an ordered pair $j,k$ of distinct rows let $z$ count the matches to $j$ on the $M$ positions where the rows differ. Then $S_j-S_k=4z-2M$. The pair passes exactly when $z\ge M/2+u$. Count using a unary threshold circuit. After $i$ inputs the threshold-$v$ wire is the OR of the previous threshold-$v$ wire and the AND of the new match bit with the previous threshold-$(v-1)$ wire. Threshold zero is true, and positive thresholds start false. Row signs and position lists are calculated from indices. Use AND across each candidate's rivals, OR across candidates and AND across blocks. This costs $O(bM^4)$ AND/NOT gates. With explicit references and declared seed count the circuit and its tagged CNF each cost $O((n+bM^4)\log(n+2))$ bits. One may retain unused seed positions explicitly by adding dead gates if needed. A full description costs at least $n$ bits under the stated seed convention. Every enabled seed gives one gate assignment with prefix 1. Disabled seeds give none.

**Exact graph.** Every score difference is a multiple of four, so the passing margin is at least $4u$. At two accepted endpoints with different winners the difference of their scores reverses from at least $4u$ to at most $-4u$. Each bit flip changes that difference by at most four. Thus changing any winner costs at least $2u$ flips in a single hop that changes the winner.

Conversely, in a block with winner $j$, aligning any one bit to $\sigma_j$ weakly increases every margin of $j$. This gives an enabled path to the row itself. It passes with margin $s$. Slack bits can be changed freely. Hence for every hop radius from one through $2u-1$, components are exactly the $M^b$ tuples of winners. Multiplying the signs within one block by $\sigma_v$ permutes the scores by $j\mapsto j+v$. These independent bijections make the components equipotent.

At radius $2u$ they all connect **for this same fixed circuit**. To change $j$ to $k$, form a middle word agreeing with both signs on their common positions. On every differing group $a$, set one copy to each sign. Both distinguished scores are $s/2$, and each remaining score is zero by orthogonality against $(\sigma_j+\sigma_k)/2$. Flip $u$ positions on the differing groups toward $j$ to form one endpoint. For the other endpoint flip $u$ positions toward $k$ from the middle. The chosen sets are disjoint. At either endpoint the two scores are $s/2+2u$ and $s/2-2u$, and every other score is at most $2u$. Since $s\ge8u$, both endpoints pass. Their distance is $2u$. The middle word fails and is never visited. Reach the first endpoint by reversing its alignment path from row $j$, take the single hop, then align to row $k$. Changing one block at a time gives a uniform polynomial-time path to a fixed representative. The first connecting hop is $r+1$ for odd $r$ and $r+2$ for even $r$.

**Success bound.** At radius $r$, a range of $P$ returned seeds meets at most $P$ components, so success has mass at most $\mu\min(1,P/M^b)$. Equality is attained by keeping exactly that many components up to the available total and aligning each to its standard row tuple, with fixed slack bits. The first $\min(P,M^b)$ tuples in index order suffice. On a uniformly enabled start divide the bound by $\mu$. With up to $T$ candidate uniform starts the union bound multiplies the bound by at most $T$, even if the starts are correlated. The same bound applies to adaptive fresh trials by preparing all $T$ uniform tapes in advance. Starting from a deliberately chosen seed can evade it.

A certificate returning a list of at most $Q$ possible terminal seeds per word has the bound with $PQ$ in place of $P$ if success requires a reachable member of that list, fixed given the circuit and word. This includes a unique decoded replacement. It says nothing about answer-only certificates or a decoder that also reads the starting seed. Here the payload is known and the all-zero seed already works for unrestricted replacement.

## 2.3 Counting enough passing words

We need many blocks to pass **simultaneously**. Counting a few explicit words per winner would be insufficient. The following auxiliary transport is only a counting argument. Its source word may fail the enable test.

Given a uniform string $X$, take a maximizing row in each block with ties broken by index. Call the tuple $J$. Independently align each mismatching bit with its selected row with probability $p$, leaving slack bits fixed. Let the resulting string be $Y$. A margin against a rival can only increase. A weak margin $4v$ with $0\le v<u$ has $s/4-v$ differing positions favoring the rival, each alignment there adding four. Failure requires fewer than $u-v$ alignments there. Appending $v$ additional Bernoulli trials gives the upper bound
$$
 q_p=\Pr[\operatorname{Bin}(s/4,p)<u],\qquad A=1-b(M-1)q_p .
$$
Thus with probability at least $A$ all the chosen winners pass at $Y$. We use the bound when $A>0$.

To account for the change of measure, first hold $J$ fixed and drop the requirement that it maximized the original scores. The resulting point mass at a word $y$ is $2^{-n}L_J(y)$, where
$$
 L_J(y)=\prod_{i=1}^b\prod_{a,c}(1+p\,y_{i,a,c}\sigma_{J_i}(a,c)).
$$
On a passing word there is just one possible tuple of **passing** winners. Summing the pointwise upper bounds only for the event that the originally selected winners pass gives
$$
 A\le\mathbb E_{\rm unif}[\mathbf1_E\max_J L_J].
$$
The expectation now uses the original uniform measure. For every integer $l\ge2$, Hölder's inequality and $\max_J L_J^l\le\sum_J L_J^l$ give an exact rational test for rational $p$,
$$
 \mu^{l-1}\ \ge\
 \frac{A^l}{\left[M\left(\frac{(1+p)^l+(1-p)^l}{2}\right)^s\right]^b}.
$$

For the asymptotic statement put $\lambda=\sqrt{2\ln M/s}$ and take $0<2p\le\lambda$. In one uniform block let $W=\max_j S_j$. A fixed score has exponential moment $(\cosh\lambda)^s\le e^{s\lambda^2/2}$ by the power series. Bounding the maximum by a sum after exponentiation and applying concavity gives
$$
 \mathbb E e^{2pW}\le\left(M e^{s\lambda^2/2}\right)^{2p/\lambda}
 =e^{2p\sqrt{2s\ln M}} .
$$
Now $\max_J L_J\le\exp(p\sum_i W_i)$ since $1+z\le e^z$. By Cauchy–Schwarz and independence of the uniform blocks,
$$
 \mu\ge A^2 e^{-2bp\sqrt{2s\ln M}}.
$$
No independence of the different scores within a block was used.

## 2.4 Uniform parameters at every sufficiently large length

Let $D=\lceil\log_2(n+2)\rceil$. For $1\le r=o(\sqrt{n/\log n})$ set
$$
 b=\max\left(1,\min\left(D,\left\lfloor\left(\frac{n}{D(r+1)^2}\right)^{1/4}\right\rfloor\right)\right),\quad
 M=2^{\lfloor\log_2(n/(2b))\rfloor},\quad s=2M,
$$
$$
 p=\frac{8(r+8\lceil\log_2(16bM)\rceil)}{s}.
$$
Here $b\to\infty$ and $n/(2b)<s\le n/b$. For a binomial variable $Z$ of mean $m_0=ps/4$, the event $Z<u$ requires $Z\le r/2\le m_0/2$. The lower tail is at most $e^{-m_0/8}$ by applying Markov to $2^{-Z}$, using $\mathbb E2^{-Z}\le e^{-m_0/2}$ and $\ln 2<3/4$. Thus $q_p\le1/(16bM)$ and $A\ge15/16$.

For clarity, $bp\sqrt{sD}=O(b^{3/2}(r+D)\sqrt{D/n})=o(1)$. The term with $r$ is bounded up to a constant by $(D(r+1)^2/n)^{1/8}$ and the term with $D$ by $D^3/\sqrt n$. Therefore the hypotheses $M\ge2$, $s\ge8u$, $0<p\le1$, $4p^2s\le1$ and $2bp\sqrt{2sD}\le1/4$ hold eventually. These tests use integer arithmetic after squaring nonnegative sides. They imply $2p\le\lambda$ and
$$
 \mu\ \ge (15/16)^2 e^{-1/4}>1/2.
$$
Use an always-enabled constant circuit on small lengths where the parameters are undefined or a test fails. Fourth roots, dyadic floors and ceilings here require only integer comparisons. This gives a uniform generation procedure on unary $n$ with the declared radius algorithm. The auxiliary $p$ never needs to be sampled by the constructed circuit. Since $M>n/(4b)$ and $b\to\infty$, $M^b$ eventually exceeds every polynomial in the actual encoded lengths. The success conclusion of §2.1 follows.

## 2.5 Why the scale stops there

Let $h$ be a positive integer with $2h\le r$ and put $V(k)=\sum_{i=0}^k\binom ni$, $V(-1)=0$. The closed radius-$h$ neighborhoods of distinct components are disjoint in the **whole** cube. An intersection would place two enabled words from different components at distance at most $2h$.

We use Harper's vertex-isoperimetric theorem, which minimizes the closed neighborhood of a fixed number of vertices by the initial segment of the simplicial order. The neighborhood of such a segment is again an initial segment, giving the radius-$h$ statement by iteration. [Harper, *Optimal numberings and isoperimetric problems on graphs*, 1966](https://doi.org/10.1016/S0021-9800%2866%2980059-5) · [Räty, *Uniqueness in Harper's vertex-isoperimetric theorem*, Theorem 1 and the paragraph following it](https://arxiv.org/pdf/1806.11061#page=2).

For any nonempty $B$ of size at most $V(k)$ with $k+h\le n$, choose the least $j$ with $|B|\le V(j)$ and write $|B|=V(j-1)+\alpha\binom nj$. The initial segment contains every layer below $j$ and an $\alpha$ fraction of layer $j$. Its radius-$h$ neighborhood contains full layers $i+h$ for $i<j$ and at least an $\alpha$ fraction of layer $j+h$. Indeed, double counting supersets of the selected $j$-sets gives the last fraction since every $(j+h)$-set has the same number of $j$-subsets. Therefore
$$
 \frac{|N_h(B)|}{|B|}
 \ge \min_{0\le i\le j}\frac{\binom n{i+h}}{\binom ni}
 \ge \left(\frac{n-k-h+1}{k+h}\right)^h.
$$

Fix $\eta\in(0,1/2)$ and $\gamma=\ln(1/\eta)$. For $r=\Omega(\sqrt{n/\log n})$ choose
$$
 h=\min(\lfloor r/2\rfloor,\lfloor\sqrt n\rfloor),\qquad
 k=\left\lfloor n/2-h-\gamma n/(4h)\right\rfloor .
$$
Eventually $k\ge n/4$ and $\gamma/(2h)<1$. The expansion factor is at least
$$
 \left(\frac{1+\gamma/(2h)}{1-\gamma/(2h)}\right)^h\ge e^\gamma.
$$
Consequently all components of size at most $V(k)$ together occupy at most $\eta\,2^n$ vertices. The remaining components cover at least $(\mu-\eta)2^n$ vertices. There are at most $2^n/V(k)$ of them. To bound this last number put $d=\lfloor n/2\rfloor-k=O(\sqrt{n\log n})$. Comparing the $d$ successive binomial factors to the central coefficient gives
$$
 \frac{V(k)}{2^n}\ge\frac1{n+1}
 \left(\frac{k+1}{n-k}\right)^d
 \ge\frac1{n+1}\exp(-8d^2/n).
$$
For the last inequality use $\ln(1+x)\le x$ and $n-2k-1\le2d$. The reciprocal is polynomial, proving the converse.

A representative per large component suffices as a mathematical range bound. Finding the representatives and connecting paths from succinct syntax is an additional problem. Failed seed restrictions never authorize a negative answer or a replacement. No implication from $D_m$ to $D_1$ for arbitrary samplers follows from this geometry alone.
