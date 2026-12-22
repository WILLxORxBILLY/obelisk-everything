---
title: Levelwise coherence controls the third critical residual direction
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-two-residual-directions.md
  - theory/acquisition/critical-quartic-gram-residual.md
  - engine/coherent_bridge/verify_critical_orthogonal_residual.py
---

# Levelwise coherence controls the third critical residual direction

At $\eta=2\sqrt2$, the saved obstruction to two directions is certified by a bound on its third residual component. The bound extends over a continuous three-negative-level domain with arbitrary positive-port completions and finite multiplicities. The unrestricted quartic remains open.

## The common kernel constraint

Keep both moment pencils $[S_{i+j}\pm S_{i+j+1}]_{i,j=0}^9\succeq0$, port normalization $S(|P|^2)=I_2$, the phase gauge, and $1/2\le s\le2/3$. Their exact finite realization provides one level measure with negative masses $b_i$, positive masses $a_i$, and complex coherences $\gamma_i=u_i^*v_i$. At every occupied negative level,
$$
 |\gamma_i|^2\le a_i b_i,\qquad
 \sum_i\gamma_i=0,\qquad
 \sum_{b_i>0}|\gamma_i|^2/b_i\le1 .
$$
The phase still requires $\sum_i y_i\gamma_i\in\mathbb R_{\le0}$. Positive-only levels carry zero coherence. The two joint constraints used in the bound below are the zero sum and the shared positive-mass budget. They follow from orthogonality and positivity of the *same* level effects.

Let $F_b$ be the matrix with columns $f(y_i)$ at the occupied negative levels and put $K=C^*C$. On this realization
$$
 B=F_b\operatorname{diag}(b_i)F_b^*,\qquad C=F_b\operatorname{diag}(\gamma_i)F_b^* .
$$
For unit $q$, let $z=Bq-(q^*Bq)q$, $\rho=\|z\|^2>0$, and let $\Pi_\perp$ project off $q,z$. Put $d=\Pi_\perp B^2q$. The exact identities are
$$
 M=B-B^2-K=V^*(I-ZZ^*)V,\qquad
 R_\perp=-\Pi_\perp(2B^2q+Mq)=\Pi_\perp Kq-d .
$$
Here $Z=[U,V]$, and $E=\zeta^*(I-ZZ^*)\zeta$ uses the same contraction $I-ZZ^*$ and the actual positive-port completion. No independent value of $E$ is inserted in the estimate for the physical symbol.

For any direction $w$, define the finite kernel matrix
$$
 Q_w=\operatorname{diag}(\overline{F_b^*w})(F_b^*F_b)\operatorname{diag}(F_b^*q).
$$
Then $w^*Kq=\gamma^*Q_w\gamma$. This identity keeps every actual spacing in $F_b^*F_b$, including the diagonal and continuous collision values. Write $\operatorname{Re}_H Q=(Q+Q^*)/2$ and $\operatorname{Im}_H Q=(Q-Q^*)/(2i)$. For any occupied negative support size, real numbers $k_0,k_1,k_2$, $k_3\ge0$, and any $w\perp q,z$, the matrix certificate
$$
 k_0Q_q+k_1\operatorname{Re}_H Q_z+k_2\operatorname{Im}_H Q_z+
 k_3\operatorname{diag}(1/b_i)-\operatorname{Re}_H Q_w\succeq0
 \quad\text{on }\mathbf1^\perp
$$
implies
$$
 \Re(w^*Kq)\le k_0 a+k_1\Re\xi+k_2\Im\xi+k_3,
 \quad a=q^*Kq,\quad\xi=z^*Kq.
$$
All of $a,\xi$ are measured by the first two residual projections together with $B$. If the upper bound is $U<\Re(w^*B^2q)$, then
$$
 2\|R_\perp\|^2\ge
 2[\Re(w^*B^2q)-U]^2/\|w\|^2 .
$$
This is a conditional certificate on the exact joint domain, with no replacement of $D$ or $E$. It can be applied to complex coherences without a rank relaxation.

## Certificate on a continuous three-level domain

