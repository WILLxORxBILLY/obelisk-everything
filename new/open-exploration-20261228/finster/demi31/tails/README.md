# 214 · A support exclusion around D with arbitrary unbounded contamination

[Seven-label theorem 210](../tangent/README.md) · [Unrestricted probe inequality 34](../../boundary/probe/README.md) · [Earlier isolation 51](../../hinge/width/README.md) · [Checks](check.py) · [Formal scalar step](Tail.lean)

Use the normalized law and norms of 210. For **every** unitary alignment of D a strictly cheaper law would have to put more than $10^{-21}$ of its probability outside the union of the sixteen closed balls of radius $10^{-9}$ about those vertices. No lower bound per ball is imposed. There is no constraint on the support or moments of the exceptional law. In the excluded class equality at $.94$ requires uniform D modulo unitary. These are sufficient constants, not estimates of the sharp basin. The previous direct ball criterion [51 §5](../../hinge/width/README.md) asked for at least $1/16-10^{-130}$ per ball of radius $10^{-130}$.

The critical feature is a uniform lower bound on the mixed cost that loses only the *square root* of the surplus already proved on the core. This can be paid for by completing a square. The mixed cost alone may fall below $.94$.

## 1. Absorb the intermediate shell

Suppose the inner balls miss at most $10^{-21}$. Include all mass up to radius $4\cdot10^{-9}$ in the core, leaving a fraction $f\le10^{-21}$. Write p for the conditional label masses in the core. Use a point at its center for an empty label. Apply the common least-squares alignment of 210 §3 to all draws, including outside draws, and use its notation H and $\sigma_i$. Let $p_*$ minimize the retained matrix $C_\rho$ there.

That matrix is bounded below by $9I$ as a quadratic form. Its affine minimizer is interior and $\|p_*-\mathbf1/16\|\le5\sqrt H$. By 210 §§3–4 the normalized core price is at least
$$
 .94+E,\quad E=.003H+9e^2,\quad e=\|p-p_*\| .
$$
This also follows by the exact pair allocation of 213 applied to the retained table. If $f=0$ use 210. If $E\ge3f>0$, even $(1-f)^2(.94+3f)>.94$ suffices. Hence assume
$$
 E<3f,\quad \sqrt H\le10^{-9},\quad
 w=p-\mathbf1/16,\quad\|w\|\le 5\sqrt H+e<6\cdot10^{-9}.
$$
Now $.06<p_i<.063$ and $\|p\|<.3$. More than half the conditional mass at each label was in its inner ball, because the total between the two radii is at most $10^{-21}$. If the common alignment moved a center by b, at least half its profile is at distance at least $(b-10^{-9})_+$ from the reference center after alignment. Thus $b\le10^{-9}+\sqrt{2H}$. Every outside shape Y after alignment has distance $d=\min_i|Y-X_i|>10^{-9}$.

## 2. Mixed interaction

Write $\Phi(Y)$ for the mean price against the actual conditional core. We prove
$$
 \boxed{\quad\Phi(Y)\ge .94+3\cdot10^{-15}-2300\sqrt E.\quad}\tag{1}
$$
**Near probes.** If $d\le9\cdot10^{-7}$, let j be the nearest center. On each pair of Y and a core draw at i use the smooth comparison of 210 §3 and keep the contact remainder $S_{ij}$ on edges (discard the other positive excesses). This is valid on this larger scale. The joint displacement is below $10^{-6}$ since the core draw moves at most $5\cdot10^{-8}$ in aligned coordinates. The estimates (2), (4) of 210 use these pairwise sizes only. In particular the diagonal stays real positive and the analytic tail bound is unchanged.

The constant term averages to $.94+10w_j$. The first variation in Y averages to zero with uniform weights, by the stationary smooth comparison of 210 §4 and symmetry in the two endpoints. The residual from weighting it by w is at most $32d\|w\|$. The other first variations cost at most $8\sum p_i\sigma_i\le2.4\sqrt H$. The quadratic and higher terms cost at most $66(d^2+H)$ by (4) of 210.

