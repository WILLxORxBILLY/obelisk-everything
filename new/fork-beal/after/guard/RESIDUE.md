# Residue guards and an obstruction for sound subfunctions

[Source and tests](residue.py) · [Exact matrices and serialized circuit](residue.json) · [Replay](residue.log) · [Report 09 transfer](../factor/COMPILE.md) · [Earlier disjoint-fibre bound](../factor/SHIFT.md)

## 1. A dense circuit with few large sound routes

On a simple graph $G$ with $n$ vertices, take one raw bit $X_i$ per vertex and a separate bit $z$. Use the ordinary integer sum
$$
 T(X)=\sum_{\{i,j\}\in G}X_i X_j,\qquad
 E(X,z)=z\oplus [T(X)\not\equiv 2\bmod 3] .
$$
The payload is constant one. For each $X$ exactly one $z$ succeeds. The all-zero seed succeeds, so one valid complete assignment can even be hardcoded by evaluating every gate on zero.

A **sound route** here means *any* Boolean function $g$ of the raw seed with $g\le E$ pointwise. There is no computational condition on how $g$ was chosen. Its mass is $\Pr[g=1]$ on uniform seeds. A cut partitions seed positions into two sides. The matrix across that cut is indexed by complete assignments on each side. Ranks below are over the binary field.

**Theorem.** Suppose a given cut has an induced matching of $b$ crossing edges, meaning the graph on their endpoints contains exactly those edges. Put $m=\lceil b/9\rceil\ge16$, let $p$ be the largest power of two at most $m/16$, and put
$$
 k=2p-1,\qquad N=\binom{2k}{k},\qquad D=\binom{2k}{p-1}.
$$
For every sound route $g$ of rank at most $R$ across that cut,
$$
 \Pr[g=1]\ \le\ 4e^{-m/32}+R D/N
 \ \le\ 4e^{-m/32}+R(2k+1)e^{-k/4}.
$$
One can replace $b$ by any smaller guaranteed matching size subject to $m\ge16$. For $J$ routes satisfying the same bounds, their union has mass at most $J$ times the displayed bound, even if their cuts differ, their supports overlap and the choice of the accepting route depends arbitrarily on all the bits. Conditional on enablement multiply this bound by two.

Thus an exact union or even a union retaining inverse-polynomial mass needs large total rank when all available cuts have sufficiently large matchings. The theorem also permits the empty route or a route retaining just one seed. For such small supports the bound can be vacuous.

## 2. Proof on one cut

Freeze $z$ and every vertex outside the matching. Orient each matching edge from the row side to the column side. The score modulo three is now a constant plus
$$
 \sum_i(x_i y_i+a_i x_i+b_i y_i).
$$
The linear coefficients count fixed incident ones modulo three. Choose $m$ edges with the same ordered coefficient pair, determining the choice solely from the frozen values. Freeze all other edges. This leaves $m$ independent uniform bit pairs in a submatrix of rank at most $R$. All later arguments apply conditionally for every such freezing.

Let the histogram count the four joint types $00,01,10,11$. Except with probability at most $4e^{-m/32}$ every count is at least $m/8$. Indeed each count has distribution $\operatorname{Bin}(m,1/4)$, and the one-sided Hoeffding bound at deviation $m/8$ gives $e^{-m/32}$. Condition on any such plentiful histogram. The score residue $r$ and the value of $E$ are determined by the histogram and the frozen values. For a failing histogram soundness forces $g$ to vanish.

For a passing histogram let $\delta$ be the conditional mass of $g$. Choose $\sigma\in\{-1,+1\}$ so that changing the residue from $r$ to $r+\sigma p$ disables the seed. This is possible since $p$ is prime to three. For $z=0$ exactly one sign works, and for $z=1$ both work. Form a square grid of $N$ rows and columns indexed by $k$-subsets $A,B$ of $[2k]$. Set the first $2k$ pairs as follows.

| Sign | Row positions | Column positions | Diagonal pairs consumed | Change to score |
|---|---|---|---|---|
| $-1$ | $\mathbf1_A$ | $\mathbf1_B$ | $k$ each of 00 and 11 | $-(k-\lvert A\cap B\rvert)$ |
| $+1$ | $\mathbf1_A$ | $\mathbf1_{B^c}$ | $k$ each of 01 and 10 | $+(k-\lvert A\cap B\rvert)$ |

