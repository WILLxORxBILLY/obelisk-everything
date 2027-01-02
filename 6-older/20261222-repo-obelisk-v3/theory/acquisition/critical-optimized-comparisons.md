---
title: Optimized critical two-level comparisons and a signed-only family
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-comparison-slack.md
  - theory/acquisition/critical-signed-two-level-transfer.md
  - engine/coherent_bridge/verify_critical_comparison_optimization.py
---

# Optimized critical two-level comparisons and a signed-only family

All estimates use $\eta=2\sqrt2$, the original interval $1/2\le s\le2/3$, and actual phase-gauged defects. The comparison cutoff depends on $D_0$ while the earlier tail cutoff depends on $D$.

## Optimization over retained levels

Take a finite physical realization of the admissible moment sequence. For each set $I$ of one or two retained spectral levels carrying positive total negative mass, define
$$
 \epsilon_I=1-\|P_Iv\|^2,\qquad
 v_0=\frac{P_Iv}{\sqrt{1-\epsilon_I}},\qquad
 e=\frac{(I-P_I)v}{\sqrt{\epsilon_I}}.
$$
If $\epsilon_I=0$, the original symbol already satisfies the two-level theorem. Otherwise use the shared inverse rotation in the plane $(v_0,e)$ to obtain the comparator $u_0$, and impose its phase gauge. Keep its entire positive port, including the mass outside the retained levels. This gives one actual comparison per retained subset in the truncation rotation class. Eigenspace multiplicities are retained by using full spectral projections. A physical realization is part of this test. Different realizations of the same moment sequence can supply additional comparisons.

For each comparator write $M_{0,I}=2\|R_{0,I}\|^2+E_{0,I}$ and $\sigma_{0,I}=-\mathcal P_{0,I}$. Use the scores
$$
 \begin{aligned}
 B_I&=-\tfrac{43}{1350}D+\tfrac{81}{10}\sqrt{\epsilon_I},\\
 U_I&=-\sigma_{0,I}+
 \min\big(105\sqrt{\sigma_{0,I}},\,20\sqrt{M_{0,I}}+93\kappa\sqrt{D_{0,I}}\big)
                  \sqrt{\epsilon_I}+\tfrac34\epsilon_I,\\
 T_I&=-\sigma_{0,I}+L_I\sqrt{\epsilon_I}+61\epsilon_I
 \quad\text{if }D_{0,I}\le1/32\text{ and }\arcsin\sqrt{\epsilon_I}\le1/8 ,
 \end{aligned}
$$
with $\kappa=11/2700$. Assign $T_I=+\infty$ when the branch condition fails. In particular $U_I\le0$ whenever $\epsilon_I\le\sigma_{0,I}/11236$. The interval checker exposes `comparison_scores(levels,u,v)` for enclosures of an admissible symbol and evaluates every retained subset, including repeated levels. It treats unresolved interval branches as uncertified. The best upper bound among these comparisons is $\min_I\min(B_I,U_I,T_I)$. This finite optimization never minimizes the tail mass and maximizes the slack independently. If one wants the signed cutoff in terms of a mass threshold for that specific comparison, its positive-root form is
$$
 \sqrt{\epsilon_I}\le
 \frac{\sqrt{L_I^2+244\sigma_{0,I}}-L_I}{122}
$$
in the stated branch. When $L_I\le0$, the simpler condition $\epsilon_I\le\sigma_{0,I}/61$ suffices.

The directional derivative $L_I$ follows from the same moments and rotation. In the physical realization set $A=e v_0^*-v_0e^*$, the generator of the forward rotation from the comparison. At a nonzero gauge mean $m_0=u_0^*(G/h)v_0<0$, let
$$
 \dot v=e,\qquad \dot u=A u_0+i\Im(\dot m/m_0)u_0,qquad
 \dot m=(Au_0)^*(G/h)v_0+u_0^*(G/h)e .
$$
The phase term is the derivative of the phase reset and cancels in $\dot X_9$. Let $\phi_0=X_{9,0}w_0$, $\dot w=c(G)e$, $\dot\phi=\dot X_9w_0+X_{9,0}\dot w$, with $\dot X_9=\Phi_9([A,u_0u_0^*-v_0v_0^*])$. Then
$$
 L_I=2\Re[\dot\phi^*(X_{9,0}+I/3)\phi_0]
              +\phi_0^*\dot X_9\phi_0+\kappa\dot D .
$$
Here $\dot D=2\Re\sum_i\dot p_i^*W(x_i)p_i$ for the gauged $(L,R)$ channels. Equivalently $L_I=\kappa\dot D-\dot M$ by the exact common residual, since the negative overlap has zero first variation when the tail and kept levels are disjoint. This computation includes $E$ and does not assign auxiliary Gram blocks their own optimizers.

## A continuum certified only by the signed cutoff

