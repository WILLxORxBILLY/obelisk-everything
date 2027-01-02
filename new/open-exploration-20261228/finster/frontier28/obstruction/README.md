# 189 · Why even the iid average needs internal orientation data

[Transfer 186](../spin/README.md) · [Self polynomial 188](../lorentz/README.md) · [Exact matrix control](check.py)

The centered transfer in 186 cannot be made universal even by permitting a **quadratic loss after averaging the full independent population**. The obstruction already occurs with two sites of equal mass, a single split and rational angle cosines. This also distinguishes it from an attack using a fictitious coupling.

In each of two real two-dimensional blocks indexed by $\sigma=\pm1$ use
$$
 U=\operatorname{diag}(1,-1),\quad
 V_\sigma=\begin{pmatrix}c_\sigma&\sqrt{1-c_\sigma^2}\\\sqrt{1-c_\sigma^2}&-c_\sigma\end{pmatrix},\quad
 c_\sigma=1/9+\sigma\,4p/27,\qquad 0<p\le1/100 .
$$
Take the direct sums over both blocks of
$$
 X_\sigma=\operatorname{diag}(5/2-\sigma p,-1/2),\qquad
 Y_\sigma=I+(3/2)V_\sigma .
$$
Use $X/4,Y/4$ as the two physical points. Both have trace one and two eigenvalues of each sign. These satisfy all the shape conditions of 186 except conditional centering when $p\le10^{-7}$. The effective squared radii are $r^2=1+(5/4)\sqrt{1-4p^2/25}$ and $t^2=9/4$. The two product half traces and determinants are
$$
 u_\sigma=5/4-\sigma p/4-p^2/9,\quad b_\sigma=(25/16)(1-2\sigma p/5),
 \quad u_\sigma^2-b_\sigma=p^2(-31/144+\sigma p/18+p^2/81)<0 .
$$
Thus both blocks have conjugate roots. The actual excess over $.14\sqrt{b_+ b_-}$ is exactly $(\sqrt{b_+}-\sqrt{b_-})^2/4\le.1p^2$ since the denominator in the difference of roots exceeds two.

In contrast the angular comparison of 186 sees $m=1/9$, $d=4p/27$ and $a=m-l\ge0$ since l increases with r. Thus $J_*\ge qh$ also on the cheaper upper piece, with $h=.999d,\ q\ge.5$. The demanded cross excess is at least $2h$. The Y self term agrees exactly. By the self polynomial in 188 §6, the X self excess over its proposed cost is positive but below $20p^2$, since $W-g_X\le p^2/5$, $W^2-g_X^2=p^2/4$ at $W=5/4$. Consequently for the normalized price and the full predicted price $L_*=E[.14g_Xg_Y+r^2t^2J_*]$ with both arguments now drawn independently,
$$
 L-L_*\le 5.05p^2-.999(4p/27)<-.09p .
$$
No finite coefficient times the mean squared split can repair this comparison as $p\downarrow0$. With one site the self inequality in 188 precludes such failure, so two is minimal. This is an obstruction to projection, **not a cheaper population**. The two self interactions alone cost at least four in the same units. The original crossing requires a way to spend some of that surplus against the lost cross interaction, or a different projection.
