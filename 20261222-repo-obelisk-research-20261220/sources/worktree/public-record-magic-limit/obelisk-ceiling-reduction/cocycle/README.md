# Cocycle collapse from a signed word count

**The marked anticommutation graph suffices.** For every finite menu, counting paired words determines the full signed operator norm at each integer weighting. A single finite count length per graph, with a bounded search over multiplicities, suffices to decide the asymptotic collapse criterion. The largest anticommuting clique can stay bounded even as visibility tends to zero.

## Input, scope and invariant

Use the [previous reduction](../README.md) with fixed positive even weight $d$, zero coherent qubits, unrestricted measurement at storage, unlimited classical flags, fixed $0<\delta\le1$ basis failure allowance and fixed $0<\epsilon\le1/2$ public BSC crossover. The comparison also applies to the spectral quantity on any nonempty finite menu, independent of those operational choices.

Take one vertex per requested Hermitian involution $U_i$. Put an edge $B_{ij}=1$ when $U_iU_j=-U_jU_i$, and 0 when they commute. For twisted shifts this is the binary commutator restricted to the requested displacements. No generator labels, product relations, dimension or cocycle representative are needed once the graph is known. Arbitrary changes of the physical menu are outside this statement.

Give vertex $i$ a nonnegative integer multiplicity $a_i$ and put $D=\sum_i a_i>0$. A word of length $L$ has $a_i$ choices of color at each occurrence of $i$. Ignore colors when pairing. Discard words with an odd multiplicity of any vertex. In the rest, pair each vertex's first occurrence with its second, third with fourth, and so on. Count a crossing only if the two arcs have interleaved endpoints and their labels are adjacent. Define
$$
C_L(B,a)=\left|\#\{\text{even crossing count}\}-\#\{\text{odd crossing count}\}\right|.
$$
Only even-multiplicity words enter either count. This is entirely combinatorial. Equivalently, move the first letter to its next copy, changing sign each time it passes a neighbor, delete the pair and continue. Passing both ends of a nested pair changes the sign twice or zero times. A missing partner gives zero.

**Finite test.** For $m$ vertices choose the smallest $L=2^{n+1}\ge m$, $n\ge0$. For a positive integer $k$, search over
$$
1\le D\le(2k+1)m,\qquad a_i\in\mathbb N,\qquad
k^L C_L(B,a)\le D^L.
$$
Call existence of such a multiset $T_k(B)$. One integer invariant is the largest passing $k$ (or zero for an empty set). The search can stop at $2m$. Indeed the converse estimate below gives $G\le 2/k$ for a pass, and averaging the signed sum against a single sign isolates $p_i U_i$, so $G\ge1/m$. Test monotonicity is unnecessary.

For any sequence of these graphs,
$$
\boxed{G_j\longrightarrow0\quad\Longleftrightarrow\quad
\text{for each fixed }k\ge1,\ T_k(B_j)\text{ eventually passes}
\quad\Longleftrightarrow\quad
\max\{k:T_k(B_j)\}\longrightarrow\infty.}
$$
The previous sandwich $\delta[2\sqrt{\epsilon(1-\epsilon)}]^dG_j\le V_{0,j}\le G_j$ transfers this equivalence to the public-record question. If the prefactor goes to zero, the reverse implication for visibility need not hold.

The test avoids the optimization over assignments of operator signs. It is still exponential in general. [verify.py](verify.py) computes counts by storing a signed integer per subset of vertices. To prepend $i$, change sign for each occupied neighbor smaller than $i$, toggle membership of $i$, and multiply by $a_i$. The empty subset after $L$ steps gives the signed tally. This works by commuting the letter into an ordered product and cancelling its square. The ordering is computational and does not change the answer.

## Why the criterion is sharp

For integer weights write $H_\sigma=\sum_i\sigma_i a_i U_i$ and $R(a)=\max_\sigma\|H_\sigma\|$. Averaging the expansion of $H_\sigma^L$ over independent signs kills every word with an odd-occurring letter. Every remaining word equals its crossing sign times the identity by the involution and commutation relations. Hence
$$
\sum_{\sigma\in\{\pm1\}^m} H_\sigma^L=2^m C_L(B,a)\,I.
$$
For even $L$ all summands are positive, so the signed tally before taking absolute value is nonnegative. The Lean proof uses the norm of this scalar operator directly. One summand is bounded above by their sum in positive order. Conversely the norm of the average is bounded by the maximum. Thus
$$
C_L\le R(a)^L\le 2^m C_L.
$$
For each fixed multiset this yields the **exact closed threshold**, including equality and $t=0$,
$$
R(a)\le t\quad\Longleftrightarrow\quad
C_{2^{n+1}}(B,a)\le t^{2^{n+1}}\text{ for every }n\ge0.
$$
If $R>t$, the ratio $(t/R)^{2^{n+1}}$ eventually falls below $2^{-m}$. Normalizing by $D$ and using density of rational distributions in the simplex recovers the exact spectral value as the infimum over nonempty multisets of $\sup_n C_{2^{n+1}}^{1/2^{n+1}}/D$. The norm changes by at most the $\ell^1$ change in weights, uniformly in signs. This last density observation is not needed for the finite collapse test.

