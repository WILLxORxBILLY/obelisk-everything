# Even batches hide the endpoints, while the selected seas separate

Here the unknown object is a minimum recorder from [Two](TWO.md) with empty first-pair intersection. Use named addresses and permit black-box **append-only** batches starting empty. Observe the final raw supplementary bit, with no peeking at intermediate tags, routing permissions or motion tables. This is a protocol about learning the installed recorder. It must be distinguished from running the controller when its addressing is already known.

## 1. Exact calibration and a new collision

Write $r_0$ for the empty bit, $r_i$ for each singleton bit. Reverse the path enumeration if necessary in the last formula of Two, using the inversion difference $\binom{k}{2}$. There is a directed order $<$ with
$$
p(w)=\operatorname{inv}_{<}(w)+(k+1)r_0+\sum_{i\in w}r_i\pmod2 . \tag{3}
$$
Conversely every such choice is attainable by recoding the sorted path implementation, with a free affine append update. The complete table is unique in these parameters. Once $r_0,r_i$ are known the pair replies compare every two labels. Thus there are $n!2^{n+1}$ different minimum raw tag functions, or $2^{n+2}$ per undirected path. This counts output functions, not syntactically different programs.

**Theorem.** All even-size responses including empty leave precisely $2n$ raw functions and $n$ possible undirected paths. The latter are all the cuts of a single cycle. Empty and ordered pairs already extract all the information in the even queries.

*Proof.* Two solutions have the same $r_0$ and singleton differences $d_i$ that reverse pair comparisons exactly across the bipartition by $d$. Read these bits in the first order. A subsequence $010$ or $101$ would give a directed triangle after the cross comparisons are reversed. Thus the string is constant or changes once. Reversing the cross pairs is a cyclic rotation, moving a prefix of length $j$ to the end. For $0\le j<n$ take
$$
d_i=1_{i\le j}\oplus c,\qquad c\in\{0,1\}
$$
in those coordinates. These are exactly the possibilities. In a batch of size $k$ containing $a$ names of that prefix, the inversion count changes by $a(k-a)$ modulo two. Including the singleton terms changes the raw answer by $k(a+c)$ modulo two. Thus all even answers, regardless of order, agree. The odd answers differ by the linear reading of $d$ on their subset. Each rotation deletes a different closing edge of the common cycle, giving $n$ distinct paths. This proof also gives a reconstruction. Choose an arbitrary first name, determine the other singleton differences relative to it from the pairs containing it, then sort by the corrected pair comparisons.

### Sharp price of locating the missing edge

Even allowing adaptive binary queries, learning just the path costs $\lceil\log_2(2n)\rceil$ **additional odd replies** in the worst case after full even data. Indeed the first odd query splits the two complementary choices for every cut, leaving all $n$ cuts possible in either branch. Even queries give no information in this family. A singleton at position $n$ determines $c$, after which singleton queries binary-search the prefix length. Nonadaptive singleton-only probes require all $n$ addresses: two neighboring choices differ on just one singleton, including the wrap using the complementary choice.

The same optimal bit price is attainable **nonadaptively** by odd subsets. Put $q=\lceil\log_2(2n)\rceil$. Pick $n$ distinct $q$-bit vectors $y_0,\ldots,y_{n-1}$ beginning with zero, with last bit zero. Put $y_n=\mathbf1$. At position $i$ install the column $y_{i-1}\oplus y_i$. Every row has odd weight by telescoping, so gives a legal odd batch. Subtract the predicted replies of the chosen even-data representative. The answer vector is $y_j\oplus c\mathbf1$, distinguishing all $2n$ raw functions. At eight addresses this needs four odd replies. Probe preparations and lengths are additional costs. If relative renamings are also hidden, the identification problem changes.

## 2. Physical consequence conditional on the earlier sea selection

For each candidate cut take the selected half-filled open path of [Vacuum](../selection/VACUUM.md). The states may be compared using the **same named occupation measurements**. Each path may have its own phase convention. Products of occupations ignore those phases, including diagonal changes of many-body basis.

**Separation theorem.** Let two unobserved cuts of the same cycle be separated by $d$ edges along the shorter arc. As $d\to\infty$, the total variation distance between their **ordinary simultaneous occupation records** tends to one. Indeed a single threshold question on a weighted integer occupancy count suffices, with the sum of the two classification errors $O((\log d)^{-1/3})$. Hence in a common occupation realization the full trace distance tends to one too. This is possible despite agreement on every even append-only tag and every unlabeled spectrum and price growth rate. The result asserts no real-world ability to prepare or measure these states.

