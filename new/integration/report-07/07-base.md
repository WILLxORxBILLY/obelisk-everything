# 07 · Move the exact-base guarantee down to the dimension scale

## Theorem 5

For one absolute $c_0>0$ and the ten vertices of 01, the unrestricted dimension satisfies
$$
 D_Q(T,\varepsilon)\ \ge\ c_0\min\{\ln(1/\varepsilon),(4/3)^T\}.
$$
Thus **already $L=\Omega((4/3)^T)$ suffices for $\Theta((4/3)^T)$ dimension**. This improves the principal-angle guarantee at order $2^T$ in $L$. In particular if $r/T\to c>0$ the rate in natural units has liminf at least $\min(c,\ln(4/3))$. Equality with the exact rate holds at and above $c=\ln(4/3)$. [Theorem 6](08-rate.md) improves the rate threshold and gives the full rate curve. This chapter also controls the dimension prefactor.

### Proof

Use the same six future-test forms as in 03, and now the full regularized volume
$$
 v(P)=D\ln 16-\ln\det(P+\varepsilon I).
$$
All forms below are bounded by $4I$ before adding $\varepsilon I$, and $v$ is nonnegative. A constant multiplier of the argument between $1/16$ and 16 costs $O(D)$ in $v$. For $R\le P,Q$ one has
$$
 v(P)+v(Q)\le v(R)+v(P+Q)+O(D).
$$
Indeed apply log determinant submodularity to $R+\varepsilon I$ and the increments $P-R,Q-R$. The gain from the second increment can only decrease after the first, by integrating the trace derivative and using inverse order. This gives $v(P+Q-R)$ as the last term. Since $P+Q-R\ge(P+Q)/2$, the claim follows.

For the lower pairs write $s_t=\sum_b\min_i v(P_{bi})$ and $w_t=\sum_b v(P_{b0}+P_{b1})$. Apply the inequality with $R$ equal to each discounted reset pullback. Hence $2s_t\le s_{t+1}+w_t+O(D)$.

Each gate has a discounted pullback $R$ of its target form dominated by both $Q_b=P_{b0}+P_{b1}$, since the left position-zero and right position-one obligations suffice. Also
$$
 Q_0+Q_1\ge (E_A+E_B)/4\ge (1-1/\sqrt2)I/4
$$
by the **one common** terminal channel. Therefore $v(Q_0+Q_1)=O(D)$. The same inequality now gives $w_t\le v(R)+O(D)$, for every gate target. Thus $2w_t\le s_{t+1}+O(D)$ and
$$
 s_{t+1}\ge(4/3)s_t-O(D).
$$
Both applications keep the same determinant normalizations. In particular a spectral tail paid on a gate is not charged separately for every word.

For the upper vertices let $m_t=\min(v(P_u),v(P_v))$, $z_t=v(P_u+P_v)$. Upper resets give $2m_t\le m_{t+1}+z_t+O(D)$. Exit and a lower reset give $z_t\le s_{t+2}+O(D)$ through $T-2$. The start implies $v(P_u(0))\ge L$, since its smallest eigenvalue is at most $\varepsilon$ and the remaining factors in the determinant are bounded by 16. Both upper reset pullbacks are dominated by that single form, so $m_1\ge L-O(D)$.

Put $\lambda=4/3$. Backward summation gives $s_t\le\lambda^{t-T}s_T+O(D)$, since the additive errors form a geometric series. Summing the upper inequality from $t=1$ through $T-2$ with weights $2^{-t}$ then gives
$$
 L\le O(D)+O(\lambda^{-T})D(L+\ln16)
$$
using $v\le D(L+\ln16)$ and $\lambda/2<1$. This implies the bound with universal constants, including small horizons after decreasing $c_0$. The zero-error case follows by monotonicity or the original span proof.

The two determinant tests serve different regimes. When $r=o(T)$ this full-volume inequality by itself gives only $\ln D\ge r-O(1)$. Cropping the determinant in 03 retrieves the additional factor $\ln X/\ln\ln X$ in the sharp interior regime.
