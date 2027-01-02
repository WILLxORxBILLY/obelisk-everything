# 39.4 · A quantitative decision experiment

## What is forced

For an exact writer and exact coherent recovery, suppose $q\le32$. In the additional game of guessing any nonconstant binary partition of one real orthonormal basis from the message, with independent uniform basis labels on both inputs, the error is at least $7.76323\cdot10^{-12}$. For equal halves the bound improves to $3.60859\cdot10^{-10}$. These small constants certify strict separation. They are not proposed optima. The same bounds lower-bound worst-input error.

## What is supplied

This is a diagnostic game with a stated distribution and a single common binary measurement on the message, without access to the path owner. The distribution serves as a lower-bound witness. On the latest coordinate basis, uniform old coordinate paths have the required mixed state even with a different old rotation for each latest label. Arbitrary real bases are analytical tests in the product chart. A perfect decoder **with** the path record has a different interface.

## Minimum repair and proof

**Robust eight-plane certificate.** Work first with one such real plane and the full other slot, in any output dimensions. Average the input over the normalized identity of this slice. Write $t_M(s),t_E(l)$ for the spectral masses after $s,l$ levels. Assume the isometry is exact, with retained state within trace norm $\delta$ of its full-input mean $T$ on all real products. The mean on the slice, $T_L$, may differ from $T$. The slice contains an orthonormal product basis, hence $\|T_L-T\|_1\le\delta$.

Use the marked comparisons of §39.2 with the normalization $1/128$. The product defect **relative to the slice mean** has Frobenius norm at most $\delta$. To see the constant, first subtract $I/128\otimes T$. Every retained block is a polarization using coordinate projectors or half the difference of signed-pair projectors on each leg. Its trace norm is at most $\delta/128$. Then subtract its orthogonal projection onto $I\otimes M_r$ to use $T_L$ instead. The marked row error is at most $512\delta$ because the unclosed factors contribute $4\cdot8\cdot16$, and closing a self-link costs at most the square root of its dimension instead of that dimension. All remaining contractions are bounded by unit Frobenius norms. Isometry rows are exact.

Use $s=16,17$ and $l=12$. For the exterior comparison select $k=13,15$ respectively on the free 16-slot, fixing a real unit coordinate in the other slot. Let the amplitude matrices be $W_i$, $P$ a leading $s$-projection of the message and $G=\sum W_i^*(I-P)W_i$. Use the transpose convention for retained states if needed. For every real unit combination $y$ on the selected directions,
$$
 W(y)^*P W(y)\ge T-G-\delta I.
$$
Thus $T-G$ has at most $C_k(s)=l$ eigenvalues above $\delta$ by the injective pencil argument. Its positive tail beyond $s$ is at most $\delta$, since $T-G\le W_i^*P W_i+(T-W_i^*W_i)$ for any selected $i$, and the last error has trace norm at most $\delta$. Hence its positive tail after $l$ is at most $(s-l+1)\delta$. For the **slice mean** avoid charging a second error by replacing $T$ throughout this exterior argument by $T_L$ and $\delta$ by $2\delta$, or by charging the single extra $\delta$ at the end. Below we use the latter. Averaging the trace of $G$ over the selections gives
$$
 t_E(l)\le k t_M(s)+(s-l+2)\delta.                              \tag{3}
$$

Clip the normalized tensor on both output legs to those leading levels, without rescaling. The positive tests still hold in their certified ambient boxes. Each clipped edge costs at most its spectral tail, since the two endpoint tensors on its discarded part each have norm at most the square root of that tail. There are four edges per output. Using the row of §39.2, $A=\|c_*\|_1$ and $B=\|\lambda\|_1$, gives
$$
 \Delta\le4A(1+k)t_M(s)+[512B+4A(s-l+2)]\delta .                 \tag{4}
$$
At exact recovery this gives $t_M(16)\ge7.21718\cdot10^{-10}$ and $t_M(17)\ge1.38013\cdot10^{-11}$ on **every** such slice.

For an optional path-level perturbation let $\epsilon$ be the worst retained trace norm deviation from $T$ on the actual legal words of the exact minimum writer. [36.4](../report-36/04-stability.md) gives $192\epsilon$ on arbitrary real front and orbit old input in the aligned chart. For a real unit old vector $x$, expand its projector using coefficients $x_i^2$ on coordinates and $x_ix_j$ on the differences of the two normalized signed pair projectors. The absolute coefficient sum is $\|x\|_1^2\le16$. Thus $\delta=3072\epsilon$ works for either slice. The optional equal coherent pair test in that section gives $\epsilon\le4\sqrt\eta$ for worst projector failure $\eta$. The [exact data](data/transport.json) include both endpoints when the message dimension is at most $s$. They assume exact writing.

**All splits.** An optimal binary measurement can be the spectral projection of the weighted difference. Allocate $s\le16$ dimensions to one answer and $32-s$ to the other after padding. Let $m$ be the corresponding input multiplicity and $f=m/16$. Denote the two conditional errors by $a,b$, so $e=fa+(1-f)b$. For $m\ge8$ average the 16-level bound over all coordinate eight-subsets in that answer. For $m<8$ and $s\ge15$ use the other answer and the 17-level bound. This includes arbitrary unequal priors induced by the uniform labels.

Otherwise take $l=C_{16}(s)$ and the first $k$ with $C_k(s)\le l$. At exact recovery (3) on this $m$-slice works unchanged with those parameters. It bounds the common retained tail by $ka$. Clipping both outputs therefore loses at most $a+ka$ on the first sector and $b+ka$ on the second. A uniform projection of rank $16m$ puts at most $sl/(16m)$ of its mass in $s l$ dimensions. Applying this on both sectors gives
$$
 e(1+k/f)\ \ge\ (f-sl/256)_++(1-f-(32-s)l/256)_+ .
$$
If both terms vanish, $l=8,s=2m,m=6$ or $7$. Use the three-copy row $c_*$ obtained from the positive terms alone. Its unclipped value is $-1$, and the clipped value is nonnegative. Now $1\le3\|c_*\|_1(1+k)a$. This proves the claimed bounds by [exact enumeration](decision.py) of [all 255 cells](data/decision.json).

## Next irreducible reduction

Removing the extra question leaves no independent error charge from this game. A reduction from exact recovery to successful unaided local classification would need a proof. No such inference is used.
