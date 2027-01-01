# 155 · Global uniqueness at 23/200 with no graph exception

[Law and stability formula 149](../../frontier24/interval/README.md) · [Partial parent 153](../../frontier24/lower/README.md) · [Exterior correction 154](../../frontier24/correction/README.md) · [Peer kernel and proposal](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/FOURTEEN.md)

For independent draws from any Borel probability on Hermitian four by four matrices with at most two eigenvalues of each strict sign and integrable trace of mean one, let $r_i$ be the four product eigenvalue moduli, counting algebraic multiplicity. Use $T=E(\sum r_i)^2$ and $S=E\sum r_i^2-T/4$. Then
$$
 S+\tfrac{23}{200}T\ \ge\ \tfrac{407}{16000}.
$$
Equality holds exactly for the uniform ten words W up to common unitary. In fact **delete the entire subtraction** $\theta D_\mu$ in (1) of 153, including at $\theta=1$. The positive Gram levels, the orbit coercivity and all three integrated stability measurements survive. With [139](../../contact22/transfer/README.md) and [142](../../closure23/phase/README.md) this gives
$$
 W\ \text{uniquely optimal modulo conjugacy on}
 [23/200,7/50+2/(5\cdot2^{35})],\qquad
 7/172\le\lambda<23/200 .
$$
This removes $43/682$ of the interval from $7/172$ to $3/25$ (about 6.3 percent). The strict inequality uses coexistence at the first transition, which contradicts uniqueness at this endpoint. No conclusion at 3/20 or about equality at 7/172 is needed.

## Proof

Keep the exact 23/200 input, exterior trace inequalities, signed comparison, tubes, grid and directed interval operations of [149](../../frontier24/interval/README.md), [65](../../residual/proof/README.md) and [70](../../consistency/bulk/README.md). In the formula for the raw pole of 70 replace 89/100 by 173/200. The full common-law argument in 149 depends on this scalar only through the verified comparison, recomputed kernel blocks and coefficients. [153](../../frontier24/lower/levels.csv) already supplies those blocks and weights, and [137](../../contact22/local/README.md) proves the contact tube inequality. We supply all remaining pointwise inequalities **without** the fallback. Here are the three changes to the wide profile.

### A. Crossing the endpoint of the dual range

