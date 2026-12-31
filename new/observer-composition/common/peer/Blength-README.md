# Turn length, actor synthesis and auxiliary charge

Run `bash verify.sh` here with Python 3.12 and Rust 1.90. [The Python certificate](optimal.py) extracts actor and preparation tables from [the native emitter](../machine.py) by literal syntax. It independently verifies their products, inverses and lengths, tests optimality by finite elimination, and compares against [the stored log](checks.log). [The Rust certificate](positive.rs) has its own [effective-only preparation log](positive.log). Neither certificate assigns a physical port to a generated actor.

## 1. Sharp simultaneous dimension and turn count

Let the original nondegenerate alternating space be $V$, with form $B$. A nonsingular nonalternating symmetric metric $g$ specifies $D$ by $B(Dx,y)=g(x,y)$. Write $N=D+I$, $m=\operatorname{rank}N$, $\Delta=B+D^*B$ where $D^*B(x,y)=B(Dx,Dy)$, and $d=\operatorname{rank}\Delta$. Let $j(x)=(x,0)$ and $A(x)=(Dx,Fx)$ in the direct sum with auxiliary form $B_E$. Put $\beta=B\oplus B_E$.

**Theorem.** Clean auxiliary input, a prescribed first output $Dx$ and retention of the actual residual until reversal admit $d$ auxiliary dimensions **and** exactly $m$ commuting fixed-actor turns together. Each lower bound holds even without requiring the other bound to be attained. This theorem prices the forward initialized word. Reversal by its inverse takes $m$ more turns. The theorem leaves the action on non-initialized inputs free.

Every isometric implementation requires $B_E(Fx,Fy)=\Delta(x,y)$, giving the dimension lower bound. Each turn changes its recipient by a multiple of its actor, even when later actors see the updated input. Thus $N(V)$ lies in the span of the original components of all fixed actors. This proves the length lower bound, including enlarged carriers.

Choose the minimal quotient factorization with $\ker F=\operatorname{rad}\Delta$. Since $D$ is self-adjoint, this radical is $\ker(D^2+I)$ and contains $\ker N$. Set $S=A+j$. The following facts give the construction.

* $\ker S=\ker N$, so $W=\operatorname{im}S$ has dimension $m$.
* $W$ is isotropic. Expand $\beta(Sx,Sy)$ and cancel the two equal isometric terms. The cross terms sum to $B(Dx,y)+B(x,Dy)=0$.
* The auxiliary bilinear form $h(Sx,Sy)=\beta(jx,Sy)=B(x,Ny)$ on $W$ is well-defined and symmetric by self-adjointness of $N$. Its radical is zero by nondegeneracy of $B$ and the kernel identity. Its diagonal $h(Sx,Sx)=g(x,x)$ is nonzero somewhere.

Choose an $h$-orthonormal basis $a_i$ of $W$ by the nonalternating elimination in [the packet](../packet/Marked-Geometry.md). Then

$$Sx=\sum_i h(Sx,a_i)a_i=\sum_i\beta(jx,a_i)a_i.$$

Because the actors are mutually silent, their turns commute. Their product sends $jx$ to $Ax$. Conversely any $m$-turn realization of this graph must use a basis of $W$ because the displacements span $W$. Mutual silence follows, and uniqueness of coefficients forces that basis to be $h$-orthonormal. No ordering choice affects the action. The resulting full symplectic involution is therefore determined for each such fixed graph.

The same argument works whenever $\ker F$ contains $\ker N$. It also gives the direct-sum price for several independent initialized systems. Both $m$ and $d$ add. For any declared linear input subspace $H$ one still gets lower bounds $\operatorname{rank}(N|_H)$ and $\operatorname{rank}(\Delta|_{H\times H})$, but the proof of joint attainment uses the full input and need not apply to that different problem.

## 2. Exact initialized and full contracts

| Requested transformation | Minimum forward turns | Minimum axis XOR preparations among shortest lists | Execution-order actors |
|---|---:|---:|---|
| Rank eight, installed matrix | 4 | 10 | 23, 142, 178, 212 |
| Rank six, prescribed initialized graph | 5 | 13 | 140, 538, 553, 708, 884 |
| Rank six, allow auxiliary coordinates to vary | 5 | 11 | 332, 282, 297, 132, 564 |
| Same freedom, require every actor to have charge one for unit-axis charges | 5 | 12 | 332, 282, 297, 388, 628 |
| Prescribed full ten-dimensional matrix | 7 | 13 | 1020, 756, 97, 836, 790, 268, 880 |

The published 13-turn word also realizes the exact full matrix. The [emitter](../machine.py) supplies its actors with 17 XORs. A second seven-turn realization, 759, 319, 884, 832, 704, 97, 82, requires exactly 15 axis XORs for that set. The five-turn word defines the full columns

```
96, 80, 136, 308, 522, 521, 520, 304, 131, 372
```