Here $k<m/8$ so the remaining positions can be filled with the leftover counts, in a fixed order. The two unary sums are constant throughout the grid since all varying strings have weight $k$. This verifies the last column. Apply a common permutation of all $m$ pair positions to every row and column. For a uniformly chosen permutation each fixed diagonal entry is uniform among assignments of the chosen histogram. This follows from the equal number of permutations of repeated types. By averaging some permutation makes at least $\delta N$ diagonal entries of $g$ one. The entire grid after any such permutation remains a submatrix at the original cut.

**Mask.** On the abstract subset indices set
$$
 H_{AB}=[k-\lvert A\cap B\rvert\equiv 0\bmod p]
       =\binom{\lvert A\cap B\rvert}{p-1}\bmod 2 .
$$
For the equality take the coefficient of $u^{p-1}$ in $(1+u)^a$ over the binary field, where $a=\lvert A\cap B\rvert$. Writing $a=jp+s$, $0\le s<p$, gives $(1+u^p)^j(1+u)^s$ by repeated squaring. The coefficient is one precisely at $s=p-1$, which equals $k$ modulo $p$. Thus $H$ factors as $II^\top$ where $I_{AS}=[S\subseteq A]$ for $(p-1)$-subsets $S$. In particular its rank is at most $D$. This is the modular intersection method in an elementary form. Compare [Frankl and Wilson, *Intersection theorems with geometric consequences*](https://doi.org/10.1007/BF02579457). The sound-route and histogram deductions here use the displayed proof.

**Isolation.** The gap $k-\lvert A\cap B\rvert$ lies between zero and $2p-1$, so the mask permits only zero and $p$. The first gives the diagonal. On the second gap the chosen sign makes enable false, hence $g=0$. The entrywise product of $H$ with the restricted $g$ is diagonal with at least $\delta N$ ones. This product has rank at most $DR$ by multiplying the individual rank-one expansions term by term. Consequently $\delta\le DR/N$. If $g$ is allowed to claim false positives on these disabled off-diagonal entries the diagonal conclusion fails. One cannot substitute the union of unverified candidates for the sound subfunctions in this proof.

Average over histograms and frozen values. For the final estimate use the largest term in the binomial sum to get $N\ge 4^k/(2k+1)$. The ratio $D/4^k$ is at most the probability that a fair binomial on $2k$ trials is below $k/2$, hence at most $e^{-k/4}$ by Hoeffding. These probabilities are a counting argument on the raw cube. They impose no statistical semantics on a language expression.

## 3. Fully uniform graph and encoding

The elementary de Bruijn path argument from [Report 09 §3](../factor/SHIFT.md#3-two-cuts-that-exhaust-all-possibilities) gives a self-contained instance. Set $n=2^l$, $l\ge2$. On $l$-bit vertices join each string to the strings obtained by shifting left and appending one bit. Forget orientation, delete loops and merge duplicate edges. The degree is at most four. For a cut with fraction $\alpha$ of the data on the row side, take independent uniform strings and append the second to the first through $l$ shifts. At each step the directed edge before simplification is uniform on the $2n$ possibilities. With probability $\alpha(1-\alpha)$ the endpoints go from the row side to the column side. Hence at least $2n\alpha(1-\alpha)/l$ directed edges go that way. These are distinct simple crossing edges because one orientation is specified and the two appends have distinct targets.

Greedily keep one crossing edge and discard all crossing edges incident to either endpoint or any of their neighbors. At most $2(4+1)4=40$ edges are discarded per step. The kept edges form an induced matching. For $\alpha\in[1/4,3/4]$ one can therefore take $b=\lfloor 3n/(320l)\rfloor$. Every raw order has such a cut, as does every binary leaf tree. For a tree follow a child containing more than two thirds of all data positions while possible, then use the heavier child at that node. The extra bit can be on either side. Thus with polynomially many polynomial-rank sound routes, allowing separate orders or trees, the union has mass $2^{-\Omega(n/\log n)}$. More generally any bounded-degree graph family with $\Omega(n)$ crossing edges at every such cut gives $2^{-\Omega(n)}$ by the same greedy argument.

Use exactly [Report 09's one-hot counter macro](../factor/SWITCH.md#21-the-source) with three positions initially $(1,0,0)$. For each simple edge form its product and update all three positions for that event. Complement the residue-two position and XOR with $z$. With $u$ simple edges there are $10u+3$ binary AND and $12u+5$ NOT gates on $n+1$ seed positions. In the shared bank, event formation and the three updates by $s_i+x(s_i+s_{i-1})$ give an upper bound of $4u$ products. The output complement and XOR are free there. The [exact serialization formulas](../factor/COMPILE.md#14-cost-and-verification) give source bit length $H$ and tagged CNF bit length $\Theta(n\log n)$ each, since $u=\Theta(n)$ in the displayed family. The mass upper bound in terms of $H$ is $2^{-\Omega(H/\log^2 H)}$. The CNF checks the actual gate equations and tags prefix one. The cut theorem acts on seed positions, with no assertion about arbitrary cuts among added variables.

## 4. Affine readings, edits and limits

Suppose a path of adaptive affine readings has rank $a\le t$. On a consistent transcript the fixed path imposes $a$ independent equations, because satisfying all the answers makes each next query the prescribed one. Solve for any $a$ pivot positions. Conditional on this path the other raw positions are independent uniform bits. Assume a residual sound route has rank at most $R$ across some balanced cut of these free data bits, with at least one third of the free data on either side. Raw orders or binary trees supply such cuts. If $t\le n/4$, extending the cut by placing pivots arbitrarily leaves at least $n/4$ data on either side.

Lift the residual route to the full input by ignoring pivots and multiplying by the indicator of the transcript. Ignoring pivots repeats rows and columns. A single affine equation indicator is the XOR of a row function and a column function and has rank at most two. The lifted function is globally sound and has rank at most $2^a R$. Its mass is $2^{-a}$ times the conditional route mass. Hence for every transcript the conditional mass is bounded by
$$
 2^t 4e^{-m/32}+2^{2t}R D/N .
$$
For $t=o(m)$ the same exponential conclusion holds with polynomially many polynomial-rank routes **per path**, even if the total number of leaves is large. Average over actual transcripts. This concerns free raw positions after pivot elimination. It does not bound arbitrary remixing of the remaining coordinates.

If a procedure may replace up to $e$ seed coordinates before entering the union of the original sound routes, the fraction of starts it can serve is at most the union mass times $\sum_{j\le e}\binom{n+1}j$, capped at one. This follows by taking the union of the balls around covered words. On the de Bruijn example even $e=o(n/(\log n\log\log n))$ leaves the exponential conclusion by the elementary bound $(\mathrm e(n+1)/e)^e$ for $1\le e\le(n+1)/2$. For linear matching size the same applies to a sufficiently small constant fraction of changes. Neither conclusion requires a particular algorithm for editing.

This theorem places **no** restriction on a route producing one seed independently of the start. A singleton indicator is rank one across all cuts. An accepting seed can be the constant output of a decoder even when the set of starts it accepts is the whole cube. In that case the theorem bounds the mass of its image in raw seed space, which can be tiny. It also leaves open algorithms using the source syntax to choose a useful singleton, nonlinear coordinate changes, or path families checked only after generating candidates. No conclusion about general exclusion or complexity classes follows.

## 5. Finite controls

Run `python3 -IB residue.py | diff -u residue.log -` here with pipefail enabled. The optional `--write` flag regenerates the JSON. At $p=2$ the $20$-row intersection mask has rank six and the masked enable matrix is the identity for every permitted sign and residue. Reversing the sign on the two-residue side reintroduces off-diagonal ones. At $k=2p$ the previously excluded gap $2p$ reaches the other accepted residue on that side. The script additionally counts every permutation of two eight-position histograms and checks exact uniformity. These are separate local grid checks. The large-parameter estimates use the proof above.

The graph fixture at $l=3$ has 13 edges. All 512 seeds are tested and 256 pass. The circuit occupies 4,195 bits and the tagged formula 18,301 bits in 726 clauses. The shared-product upper bound is 52. Six passing models and their six reversed-$z$ controls are checked against the clauses with both candidate prefix bits. Larger mask sizes in [residue.json](residue.json) use exact binomial coefficients without constructing the enormous matrices.