Use $p\ge u\ge0$ for products in the admissible pairing, $pu=UV$, $U\ge p$, $V\le u$, s for total size. With paired sums $s/2\pm x$, one has $E_2=s^2/4+p+u-x^2$, $E_3=s(p+u)/2-x(p-u)$. Let $P=h-Ms>0$, $g'=g-\mu$, $J=P+g's/2$ in 70's notation. For any nonnegative multiplier μ,
$$
 PE_2+g'E_3\le Ps^2/4+J(U+V)+
 \frac{(g')^2(U-V)^2}{4P}-(-J)_+(\sqrt U-\sqrt V)^2.
$$
This follows by completing the square and $2\sqrt{UV}\le p+u\le U+V$, including zero products. The obstruction in 154 is precisely to requiring $J\ge0$. In [bound.h](bound.h), stage 9, the uncorrected part plus $\mu C_+$ uses the mode 2 endpoint evaluation and old curvature with shifted g. The linear factor J multiplies the same $U+V$, the square remainder is uniformly bounded by endpoint maxima of the reciprocal of positive affine P. The deduction is a **constant lower endpoint** of the interval for the last nonnegative term over the entire slab. No differentiation across a change of sign is used. The sign test here is exclusively the uniform test paid3 of 70, $d(z)\ge\mu q$ with $q\ge p/s$. Any extra allowance is rounded down by negating an upper bound on the negative product. Approximate trial multipliers are tested anew.

### B. A sharper sign test at the determinant floor

Put $L=4(UV)^{1/4}$. From $s\ge2(\sqrt p+\sqrt u)$,
$$
 4(p-u)\le s\sqrt{s^2-L^2}.
$$
Indeed at the lower bound for s this is equality and the right side increases. Thus the sign loss test at positive L may also use $|g|\sqrt{s^2-L^2}/4$. This joint bound tends to zero at the floor even if $U\ne V$. In stage 11 the upper endpoint of the slab and lower L give an outward upper bound, combined with the old one by minimum. The larger scheduling cutoff only invites the test. The derivative comparison of 70 still has to pass on the full range.

### C. The last three closed boxes

[Patch](half.patch) applies only to (12,12), (12,13), (13,13). Here use $z=e_1/s$, $w_\pm=(1\pm z)/2$. At $s>0$ the unshifted pole upper quantities $F_\pm$ give
$$
 K-L_{\rm cost}\le w_+F_++w_-F_--w_-(1+z)s^2d(z),\quad
 d(z)=\min(2D+2Asz,D+E+Bsz-\delta)
$$
with $\delta\ge |g|(p-u)/s$ as in 70. The special procedure is enabled only for the positive exterior test with lower slab endpoint at least .8. In that procedure prove **both** halves separately.

* For $-1\le z\le0$ take raw, uncharged upper bounds $h_\pm$ by the minimum of valid modes 2, 1 and 0. Disable their supplementary sign losses. Take $t\ge0$ bounding $-(1+z)s^2 d(z)$. Require $h_-+\varepsilon+t+\max(0,h_++\varepsilon)\le0$. This suffices since $w_+\le w_-$. It allows a positive raw pole even though that pole would fail on its own.
* For $0\le z\le1$ use 70's positive exterior proof, including the skew improvement when applicable. The opposite reserve only needs a **raw** opposite pole, since the sign error is already paid by the displayed identity. In its zero-spend case the ordinary negative-pole test is available on this slab since negative exterior tests have been disabled. The reserve supremum can be taken over this half alone.

For the second half maximize $(1+z)(c-fz)$ including endpoints c and $2(c-f)$ and the vertex $(c+f)^2/(4f)$ when $f>0$ and $f<c\le3f$. Both endpoints of the coefficient interval for f suffice by affinity. For the first half the upper f suffices by monotonicity, the endpoints are zero and c and the vertex condition becomes $f>0,-f<c\le f$. All evaluation is upward. In the vertex cases $c+f$ is positive, $4f$ is exact binary scaling and the upward guards on $3f-c$ or $f+c$ cannot omit an interior vertex. The $z=0$ cut is included twice. Ordinary tests remain available on all slabs, including singular faces where division by s would fail. Thus the two signs cannot spend one another's reserve circularly.

## Complete check

| Disjoint part | Grid pairs | Accepted leaves | Excluded | Local |
|---|---:|---:|---:|---:|
| [Parent reader](../../frontier24/lower/replay.log) |264074|2160651|81589|49|
| [New reader](replay.log) |5668|7860416|500344|9571|
| [Half ranges](last.log) |3|305|54|0|
| Total |269745|10021372|581987|9620|

The 734 closed boxes include overlaps and all ordered spectral faces. Excluded means verified shape exclusion, local means covered by 137. Each remaining accepted leaf certifies at least $2^{-35}$ in normalized bulk units. This is a guaranteed floor, not an estimate of the true minimum. Therefore 149's integration applies with p's coefficients, including the positive-trace weighting and discarded nonpositive traces. At equality the scale is one, the spectral defect vanishes, the fixed-orbit contact and Gram equalities of 149 force W, and W realizes the price directly.

Run the [parent](../../frontier24/verify.sh) then [verify.sh](verify.sh) with the pinned Finster directory as argument. The second invocation checks coefficients, Gram data and the exact complement of the parent's open list within that list after subtracting the three special IDs. [read.cpp](read.cpp) reconstructs partition, midpoint arithmetic and every terminal decision, using the shared interval library and fresh tests from the reverse starting pole. [last.cpp](last.cpp) checks the other three trees and a truncation control must fail. All readers require assertions, dynamic binary64 rounding, AVX-512, no flush to zero, no fast math, the pinned build flags and no exceptional status. The analytic reductions are written proofs. The traversal and floating-point implementation have not been formalized in Lean.

[Search replay](discover.sh) is optional via a second argument search. [Counts](pack.log) give exact visits, slab calls and tables by retained search pass including failed attempts, with the [final three](last.csv) adding 863 visits, 10,857 slab calls and 151 tables. Pilots used to choose these rules are outside these deterministic costs. [Compressed preorders](ledger.zst), [index](roots.csv), [last preorders](last.trees). The search can return incomplete results during early passes. The final proof reader has no such option.
