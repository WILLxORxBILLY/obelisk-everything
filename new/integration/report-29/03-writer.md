# 29.3 · Exact simulation on singular supports

## Theorem 5 · A reusable writer for equal-rank projections

Fix any finite alphabet of rank-$r$ orthogonal projections $P_x$ on a $D$-space. At every nonempty prefix the one possible stop must deliver exactly $P_x/r$ for the **last** input $x$. The persistent memory is closed and commands act by fixed unitaries. Then
$$
 \limsup_{T\to\infty}T^{-1}\log_2 D_T\le \log_2(D/r).
$$
If some average of these states is $I/D$, equality holds with a limit. The proof works over the reals, with rational entries whenever each range has a rational orthonormal basis. For coordinate projections it works entirely with points, permutations and a stochastic final map. There is no assumption that the projections commute or that any two ranges intersect.

This sharpens the support-only test of [Report 28](../report-28/04-growth.md) for this class of prescribed probabilities. A zero eigenvalue is the difficulty. A code leaking any positive mass outside a required support cannot generally be corrected by mixing it with another code. Here every component of the approximate writer stays **inside the correct support from the start**.

### Proof

If $D=r$ the state is constant. Otherwise let $a=D/r>1$. The lower bound under the average hypothesis is the entropy increment argument, now using the output information $\log_2 D-\log_2 r$ and data processing. The following upper construction is uniform over words.

**Widths and embeddings.** For a block of $m$ writes allocate nested-time labels as an orthogonal direct sum of separate layers of widths
$$
 n_0=1,\qquad h_t=\lceil n_{t-1}/r\rceil,\qquad n_t=D h_t .
$$
Thus $n_t\le(1+D/(a-1))a^t$ by summing the rounding errors. For each label $x$ fix a frame $V_x:\mathbb C^r\to\mathbb C^D$ with $V_x V_x^*=P_x$. At depth $t$ use the isometric update
$$
 (V_x\otimes I_{h_t})\,U_t\,J_t .
$$
Here $J_t$ pads the old coordinates with zeros into $r h_t$ dimensions and $U_t$ is a signed permutation there. The decoder traces the last index only at the stop. Thus every achieved output is supported on $P_x$. The images of successive layers are in distinct layers, so for each fixed letter the partial isometry extends to one unitary. With a rational frame one can complete orthonormal columns by rational Householder reflections, using the vector difference and its squared length. In the coordinate case ordinary permutation completion suffices.

**A small paid initialization.** In an existence proof take independent uniform signed permutations at each depth. Their average sends any trace-one input to the normalized identity, by canceling off-diagonals and permuting the diagonal. For coordinate projections ordinary permutations have the same property on diagonal inputs. Conditional on each fixed past, the expected reduced output is exactly $P_x/r$. This argument draws no random update in the installed machine.

Choose $B$ blocks for the eventual horizon. For the moment consider one block. Sample $L$ independent entire schedules. At each prefix and for each real or imaginary entry the output of a schedule lies in $[-1,1]$. With
$$
 \delta=1/(4DrB),\qquad
 L\ge 2\delta^{-2}\ln\big(8D^2(m+1)(|\mathcal X|+1)^m\big)
$$
the union bound and Hoeffding leave positive probability that every entry of every prefix average is within $\delta$ in both components. A list exists with $L$ polynomial in $m,B$ for fixed family. Use its indices as an **internal uniform seed**, with a separate register per alternative. For rational data the list can be found by exhaustive testing of rational inequalities (round $L$ up conservatively). With output $\omega_w$ for a prefix word $w$ this gives
$$
 \operatorname{supp}\omega_w\subseteq\operatorname{ran}P_x,\qquad
 \|\omega_w-P_x/r\|_{\mathrm{op}}\le1/(2rB).
$$

**Exact repair.** The [Report 05 correction](../report-05/01-reset.md) can now be made *within each range*. Divide the horizon into $B$ consecutive blocks with independent work registers. Add a uniform branch among $B$ alternatives. Branch $b$ uses the above writers except that block $b$ stores its input word literally. If the stop falls inside that block, return
$$
 \theta_w=B P_x/r-(B-1)\omega_w .
$$
It vanishes on the complement, has trace one, and has eigenvalues at least $1/(2r)$ on the range. It is a table selected by the **internal** literal prefix in this exceptional block. At every stop $B-1$ branches give the same $\omega_w$ and one gives $\theta_w$, so the average is exact. No branch disposes of its completed blocks. Reserve all registers from the start. In the coordinate case the correction consists of ordinary nonnegative rational probabilities. With real rational frames the corrected densities are rational. If a pure initial state is required in the unrestricted quantum model, purifying the charged seeds changes the logarithm by $o(T)$ for the choices below.