### Proof from the finite kernel

Number the first path $1,\ldots,n$ from the proposed first cut. Write $N=n+1$. For either path in its own coordinates the occupied projection is
$$
P_{ij}=F_N(i-j)-F_N(i+j),\qquad
F_N(r)=\frac{\sin(\pi r/2)}{2N\sin(\pi r/(2N))},\quad F_N(0)=1/2.
$$
The half-filled occupation means are $1/2$. Set $m=\lfloor d/4\rfloor\ge1$. On the common named sites take weights one for $1\le i\le m$, $(2m-i)/m$ for $m<i\le2m$, and zero elsewhere. Let $X=\sum_i f_i(n_i-1/2)$ where $n_i$ denotes the measured bit. The score $2mX$ is an integer. The ramp avoids an artificial second sharp edge of the detector.

**First cut.** The determinant correlations and $P^2=P$ give
$$
\operatorname{Var}(X)=\tfrac12\sum_{ij}|P_{ij}|^2(f_i-f_j)^2 .
$$
For $i\ne j$, $|P_{ij}|\le1/|i-j|$ by the elementary sine lower bound and $\min(i+j,2N-i-j)\ge |i-j|$. At least one index of a contributing pair is among the first $2m$. The weights change by at most $\min(1,|i-j|/m)$, so
$$
\operatorname{Var}_1 X \le 4m\sum_{r\ge1}\min(1,r/m)^2/r^2\le8.
$$
Therefore the probability of $|X|>T$ in the first sea is at most $8/T^2$.

**Second cut.** In the second order the old closing edge is in the interior. For each odd $1\le r\le m$ there are $r$ unordered pairs at distance $r$ straddling this edge, with weights exactly zero and one. Both points are at least $d-m$ sites from the new ends in boundary coordinates. In these coordinates $|F_N(r)|\ge1/(\pi r)$ while $|F_N(i+j)|\le1/(4(d-m))\le1/(12m)$. Thus the second projection $Q$ has modulus at least $1/(5r)$ on those pairs.

A growing variance alone does not prove separation. For the characteristic function $\phi(t)$ of $X$ put $U=\operatorname{diag}(e^{it f_i})$. The Slater determinant gives $|\phi(t)|=|\det(Q U Q|_{\mathrm{ran}Q})|$ by expanding the determinant in occupied minors. Hence
$$
|\phi(t)|^2
=\det(I-Q U^*(I-Q)U Q|_{\mathrm{ran}Q})
\le \exp\left(-\sum_{ij}|Q_{ij}|^2(1-\cos(t(f_i-f_j)))\right).
$$
The compressed loss is a positive contraction, so the inequality follows by multiplying $1-x\le e^{-x}$, and the trace formula follows by expansion. The crossing pairs alone imply
$$
|\phi(t)|\le \exp[-(1-\cos t) H_m^{\rm odd}/25],
\qquad H_m^{\rm odd}=\sum_{1\le r\le m,\ r\ {\rm odd}}1/r.
$$
For $T\ge1$ use the nonnegative kernel
$\int_{-1}^1(1-|u|)e^{iux/T}\,du=(\sin(x/(2T))/(x/(2T)))^2$,
which exceeds $1/2$ on $|x|\le T$. Taking the expectation and bounding the integral by the Gaussian envelope using $1-\cos t\ge 2t^2/\pi^2$ on $[-1,1]$ gives
$$
\Pr_2(|X|\le T)\le 2T\int_{-1/T}^{1/T}|\phi(t)|\,dt\le C T/\sqrt{H_m^{\rm odd}} .
$$
Take $T=(H_m^{\rm odd})^{1/6}$. The two errors tend to zero with the stated order. The constants are loose. The finite plots display exact-law calculations, not a claim of near-perfect separation at small sizes.

## 3. Minimum repair and scope

The four-bit J8 calibration is minimax for the specified unknown recorder and tag-only interface. Direct singleton **moves** would reveal path edges and fall outside the lower bound. The charge threshold is a statistical test of two supplied states. No law over primitive histories entered the classification of minimum recorders. Quantum probabilities first enter this section with an explicitly selected Slater sea. Two different cuts need not have different intrinsic physics under an unobservable permutation. Separation requires common named addresses.
