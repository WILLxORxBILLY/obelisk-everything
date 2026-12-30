# 04B · Guaranteed live bits without expanding the codes

[Compiler](src/lib.rs) · [CLI](src/main.rs) · [Proof controls](lean/Binary.lean) · [LP contract](../blueprint-cyclic/CERTIFICATES.md)

## 1. Which components bind?

Orient graph arrows from a source to its legal successor. For target $i$ write $S_{ia}$ for all sources entering it on the **same** letter $a$. Two actual letters, no hidden subletters. Let
$$ G_i(x)=\max_{a=0,1}\tfrac12\sum_{j\in S_{ia}} x_j. $$
Empty sums are zero. A positive integer vector is executable iff $G(c)\le c$. The [interval compiler](../blueprint-realization/LIFT.md) assigns an incoming index $k$ by concatenating the source intervals in each fibre. It enacts the original step on copy $\lfloor k/2\rfloor$ of the target and saves $k\bmod2$. The inverse uses the input and digit and rejects unassigned indices.

Call a strongly connected component **tight** when each source uses both letters inside it and each target receives all internal arrivals on one letter. Such components are sinks. All other vertices form $T$, with $t=|T|$.

**Classification.** Finiteness fails exactly when an outside source enters a tight component on the same letter as a target's internal arrivals. With all starts admitted the only possible growth pairs $(\lambda,d)$ of [03C](../blueprint-cyclic/GROWTH.md) are $(1,0)$ when feasible and $(1,1)$ otherwise.

Select one incoming row per target. In the normalized matrix every source column has sum at most one. An irreducible diagonal block has radius one iff all its column sums **within the block** are one. Multiply the column inequalities by its strictly positive right Perron vector to see necessity. Equality forces both actual letters from every source to stay inside and to enter the selected rows. Such a strongly connected set is closed in the full graph, hence is a whole tight SCC. Conversely its internal rows attain equality. This proof does not use the previous-width row. Adding that row as a policy option introduces singleton identity components. In dependency orientation these are terminal. No path can traverse two distinct nontrivial tight components because neither can send any physical edge to the other or outside itself. Thus there can be at most two critical components in a policy path. A leak on a selected row forces the two-component case by choosing a unit row at its external source. Summing the selected inequalities already proves impossibility, since all internal capacity is consumed. The construction below proves sufficiency in the remaining cases.

Within a tight component the internal constraints must hold at equality, by summation. Its positive vectors therefore lie on one Perron ray. Divide integer numerators of any point on that ray by their common gcd to obtain its primitive positive vector $p$. All integral points are integer multiples, by Bézout. External demands on the other letter only set a lower bound on the common multiplier. Choose
$$
 k=\max\left(1,\ \max_{i,a\ {\rm external}}\left\lceil\frac{\sum_{j\in S_{ia}}c_j}{2p_i}\right\rceil\right).
$$
No edge leaves these components. They need only be processed once, after $T$. When no such external row exists take $k=1$.

## 2. The additive bit theorem

On every feasible instance there is a polynomial-bit LP construction of an executable $u$ with
$$ c^*\le u\le A c^*,\qquad A=\max(1,t(t+1)), $$
componentwise, where $c^*$ is the simultaneous integer minimum. A globally packed live index uses at most $\lceil\log_2 A\rceil$ bits more than optimal. The sharper certificate can be read directly from the returned lower and upper vectors.

**Lower vector.** Compute the least positive real solution $l\ge1$ by minimizing the sum as in report 03. On $T$ put $L_i=\lceil l_i\rceil$. Extend to the tight sinks with the primitive multiplier formula applied to $L_T$. Monotonicity proves $L\le c^*$. Stop with exact copies if $L$ is feasible.

**Upper vector.** On $T$ find the least real $v$ satisfying $v\ge\mathbf1+G_T(v)$. All internal policy radii are strictly below one by §1. Equivalently, for each fixed row policy $P$, $(I-P)^{-1}\mathbf1$ exists. A policy maximizing the sum of these coordinates satisfies $v=\mathbf1+G_T(v)$ by replacing a strictly improvable row and multiplying by the new nonnegative inverse. It is the least supervector, hence a single LP suffices. Take $u_i=\lfloor v_i\rfloor$ on $T$. Since $\lfloor v_i\rfloor\ge v_i-1$, it covers every incoming sum on the rounded vector. Extend to tight components by the same multiplier rule. The auxiliary LP in the Rust implementation represents its RHS of two by two unit columns. Extra LP row IDs never enter the physical alphabet or dispatcher.

**Quantitative bound.** Let $P$ attain $G_T(v)$ and order the coordinates by $r_i=v_i/l_i$ decreasing, with $r_{t+1}=0$. Write $W_{ij}=P_{ij}l_j$. Row sums are at most $l_i$ because $Pl\le l$. Column sums are at most $l_j$ because at most two slots are used. For the first $k$ indices $S$, put
$$ D=\sum_{i\in S} l_i-\sum_{i,j\in S} W_{ij} .$$
We have $D\ge1/2$. Otherwise every internal source column would use both slots inside $S$ since $l_j\ge1$. A finite closed set with that property contains a tight sink, impossible in $T$.

Now sum $l_i r_i=1+\sum_j W_{ij} r_j$ over $S$. Internal column deficits are nonnegative, sum to $D$ and are multiplied by ratios at least $r_k$. External row contributions have total weight at most $D$ and ratios at most $r_{k+1}$. Therefore
$$ k\ \ge\ D(r_k-r_{k+1})\ \ge\ (r_k-r_{k+1})/2 .$$
Telescoping gives $r_1\le t(t+1)$. This proves $u_T\le A L_T$. Because $A$ is an integer, the ceiling multiplier at each tight sink also increases by at most that factor. Hence $L\le c^*\le u\le A L$. No expansion into individual copies was used.

