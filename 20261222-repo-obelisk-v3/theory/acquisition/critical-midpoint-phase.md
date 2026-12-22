---
title: Paired-phase inequalities for the critical midpoint quartic
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-midpoint-shared-budget.md
  - theory/acquisition/critical-midpoint-reduction.md
  - engine/coherent_bridge/verify_critical_midpoint_phase.py
---

# Paired-phase inequalities for the critical midpoint quartic

At $\eta=2\sqrt2$, the midpoint family satisfies both phase inequalities through $g=43/100$, and the even inequality through $g=7/10$. The full midpoint family is settled by [the full midpoint quartic certificate](critical-midpoint-high.md), which proves $\mathcal P\le0$ for the entire admissible family. On the added ranges the normalized bounds are respectively
$$
 -\mathcal P_\pm>10^{-5},\qquad H_{\mathrm{even}}/(NA)>10^{-5}.
$$
The first applies in every finite dimension with any compatible completion, using the exact one-site maximum. The second is a statement about each reduced pair with the same masses, gauge, displacement, spare mass and completion level. The saved region $g\le2/5$, the high-gauge neighborhood, the endpoint cutoff $g_0=\sqrt{1-1/4000000000000}$ and the zero-middle-coherence certificate remain available. The last has $\mathcal P\le-97D/2700$.

## Exact polynomial after using the common budget

Write the masses $(a,b,c)=(b_-,b_0,b_+)$, $j=c-a$, $V=1-b-j^2$, $\beta=abc$ and $\kappa=11/2700$. The remaining parameter domain before applying the covers below is
$$
 a,b,c>0,\quad a+b+c=1,\quad b\le3/4,\qquad
 2/5<g<g_0,\quad g^2\le V,
$$
$$
 0\le r\le(V-g^2)/V,\qquad
 u^2\le\beta(V-g^2-Vr),\qquad Y\in[-1,1].
$$
Set $L=(\beta(V-g^2-Vr)-u^2)/2$ and $x=(u-gbj/2)/V$. For each $v=\pm\sqrt L$ use $k=v/V$ and $\omega=x+i\sqrt2k$. The excluded middle-coherence locus has $x^2+2L/V^2=0$. The types of variables here follow the [shared budget](critical-midpoint-shared-budget.md), in particular the real scalar $v$ in this section is a phase coordinate. Both phase signs are feasible because they have the same minimum masses and spare mass. The reconstructed level effects have the three coherences
$$
 \gamma=\gamma_0+v\gamma_1,\qquad
 \gamma_0=(x+g/2,-2x,x-g/2),\qquad
 \gamma_1=(i\sqrt2/V)(1,-2,1),
$$
with plus masses $a_i=(|\gamma_{0i}|^2+L|\gamma_{1i}|^2)/b_i$ and the single extra effect $\operatorname{diag}(r,0)$ at $Y$. Their sum is the identity, and each effect is PSD. Realizing them as Gram matrices of port components ensures unit orthogonal ports and both moment PSD constraints. Every compatible positive completion is covered by the exact one-site reduction. It includes $r=0$, any collision with an occupied level, and $Y=\pm1$. When $L=0$ there is one reconstructed phase, and when $V=g^2$ the budget gives $L=u=r=0$. Zero masses use the lower-support reductions.

The following path formulas give explicit coefficients for the reduced polynomial. Pair multiplication always uses $v^2=L$, so no division by $v$ occurs. Let $y_i=-1,0,1$, $K_{ij}=1/(1+i\sqrt2(y_i-y_j))$ and $c_i=c(\sqrt2 y_i)$ be the prescribed overlaps. Define
$$
 m=K(b_i c_i)_i,\qquad \ell_j=K(\gamma_{ji}c_i)_i,\qquad
 p_{ji}=a_i\ell_{ji}-\gamma_{ji}m_i\quad (j=0,1),
$$
$$
 n_{0i}=\bar\gamma_{0i}\ell_{0i}+L\bar\gamma_{1i}\ell_{1i}-b_i m_i,\qquad
 n_{1i}=\bar\gamma_{0i}\ell_{1i}+\bar\gamma_{1i}\ell_{0i}.
$$
Here the two numbers $\Phi_0,\Phi_1$ are the coefficients of $1,v$ in
$$
 \sum_i\left(a_i|\ell_{0i}+v\ell_{1i}|^2+b_i|m_i|^2
 -2\Re\big[(\bar\ell_{0i}+v\bar\ell_{1i})(\gamma_{0i}+v\gamma_{1i})m_i\big]\right)
 \pmod{v^2-L}.
