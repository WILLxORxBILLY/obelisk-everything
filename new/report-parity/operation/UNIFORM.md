# Uniform sampling can reveal the whole table while skipping almost every available pair

**Conditional theorem, proved here by hand.** Take a fixed finite connected comparison table with at least two positions. Use the [existing accumulating histories](FAIR.md), starting with distinct position tags. Each successful act adds a new ordered tree and keeps its operands. Assume all positive pairs are permitted, as in the [four-premise result](../access/FIRING.md).

For this question only, put a probability measure on those histories. Conditional on each finite history, give equal probability to every **ready ordered pair of individual trees**. Readiness includes freshness. There is no uniform choice over meanings, over completed histories or over a pair of rival inputs. This measure is an external hypothesis. No such choice is derived or proposed as a framework rule.

With probability one the following statements all hold.

* A finite prefix identifies the entire labelled starting table from the acts alone. Every wrong table eventually contradicts a **positive fraction** of the recorded comparisons, evaluated on formal leaf parities.
* Every attainable leaf parity approaches the same population share. Every compatible ordered pair of parities approaches the same act frequency.
* Every individual that ever appears acts infinitely often in both orders with each compatible parity. Yet, among the ordered pairs ready when there are $n$ trees, only about $n$ will **ever** fire. The number then ready grows quadratically in $n$.

This gives a separation between [exhaustive histories](FAIR.md) and recovery. It also respects the [possibility of indefinite ambiguity](BOUNDARY.md). A probability-zero family can contain infinite histories of intense participation. In a fixed geometry on connected globally silent inputs with the extra class, [the table determines the intrinsic relation bit](../access/RELATIONS.md). The argument concerns evidence available in a transcript. It gives participants no decoder.

## Historical scope

