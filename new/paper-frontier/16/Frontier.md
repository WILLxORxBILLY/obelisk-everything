# The last independent sign

## Statement and units

Let $d$ be even, bounding the nondegenerate binary comparison space. Allow **any** roster of independent nonzero actor grades, arbitrary alternating comparisons $\Gamma$, any initial guard column $h$, normalized squares one, reversal and total calls. A miss costs one and does nothing. The target may be in the actor span. This is the [Checkpoint 15 contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9699806743afab2e52129fb721326f679bd5908f/new/paper-frontier/15/Tree.md#L3-L19). It differs from literal sums of two parents, from choosing a single start for a hit-only return and from a fixed quota.

A relation fixes every reachable grade. Its sign column is a binary function on these grades. Let $K_L$ be the span of the columns of relations of at most $L$ calls, $K$ the full kernel. Define $b$ as the first $L$ with $K_L=K$, including zero for a trivial kernel. Let $B(d)$ maximize $b$ over this contract. Thus $B$ prices the last independent direction. No conjugation is free.

**Theorem, with finite computation.**
$$
 B(2)=0,\quad B(4)=12,\quad B(6)=28,\quad B(8)=55 .
$$
Restricting to exactly eight independent actors in dimension eight gives **36**, strictly smaller than 55. The maximum uses seven actors. The sharper rank budget matters more than the vertex count alone.

For all even $d\ge8$,
$$
 \max(55,4d-4)\le B(d)\le d^{O(1)}.
$$
An effective recurrence and a structural polynomial bound are given below. I do not have a matching all-dimensional asymptotic or a closed sharp formula above eight. In particular the numerical sequence does not justify extrapolation.

## A word matrix and a trace identity

For one connected component on $n$ actors let $x$ be the current mask of odd hits, initially zero. Current guards are $h+\Gamma x$. Applying $i$ toggles $x_i$ by guard bit $i$. For a word applied starting at an arbitrary guard column $y$, keep a matrix $X$, initially zero, such that the additional hit mask is $Xy$. Set $V=I+\Gamma X$. At letter $i$, put $v=V_i$ (row notation) and perform the updates using the old rows,
$$
 f(y)\gets f(y)+(vy)\sum_{j>i}\Gamma_{ij}(X_j y),
 \qquad X_i\gets X_i+v .
$$
These are binary operations. The sign $f$ counts reordering of the hitting factors alone. On zero final mask it agrees with the actual sign independent of the initial representative. In particular it is a polynomial of degree at most two with no constant term.

**Lemma.** Every prefix satisfies
$$
 X+X^t=X\Gamma X^t,\qquad V\Gamma X^t=\Gamma X .
$$
The first equality holds at zero. On adding $e_i v$ to $X$, the quadratic cross term at $(i,i)$ is zero by alternation. Assuming the first equality gives the second by expansion. Thus $v\Gamma X^t=(\Gamma X)_i=v+e_i^t$, exactly the row needed for the cross terms, since the two diagonal corrections cancel. This proves induction.

Contract a quadratic with the comparison table by $T(y_i y_j)=\Gamma_{ij}$, including $T(y_i^2)=0$. Equivalently this reads an XOR of polar differences. The increment in $T(f)$ is
$$
 \sum_{j>i}\Gamma_{ij}(v\Gamma X_j^t)
 =\sum_{j>i}\Gamma_{ij}v_j.
$$
It telescopes. For every word,
$$
 \boxed{T(f)=\sum_{i<j}\Gamma_{ij}X_{ij}.}
$$
This is the obstruction. Closing the **universal** hit matrix forces trace zero. Closing on the installed guard orbit can leave a nonzero matrix with trace one. For a restricted sign function the trace has meaning only if the contraction descends to that orbit.

## Which matrices close?

For a nonzero start in a connected graph, attainable masks affinely span the entire actor coordinate space. If some actor can hit, a difference of reachable masks gives its unit vector. On a neighbor, that hit toggles the guard, so the neighbor can hit on one of the two states. Propagate along paths. Thus the span of attained guard columns is exactly
$$
 U=\operatorname{im}\Gamma+\langle h\rangle.
$$
A grade relation is exactly $XU=0$ by independence. In particular $X\Gamma=0$, and the matrix lemma makes $X$ symmetric. Full rank forces $X=0$. For radical dimension one with generator $r$, the only additional possibility is $X=rr^t$, requiring $h\cdot r=0$.

Set $q(z)=\sum_{i<j}\Gamma_{ij}z_i z_j$. The identity
$$
 q(Xy)+{\bf1}^t Xy=y^t Xy
$$
holds on all $y$ since on toggling a bit the two sides change equally by the hit rule. In the rank-one residual case use $r\cdot y=1$ to obtain $q(r)+|r|=1\bmod2$. By the trace formula, a trace-one direction therefore requires
$$
 q(r)=1,\qquad |r|\ \text{even}.
$$
These conditions screen candidates. They do not by themselves prove the existence or the cost of the direction.

**Examples of the distinction.** In the extremal graph the first 20 independent directions occur by length 20. They have trace zero. A word of length 55 has residual $rr^t$, undetectable by its grade action on the chosen orbit. Its sign is negative on 28 of 63 masks and has trace one. A word with this residual is not a universal matrix identity. The zero residual test alone would reject a genuine installed loop.

## Generating the trace-zero part

On an induced odd cycle $C$ of length $g$ choose a distinguished edge-actor $i$ in the token-circle chart. Use the remaining $g-1$ calls along the complementary path, then reverse all but its last call. Follow with $i$ and repeat the block. The price is $4g-4$. Conjugating transvections along that path gives the transvection with direction the sum of path actors, by successive neighbor additions. This direction compares zero with $i$ (two endpoints), so the block squared restores the entire hit mask for every $y$, also in an ambient graph.

The sign polynomial of this word is
$$
 y_i\left(1+\sum_{j\in C}y_j\right)=
 \sum_{j\in C\setminus\{i\}}y_i y_j .
$$
Indeed the two effective guards are $y_i$ and the sum of the other cycle guards. When either vanishes the corresponding palindrome or single call is a miss at its midpoint, hence the signed subword cancels by reversal. Both guards are unchanged by the two effective operations. When both equal one the start has even parity on the cycle. The complementary paths wind the two endpoint labels twice with opposite senses. By the [circle proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9699806743afab2e52129fb721326f679bd5908f/new/paper-frontier/15/Prices.md#L40-L62) the sign is the occupancy difference across $i$, namely one. Outside actors never intervene.

For each already generated polynomial $f$, conjugating by actor $i$ substitutes $y\mapsto y+\Gamma_i^t y_i$. The surrounding lifts cancel because the middle word fixes the grade. Enter the difference from $f$ with cost raised by two. [Elimination](span.py) visits in increasing price, keeping an independent list. A retained combination means a span of words individually within the stated price. Transporting such a combination preserves that interpretation. This yields a certified subspace $W$ of universal words. Every element has trace zero.

## Why the upper certificate is complete

Represent a quadratic by its $m=n(n+1)/2$ coefficients (diagonal means linear). Let $Z(y)$ be the vector of all coordinate monomials. For each nonzero $y$ annihilating $W$, independently run the mask transitions from $y$ and try to assign one consistent cumulative sign to each reachable mask. Equality along every directed edge certifies zero sign on all closed paths from that start, by telescoping. Denote the verified vectors by $Z_0$.

[The finite test](frontier.py) verifies, for each eligible seven- and eight-actor connected nonbipartite graph,
$$
 \dim W+\operatorname{rank}(\{T\}\cup Z_0)=m .
$$
The annihilation tests are exact bit operations. Every word with $X=0$ is zero against these functionals by the trace lemma and closed-path tests. Therefore its polynomial lies in $W$. This is an upper certificate, not just a count of examples. On all these graphs the largest sufficient generating costs for $W$ are respectively 30 and 36.

For seven actors with rank six there is one subtlety. A word with $X=rr^t$ need not be a loop on a blind start outside $r^\perp$, so one cannot invoke that closed-path argument there. [The replay](span.py) separately checks that whenever $q(r)+|r|=1$ the universal seed span already has dimension 27, the full trace hyperplane. Thus trace-zero residuals cost no extra direction. If $q(r)=1$ and $|r|$ is even, at most one further direction is needed. The following computation buys exactly that missing direction whenever the installed orbit can see it.

## The odd residual and the 55-call witness

There are 102 eligible seven-actor graphs passing the trace-one screen. For each, [the collision program](meet.cpp) runs breadth first on matrices $X$ modulo $rr^t$ with one extra comparison bit, $T(f)$. Right multiplication by a call is well-defined on these classes because $\Gamma r=0$, so both $v$ and the trace increments are independent of representative. Two words arriving at the same class induce the same mask transformation on $r^\perp$. A difference of trace bits gives residual $rr^t$ on their relative loop. Equivalently, continue the two representatives by the same reversed suffix. Their matrix difference stays $rr^t$ since the increments agree. The argument also covers the single-start comparison functional used below when its guard lies in $r^\perp$.

Keep the first path to each matrix class. Compare every layer transition with that stored lift. If an invisible collision with desired disagreement has length $L$, split its word into halves. At the meeting point at least one half disagrees with the stored path. A first discrepancy on a path appears as a tested edge, so the first discrepant search radius is $\lceil L/2\rceil$. Within the terminal layer direct checks or parity are needed to distinguish the two possible lengths. In particular a discrepancy from level 27 to level 27 gives 55, and completion through level 26 rules out even 54 by the half split.

For the worst graph the binary comparison row masks, initial guard and radical are
$$
 \Gamma=(16,28,98,2,3,68,36),\quad h=1,\quad r=108 .
$$
Use zero-based actors and low bits first. The word is

**0121312401231415213401462134526125041260431254104312614**

The [independent direct traversal](full.cpp) removes any ambiguity about terminal-layer ordering. It keeps all 63 output mask indices for every grade map, keyed by an affine basis. From 1,451,520 maps the complete sorted minimum basis lengths are
$$
 8^2,\ 10^2,\ 12^5,\ 14^4,\ 16^3,\ 18^2,\ 20^2,\ 55^1 ,
$$
where exponents are multiplicities. [Every generating word and its sign column](full.txt) is replayed independently. In particular the rank is 20 through budget 54 and 21 at 55.

## An observable linear obstruction in the model

The guards on the live orbit are 63 distinct columns. Their quadratic evaluations have rank 21. The trace is their linear combination, in fact
$$
 T= Z(1)+Z(12)+Z(14)+Z(17)+Z(54)+Z(86)+Z(114).
$$
[Independent elimination](checks.py) verifies this exact equality. The corresponding seven signs of the long word are $0,0,1,1,0,1,0$. Every transported odd-cycle direction vanishes against their XOR. Any family drawn entirely from such directions misses the long word. This gives a falsifiable obstruction to reducing arbitrary incidence to localized cycle transport.

The seven-row trace panel is itself **minimum** among row families expressing this functional on the entire homogeneous quadratic space. Its representing symmetric matrix is the sum of seven binary outer products. The matrix $\Gamma$ has rank six, so at least six terms are needed. Six cannot suffice since zero diagonal forces their vector sum to vanish, making them dependent. This statement concerns the universal functional. Under other promises, or if a known word only needs testing against one alternative, fewer reads can suffice.

The [native program](Witness.obl) uses normalized four-slot signed words with masks $1,2,32,36,48,67,207$, low four bits for X and high four for Z. Each has even X–Z overlap and the pair signs give the specified $\Gamma$. The [emitter](emit.py) specializes hit lists at the computed guards. The interpreter multiplies the actual terms with enact, checks the answer by force and detects the failed constant decoder by derive. [Lean](Law.lean) separately executes the bit updates for the seven probes and checks the final mask on all 128 guards.

The panel is a formal diagnostic under common sign calibration. An observer seeing only grades or conjugations cannot read these signs. Seven authenticated preparations, retained baselines and permission for matched returns are additional resources. No physical execution, source authentication or scheduler follows from this certificate.

## Coverage and independent lower bounds

A binary alternating matrix on $n$ independent actors, of rank $s$, embeds in nondegenerate dimension $d$ exactly when $2n-s\le d$. Indeed each radical vector needs a dual partner outside the span. Adding such partners suffices, and every guard functional extends. Components act independently with additive signs since they commute across components. Projecting a grade loop to a component preserves its loop property and does not increase length. Conversely all single-component loops are available. No disconnected graph increases the maximum.

For a bipartite graph every grade loop has zero sign. At a fixed input mark each edge by parity of earlier visits to one end on visits to the other, counting only hits. This is symmetric since each actor has even hits. The guard equation summed over hits at a vertex forces even incident degree. An Eulerian subgraph of a bipartite graph has even size, proving the claim.

The census thus needs only connected nonbipartite graphs. [Small cases](scan.py) use NetworkX's graph atlas through six vertices, discarding matrices above budget. Nonzero initial guards are covered by orbits of the guard action. Rechoosing the origin at a reachable mask translates the entire mask chart, preserving loop signs. For each grade map store its shortest signed lift. For each edge $g\to gs$ take the sign difference at its endpoint with price $d(g)+1+d(gs)$. These are loop columns by reversal. They generate the exact filtration since every loop decomposes into such edges, inserting inverse pairs, and each edge price is bounded by the loop's prefix plus edge plus reversed suffix. Reverse edges duplicate the same column. The code processes same-level collisions before the next level.

[Graph expansion](graphs.py) uses the seven-vertex atlas and adjoins a vertex with every nonempty neighborhood. Every connected graph has a vertex whose deletion leaves it connected, by taking a spanning-tree leaf. Canonical labeling with nauty removes duplicates, leaving 11,117 connected eight-vertex graphs before filtering. The upper certificates cover 630 seven-actor cases and 3,961 eight-actor cases. [Small data](scan8.json) · [Large data](frontier.json).

## What fixes the maxima?

At four actors in dimension four the largest price is 12. At six actors in dimension six the graph with rows $(18,37,10,20,9,2)$ and $h=1$ reaches 28. It is a five-cycle with a leaf. The largest price anywhere in the small census under budget eight is still 28.

For seven actors under budget eight the only possible comparison rank is six. The upper certificates plus the 102 exceptional words, each verified on **all** initial columns, give the bound 55. The extremal rank jump above attains it. For eight actors the rank must be eight, so $X=0$ and the maximum seed price 36 suffices. To check sharpness, take
$$
 \Gamma=(2,25,192,66,34,144,12,36),\qquad h=1.
$$
This is a seven-cycle with a leaf. [Dual elimination](dual.py) finds the starting-row functional $Z(1)$, silent on the earlier seed span. A search on full $X$ with that bit sees no disagreement through half-depth 17, then obtains

**012314105725413623145754132630143010**.

A full-rank grade relation has even length. To see this without assuming a parity invariant for arbitrary presentations, the row update changes just one row of $X$. If $e_i$ lies outside the column space and $v$ outside the row space the rank increases by one. In the other case $e_i$ lies in the column space exactly when $v=e_i^t+\Gamma_i X$ is in the row space, because $X$ and $X^t$ have equal image by the matrix lemma. Take $Xz=e_i$. Then $vz=z_i$ and the quadratic identity gives $z_i=1$. The rank drops by one, since $X(I+zv)$ loses precisely that image direction. Thus the parity of length equals that of $\operatorname{rank} X$. This excludes length 35. A single nonzero linear functional silent on every shorter relation certifies the lower bound for an entire basis. The [stored collision](frontier.json) restores every mask.

## An all-dimensional bound via radical reduction

There is an exact finite recurrence for arbitrary dimensions from the grade-edge filtration above, maximizing over $n\le d$, $2n-s\le d$ and one start per orbit. More can be said about the necessary word length. Let $H$ denote the transvection image on $V/R$, where $V$ is the actor space and $R$ its radical of dimension $k=n-s$. Let $D$ be its generator diameter. For a connected active graph of at least two actors,
$$
 b\le 2\left[D+(sk+s+4k)(2D+1)\right]+1 .
$$
This need not be tight. Its point is the dependence on the irreducible quotient instead of the size of the full grade or signed group.

By affine span the grade group is its group of affine maps on $V$. The linear parts fix $R$ pointwise and act on $V/R$, so projection onto $H$ is well-defined. Choose length-at-most-$D$ lifts of every element of $H$. The edge construction generates the projection kernel $J$ by words of length at most $2D+1$. Splitting $V$ into quotient and radical coordinates $(u,z)$, every member of $J$ acts as
$$
 (u,z)\longmapsto(u+a,\ z+Bu+c).
$$
The pair $(a,B)$ adds and uses at most $s+ks$ binary dimensions. The kernel of this further projection is central translation by at most $k$ bits. Squares and commutators of the short generators cost at most four such factors. Modulo those central elements the group is elementary abelian. Its dimension is at most $s+ks+k$. Hence in general one may use $s+ks+5k$ factors by this argument alone.

To get the displayed sharper coefficient, let the squares and commutators span $j$ central bits. The abelian quotient has dimension at most $s+ks+k-j$, and restoring these $j$ bits takes at most $4j$ factors. The sum is at most $s+ks+4k$. Lifting $H$ first and correcting the residual bounds grade diameter. Applying the edge argument once more proves the stated inequality.

## Why this is polynomial, and what remains open

The action on $V/R$ is irreducible. A nonzero invariant subspace has a vector pairing nontrivially with some actor, since the actor images span and the quotient form is nondegenerate. Subtract its transvection image to get that actor, then propagate along the connected graph. Each generator projects to a genuine transvection.

Apply the classification in [Eberhard, arXiv:2308.07086v3](https://arxiv.org/pdf/2308.07086v3), Theorem 1.4, pp. 3–4, over the prime field of order two. Apart from bounded dimensions, the possibilities are classical groups or the symmetric groups in case (6). Theorem 1.2 gives $D=s^{O(1)}$ for the classical cases. In the symmetric cases (see also §6 of that paper, pp. 18–19) the deleted permutation module has dimension one or two below the permutation degree. A product of $j$ disjoint swaps has rank of difference from identity $j$ on the permutation module, losing at most two on passage to the deleted quotient. Thus a transvection has $j\le3$. Above degree six there is a fixed point. It permits every pair-difference to be produced from an even vector by using that fixed point to adjust parity, and the all-ones vector cannot lie in the image. Consequently $j=1$. The transpositions form a connected graph and path routing gives quadratic diameter. Bounded dimensions can be absorbed into the constant. This proves the polynomial claim. For a numerical fallback one can always use $D\le |\mathrm{Sp}_s(2)|-1$ or compute $D$ in the quotient. No small explicit exponent is inferred from the asymptotic theorem.

The lower bound comes from embedding the seven-actor example in any larger even dimension and from the [broom extremum](../15/Tree.md). An exact general maximum above eight, a sharp growth rate and a method to recognize every trace obstruction directly from incidence remain open here. The unresolved part concerns generation, not the uniform star problem. No priority claim is made.