$$
The two physical core coefficients are
$$
 \begin{split}
 J_0&=p_0^*Kp_0-n_0^*Kn_0+L(p_1^*Kp_1-n_1^*Kn_1)+\Phi_0/3,\\
 J_1&=2\Re(p_0^*Kp_1-n_0^*Kn_1)+\Phi_1/3.
 \end{split}
$$
The matching defect coefficients are $D_{c,0}=8(1-g)/9-4a_0/27-8b/27-4r/9$, with $a_0$ the minimum plus mass at level zero, and $D_{c,1}=-32/(27V)$. The remaining defect term is $r\,d_u(Y)$ with
$$
 d_u(Y)=\frac49-\frac{4(Y^2-1)(2Y^2-3)}{9(4Y^4-4Y^2+9)}\le\frac49.
$$

Put $t=1+i\sqrt2Y$, $W=(t(t-i\sqrt2),t^2+2,t(t+i\sqrt2))$, $P_j=\sum_i W_i p_{ji}$, and $U_j=\sum_i W_i\gamma_{ji}c_i$. Let $N=|t(t^2+2)|^2>0$. For the saved filter nodes $\mathcal N$, set $A=\prod_{y\in\mathcal N}(1+2(Y-y)^2)>0$ and $A_{\rm tail}=\prod_{y\in\mathcal N}2(Y-y)^2$. Define
$$
 \begin{array}{ll}
 S_0=|U_0|^2+L|U_1|^2, & S_1=2\Re(\bar U_0 U_1),\\
 I_0=\Re(\bar P_0 U_0+L\bar P_1 U_1),&
 I_1=\Re(\bar P_0 U_1+\bar P_1 U_0).
 \end{array}
$$
The exact even and odd coefficients of $H_{24}$ are
$$
 H_i=A\left[-N\big(J_i+\kappa D_{c,i}+\mathbf 1_{i=0}\kappa r d_u\big)
               -2r I_i-r(r+1/3)S_i\right]+r^2 A_{\rm tail}S_i,
 \qquad i=0,1.
$$
These formulas follow by substituting the reduced pairs in the physical core, adding the exact completion terms, and using $F_9=F-r^2|\ell_Y|^2 A_{\rm tail}/A$, where $\ell_Y=(U_0+vU_1)/(t(t^2+2))$. The product $Nd_u$ is polynomial. Since $H_0+vH_1=-NA\mathcal P$ identically, the residual identity uses the actual complementary energy
$$
 E=(l,2q/3-m)^*\mathcal G(I-\mathcal G)(l,2q/3-m),
$$
where $\mathcal G$ is the filtered two-port Gram of exactly these four level effects, and $l,m,q$ in this formula are the filtered vectors. The checker matches the coefficient formula with the prior polynomial normal form on rational symmetric, asymmetric and saturated fibers.

Writing $H_{\rm even}=H_0$, $H_{\rm odd}=H_1$, the two exact tests are
$$
 H_0\ge0,\qquad K_\phi=H_0^2-LH_1^2\ge0 .
$$
The second is the product of the two signed phase numerators. If one phase is already known to be nonnegative, the original signed test for the other phase can be used directly, including when the known numerator vanishes. For $L=0$ the only test is $H_0\ge0$.

## Validated gauge intervals

Let $h_\pm=q^*R_\pm$ for the unit reference vector $q$. The exact projection formulas give
$$
 -h_\pm=H_* -\frac{32}{27}|\omega|^2\mp\frac{16g}{27}|k|,
 \qquad H_*=\frac{8b^2-4b+6j^2+6}{27}-\frac{2g^2}{9}.
$$
Only this pair of real projections is used in the numerical cover. For each matching completion the exact identity gives $-\mathcal P_\pm=2\|R_\pm\|^2+E_\pm-8b/243-\kappa D_\pm$. Positivity of $E_\pm$ follows from the common admissible Gram. Put $T_0=8b/243+\kappa(8(1-g)/9-8b/27)$ and let $c_*=|gbj|/(2V)$ and $\varrho=\sqrt{\beta(V-g^2)}/V$ be the modulus of the disk center and its radius. The average of $2h_\pm^2$ is $2(H_*-32|\omega|^2/27)^2+2(16gk/27)^2$. The signed $k$ contribution to the defect cancels in the average. Thus whenever $H_e^*=H_*-(32/27)(c_*+\varrho)^2>0$,
$$
 \frac{H_0}{NA}\ge 2(H_e^*)^2-T_0.
$$
This estimate retains the same $r$ in both evaluations and uses $a_0\ge0$ and $r(d_u-4/9)\le0$ only to bound the average defect.