Use the exact normalized negative levels $(-1,y,1)$ with $|y+53/100|\le10^{-7}$. Let each negative mass differ by at most $10^{-7}$ from the corresponding entry of $(1369,4489,4225)/10083$. The positive port may have additional levels anywhere in the critical interval and any multiplicities. Require the following inequalities on the actual moment data:
$$
 a\ge89/500,\qquad \Re\xi\ge69/10000,\qquad
 \Im\xi\le1/10000,\qquad -1/250\le\mathcal L_2<0 .
$$
There is no restriction to real coherences. The saved symbol satisfies all the inequalities strictly. These conditions define a continuous region of the admissible three-negative-level domain. For example small complex coherence perturbations satisfying the zero sum and phase condition can be realized by slightly reducing the common coherence magnitude and allocating the spare positive mass. The same argument permits small changes of masses and the interior gap.

The [checker](../../engine/coherent_bridge/verify_critical_orthogonal_residual.py) verifies the matrix certificate for $w=d$ with
$$
 (k_0,k_1,k_2,k_3)=(-3/1000,-65/1000,68/1000,3/10000)
$$
throughout the stated mass and location intervals. It restricts the Hermitian form to the columns $(1,0,-1)^T,(0,1,-1)^T$ and verifies strict positivity of both leading minors with rigorous Arb intervals. It also verifies $\rho>0$ and $\|d\|^2<53/100000$ there. Thus
$$
 \Re(d^*Kq)<-3/5000,\qquad
 \Re(d^*Mq)=-\|d\|^2-\Re(d^*Kq)>7/100000 .
$$
In this direction the Gram-deficit term reinforces the projected $2B^2q$ term. Since $d\ne0$ by the first of these inequalities, Cauchy–Schwarz and the arithmetic–geometric mean give
$$
 2\|R_\perp\|^2\ge
 2\left(\|d\|+\frac{3}{5000\|d\|}\right)^2
 \ge24/5000 .
$$
Consequently the full residual margin $-\mathcal P=\mathcal L_2+2\|R_\perp\|^2$ is strictly greater than $4/5000$ on this region. The inequality involving $\mathcal L_2$ retains actual $D$ and $E$ for every compatible positive completion.

## What the Gram PSD relaxation loses at the saved symbol

For the saved negative and positive seeds $(37,-67,-65)$ and $(26,-59,76)$, the checker reproduces $2\|R_\perp\|^2>61/10000$ and $\Re(d^*Mq)>18/100000$. Thus the third direction more than covers the negative two-direction margin. The sign of the inner product identifies reinforcement even though the two terms are complex vectors.

The simpler relaxation $0\preceq K\preceq B-B^2$, even with the correct $a,\xi$, does not imply the third-direction bound at the saved *projected* data. Indeed set
$$
 k=a q+(\xi/\rho)z+\frac{d}{50\|d\|},\qquad K_{\rm rel}=kk^*/a.
$$
This preserves $q^*K_{\rm rel}q=a$ and $z^*K_{\rm rel}q=\xi$. The checker proves $B-B^2-K_{\rm rel}\succeq0$ by a three-dimensional congruence on the span of the three independent filter columns. Its projected energy would be $2(\|d\|-1/50)^2< -\mathcal L_2$ when compared with the saved projected margin. The relaxed $\Re(d^*K_{\rm rel}q)$ is positive, violating the certified level-coherence bound. Specifically there can be no representation $K_{\rm rel}=C^*C$ by $C=F_b\operatorname{diag}(\gamma_i)F_b^*$ with $\sum\gamma_i=0$ and $\sum|\gamma_i|^2/b_i\le1$. This is a relaxation of the third component with the projected data held fixed. It supplies no common positive completion or replacement value of $E$ and yields no quartic counterexample.

## Remaining domain

The exact remaining task, after previous certificates and the region above, is $2\|R_\perp\|^2\ge-\mathcal L_2$ on admissible tuples with $\rho>0$, $\mathcal L_2<0$. More generally any valid compressed-kernel certificate above removes a tuple when its third-energy lower bound is at least $-\mathcal L_2$. Outside those certified bounds, both moment pencils and the actual joint $M,E,D$ are still required. No admissible example with positive sufficient quartic was obtained.