Only the first six agree with the paper's full matrix. The full prescribed matrix has displacement rank seven, so no shorter word than seven can realize it on **every** input. It cannot come from mutually silent actors alone because such a word is an involution and the matrix fails that test. In particular $64\mapsto68\mapsto204$. [The logs](checks.log) include the two alternative auxiliary bases and their preparation sequences. These are mathematical alternatives to the installed chart. They alter the residue convention explicitly. No free conversion to the published residue is assumed.

### Exhaustive minimum proof

For an isometry on a specified domain represented by target columns $X$, let $W=\operatorname{im}(X+j)$. Any rank-tight implementation has all its actors in $W$. To peel the final actuator $a$, choose any $u$ with $(X+j)u=a$. The new displacement is

$$S'=S+a\,\beta(a,X\cdot)=S(I+u\,\beta(a,X\cdot)).$$

The functional vanishes on $\ker S$ since $X$ and $j$ have equal pairings on the domain. Therefore its value on $u$ is independent of preimage. On the quotient by $\ker S$ the rank drops exactly when $\beta(a,Xu)=\beta(a,ju)=1$. Enumerating every such actor and recursing until rank zero covers every rank-tight word. The search records unordered sets once because only preparation cost uses them. A particular order for the full matrix is independently verified. It gives 2 sets at eight, 6 at six with fixed residue, and 142,448 for the full prescribed matrix. All minimal four-dimensional factorizations differ by a symplectic basis change since both descend to isometries on the same quotient. Exhausting the 720 such changes gives 4,320 graph actor sets, of which 432 meet the specified unit-axis positive restriction.

### XOR circuit converse

The preparation problem here allows only the standard axes, binary XOR of available profiles, and reuse of computed intermediates. It includes cancellations. It excludes other preloaded sums, synthesis from service inputs, hardware sharing charges, and per-use actuation. These are separate prices. For $n$ used input axes and $k$ requested actor outputs, transposing any straight-line binary addition graph with $p$ additions yields a circuit for the transposed matrix using at most $p+k-n$ additions. To see this, prune unused nodes, feed one distinct formal variable backward from each output, and XOR incoming contributions at each node of the reversed graph. Each path contributes one to the corresponding matrix entry. Total contributions number $2p+k$, with one free first contribution at each of $p+n$ nodes. Cancellations can only reduce cost.

Start the transposed search with $k$ coordinate masks. Each distinct requested column outside zero and the starting set needs an addition. If a requested mask can be formed from two already available masks, compute it immediately. This can only make other additions available earlier. After closure, any next addition must be one of the remaining pairwise XORs and must consume an extra non-target gate. Branch over exactly those possibilities until the budget is exhausted. Thus a negative search at $p-1$ plus the explicitly verified forward circuit proves the optimum $p$. The column histograms in the log count the initial lower bounds *before* this search. For example, 2,174 full-matrix actor sets initially admit a bound of 11, 45,652 a bound of 12, and all others a bound of 13. The search excludes 12 gates for the first two classes. The reported 17-gate preparation for the paper word is only a construction.

## 3. Optional charge and production contracts

An effective change, a charge-one actor and the evaluator's word `produce` are three separate notions. An effective change can expose a profile value without supplying an actor identity. The gate minima in §2 count binary profile XORs in the specified synthesis model. They use zero `produce` instructions. If a production instruction is actually issued, including an ineffective attempt, charge one under the reported ruling. It cannot be used to declare an arbitrary silent XOR available.

### A sharp charge-sensitive enlargement

Suppose the original charge $q$ is a specified quadratic refinement of $B$, and only charge-preserving turns are acceptable for this transport. Since $q(T_a x)+q(x)=B(a,x)(q(a)+1)$, each nontrivial such actor must have charge one. Let $Q(x)=q(x)+q(Dx)$, a quadratic form with polar form $\Delta$, and put $R=\operatorname{rad}\Delta$. If the auxiliary quadratic refinement may be chosen, the sharp auxiliary dimension is

$$d \quad\text{if } Q|_R=0,\qquad d+2 \quad\text{otherwise}.$$

Both cases still attain $m$ turns. Indeed the first case uses the refinement descended from $Q$ on $V/R$. If $Q|_R$ is nonzero, dimension $d$ would force $\ker F=R$, contradicting $q_E(Fx)=Q(x)$ there. Alternating nondegenerate dimension is even. For attainment let $\pi:V\to V/R$, use any refinement $q_0$ of the quotient pairing, and use one extra hyperbolic plane with a vector $u$ of charge one. Set

$$\ell=Q+q_0\circ\pi,\qquad F(x)=(\pi x,\ell(x)u).$$

The function $\ell$ is linear. The extra direction contributes no pairing and exactly the missing charge. Moreover $\ell$ vanishes on $\ker N$. Thus §1 still applies and now

$$q_{V\oplus E}(Sx)=q_{V\oplus E}(Ax)+q_{V\oplus E}(jx)+\beta(jx,Ax)=h(Sx,Sx).$$