For the signed estimate write $s_k=\pm|k|$ and $-h=H_*-32|\omega|^2/27-16g s_k/27$. The first test uses $|\omega|\le c_*+\varrho$ and $|s_k|\le\varrho/\sqrt2$ separately, making $T_0+32\kappa\varrho/(27\sqrt2)$ an upper bound on the signed target. The stronger test uses $2h^2\ge4H(-h)-2H^2$ for any fixed real $H$. Since $a_0=4|\omega|^2/b$ in the signed defect, the resulting bound is
$$
 -\mathcal P\ge4HH_*-2H^2-T_0-\lambda|\omega|^2-\nu s_k,
 \qquad \lambda=128H/27-16\kappa/(27b),\qquad
 \nu=(64Hg-32\kappa)/27.
$$
Using $\lambda=128H/27$ is also valid if the positive $a_0$ term is discarded. When $\lambda>0$ the exact maximum of the last cost over the full disk (allowing all spare masses) is
$$
 \lambda\left(\sqrt{c_*^2+\frac{\nu^2}{8\lambda^2}}+\varrho\right)^2
       -\frac{\nu^2}{8\lambda}.
$$
This follows by translating the imaginary coordinate of $\omega$ by $\nu/(2\sqrt2\lambda)$, completing the square, and using that the original disk center is real. The disk is only used as an upper envelope. The exact phase reduction and polynomial retain the actual defect, $E$, and $r$.

The checker covers boxes in $(b,j^2,g)$ with interval bounds at 96-bit Arb precision and exact rational bisection. Its initial box is $[0,3/4]\times[0,1]\times[2/5,g_\mathrm{cap}]$. It excludes only boxes whose upper bound for $(1-b)^2-j^2$ or $V-g^2$ is negative. Certification requires strict positive lower bounds for the indicated estimates above the rational margin $10^{-5}$. In the signed test any fixed $H$ works, and the checker uses a ball midpoint as a point choice local to a box. Every box left after an unsuccessful test is bisected and both closed children are checked. The two runs end with 792 infeasible and 140426 certified leaves for $g_\mathrm{cap}=43/100$, and 827 infeasible and 29938 certified leaves for $g_\mathrm{cap}=7/10$ in the average test. Thus these are interval covers of the stated continuous parameter ranges. They include $L=0$, $r=0$, gauge-budget saturation and interval endpoints.

## First unresolved inequalities

After applying all saved certificates and the new cover, $K_\phi\ge0$ is the remaining obligation on $43/100<g\le7/10$, with the original $H_0\ge0$ obligation already certified there. On $7/10<g<g_0$ the two unreduced sign obligations are still required in general. For $L=0$ only the even sign matters. The exact feasible parameters and the polynomials for all branches are given above, with already-certified points and phase signs removed.

The phase cost in the product comes from $J_1$, the signed actual defect in $D_{c,1}$, and the mixed completion coefficients $I_1,S_1$, including the tail correction. In the even inequality the additional terms include the $L$-weighted negative path in $J_0$ and the shared spare-mass terms $rI_0$ and $r(r+1/3)S_0$. Two exact examples show a limitation of projection alone on this remaining domain.

- At $(a,b,c)=(9,14,9)/32$, $g=9/20$, $x=0$, $|k|=7/50$, $r=16/5625$, and $Y=1/7$, the phase-average lower bound using the actual $q$-projections is greater than $1/60$. The two individual projected expressions have opposite signs, so their product is negative. The $k>0$ phase still has a negative estimate after adding the second projection and omitting $E$. Restoring $E$ makes the two-projection estimate positive, and the exact full quartic has $-\mathcal P>1/50$ for either phase.
- At $(a,b,c)=(49,2,49)/100$, $g=49/50$, $x=0$, $|k|=3/1000$, $r=4/245$, and $Y=1/7$, the actual $q$-projection average without $E$ is less than $-1/2000$. Both phases have $-\mathcal P>3/5000$. Here adding $E$ repairs both phase estimates even in the two-direction projection.

These are admissible finite symbols. On a separate axis for each minimum mass use $v_i=\sqrt{b_i}$, $u_i=\gamma_i/\sqrt{b_i}$, and on the spare axis use $u_Y=\sqrt r$, $v_Y=0$. The checker verifies the spare norm exactly. The projected failures locate missing residual energy in those estimates. They yield no positive sufficient quartic and no physical witness counterexample. The unrestricted midpoint sign is settled by [the full midpoint quartic certificate](critical-midpoint-high.md), which proves $\mathcal P\le0$ for the entire admissible family.