For collapse only one dyadic length per graph is needed. Let $G$ be the minimum of $R(p)$ over probability vectors. The minimum exists by continuity and compactness. If $G\le1/(2k)$, round **up** by setting $a_i=\lceil 2km p_i\rceil$. The total is between $2km$ and $(2k+1)m$, and the worst signed norm is at most $2km/(2k)+m=2m\le D/k$. Hence $T_k$ passes. If $T_k$ passes then $R(a)/D\le 2^{m/L}/k\le2/k$. In particular $T_{2k}$ implies $G\le1/k$. These implications prove the sequence equivalence, without exchanging a limit with an optimization. The factor two is a finite approximation guarantee, not an asserted optimal constant.

## A bounded-clique family that collapses

For every prime $q$, label $N=q^2$ variable coordinates by $(x,y)\in\mathbb F_q^2$. Add $d-1$ further coordinates with zero comparison rows. Define the symmetric incidence matrix
$$
A_{(x,y),(u,v)}=1\{y+v=xu\}.
$$
Remove loops to obtain the binary alternating form $B$ on variable coordinates. Pull it back by projection from the even group. The strict upper triangle supplies a binary cocycle. Normalize the regular shifts individually to Hermitian involutions, allowing a factor of $i$ if the original square is $-I$. The $N$ requests using all $d-1$ extra positions and one variable position have commutator graph $B$. Weight only these requests, uniformly, in the minimization. This is an upper bound for the **full** menu.

**Cancellation bound.** Every row of $A$ has $q$ ones. Two distinct rows agree on one incident point if their first coordinates differ, and on none otherwise. Subtract the two defining field equations to see this. In particular the loopless graph contains no four-cycle. With $J$ all ones and $P$ the block matrix equal to one on equal-first-coordinate blocks,
$$
A^2=qI+J-P,\qquad (A-J/q)^2=qI-P.
$$
The blocks of $P$ are positive semidefinite. Fix arbitrary signs and a unit vector $v$. Put $v_i=\sigma_i U_i v$ and let $K$ be their real Gram matrix. Its trace is $N$ and its entries on distinct incident pairs vanish by anticommutation. Thus $\langle A,K\rangle$ is just the number of loops, at most $N$, and $|\langle A-J/q,K\rangle|\le\sqrt q\,N$. Consequently
$$
\frac1q\bigg\|\sum_i v_i\bigg\|^2\le (1+\sqrt q)N,
\qquad G^2\le\frac{1+\sqrt q}{q}\longrightarrow0.
$$
The use of real Gram entries is valid for complex Hilbert spaces by taking the real part. This estimate is uniform in every signing and depends only on the commutation relations.

**Why the full menu has bounded clique number.** Regard each request as a $d$-set, including the zero rows. A clique consists of sets with binary comparison one for every distinct pair.

1. For $r$ disjoint sets in a clique there is at least one graph edge between each two sets. Their union spans $v=dr$ vertices and at least $\binom r2$ edges. If the average degree is $b$, counting length-two paths and using Cauchy–Schwarz gives $b(b-1)\le v-1$. Indeed two distinct endpoints have at most one common neighbor. Since $b\ge(r-1)/d$, this bounds $r$ by a constant $R_d$ depending only on $d$. For instance $R_d=4d^3+2$ works. For $r>R_d$, $b\ge(r-1)/d>2$ and $b(b-1)\ge(r-1)^2/(2d^2)>dr$.
2. A maximal disjoint subfamily has union of size at most $dR_d$ meeting every member of the clique. Among members containing a given vertex $x$, split by the bit $B(\{x\},S)$. Within either class removing $x$ leaves distinct $(d-1)$-sets still pairwise comparing to one, since the two extra bits cancel. Starting with $K_0=1$, $K_d=2dR_dK_{d-1}$ bounds the entire clique independently of $q$.
3. For the all-pair case one can take **99**. With $d=2$ the disjoint bound gives $(r-1)(r-3)\le8r-4$ for $r\ge3$, hence $r\le11$. At a fixed endpoint $x$, the other endpoints in each bit class must form a base clique. The non-neighbor class has size at most three. The neighbor class has size at most two since adjoining $x$ still gives a clique, and a four-clique contains a four-cycle. Thus at most five requests use each endpoint. A maximal matching of at most eleven requests covers the family and counts each matched request twice, giving at most $11(2\cdot5-1)=99$. This explicit bound need not be tight.

The construction disproves necessity of growing cliques for every fixed positive even weight. To get a sequence at every sufficiently large charge count, pad using zero rows between successive primes. The proof of the clique bound tolerates arbitrary padding, and the selected subfamily still gives the same spectral upper bound. This is a result for complex Hermitian normalization of a sign cocycle. Requiring strictly real Hermitian lifts on every weight-two request would exclude these examples.

