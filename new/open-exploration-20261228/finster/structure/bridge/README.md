# 13 · What Beal fixes in the Gram certificate, and a larger global interval

[Comparison algebra](../planes/README.md) · [Two transport modes](../transport/README.md) · [Perturbation](../../interval/README.md) · [Full ledger](../../residual/proof/README.md) · [Lean scalar checks](Gram.lean) · [Axioms](lean.log)

## The missing and the visible modes

Use $D=2^m\ge4$, $K=2m+1$. For a nonzero binary profile x put $U_x=P_x$ for the Pauli lift. The centered symmetric-square feature is
$$
 Z_x=\operatorname{Sym}^2 U_x-I/(D+1).
$$
Use the ordinary real matrix $A_{xy}=B(x,y)$ of comparisons on the $D^2-1$ nonzero profiles. Write $\Pi_\pm$ for its projections at $\pm D/2$. The exact Gram identity is
$$
 \boxed{(\operatorname{tr}Z_x Z_y)_{xy}
 =\tfrac{D^2}{2}I-D A+\tfrac{D^2}{2(D+1)}J =D^2\Pi_- .}
$$
Indeed the uncentered Gram entries are $D(D+1)/2$ on the diagonal and $\pm D/2$ for distinct commuting or anticommuting axes respectively. Subtract $D/(2(D+1))$ throughout. Row sum zero and the [spectrum of A](../transport/README.md#2-exactly-two-available-modes) prove the formula.

For independent F18 length selection with generating polynomial F and starting unsigned uniform frame f, the resulting axis law p is obtained from f by applying $F(I/2+A/D^2)$. The feature map kills the constant and plus components. Consequently
$$
 \boxed{\sum_x p_x Z_x = F(\eta_-)\sum_x f_x Z_x,\qquad
 \eta_\pm=(1\pm1/D)/2.}
$$
This fixes the actual matrix, beyond just its norm. Under the [December 21 assumptions](../../../beal/Proof.md), the exact J law fixes $F(\eta_-)=(2-(D+1)\tau_m)/(D(D-1))$. Thus **every exact selector has the same centered symmetric-square matrix** for that frame. Its squared norm is
$$
 F(\eta_-)^2\frac{D(D+2)(D+1-K)}{2K(D+1)}.
$$
In particular the defect vanishes for every two-pair selector, even without imposing Beal. At higher rank it remains strictly positive for every almost surely finite independent selector. The other mode $F(\eta_+)$ changes the action along the exact [transport segment](../transport/README.md#3-the-beal-law-forces-one-mode-and-leaves-one-adjustable). This is an explicit distinction between matching an angular Gram constraint and minimizing. For common transport this calculation describes the averaged feature, while the average of its squared norm stays at the initial value by conjugation.

At two pairs this result recovers a stronger structural explanation of the independent transport loss. Every mixture of signed frames has zero mean and zero centered Gram defect. The entire gap in [Report 07](../planes/README.md) is in the pair remainder. For independent frames with mismatch probability h, q (the mean squared wedge) is $12h/25$ by ordered disjoint-edge counts. The remainder equals 18 on a disjoint pair (cosines $1,-1$), zero otherwise. Thus $256(S+T/8)-34/5=216h/25$. This identity does not require the F18 law.

## A 64-fold increase in the rigorous global half-width

Return to the normalization in the [global proof](../../residual/README.md). Write s for the sum of root moduli of the normalized product $AA'$, $p_j$ for its power sums and $J=ww'$. The earlier transfer used 1024 as the price per unit of multiplier change. We prove $|s^2-H|\le14$ for the [same deformation H](../../interval/README.md#deform-the-certificate). No cell or certificate has to change.

The uncentered quadratic contribution to H is $(1+J)p_1^2+(1-J)p_2$. Since $p_1$ is real and $|p_i|\le s^i$, the difference between $s^2$ and that contribution has absolute value at most
$$
 (2-J)s^2\le(2-J)(1+w^2)(1+w'^2)\le4 .
$$
The last step uses $(1-w^2)(1-w'^2)\ge0$ and $(2-J)(1+J^2)=2-J(1-J)^2$. The first upper bound on s follows by triangularizing the product unitarily and applying Cauchy to the diagonal entries as row-column products.

The uncentered cubic contribution $-h_3/3-4s_{21}/3+25e_3/3$ has coefficients $-1/3,-5/3,16/3$ on each monomial of types $(3),(2,1),(1,1,1)$ respectively. Taking absolute values bounds it by $8s^3/9\le64/9$.

The baseline minus the scalar part of $2h_2$ has absolute value $(1+5w^2+5w'^2-11J^2)/20\le3/10$ by checking the four corners in the squared variables. The scalar part of $2J e_2$ has size at most $1/3$. For the three cubic scalar parts use the [scalar features](../../geometry/README.md#exact-angular-gram-verification) $C(3,5,1), C(-1,5,-1), C(-1,1,1)$, with magnitudes at most $13/3,7/3,7/12$ since $|\operatorname{tr}X^3|\le1$ and $w-w^3\le1/2$ on $[0,1]$. For the middle use $-1\le5w^3-w\le4$. Their weighted total is at most
$$
 (13/3)^2/60+(7/3)^2/15+(7/12)^2\,25/12.
$$
Adding all allowances gives less than 14.

Put $m_0=2^{-35}$ and $e_0=2^{-39}$. The perturbed comparison still has gap at least $m_0-14e_0=m_0/8$ outside the [contact neighborhood](../../interval/README.md). The certified contact perturbation extends through $10^{-6}>e_0$. Both deformed Gram certificates retain their scalar reserve by linear interpolation.

For physical trace t write $Y=t^2N^2$ on $t>0$ and zero otherwise. Put $M=\int Y,\ O=\int_{\rm outside}Y$ with outside meaning $|w-1/\sqrt2|>1/100$ or $\xi>1/100$ on positive traces. The [truncation proof](../../residual/README.md#why-this-gives-the-theorem-for-arbitrary-measures) at both endpoints now gives, for finite costs,
$$
 \boxed{S+T/8-17/640\ge 2^{-39}|T-9/80|
 +\frac{10^{-6}}{256}\left(\int Y Q\right)^2
 +2^{-44}O .}
$$
Here $Q=(w-1/\sqrt2)^2+4\xi^2+d^2$ on positive traces. Indeed either point outside suffices. Integrating that indicator gives $M^2-(M-O)^2\ge MO\ge4O$ since $N=2/w\ge2$ and $\int t_+^2\ge1$. Multiply by $m_0/(8\cdot256)$. One may pass through truncations by retaining this nonnegative pair integral before taking the limit. Uniqueness at the endpoints follows from the unchanged reserve and the orbit theorem. This improves the unconditional multiplier interval while leaving its exact endpoints open.

## Where an unrestricted failure at the upper switch must live

The following narrows the search without assuming that the upper endpoint survives. Use $s=256S,t=256T$ and multiply physical operators by four so mean trace is four. For each resulting x write $m_i=a_i b_i$ with positive and negative magnitudes separately sorted in decreasing order and padded to two. Set
$$
 u=(\mathbb E\operatorname{tr}(x^2)-8)/4,\qquad
 r=\mathbb E(m_1+m_2)/2,\qquad v=\mathbb E(m_1-m_2)/2 .
$$
An arbitrary strict improvement at $\kappa=1/6$ must satisfy **all** of
$$
 \frac{96}5<t<\frac{144}5,\quad
 \frac{12}{25}<u<1,\quad 0\le v\le r\le u,\qquad
 v^2>\frac{12}{13}u(1-u)+(u^2-r^2).
$$
In particular the upper switch is valid for every law with equal paired products $m_1=m_2$ almost surely, including heterogeneous double spectra. It is also valid for spectra with enough mismatch between the two signed trace differences to compensate for the split in products, quantified by the reverse weak inequality.

Indeed $s+t/6<8$ and the W and P supporting lines at $1/8$ and $k_1>1/6$ give the two strict t bounds. Finite t ensures finite moments by the [moment argument](../../range/README.md#two-sharp-unrestricted-bounds-and-a-second-optimal-range). The [paired product bound](../../geometry/README.md#products-in-indefinite-signature) and the symmetric-square inequality give
$$
 s-t/4\ge -4(r^2+v^2),\qquad s+5t/4\ge(24+4u)^2/20.
$$
For the first use $t(x,y)/4-s(x,y)\le2(m_1m'_1+m_2m'_2)$ before integration. The identity
$$
 \operatorname{tr}x^2-(\operatorname{tr}x)^2/2-2(m_1+m_2)
 =((a_1-b_1)-(a_2-b_2))^2/2
$$
gives $r\le u$. The upper t bound now gives $(24+4u)^2/20<8+13(144/5)/12$, so $u<1$. Combine the two inequalities with weights $13/18,5/18$ respectively to obtain
$$
 s+t/6-8\ge (8/3)u(1-u)+(26/9)(u^2-r^2-v^2).
$$
Using $v\le u$ gives $u>12/25$. This supplies a necessary spectral test independent of a particular upper-endpoint kernel.

The lower endpoint has a different obstruction. A search confined to perturbations by single balanced points passes all first variations at $7/172$ by [Report 08](../higher/README.md). Even a global positive-kernel comparison on the word side cannot reach that crossing by [Report 11](../shell/README.md). A failure of either search is insufficient evidence for the value of the unrestricted endpoint.
