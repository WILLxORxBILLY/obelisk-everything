---
title: The full comparison slack controls the critical rotation
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-signed-two-level-transfer.md
  - theory/acquisition/critical-two-negative-levels.md
  - engine/coherent_bridge/verify_critical_comparison_slack.py
---

# The full comparison slack controls the critical rotation

Use the admissible plane rotation and comparison phase from the [signed transfer](critical-signed-two-level-transfer.md). Use $\epsilon$ for the negative tail mass, $b=\sqrt\epsilon$, and set $\alpha=43/1350$, $\kappa=11/2700$. Let $J_0=\mathcal P_0+\alpha D_0$, and write $\sigma_0=-\mathcal P_0$. For any chosen pair of kept levels with $\epsilon<1$ the full quartic satisfies
$$
 \boxed{\mathcal P\le-\sigma_0+105\sqrt{\sigma_0\epsilon}+\tfrac34\epsilon.}
$$
In particular $\epsilon\le\sigma_0/11236$ certifies $\mathcal P\le0$. This cutoff can be combined by union with the previous cutoff based on the actual $D$. The new region is strictly larger. Its slack can be calculated from the two-level comparison keeping the rotated positive port and all its masses. The estimate uses the full common-moment quartic, including $E$, and uniform real constants on the original overlap search interval.

## Slack even above the comparison overlap cutoff

For the same nine nodes, the [scalar checker](../../engine/coherent_bridge/verify_critical_comparison_slack.py) strengthens the tail inequality to $|L(x)|^2 I\preceq W(x)/675$. It bounds the exact rational ratio of the squared tail to $\det W/\operatorname{Tr}W$, with the removable factors cancelled, by strict Bernstein positivity of its numerator on eight equal subintervals. The symbol transfer uses
$$
 |F_{9,0}-F_0|\le (11s_0/2025)D_0 .
$$
This is the telescoping bound for the cubic and quadratic terms with the improved operator tail. In particular one can use $11/2700-11/2025\,[2/3+(s_0-2/3)_+]$ as a lower bound on the gap between the old transfer allowance and the new one. Using the uniform $s_0\le27/40$ already gives
$$
 -J_0\ge\frac{11}{27000}D_0,\qquad
 \sigma_0=-J_0+\alpha D_0\ge\frac{871}{27000}D_0 .
$$
Here the physical input is $F_0\le-D_0/25$. These bounds apply even if truncation increases the overlap above $2/3$.

## Dependence of the residual on the comparison defect

Write $M=2\|R\|^2+E$ for the squared residual and use $M_0$ for its comparison value. On the comparison, every level coherence $z_i=u_i^*v_i$ is real in the phase gauge. Indeed at most two coherences are nonzero, their sum is zero, and their first moment is real. Thus the imaginary off-diagonal parts of $W$ do not contribute to $D_0$.

For $z=y^2$ and $J_y=9-4z(1-z)$ the determinant of the real part of $W$ is
$$
 \det\Re W=(1-z)\left[\frac{32z}{81J_y}+
                               \frac{32(1-z)}{9J_y^2}\right].
$$
Since $J_y\le9$ and $\operatorname{Tr}W\le9/10$, this gives the lower bound $(1-z)/21$ so $\Re W\succeq (1-z)I/21$. Also $|2/3-|c(hy)|^2|=(1-z)|2-8z/3|/J_y\le(1-z)/4$. Hence $|2/3-s_0|\le(21/4)D_0$. The exact common Gram residual now gives
$$
 M_0=\sigma_0+\kappa D_0+(4/27)(2/3-s_0)\le26\sigma_0 .
$$

## Comparing the full squared residual

Let $P_{uv}=uu^*+vv^*$, let $a_j(G)$ be the nine multiplication operators in the Schur-map decomposition, and let $\zeta=(X_9+2I/3)w$. The following vector has squared norm $M$, using the same realization for all its components:
$$
 \left(\sqrt2(V^*\zeta-2q/9),\ L(G)^*\zeta,\
        ((I-P_{uv})a_j(G)^*\zeta)_j\right).
$$
Indeed $I-ZZ^*=I-\Phi_9(I)+\Phi_9(I-P_{uv})$ and the missing diagonal is $|L|^2$. This expression keeps the complementary energy through the comparison. The stacked operator on $\zeta$ in the last two components is a contraction.

Put $c_* = \sqrt{27/40}$ and $d=\sqrt{2(1-\sqrt{1-\epsilon})}\le\sqrt2 b$. The raw rotation has real part at least $\sqrt{1-\epsilon}\,I$, so any rotated orthogonal projection of a fixed rank changes by at most $b$ in operator norm. For the subspace projection this follows by restricting the rotation to the original subspace and projecting back, whose least singular value is at least $\sqrt{1-\epsilon}$. The two directions of the subspace gap have the same bound by applying the argument to the inverse rotation. Thus $\|X_9-X_0\|\le2b$, $\|P_{uv}-P_{u_0v_0}\|\le b$, and $\|V-V_0\|\le d$ by summing squared norms of the nine filtered differences. Regauging $u$ leaves these bounds valid. It follows that
$$
 \|\Delta\zeta\|\le c_*(2b+5d/3),\qquad
 \|\Delta R\|\le c_*(2b+10d/3).