**Control with the same clique number.** Since the collapsing family has integer clique number in a bounded range, some infinite subsequence has constant clique number $c$. Freeze one member of that subsequence and adjoin arbitrarily many zero coordinates. To avoid changing the menu, first supply at least $d$ zero coordinates throughout both families. The projected nonzero requests are then exactly all variable sets of sizes one through $d$, with repetitions that commute and have identical graph neighborhoods. Zero projection contributes only isolated vertices. Padding preserves the clique number. In the frozen family the finitely many projection types are commuting classes. Select a class uniformly, jointly measure its members, and randomize the remaining answers. This gives a positive constant lower bound for $G$ independent of padding. Equivalently for every signing optimization at least one class has that much probability mass and its commuting elements admit an aligning joint eigenvector. Thus even identical clique numbers along sequences can yield opposite outcomes.

## Tests and proof boundary

The [test log](tests.txt) includes exact maximum-clique searches. Vertices of the full pair graph are all unordered pairs, including the extra endpoint. The last column is an analytic upper bound evaluated numerically, capped here by one.

| Field size | Physical charges | Base clique | Full pair clique | Upper bound on $G$ |
|---:|---:|---:|---:|---:|
| 2 | 5 | 2 | 5 | 1 |
| 3 | 10 | 3 | 7 | 0.954298 |
| 5 | 26 | 3 | 10 | 0.804496 |
| 7 | 50 | 3 | 12 | 0.721680 |

The search uses greedy independent color classes as branch upper bounds and verifies the winning vertices. For odd $q$ it quotients the first choice by the verified automorphisms $(x,y)\mapsto(ax+b,a^2y+abx+b^2/2)$, $a\ne0$. Any clique meeting the first remaining orbit can be moved to contain the chosen representative. The unquotiented search also checks the answers through $q=5$. The incidence identities are checked through $q=31$ at the primes listed in the log. These samples do not establish boundedness. The uniform proof above does.

Two finite controls help distinguish the role of the invariant.

* On four marked tests a single edge and a two-edge path, padded by isolates, both have rank two and clique number two. Their unweighted length-four tallies are 36 and 32. The [Obelisk recovery run](records/collision.out.json) and [native finite run](records/swap.out.json) show the lost distinction and a one-probe repair. The native operator calculation gives $XZXZ=-I$ and $XXZZ=I$. The [axes control](records/axes.out.json) checks the signs of the two computational inputs with the $X$ and $Z$ effects. The [local grid run](records/grid.out.json) is a separate sign-grid control. Both native receipts [replayed](engines.txt). A difference in a single tally need not imply different optima.
* On **five** marked tests take a five-cycle versus two disjoint edges and an isolate. Both have binary rank four and clique number two. Their uniform fourth tallies are 45 and 57. Their actual values differ. For the cycle the objective is convex and invariant under rotation by the word identity, so uniform weights minimize it. Squaring the unnormalized signed sum gives $5I+2C$, where $C$ sums five signed products on nonedges. Those five products pairwise anticommute, checked by binary comparisons. Hence $C^2=5I$ and its spectrum contains both signs, since a normalized signed difference of two summands anticommutes with $C$ and is invertible. Thus $G=\sqrt{5+2\sqrt5}/5$. For the split graph, the two pair sums and the isolate commute. Their absolute eigenvalues are the two pairwise Euclidean lengths and the isolated weight. Aligning signs on a joint eigenvector attains their sum. Minimizing gives $1/\sqrt2$. These are marked submenus, distinct from the full-shell counterexample above.

[Collapse.lean](Collapse.lean) proves the exact signed-word identity, upper and lower estimates, the bounded integer test in both directions, the **sequence equivalence** in `collapse_iff` and the **closed pointwise threshold** in `exactThreshold`. The assumptions are a nontrivial ordered C-star algebra with its star order and Hermitian involutions obeying the supplied pairwise signs. The proofs allow arbitrary additional dependencies. The graph examples, finite-field estimates, clique proof, dynamic-program implementation and transfer through the earlier public-record sandwich are written mathematics or executable checks. The [Lean log](lean.txt) records the seven standard-axiom reports.

Reproduce inside this directory with the existing read-only v7 cache.

~~~sh
zsh check.sh
python3 -B verify.py
python3 -B engines.py
shasum -a 256 -c old.sha256
~~~

## 1. What the record forced

The full marked commutator fixes every paired-word sign. The integer tests recover exactly whether the sequence collapses. No information about how the requested involutions multiply beyond pairwise signs and their squares enters these tests.

## 2. What it did NOT force

Rank and largest clique together do not determine even the finite five-test optimum. A growing clique is sufficient for collapse, but is unnecessary even for the full pair menu. The operational transfer assumes a fixed positive failure budget and positive crossover. The counterexamples use the freedom to normalize complex phases.

## 3. Exact minimum repair

For the two-case finite collision, zero additional distinguishing bits fail and one bit suffices. For the general problem the paired-word test is an exact sufficient replacement for the spectral optimization. No claim of minimal computation or minimal description length is made.

## 4. Next foundational reduction

Determine whether a polynomial-size certificate can replace the multiset search. One direction is to compare the best weighted orthogonality bound on the graph with the paired-word threshold. Equality or a dimension-independent comparison would give a much smaller test. Neither is assumed here.