The single-vertex compression Gram eigenvalue in 51 §2 is greater than one. With only Y moving, the sum over the ten contacts of its compression norms is therefore at least d. Moving the other endpoint changes a compression norm by at most twice its normalized displacement by Frobenius contraction. Hence using $m\le10S_{ij}+100r^2$ from 210,
$$
 \sum_{i\sim j}p_i E_i S_{ij}\ge
 .006d-.2\sum p_i\sigma_i-10(d^2+H).
$$
In total
$$
 \Phi(Y)\ge .94+.006d-76(d^2+H)-3\sqrt H-11\|w\|
 \ge .94+.005d-1200\sqrt E ,
$$
which proves (1). Keeping only the uniform quadratic insertion cost here would have lost several powers of ten.

**Far probes.** For $d\ge9\cdot10^{-7}$ use the five simultaneous bounds in [51 §5](../../hinge/width/README.md), writing $P=\tau((XY)^2)$, $h=\tau(XY)$, $g_X=\sqrt{\det X}$, and in the spectral coordinates of that report $d_X=R^2-1+pn,\ \delta_X=(R-1)p+(R+1)n$. Each of $g_X,d_X,\delta_X$ lies in $[0,|X|^2-2]$. The five lower bounds are
$$
 .14g_Xg_Y,\quad .14 h^2,\quad P/2-.36(d_Xd_Y+\delta_X\delta_Y),
 \quad .32P-.18g_Xg_Y,\quad (32/75)h^2-(43/150)g_Xg_Y.
$$
At each reference $X_i$ the insertion theorem of 34 supplies nonnegative lower numbers $B_i(Y)$ of average at least $.94+d^2/200$ by convex combinations of these rows, weakening $d_Y$ to $|Y|^2-2$ in the third, then taking the maximum with zero. Scale these numbers down uniformly to have **exactly** this average. Their Euclidean norm is now bounded by their sum $15.04+.08d^2$. This normalization avoids bounding the weight loss by sixteen separate worst-case costs.

For $r=|X-X_i|\le5\cdot10^{-8}$ each bound degrades by at most $20r|Y|^2$. Indeed by Weyl, changes in $R,p,n$ are at most $2r$, hence $|d_X-1.5|\le7r$, $\delta_X\le7r$ and $|g_X-1.5|\le14r$ by $d_X^2=g_X^2+\delta_X^2$. Changes of $h^2$ cost at most $4r|Y|^2$ by Cauchy, of P at most $11r|Y|^2$ by telescoping with operator norms of the two X factors below 2.583 and change at most $2r$. This proves the stated loss, also after clipping and scaling since the price is nonnegative.

Using $|Y|^2\le7+2d^2$ gives
$$
 \Phi(Y)\ge .94+.005d^2-(15.04+.08d^2)(5\sqrt H+e)-6(7+2d^2)\sqrt H
 \ge .94+.0048d^2-2300\sqrt E.
$$
The last line uses the small H and e from §1. This implies (1) without any tail integration assumption.

## 3. Close the price

The exact mixture formula, nonnegativity outside and (1) give
$$
 L-.94\ge ((1-f)\sqrt E-2300 f)^2
       +6\cdot10^{-15} f(1-f)-(2300^2+.94) f^2 >0
$$
for $0<f\le10^{-21}$. This proves the theorem. By the positive trace reduction the support test is on the normalized, squared-trace weighted law. Physical equality requires constant trace. All constants in this proof concern probabilities in the supplied iid model.

Alternatively if a particular normalized core has price at least $.94$ and the measured mean cross price exceeds $.94$ by at least $b>0$, one can allow any outside fraction up to $2b/(.94+2b)$ directly by expanding the two-component mixture. [Plate 244](../atlas/244.png) shows this separate conditional test. Equation (1) need not supply such a positive b. The proof above pays the possible shortfall using the core surplus.