Every $h$-orthonormal actor has charge one. If the auxiliary refinement at the minimum dimension is fixed independently, congruence of its charge with the quotient charge is also required. This follows because a dimension-$d$ factor descends to an isometry of the quotient.

For the original six unit-charge axes, $R=\{0,3,48,51\}$. The graph preserves charge exactly when the four auxiliary axis charges, in order of masks $64,128,256,512$, are $(0,0,0,1)$. Under that choice all six five-turn sets are charge-positive. With four unit-charge auxiliary axes no word of charge-one turns realizes the prescribed graph, since it already has a charge mismatch at the first input. Changing the factor to the explicitly priced positive rebase of §2 repairs this. The prescribed full 10-by-10 matrix cannot preserve any of the sixteen auxiliary refinements if the original six axes have charge one. In fact $64\mapsto68$ changes charge because $4$ has charge one and is orthogonal to $64$. The $d+2$ alternative is independently exercised by changing the original charge word to 1 in the mathematical control, keeping the same $B,D$. Here $3\mapsto48$ changes charge on the radical.

### If the actors themselves must be generated by effective turns

With only the separate basis profiles and F18 turns for synthesis, each generated profile stays inside one connected component of the axis graph. Every actor that mixes original and auxiliary axes is excluded. The rank-six lift thus needs at least one additional mixing resource under this restriction. A single shared input profile 323 suffices for the five- and seven-turn lists above, while 321 suffices for the rebased all-positive list using ten unit charges. These masks are **additional supplied inputs** in this comparison. They are unnecessary with the paid XOR schedules.

The finite proof explores the orbits of seed profiles under turns by the seeds themselves. This is complete because $T_{Pv}=P T_v P^{-1}$ for any symplectic product $P$. Newly reached actors give no extra orbit. Conversely each edge of the exploration is a genuine turn, and an effective edge can be realized by the paid combination when the operative production semantics agree on a hit. These are seed-count results. No free service or zero-cost construction is assumed.

On the rank-eight cube the [Rust replay](positive.rs) derives exactly 12 effective F18 steps to prepare one optimal four-actor set from the eight axes, with no disposal or activation included. This contrasts with 10 under arbitrary XOR. A coordinate permutation swapping adjacent indices in pairs maps that set to the other and preserves $B$. For the lower bound close each state under all already possible target productions. Each additional useful production must supply a new non-target mask. The search checks all possible effective additions with at most seven non-targets, memoizing the non-target set because target closure is monotone. Even with unlimited copies this cannot succeed. The [12-step construction](positive.log) has eight non-targets and four targets. It uses the *values* of the basis pins as operands, with any required physical routing and preparation charged separately.

## 4. Recover a projected working copy in five turns

A separate computation can form the projected working profile without destroying the lifted one. In the auxiliary space choose a maximal clique of $d+1$ mutually hitting vectors $a_i$ for $d>0$. Their sum is zero and their span is the auxiliary space. For each $a_j$, the sum $\sum_i B_E(a_i,a_j)a_i$ is exactly $a_j$. Thus on a lifted profile $z$,

$$\bigoplus_i T_{a_i}z=z+\operatorname{proj}_E z=\operatorname{proj}_V z.$$

This costs $d+1$ independent turns on the same available profile and $d$ XORs, plus the prepared clique. For four auxiliary axes the list $(128,192,320,576,832)$ costs four XOR preparations, from the pairs $(64,128),(64,256),(64,512),(320,512)$. Two are already present in the fixed 15-XOR preparation for the seven-turn list. Every one of the six auxiliary cliques was checked on all 1,024 inputs. This is an optional extraction implementation. It requires holding the full lifted profile through reversal and accounting for all copied versions. The receiver's main ledger uses the actual emitted extraction.

**Converse.** Allow arbitrary XOR networks and turns by fixed actors on previously computed profiles, starting from $z$ and constants, with $\dim V>d$. The linear part of any output is $\eta I$ plus a correction of rank at most the number of turns, $\eta$ a bit. Each turn adds one fixed actor times one generated bit. For a projected copy, $\eta=0$ already requires at least $\dim V$ turns, which exceeds $d$. With $\eta=1$, $d$ turns would force independent actors $a_i$ spanning $E$. In order of execution their added scalar bits depend only on the corresponding $B_E(a_i,z_E)$ and earlier added bits. This gives a lower triangular coefficient matrix $M$ on the independent linear functionals, with diagonal entries one by full rank. Output coefficients cannot discard any added term when the required correction has rank $d$. Pairing the correction back against its own input gives $v^T M v$ in these independent coordinates $v$. The actual correction is projection onto the orthogonal summand $E$, whose self-pairing against the input vanishes identically. A vector $v$ with just one nonzero coordinate contradicts the diagonal ones. Therefore $d+1$ is sharp in this stated class. It gives no lower bound for policies with free input copies of other profiles, arbitrary data-dependent actors or a directly supplied physical projection.