The [Lincoln session summary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0605a94a27440c893baa5da7def0466a8e22efe3/framework-20261223/checks/pending/README.md#L70) already reports a paper claim T2 about equally likely positive pairs and equal limiting shares of meanings. Its [`Settle.gap_closes`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0605a94a27440c893baa5da7def0466a8e22efe3/framework-20261223/checks/pending/Settle.lean#L210) concerns a strict ratio inequality for *gross* production counts. We use that argument below, explicitly handle spent pairs and prove convergence from the actual initial list, including zero initial counts. The proof tracks the finer classes of **formal role parity** even when identical comparison rows occur. It does not require separation of those classes. The [deep-pass correction on measures](https://github.com/WILLxORxBILLY/obelisk-everything/blob/12d4219bfc239ed085a4c3f38200dcbac9b9b1e6/deep-pass-20261222/open-questions/NO-ADOPTED-LAW.md#L115) explains why these different counting conventions matter.

The stochastic convergence and asymptotic statements below are paper proofs. They have no Lean or `.obl` proof here. They use the finite algebra and the cited standard probability results. They concern one act at a time. Batching, allowing repeated use of the very same ordered pair, and replacing a parent define different processes.

## 1. The finite set of parities and the exact probabilities

Write $m$ for the number of initial roles, $G$ for their comparison matrix and $B(a,b)=a^\top G b$ over the binary field. A tree has parity $a\in\mathbb F_2^m$ by counting each tagged leaf modulo two. A leaf has a unit vector. A legal product of $a,b$ has parity $a+b$ and needs $B(a,b)=1$, written $a\sim b$. These facts follow by bilinearity. Let $C$ be the least set containing all the unit vectors and closed under positive products, and $K=|C|$.

Parities are calculable from the retained syntax. Equal meanings or equal rows may combine multiple parities. For example, a parity projecting to the same row as another parity can still give different replies under a rival starting table. The present counting keeps them separate.

The positive graph of $C$ is connected since each sum meets its parents. It is regular of degree $d>0$. Indeed $t_s(a)=a+B(a,s)s$ permutes $C$ for $s\in C$, preserves comparison and is an involution. Along any edge $a\sim b$ the turn with $s=a+b$ exchanges the endpoints. This also proves transitivity. See [the orbit calculation](../before/GEOMETRY.md).

At a stage with $n$ trees let $N=N(n)$ count them by parity, $X=N/n$ and $\mathcal F_n$ denote the entire history to that stage. For real vectors indexed by $C$ write

$$
F_c(x)=\sum_{a\sim b,\ a+b=c}x_a x_b,\qquad
Q(x)=\sum_c F_c(x)=\sum_{a\sim b}x_a x_b.
$$

All sums over pairs count both orders. The total number $M_n$ of ready ordered pairs and the conditional expected vector of the next increment are exactly

$$
M_n=n^2 Q(X)-(n-m),\qquad
\mathbb E[\Delta N\mid\mathcal F_n]=\frac{F(N)-(N-N(m))}{M_n}.
$$

Each spent ordered pair has exactly one product in the record. Every nonleaf in the record comes from exactly one such pair. This proves both subtractions, including the vector subtraction by output parity. The next increment is a single unit vector. There is always a next choice since the newest product still meets both parents and has never been used at birth. Initially there is an edge.

For later estimates we need a bound before knowing the shares. Put $D_c=\sum_{a\sim c}N_a$. Every nonleaf with parity $c$ used a distinct ordered pair drawn from those $D_c$ trees, since each parent meets the child. Thus $D_c^2\ge N_c-m$. For a most frequent $c$ we have $N_c\ge n/K$ and $M_n\ge N_cD_c-(n-m)$. Consequently for a fixed $\gamma>0$ and all sufficiently large $n$,

$$
\gamma n^{3/2}\le M_n\le n^2.
$$

The lower bound holds for every run.

## 2. A cubic quantity forces approach to equilibrium

Use the Euclidean norm $r=\|N\|_2$, $Z=N/r$ and the cubic

$$
T(z)=\langle z,F(z)\rangle,\qquad g(z)=F(z)-T(z)z \quad (\|z\|_2=1).
$$

The triples $a\sim b,\ c=a+b$ are invariant under all permutations, so $\nabla T=3F$ and $g$ is the projection of $F$ tangent to the sphere. We have $n/\sqrt K\le r\le n$. The expansion of $(N+\Delta N)/\|N+\Delta N\|_2$ gives

$$
\Delta Z=r^{-1}(I-ZZ^\top)\Delta N+O(n^{-2}).
$$

The estimates are uniform in the stage and its possible next act. Substitute the preceding exact expectation, use $F(N)=r^2 F(Z)$ and expand $T$ to obtain

$$
\mathbb E[\Delta T\mid\mathcal F_n]
  =\frac{3r}{M_n}\,\|g(Z)\|_2^2+O(M_n^{-1}+n^{-2}).
$$

The error is absolutely summable by the deterministic lower bound. The centered increments of $T$ have size $O(1/n)$, so their sum converges almost surely by square summability. Since $T$ is bounded, summing the equation gives convergence of $T$ and

$$
\sum_n \frac{\|g(Z_n)\|_2^2}{n}<\infty
$$

almost surely, using $r/M_n\ge 1/(\sqrt K n)$. In fact $g(Z_n)\to0$. It changes by at most a constant times $1/n$ per step. Infinitely many visits above any positive threshold in norm would give infinitely many disjoint intervals $[n,(1+\delta)n]$ on which the norm stays above half that threshold, for some fixed $\delta>0$. This contradicts the sum.

### The limit cannot be silent

If $T\to0$, then $F(Z)\to0$ and $Q(X)\to0$. For any fixed $\delta>0$, an index with $X_c\ge\delta$ satisfies $D_c/n\le Q(X)/\delta$. The probability of the next birth having parity $c$ is at most $D_c^2/M_n$. Since $n^2Q(X)=M_n+n-m$ and $M_n$ grows at least as $n^{3/2}$, this bound is at most $(1+o(1))Q(X)/\delta^2$. Therefore $\langle X,\mathbb E[\Delta N\mid\mathcal F_n]\rangle\to 0$ on that event. Indices with $X_c<\delta$ contribute at most $\delta$ altogether.

But $\|X\|_2^2\ge 1/K$, and its conditional expected increment is

$$
\frac{2}{n+1}\big(\langle X,\mathbb E[\Delta N\mid\mathcal F_n]\rangle-\|X\|_2^2\big)+O(n^{-2}).
$$

Its centered increments again have square summable bounds. Eventual negative drift of size at least a positive constant divided by $n$ is impossible on the probability-one event where the centered sum converges. Thus the limit of $T$ is strictly positive almost surely.

## 3. There are only finitely many possible limiting points

Every cluster point $x$ of $X$ now satisfies $F(x)=Q(x)x$ with $Q(x)>0$, by the equation $g=0$, rescaling and summing the coordinates. Its support $S$ is closed under positive products because all terms of $F$ are nonnegative. Each $w\in S$ has a neighbour in $S$ since $F_w(x)>0$.

Here is the strict ratio argument of [`Settle.lean`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0605a94a27440c893baa5da7def0466a8e22efe3/framework-20261223/checks/pending/Settle.lean#L210) for positive real amounts on $S$. Fix $s\in S$ and maximize $x_w/x_{w+s}$ over $w\in S$ meeting $s$. Let the maximum be $R\ge1$. The turn $t_s$ pairs all ordered decompositions of $w$ in $S$ with those of $w+s$. Exactly one parent moves in each pair by $B(w,s)=1$. Each contribution to $F_w$ is therefore at most $R$ times its matched contribution. The particular parents $(s,w+s)$ have ratio $1/R$. If $R>1$ this gives

$$
F_w(x)<R F_{w+s}(x),
$$

contradicting $F(x)=Q(x)x$. Thus every adjacent pair in $S$ has equal mass, by choosing $s$ to be their sum. This works also on a triangle and in the presence of repeated comparison rows.

On each component $J$ of $S$ the common coordinate $x_J$ satisfies $Q(x)=d_J x_J$, where $d_J$ is the number of neighbours of a vertex in $J$. Indeed each neighbour gives exactly one ordered decomposition with that neighbour first. This also gives regularity within $J$. Normalizing by $\sum_J |J|x_J=1$ leaves at most one equilibrium for each support $S$. There are only finitely many supports.

The successive changes of $X$ tend to zero. A bounded sequence with steps tending to zero and a finite set of cluster points converges. To see this, put disjoint small balls with positive gaps around the finitely many points. Eventually the sequence remains in their union by compactness and cannot move between balls. We have therefore proved convergence to some $x$, with the possibility of missing parities still to be ruled out.

## 4. Why a proper support cannot hold

Fix a candidate support $S\subsetneq C$ and its equilibrium $x$, writing $Q_*=Q(x)$. Define

$$
O=\{a\in C\setminus S:\text{some }s\in S\text{ meets }a\}.
$$

At least one **initial** role lies in $O$. If all seeds belonged to $S$, closure would give all of $C$. If some seeds are inside and some outside, connectedness of the seed graph gives an edge across the cut. If all seeds are outside, take $s\in S$ with a positive neighbour in $S$. Bilinearity and expansion of this neighbour in seed coordinates give a seed meeting $s$.

Two facts force growth outside $S$.

1. Whenever $a\in O$ meets $s\in S$, their sum belongs to $O$. It meets $s$. If it were in $S$, adding $s$ back would put $a$ in $S$.
2. Every $a\in O$ meets **strictly more than $Q_*/2$** of the limiting mass. Choose a neighbour $s\in S$ in component $J$. The $d_J$ neighbours of $s$ in $S$ are paired by $b\leftrightarrow b+s$. Exactly one in each pair meets $a$ since $a\sim s$. Also $s$ itself meets $a$. The total from these vertices is $(d_J/2+1)x_J=Q_*/2+x_J$.

Let $W_n=\sum_{a\in O}N_a(n)\ge1$. Its increment is zero or one. The ordered contacts between $O$ and $S$ alone give the bound

$$
\mathbb E[\Delta W_n\mid\mathcal F_n]\ \ge\
\frac{2\sum_{a\in O}N_a(n)\sum_{s\in S,\ s\sim a} N_s(n)-W_n}{M_n}.
$$

Subtracting $W_n$ in the numerator is safe even when this count is tiny. Every spent contact in this sum has already added its own distinct tree in $O$. On paths with $X\to x$, we have $M_n/n^2\to Q_*$. The strict excess in fact 2 is uniform over the finite set $O$. Hence there exists $\eta>0$ such that on these paths, eventually

$$
\frac{\mathbb E[\Delta W_n\mid\mathcal F_n]}{W_n}\ge\frac{1+\eta}{n}.
$$

For this fixed $O$, the sum of the centered increments divided by $W_n$ converges almost surely. Indeed $\sum_n(\Delta W_n/W_n)^2\le\sum_{k\ge1}k^{-2}$ pathwise since any increase from $k$ occurs at most once. Taking expectations bounds the sum of the second moments of the martingale differences. The same pathwise bound controls the error in expanding $\log W_{n+1}-\log W_n$. Thus on a probability-one event the proposed limit forces $\log W_n\ge(1+\eta)\log n-O(1)$, impossible since $W_n\le n$.

This argument used the conditional expectations of the original process. There was no conditioning on the eventual support. We may intersect the probability-one events for all the finitely many candidates before considering the realized limit. Therefore $S=C$ almost surely. The connectedness and regularity of $C$ give

$$
X_a(n)\longrightarrow 1/K\quad(a\in C),\qquad M_n/n^2\longrightarrow q=d/K.
$$

In particular, all formal parities occur. Aggregating over a coarser class gives its number of formal parities divided by $K$. Equal shares on attained profiles follow also from the [equal-size fibre theorem](../before/GEOMETRY.md#one-orbit-and-a-uniform-count).

## 5. Reading the history

For $a\sim b$, at most $n-m$ of the $N_a N_b$ ordered pairs of these parities have already been used. Hence the conditional probability of that ordered parity pair at the next act tends to $1/(Kd)$. The empirical frequency has the same almost sure limit. Subtract the conditional probabilities from the indicators, divide term $n$ by $n$ and apply square summability and Kronecker's lemma. The finitely many such conclusions hold jointly.

For a rival table $H$, evaluate $a^\top H b$ on the same role parities even if an earlier subtree was impossible on $H$. This defines a test of each individual equation. Each successful act contributes one necessary equation as in [the 44-act proof](LAST.md). The limiting fraction of violated equations is

$$
\frac{|\{(a,b)\in C^2:a^\top G b=1,\ a^\top H b=0\}|}{Kd}.
$$

It is positive for every $H\ne G$. Choose a shortest positive path in $G$ with endpoints where the tables disagree. If its length is one, the edge itself works. Otherwise $G$ has no chord on the path, and all comparisons within the path except the endpoints agree by minimality. The left-associated sum up to the penultimate vertex is attainable. Its comparison with the final vertex is positive in $G$ and cancels in $H$. This uses only signs and parities from tagged trees. It is the [shortest-path argument](COST.md). Moreover a failing pair $a,b$ gives the entire triangle $a,b,a+b$ with all six ordered comparisons positive in $G$ and zero in $H$. The fraction is at least $6/(Kd)$.

There are finitely many tables on these roles. Almost surely some finite prefix therefore excludes every wrong table at once. The evidence uses just successful acts with their tree syntax. The formula counts violated linear equations on parities. It does not model running an already impossible construction on the rival input.

### The two ten-role tables

For [the ten-role example](TEN.md) this fraction is **$17/32$ in either direction**. To derive it, map ten-bit role parities to pairs of five-bit masks by taking the two XOR sums. The [225 simultaneous values](Data.lean) include all pairs of site edges. They span the ten-dimensional direct sum. Holding one coordinate fixed and adding two such pairs can give any edge in the other coordinate, since each edge is a sum of two incident edges. The edges include the five unit vectors. Thus the map is an isomorphism.

For the left table by itself, the attainable set consists of every left edge with **any** right mask. Indeed a left positive product preserves the edge condition. Conversely every edge is $[ [a,b],c ]$ for some three edges with both required gates positive, by splitting it into two incident edges and splitting the first once more. The three right coordinates can independently be any three edges by simultaneous coverage. Their sum can be any even subset of the six sites, equivalently any five-bit mask. Use a triangle for size zero, repeat a cancelling pair for size two, split one of two disjoint edges for size four, and use three disjoint edges for size six. So $K=15\cdot32=480$ and $d=8\cdot32=256$.

Among ordered positive parity pairs for the left table, the two right masks consequently range uniformly and independently over the 32 possibilities in the limiting frequencies. The alternating comparison on these masks has radical consisting of the empty and full six-site subsets. Each of the other 30 masks meets 16 masks. The right comparison is positive on $(30/32)(16/32)=15/32$ of these ordered pairs. Interchanging the sides gives the reverse calculation. This is a long-run statistic of each trajectory continued under its own measure. The probability of disclosure at the next act given a still ambiguous prefix has a different denominator, the number of currently ready pairs.

## 6. How rarely particular pairs actually fire

There are two different scales in the same run.

**One individual.** Fix a tree by its index of arrival and a partner parity $b$ compatible with its parity. Work first with this tree as left operand. Write $U_n$ for the number of its acts with $b$ in that order so far. Its next such act has conditional probability

$$
p_n=(N_b(n)-U_n)/M_n
$$

after arrival. This is $O(1/n)$ eventually. The difference of the cumulative act count and $\sum p_n$ is $o(\log n)$ almost surely. To justify the bound, divide the centered indicators at time $n$ by $\log(n+1)$. For each fixed integer $L>1/q$ and deterministic start $n_0$, stop before the first $n\ge n_0$ with $M_n<n^2/L$. The sum of expected squares after stopping is bounded by $\sum_{n\ge n_0} L/(n\log^2(n+1))$. Apply martingale convergence and Kronecker's lemma. Intersect the conclusions over all $n_0$ and use the fact that eventually this stop never occurs. For a fixed arrival index and parity, use zero indicators and probabilities if incompatible.

It follows first that $U_n=O(\log n)$, then $n p_n\to 1/d$, and finally

$$
U_n/\log n\longrightarrow 1/d
$$

using natural logarithms. The same calculation holds with this tree on the right. These statements are simultaneous for all individuals by countable intersection.

**All pairs ready at one stage.** At size $n$ mark the $M_n$ ready ordered pairs. Let $A_{n,k}$ count how many of those pairs have fired by size $k\ge n$, with $A_{n,n}=0$. Each still pending marked pair remains ready. The conditional probability of serving one at size $k$ is exactly

$$
p_{n,k}=(M_n-A_{n,k})/M_k.
$$

Write $A_{n,\infty}$ for the final count. Almost surely

$$
A_{n,\infty}/n\longrightarrow 1,\qquad
A_{n,\infty}/M_n\sim 1/(qn).
$$

Here is a proof that controls the infinite future. For each $n$ stop the centered indicator sum over $k\ge n$ before the first $M_k<k^2/L$, with fixed integer $L>1/q$. Its second moment is at most $\sum_{k\ge n} L n^2/k^2=O(n)$ since $M_n\le n^2$. The sum converges in $L^2$ and almost surely. Chebyshev's inequality and the first Borel–Cantelli lemma along $n=j^2$ make the centered sum $o(n)$ almost surely on this subsequence. For all large $n$ the stop never occurs, since $M_k/k^2\to q$. Thus along the squares

$$
A_{n,\infty}=\sum_{k\ge n}p_{n,k}+o(n),\qquad
\sum_{k\ge n}M_k^{-1}\sim 1/(qn).
$$

Bounding the probability sum first by $M_n\sum_{k\ge n} M_k^{-1}$ gives $A_{n,\infty}=O(n)$. Bounding it below by $(M_n-A_{n,\infty})\sum_{k\ge n} M_k^{-1}$ then gives $A_{n,\infty}\sim n$. The total number of ordered pairs among the first $n$ individuals that ever fire, including past acts, is $n-m+A_{n,\infty}$. This is nondecreasing in $n$. Consecutive squares have ratio tending to one, giving the result at all sizes.

Consequently the history almost surely fails the [ordered-pair exhaustiveness criterion](FAIR.md) even as it identifies the entire table. The theorem also holds after any specified legal finite prefix followed by this sampling. Each such prefix has positive probability under the uniform measure from the start.

## Probability tools and limits

The only general convergence results used here are the $L^2$ martingale convergence theorem for sums of martingale differences with summable second moments, Kronecker's lemma, Chebyshev's inequality and the first Borel–Cantelli lemma. For standard references see David Williams, *Probability with Martingales*, Cambridge University Press (1991), especially Chapter 12, and Rick Durrett, *Probability: Theory and Examples*, 5th edition, Cambridge University Press (2019), Chapters 2 and 4. The centered increments are always taken relative to the history before the act. The calculations of their square bounds above require no independence between acts.

Connectivity is essential for recovery against unrestricted rival tables. [Adding an edge between different components](COST.md) can leave every realized positive history on the original table possible on its rival. The result gives almost sure finite disclosure for connected tables. It supplies neither a deterministic deadline nor a claim about mean disclosure time for arbitrary starts, and it does not infer the sampling distribution from symmetry.

## A finite waiting bound at the 44-act prefix

In [the concrete ambiguous history](LAST.md), either answer could be revealed by a single act. Here is a quantitative guarantee if the stated external sampling is imposed **from that point onward**. Let $T$ count additional acts up to and including the first one impossible on the other side. For each of the two starting assignments,

$$
\Pr(T>r)\le\prod_{j=0}^{r-1}\frac{46+j}{53+j},
\qquad \mathbb E[T]\le\frac{52}{6}=\frac{26}{3}.
$$

Indeed, every common continuation retains all 54 trees. Every later individual has a joint value among the 225 candidates since both histories use only positive edges. The [seven-partner count](READY.md) is over this entire finite set, so it still applies, independently of which common acts intervened. A one-sided pair has never been spent on a common history. At size $n$ there are therefore at least $7n$ decisive ordered acts, counting from their first operand, among at most $n(n-1)$ ready acts. Multiplying the successive survival bounds proves the claim for the tail.

More generally if the guaranteed count per actor is $b>1$, put $V(n)=(n-2)/(b-1)$. Until disclosure, one act costs one and the expected remaining potential is at most $(1-b/(n-1))V(n+1)$. These sum to $V(n)$. Summing this inequality up to any finite horizon bounds the truncated waiting time. Monotone convergence gives the stated expectation bound at $n=54,b=7$. At [stage 215](BALANCE.md) of that specified common history each joint value has a representative, so $n=225,b=56$ yield $213/55$.

Even without uniformity, any conditional selection probabilities assigning each ready ordered pair at least $\alpha_n/[n(n-1)]$ give almost sure disclosure from the 44-act record if $\sum_{n\ge54}\alpha_n/(n-1)$ diverges. The chance of surviving forever is bounded by the product of $1-7\alpha_n/(n-1)$. No independence assumption is needed. This assertion concerns this pair of assignments. The general convergence proof earlier used the precise uniform distribution.

[Exposure.lean](Exposure.lean) proves the squared gross-count bound from the two incidence estimates, the pairing and strict excess in section 4, closure of outside contacts, and the arithmetic of the last two waiting inequalities. [Weights.lean](Weights.lean) verifies the 480 positive replies out of 1,024 mask pairs. [The independent enumeration](logs/census.txt) gives 65,280 violated equations out of 122,880 for the specified rival in both directions. These checks do not formalize the probability theory.

[Using the actual 54 individuals](WAITING.md) sharpens the mean bound from $26/3$ to $28/11$. A separate three-individual continuation proves a polynomial lower bound on the tail, so the probability of waiting cannot decay exponentially.