The [example](evidence/example.json) has lower total 10 and feasible total 12. The exact total is 11 by the incoming row at label 6. All three require four bits. The certificate already proves the optimal bit count without requiring an exact capacity vector.


## 3. Approximation thresholds and exact classes

Let $b^*=\lceil\log_2\sum c_i^*\rceil$ and $a=\lceil\log_2 A\rceil$. For fixed $\epsilon>0$ the bit objective admits a **PTAS**. If the optimum is large enough, $b^*\ge a/\epsilon$, the upper vector suffices. Otherwise the total is bounded by $2^{\lceil a/\epsilon\rceil}$, polynomial in $n$ for fixed $\epsilon$. Use the existing monotone scan from ones with this many rounds, stopping on a fixed point or when the total exceeds the bound. Each strict round increases the total by at least one and no iterate exceeds the optimum. Exceeding the bound licenses the additive guarantee. This handles the zero-bit case by exact termination. It proves an existence bound using polynomial rational LP, with no assertion of practical speed at small $\epsilon$.

No FPTAS for bits exists unless P = NP. Report 03's witness bound implies a polynomial upper bound on $b^*$, so sufficiently small inverse-polynomial relative error would give strictly less than one extra bit and decide the [hard threshold](HARDNESS.md). The analogous impossibility for copy count requires the distinct gap argument in 04A. A uniform additive constant bound, including one bit, remains open here. A polynomial copy factor is not a near-unit copy ratio.

**Exact classes.** An acyclic transient graph needs only a topological pass of the actual rounded inequalities and the sink formula. One input letter at radix two is also easy. Incoming trees can be processed in order. Each remaining simple cycle has one internal predecessor per node. Its scalar recurrence is $x'\!=\max(1,\lceil(x+b)/2\rceil)$ where $b$ is the known incoming tree sum. The global all-ones scan takes polynomially many rounds in this case. Indeed the sum of next widths is at most $n$ plus half the old total, since every source occurs at most once and the map from ones is nondecreasing without the previous-width term. Thus the total never exceeds $2n$. More generally if at most $q<R$ source slots per state are available, the total never exceeds $nR/(R-q)$. For two letters at radix two fixed maximum transient SCC size also gives polynomial bit complexity. Process components in order. For fixed size there are only finitely many internal policy matrices with radii below one, so the norm of their nonnegative resolvents has a constant bound. From the component's least real vector with fixed external demands, the integer optimum lies within that constant in each coordinate. To see it, add the internal unit-slack supervector to the real optimum and round down. This is feasible even with the external sums. Starting from the rounded-up real lower bound needs only a constant number of strict integer rounds per such component. Tight sinks may have arbitrary size.

**Two distinct sources of cost.** In the reset family $0:s\mapsto0,\ 1:s\mapsto\min(s+1,n-1)$, the primitive vector is $(2^{n-2},2^{n-3},\ldots,1,1)$ with $2^{n-1}$ total copies. Execution is a shift of an $(n-1)$-bit ordinal. In a second family on even $n\ge4$, each source goes to $i+1,i+2$ modulo $n$, except the last source goes to zero and itself. The letter is target parity. It is tight. For $0\le i\le n-2$ the balance equations give
$$p_i=p_0\{2+(-1/2)^i\}/3,\qquad p_{n-1}=p_{n-2}+p_{n-3}.$$
For $i=n-2$ the reduced denominator of the ratio is $2^{n-2}$ since the remaining numerator after dividing by three is odd. Thus $p_0=2^{n-2}$ in the primitive vector. Its minimum is $p_1=2^{n-3}$. The least real vector is smaller by that entire factor. The additive guarantee works because the compiler identifies primitive rays before pricing external demand. Blind conversion of an arbitrary real LP optimum to a bit lower bound can miss linearly many bits.

## 4. Proof and implementation boundary

[Rust](src/lib.rs) implements the two-LP bound and verifies the resulting integer inequalities before building intervals. The command-line interface returns the lower and upper vectors, real witness and dual prices, tight rays and optional slack evidence. [Lean](lean/README.md) proves slot pressure, balance, a separate sufficient ceiling-rounding test and generic bit-certificate implications. The sorted-prefix argument, approximation and exact-class proofs are mathematical. The exact Bland backend inherited from report 03 has no polynomial pivot bound. The theoretical bit complexity uses the standard polynomial-time rational LP theorem.

### Executing the bit scheme

The optional positive integer `precision` $s$ in the Rust command requests relative excess at most $1/s$. Start at the certified lower vector $L$. If it becomes feasible, return it exactly. Otherwise stop when $s(b_U-b_L)\le b_L$ for the current lower and executable upper bit widths. While the inequality fails, replace the lower vector by the old inflationary integer update. Each strict update is still bounded by the least feasible vector. At every continued iteration $b_L<s\lceil\log_2 A\rceil$, so there can be at most $2^{s\lceil\log_2 A\rceil}$ such iterations. This implements the PTAS with an instance-specific early exit. A user-specified large $s$ can still entail a long scan. The returned certificate contains the initial lower vector and a replayable round count.

[Precision example](precision.json) appends five isolated starts to the seven-label controller. The three totals become 15, 16 and 17. At $s=4$ a five-bit allocation is within tolerance. At $s=8$ the [run](evidence/precision.json) performs one update and certifies four bits and 16 codes. The original commands on the first seven labels are unchanged.
