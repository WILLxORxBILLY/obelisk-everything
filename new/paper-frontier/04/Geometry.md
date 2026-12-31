# X6 · The endpoint geometry without the Gaussian assumption

The [fixed-meridian source map](../MAP.md#geometry-before-information) gives the legal pair $(d,r)$ with $d=1-h$ and $0<d\le r\le1$. The two setpoints are $(d,h)$ and $(r,1-r)$. Thus $n$ increasing common levels give pairs $i\le j$. In [EndpointKernel, lines 5–17](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/EndpointKernel.lean#L5-L17) the invisible differences are the span of alternating unit squares. The rectangle in X4 has dimension $(N-1)^2$ inside the kernel of dimension $(2N-1)(2N-2)/2$. Its law is isotropic only there. The all-ones matrix includes off-triangle entries as a **background for a reading**. It is not a legal table on the triangle.

## What every real invisible direction does

[CellPermanent, lines 6–24 and 92–107](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/CellPermanent.lean#L92-L107) gives the inclusion-exclusion operator $G$. For *every* zero-margin direction $V$, $GV=V$ on cells, so
$$\sigma_2(V)=\tfrac12\sum_{i\le j}V_{ij}^2,\qquad
 \frac{\mathrm{Per}(J_n+zV)}{n!}
 =1+\frac{z^2}{2n(n-1)}\sum V_{ij}^2+O(z^3).$$
This is strict positive curvature for nonzero real $V$. It has no complex conjugation and allows complex isotropy. The full-square real definiteness is already present in the repository. In particular no nonzero real kernel line through the background stays at the same permanent. This is local sensitivity, independent of asymptotics. One alternating square of amplitude $z$ gives exactly $1+2z^2/[n(n-1)]$ at all scales since no three of its cells form a matching. Its permanent has a constant-size circuit with affine inputs. Under any law on this line the geometric kernel alone implies no circuit lower bound.

## A sharp envelope on nonnegative tables

Give the actual perturbing table $W$ nonnegative real weights, total mass $M$, with any fixed legal support. For $R=\mathrm{Per}(J_n+W)/n!$,
$$1+M/n\le R\le \sum_{j=0}^n\frac{(M/n)^j}{j!}\le e^{M/n}.$$
Indeed dropping the distinct-column constraint gives $\sigma_j(W)\le e_j(\text{row totals})\le\binom nj(M/n)^j$. The second inequality follows by pairwise averaging (or Maclaurin). Both finite bounds are attained on the full triangle, by placing all mass in one row and by equal mass on the diagonal respectively. If $M$ is fixed, the entire range after the known linear term is $O(n^{-2})$. Even when $M=O(n)$ the constant cosine stays bounded below by a positive constant under **every** such law. This concerns nonnegative $W$, a stronger condition than $J_n+W\ge0$. Nonnegative zero-margin $W$ is identically zero.

The same counting gives a constraint on a signed difference $V=W-W'$ of two mass-$M$ tables with equal totals. Majorize by $|V|$ of mass at most $2M$ and drop the identically vanishing first-order term. Then
$$\left|\mathrm{Per}(J_n+V)/n!-1\right|\le e^{2M/n}-1-2M/n.$$
Every endpoint test can be trivial while the normalized response differs slightly. For $M=o(n)$ even the constant approximates this reading uniformly. For comparison the X4 perturbation has expected squared Frobenius norm $|\tau|^2(N-1)^2$, of order $N^3$ at the transition. A difference of two probability tables has norm at most two. No claim is made for size-dependent amplification of positive data or a changed background.

## A real fibre on the original levels

Use [Pairs, lines 129–142](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Pairs.lean#L129-L142) and [physical departure, lines 387–397](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/EndpointKernel.lean#L387-L397). On four bins at depths $(i+1)/4$ put $W_x=(1-x)\mathrm{prepI}+x\mathrm{prepII}$, $0\le x\le1$. The block on rows $1,2$ and columns $2,3$ is
$$\frac12\begin{pmatrix}1-x&x\\x&1-x\end{pmatrix}.$$
All totals agree. The departure second moment is $(1+x)/16$, whereas
$$R(x)=5/4+\big((1-x)^2+x^2\big)/48.$$
Thus the original preparations themselves have **equal** permanent. Their midpoint has a different permanent. The reading identifies exactly $|2x-1|$ on this fibre, and loses the orientation seen by the departure second moment. This provides both a separation and a failure of separation with nonnegative amounts. A continuation mixing either state equally with prepI separates the formerly tied endpoints, so equality of the permanent does not survive even that supplied operation. No physical mixer is inferred.

[Native trial](Fibre.obl) encodes $x=0,1/2,1$ in that order. The bits called first and last are the two threshold cuts $x>0$ and $x=1$. The permanent bit marks the higher value. Five judgments test exactly this finite partition. The interpreter receives encoded data, without evaluating a Gaussian integral or implementing the permanent. [Lean](Fibre.lean) independently checks finite matching values and the positive recurrence starting cases. These tests address logical determination. Physical construction, an actual trigger and survival under arbitrary composition are separate questions in the [five tests](../MAP.md#five-questions-to-put-to-a-proposed-transfer).