With $m=\lceil T/B\rceil$, a charged clock, immutable branch and direct sums per block give the bound
$$
 D_T\le (Bm+1) B (|\mathcal X|+1)^m
 \left[L\sum_{t=0}^m n_t\right]^{B-1}.
$$
The clock selects a prescribed update on its reachable domain. It increments into a distinct layer at each write. Each fixed command therefore extends to a permutation or unitary on the paid full space. A stop at a block end still reads that block. The next write acts on new work. No extra input has to be inserted between the two times. Take $B=\lceil\sqrt T\rceil$ for $\log_2 D_T\le T\log_2 a+O(\sqrt T\log T)$ with constants for the fixed alphabet. This proves Theorem 5.

### Reuse with transports, origins and variable schedules

1. Let a finite group $G$ act on labels, with queries equivariant under joint relabelling. Keep a paid $g\in G$, initially identity, replacing it by $hg$ on a transport $h$. On each write encode $g^{-1}x$ and at the stop use $g^{-1}z$. This preserves the law after every continuation, however many transports intervene. The old chart is **never reset**. In our game $G$ is a subgroup of $\mathrm{GL}(8,2)$ preserving $q$. Its inverse and product are computable from at most 64 bits of entries. The reduction needs covariance of the **law**, not an action on an auxiliary implementing its factorization. It does not supply a label of an unknown physical frame. Two independent chart motions would break the calculation.
2. A vertex tape with $T$ positions adds $T\nu$ bits. Control the write by its old front bit before advancing this tape as in §29.2. A full external command is a direct sum of the controlled unitaries followed by the tape permutation. The internal letters are now functions of the earlier issued commands. They remain fixed for each external history, independent of the writer's seeds. Worst-prefix accuracy therefore applies. These two upper bounds and the diagnostic subalphabet in §29.2 prove the exact overhead in this case.
3. For two writer types with respective rates $r_0,r_1$ and required per-stop mixture weight $\alpha\in[0,1]$ of the second type, choose schedules
$$
 b_t=\lfloor t\alpha+U\rfloor-\lfloor(t-1)\alpha+U\rfloor,\quad 1\le t\le T.
$$
Here a paid initial choice among the at most $T+1$ intervals cut out by the breakpoints of $U\in[0,1)$ has their lengths as probabilities. Each position has the required marginal. Each schedule contains at most $\lceil T\alpha\rceil$ of type 1 and at most $\lceil T(1-\alpha)\rceil$ of type 0. Use separate writers on their respective subsequences, holding the other unchanged. A paid global write counter selects the most recent one. Branch dimensions therefore have log cost at most $T[(1-\alpha)r_0+\alpha r_1]+o(T)$. The selector is a component of one installed machine, and the shared chart still acts on both subsequences. Releasing an earlier output could correlate later inputs with the chosen schedule. No claim about such feedback is implied.

### Stronger consequence for the hidden-predecessor graph

Suppose each of $L$ origins maps, on every command to a specified destination $j$, to one member of a common $D$-dimensional equal-rank family. Assume an input distribution on the family with mean $I/D$ and, for each label in that distribution and each $j$, one full command that requires that same state across **all** origins. The current destination is always read. Then the exact and vanishing-error rates both equal
$$
                \log_2 L+\log_2(D/r).
$$
Use that distribution independently with fresh uniform destinations and apply the entropy increment argument conditional on each new destination. At vanishing error use continuity on the finite output and Fano. The upper bound uses a rotating $L$-ary vertex tape with the known initial symbol and Theorem 5. It serves commands outside the diagnostic set as well.

Coalescence cannot just be dropped. For two vertices let a command $(j,b)$ return the new vertex and the sharp bit $i\oplus b$ with hidden old vertex $i$. No command coalesces. The exact dimension is $2^{T+1}$ for $T\ge1$. Store the current vertex and rotate its old value, flipped by $b$, into a $T$-bit tape while writing $j$ on the next blank. The four orthogonal first answers cost 4. Thereafter each of two orthogonal destinations contains an isometric image of the entire preceding span for a fixed command, giving the lower bound. This also works with two distinct grade labels in the return game because a deterministic knowledge of the grade suffices to emit its law. In that version the same upper rate one matches the vertex bound alone. Merely adding a per-edge cost would charge too much.
