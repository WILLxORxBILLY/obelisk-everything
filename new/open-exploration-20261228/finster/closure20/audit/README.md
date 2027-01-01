# 119 · What the two endpoint comparisons certify

[THIRTEEN at b0e26f1e](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md) · [Source digests](../../bridge/endpoint/source.sha256) · [Replay](full.sh) · [Matched counts](full.log) · [New interval](../extend/README.md)

**Verdict.** The unrestricted uniqueness theorem on $[1/8,7/50]$ survives. Two inferences in the originating approach need independent replacement. This round verified the 134 pinned file hashes, reran the exact Gram, contact, control and local tests and replayed the directed covering proofs, including the separate repair. We use no estimated floating point error allowance.

## Units and exterior cube

Let $\mu$ be a Borel probability on Hermitian four by four matrices with at most two strictly positive and two strictly negative eigenvalues each, integrable trace of mean one. For a pair put $r_i=|\lambda_i(xy)|$ with algebraic multiplicity and $s=\sum r_i$. The supplied functional is the independent average of $P_\kappa=\sum r_i^2-(1/4-\kappa)s^2$, so $T=E s^2$. Trace-two representatives multiply the physical price by 16, trace-four by 256. The W trace-four price is $(16/5)(1+9\kappa)$, giving $34/5$ and $904/125$. In the scaled price $L=64(S+\kappa T)/(1+4\kappa)$ it is $4/5+\beta$ with $\beta=4\kappa/(1+4\kappa)$. In particular $7/50$ occurs in two roles. It is the **upper multiplier** in THIRTEEN and the **scaled coefficient** at the conjectured lower crossing $7/172$.

For $t=\operatorname{tr}x>0$, use $x=tNA/4$, $A=wI/2+X$, $N=2/w$, $\operatorname{tr} X=0,\operatorname{tr} X^2=1$. See [ordered domain and product pairing](../../geometry/README.md). For eigenvalues $x_i$ of A and $y_i$ of the second normalized point, put $x_i^\#=\prod_{j\ne i}x_j$ and likewise for y. In matched eigenbases write $D_{ij}=|U_{ij}|^2$. Exterior cubing the product and using the complementary minors of a unitary gives
$$
 (\operatorname{tr}(AA'),e_3(AA'))=\sum_{ij}D_{ij}(x_i y_j,x_i^\# y_j^\#).
$$
This uses cofactors, including at zero determinant. The same D occurs in both readings. Every such D is doubly stochastic and each permutation is realizable. Hence every linear combination has exact maximum over the 24 permutations, with equality precisely for D in the convex hull of maximizing permutations. For the exterior term alone, sort $x=(a_1,a_2,-b_2,-b_1)$ in decreasing order. The cofactors have descending index order $2,1,4,3$ up to ties. Pairing equal and reversed orders gives
$$
 -C_-\le e_3\le C_+,\qquad
 C_\pm=\tfrac12\sum_{i\ne j}(a_i b_i a_i'b_i')[(a_j+b_j)(a'_j+b'_j)\pm(a_j-b_j)(a'_j-b'_j)].
$$
Here $i,j\in\{1,2\}$. The [slab calculation](../../bridge/slice/Audit.md) and [two-pole proof](../../consistency/bulk/README.md) use the upper substitution $2rr'\le l r^2+(r')^2/l$ at fixed positive dyadic l. Extremizing the two trace readings independently can lose information. Reports [121](../upper/README.md) and [122](../lower/README.md) use actual relative bases throughout.

## What was accepted

The exact [kernel expansion](../../kernel/README.md) and [endpoint adaptation](../../bridge/endpoint/README.md) subtract the baseline $(1+9\kappa)w^2w'^2/5$ and reserve $10^{-6}Q Q'$ where $Q=(w-1/\sqrt2)^2+4\xi^2+d^2$ uses the splitting coordinates of the ordered domain. The remaining six angular blocks are PSD. The contact proof compares against the normalized cost, with the coefficient of $s^2$ after the symmetric-function rewrite equal to $3/4+\kappa$, hence $7/8$ and $89/100$. [Full independent output](../../bridge/endpoint/independent.log) includes the two kernels, slab slopes, native reversals and selected source Lean files. The [bulk reader](../../residual/proof/README.md) uses directed enclosures and verifies each branch and leaf.

| Multiplier and test | Root pairs passed | Accepted terminals | Impossible | Local |
|---|---:|---:|---:|---:|
| 1/8 |269745|12081937|667516|34837|
| 7/50 initial |263462|1882393|90307|0|
| 7/50 supplement |6283|4188625|299441|6325|

The last two rows partition the upper list by exact identifiers. The initial test exits 1. The wrapper requires this status, byte agreement and a successful supplement with zero holes. At both endpoints the exterior floor is at least $2^{-35}$. An inflated Newton root fails its required direction on 527 filtered probes and the fixed-interval corner rule can lose an interior extremum. [Exact examples](../../bridge/endpoint/README.md) and [slice repair](../../bridge/slice/Audit.md) explain why this is a repaired proof. The counts measure certificates, never population mass.

## Equality audit

Drop nonpositive-trace pairs by nonnegativity. Truncate the positive part to $t\ge1/R,\|x\|_{HS}\le R$ without renormalizing. Integrate with weight $t^2N^2(t')^2(N')^2/256$. The six positive terms integrate to sums of squares and $Nw=2$. Dropping them and passing up through positive terms gives
$$
 S+\kappa T\ \ge\ \frac{1+9\kappa}{80}\left(\int t_+^2\right)^2+
 \frac{10^{-6}}{256}\left(\int_{t>0}t^2 N^2 Q\right)^2 .
$$
The first factor in parentheses is at least one. Equality at the W price forces $t=1$ and $Q=0$ almost surely. The resulting orbit is compact, so retain the continuous pair remainder there. On the four closed two-angle rectangles the 64 Bernstein coefficients comprise 58 positive and six corner zeros. A zero requires equal principal cosines in $\{-1,0,1\}$. This holds on all support pairs by continuity. Thus the traceless involutions are identical, opposite or anticommuting. Six anticommuting axes would require dimension at least eight by the even Clifford algebra, as can also be seen from their 64 trace-orthogonal words. Five give the unique signed frame up to unitary, since four generate the full matrix algebra and a fifth is unique up to sign. On its signed axes the trace-four price is $16\kappa$ for distinct words and $32+144\kappa$ on the diagonal. Minimizing the sum of squared masses gives exactly ten equal weights. Affine interpolation gives the full interval. The constrained minimum at $T\le9/80$ remains $1/80$ by the lower inequality and W's exact readings.

[Independent replay instructions](../Replay.md) · [Coherent proof digests](peers.sha256) · [Peer log](peers.log) · [Ledger](../Ledger.md)