$$
The difference in the stacked complementary vector has norm at most $c_*(11b/3+5d/3)$. For its projection-change part use $\|P_{uv}-P_{u_0v_0}\|\le b$ and $\|\zeta_0\|\le5c_*/3$. With $\sqrt2<10/7$, the total residual vector difference has norm at most $10b$. Expanding its squared norm yields the signed upper bound $M_0-M\le20\sqrt{M_0}b$. The pure second-order term in this step has favorable sign.

## Phase control and the certified cutoff

The phase must be included in the defect. For the comparator, the entries of $W$ give
$$
 D_0\ge \frac89(1-|m_0|)-\frac59\sum_i(a_i+b_i)(1-y_i^2),
 \qquad m_0=u_0^*(G/h)v_0 .
$$
Indeed the mean diagonal deviation from $4/9$ is bounded in absolute value by $(1-y^2)/4$, the real off-diagonal contribution by $(a_i+b_i)(1-y^2)/12$, and the real coherence deviation from its affine endpoint coefficient by $(a_i+b_i)2(1-y^2)/9$. The imaginary coherence is zero. Combining with the real-part estimate gives $1-|m_0|\le(57/4)D_0$. In particular $D_0\le1/32$ gives $|m_0|\ge1/2$.

In that case the raw mean of the perturbed ports differs from $m_0$ by at most $2d$, and resetting the phase moves the scalar phase factor from one by at most $8d$. This uses $|z/|z|-z_0/|z_0||\le 2|z-z_0|/|z_0|$ and includes a zero perturbed mean by the diameter bound two for phase factors. After the reset the two port differences are bounded by $9d$ and $d$. Treating $D$ as the squared norm of the two $(L,R)$ channels multiplied by $W^{1/2}$ therefore gives
$$
 |D-D_0|\le 26\sqrt{D_0}b+148\epsilon.
$$
For $D_0\ge1/32$, the uniform phase bound $|D-D_0|\le(58/5)d$ from the preceding transfer is at most $93\sqrt{D_0}b$. Thus the latter coefficient 93 and the remainder $148\epsilon$ apply globally. Finally $s_0-s\le(27/40)\epsilon$ by orthogonality of the projected and tail vectors after applying $c(G)$.

The exact full margin is
$$
 \mathcal P=\mathcal P_0+\Delta J-\alpha\Delta D
           =-\sigma_0+(4/27)(s_0-s)+\kappa\Delta D+M_0-M .
$$
Substitute the preceding estimates. The coefficient of $b$ can be taken as $L_+=20\sqrt{M_0}+93\kappa\sqrt{D_0}\le105\sqrt{\sigma_0}$ and the remaining upper error is at most $3\epsilon/4$. This proves the stated bound. The root-free cutoff $\sqrt\epsilon\le\sqrt{\sigma_0}/106$ follows by substitution. The checker verifies a strict enlargement on the three-level rotation with $v_0=(3,0,4)/5$, $u_0=(12,20,-9)/25$ and $\sin\theta=1/500$. It satisfies the new cutoff and lies outside the preceding $81/10$ cutoff.

## Linear coefficient and the proposed slack estimate

The global linear upper coefficient satisfies
$$
 L_+^2\le882000(-J_0)
$$
because $\sigma_0\le(1+\alpha/(11/27000))(-J_0)<80(-J_0)$ when the slack is positive. The same bound holds for the square of the actual directional linear coefficient $L$ of the change in the full quartic wherever the derivative is taken: bounding the absolute value of the squared residual change adds only $100\epsilon$ to the preceding linear bound. At a zero comparison mean, take the one-sided rotation derivative. The raw mean is analytic in the angle, with an analytic phase on each sufficiently short one-sided interval after its first nonzero power is removed. The starting defect is phase invariant there because the two comparison coherences vanish. Thus the directional derivative exists. The global uniform $3\epsilon/4$ upper remainder above uses $L_+$ as its coefficient.

For the actual signed coefficient $L$, a uniform Taylor upper error holds on the small-defect branch $D_0\le1/32$ for $0\le\theta\le1/8$. There the raw mean stays of modulus at least $1/4$. The unit-speed rotation gives $\|dot X_9\|\le2$, $\|\ddot X_9\|\le4$, and $\|\dot w\|,\|\ddot w\|\le c_*$. Differentiating the quadratic form in $\phi=X_9w$ gives $|F_9''|\le76 c_*^2$. The raw mean has first and second derivatives of magnitude at most 2 and 4. Its phase speed is at most 8 and phase acceleration at most 80. Hence the regauged positive-port speeds satisfy $\|\dot u\|\le9$, $\|\ddot u\|\le161$, and $|D''|\le (9/5)(82+\sqrt{2(161^2+1)})<600$. In total $|\mathcal P''|<54$ and $|L|<7$. Using $\theta^2\le2\epsilon$ and $|\theta-\sin\theta|\le\epsilon$ gives $\mathcal P\le\mathcal P_0+L\sqrt\epsilon+61\epsilon$ on this branch. This also controls the signed term without replacing it by $L_+$ when its sign is available.

The sufficient quartic on the remaining unrestricted moment domain is still open.