Use normalized levels $(-1,0,1)$ with real comparison ports
$$
 v_0=(r,0,s_1),\qquad u_0=(a s_1,c,-a r),\qquad
 r^2+s_1^2=a^2+c^2=1
$$
and $r,s_1,a>0$. Put $p=s_1^2-r^2$. Choose
$$
 1/10\le p\le1/5,\qquad 1/20\le c\le1/10 .
$$
Rotate both ports by a positive angle $\theta$ in $(v_0,e)$ for $e=(0,1,0)$. The comparison is exactly the inverse rotation obtained by retaining the endpoints. The gauge mean stays real negative, with value $\cos\theta(-2ars_1-cp\sin\theta)$. All three levels are filter nodes. In particular the untruncated and truncated operators agree here.

Write $B=36(r s_1)^2(a^2+1)^2-a^4+a^2-32$. Direct kernel contraction gives the symbolic slope
$$
 L=c(r^2-s_1^2)\left(\frac{16 a r s_1}{243}B+\frac{8\kappa}{9}\right),\qquad
 D_0=\frac89(1-2ars_1)-\frac4{27}c^2 .
$$
The [checker](../../engine/coherent_bridge/verify_critical_comparison_optimization.py) differentiates the physical cubic form and reduces the difference from this formula modulo the two unit-norm equations. It also computes the defect derivative, which is $8c(r^2-s_1^2)/9$. On the indicated rectangle $(rs_1)^2\ge6/25$, $a^2\ge99/100$, so $B>2$ and $2ars_1>97/100$. Consequently $L<-1/3200$ and $D_0<1/32$. Also $D_0\ge(4/9)p^2\ge1/225$, from $1-\sqrt{(1-p^2)(1-c^2)}\ge(p^2+c^2-p^2c^2)/2$.

For each comparison in this rectangle, the interval
$$
 \boxed{\quad\sigma_0/122\le\epsilon=\sin^2\theta\le\sigma_0/61\quad}
$$
gives a strict additional region. The comparison slack is positive by the $871D_0/27000$ bound. For every comparison, $\sigma_0\le9/20$ by the scalar lower bound $X_{9,0}^2(X_{9,0}+I/3)\succeq-(2/3)I$ and $s_0\le27/40$. Thus the angle condition is automatic in the displayed interval, and the actual squared overlap is $2/3-2\epsilon/9$. In particular this lies in the critical search interval. Since $L<0$, the signed test succeeds strictly.

The other scores fail throughout this region. For the endpoint pair the comparison has $s_0=2/3$, so $M_0\ge\sigma_0$ and the linear coefficient of $U_I$ is at least $20\sqrt{\sigma_0}$. With $\epsilon\ge\sigma_0/122$, this makes $U_I>0$. Also the preceding defect transfer bound gives $\alpha D\le\sigma_0+\alpha(58/5)\sqrt{2\epsilon}$ using $-J_0\ge0$. Therefore $\alpha D/\sqrt\epsilon\le\sqrt{122\sigma_0}+\alpha(58/5)\sqrt2<15/2+3/5=81/10$. Any other retained subset leaves at least the smaller endpoint mass $(1-\epsilon)(1-p)/2>1/64$ outside. Thus its angle branch fails and $U_I>0$, since all comparison nodes have $|c|^2\le2/3$ and thus $M_{0,I}\ge\sigma_{0,I}$. Therefore the linear coefficient of $U_I$ is at least $20\sqrt{\sigma_{0,I}}$. The claimed failure follows from $400\epsilon_I>\sigma_{0,I}$, including zero slack by the positive second-order term. The tail-only score $B_I$ cannot improve when the tail increases. The checker also verifies a concrete instance at $(r,s_1)=(133,156)/205$, $(a,c)=(399,40)/401$ and $\sin\theta=1/225$.

## Complement of the comparison tests

The complement in a given physical realization consists exactly of tuples for which every admissible retained subset has all applicable scores strictly positive. This defines the complement of the stated certificates, allowing independent direct proofs there. There are admissible points missed by all the tests. At normalized levels $(-1,-1/3,1/3,1)$ take $v=(1,1,1,1)/2$, $u=(1,-1,1,-1)/2$. All retained subsets leave at least half the negative mass outside, hence none is in the local branch. The bounds $D\le9/5$ and $\sigma_0\le9/20$ rule out the tail-only and $105$ scores. For the refined uniform score, $|c|^2\le2/3$ at all four levels, hence $M_0\ge\sigma_0$ for every comparison, which rules out that score too. Direct interval arithmetic certifies $\mathcal P<0$ on this admissible symbol.

On the complement, the remaining direct sign question is
$$
 2\|n+2m/3-2q/9\|^2+E\ge (4/27)(2/3-s)+\kappa D
$$
with both moment pencils, port normalization and phase condition, and the original overlap interval. The separate established exclusions remain applicable. The unrestricted quartic is open.
