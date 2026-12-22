---
title: Two residual directions at the critical diameter
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-direct-residual-region.md
  - theory/acquisition/critical-quartic-gram-residual.md
  - theory/acquisition/critical-two-negative-levels.md
  - engine/coherent_bridge/verify_critical_two_directions.py
---

# Two residual directions at the critical diameter

At $\eta=2\sqrt2$, projection onto the overlap vector and the centered negative Gram vector certifies a continuous domain that the overlap projection alone misses. The same two-direction test fails at another admissible symbol with strictly negative quartic and physical form. The unrestricted quartic remains open. The [previous dimension-independent domain](critical-direct-residual-region.md) is preserved.

## Normalization and compatibility

Use both order-twenty moment pencils $[S_{i+j}\pm S_{i+j+1}]_{i,j=0}^9\succeq0$, port normalization $S(|P|^2)=I_2$, the phase convention, and $1/2\le s\le2/3$. Realize them by the exact finite spectral construction. Let $H=Z^*Z$, $Z=[U,V]$, in the filtered positive and negative channels. Its blocks are $A=U^*U$, $B=V^*V$, $C=U^*V$. Port orthogonality and the positive subunital map give $0\preceq H\preceq I$. All blocks and pullbacks below come from these same ports.

The unit overlap vector in the nine filter coordinates is
$$
 q=\frac{2+i\sqrt2}{4}f(-1)+\frac{2-i\sqrt2}{4} f(1).
$$
Here $f(y)$ denotes the column of conjugate filter values. The checker verifies $q^*q=1$. Since $f(y)^*q=c(\sqrt2 y)$, one has $w=Vq$ and $s=q^*Bq$. Write $m=Bq$, $l=Cq$, $R=C^*Cq-B^2q+2Bq/3-2q/9$, $h=q^*R$, and $T=4(2/3-s)/27+11D/2700$. Then
$$
 -\mathcal P=2|h|^2+2\|R-hq\|^2+E-T.
$$
Set $z=m-sq$, $\rho=\|z\|^2$. For $\rho>0$ the two-direction lower bound on $-\mathcal P$ is
$$
 \mathcal L_2=2|h|^2+2|z^*R|^2/\rho+E-T.
$$
The actual defect and the complementary energy are used in both projections.

### Exact resolution of the zero-variance case

Let $J=i\sqrt2$, $t(y)=1+Jy$, and choose the vector $d$ in the filter span whose function is
$$
 f(y)^*d=\frac{1-y^2}{t(y)(t(y)^2+2)} .
$$
It is a combination of the two endpoint kernel columns and the midpoint column, with coefficients $-1/8-J/4,3/4,-1/8+J/4$, respectively. Its norm is $1/2$ and it is orthogonal to $q$. For $y\in[-1,1]$,
$$
 \Re\big(\overline{f(y)^*d}\,c(\sqrt2y)\big)
 =\frac{(1-y^2)(2+2y^2)}{(1+2y^2)(9-4y^2(1-y^2))}
 \ge\frac4{27}(1-y^2).
$$
Thus for any negative masses $b_y$ in the common realization,
$$
 \sum_y b_y(1-y^2)\le\frac{27}{4}\Re(d^* Bq)
 \le\frac{27}{8}\sqrt\rho.
$$
In particular $\rho=0$ forces $v$ onto the endpoints. There $c(\mp\sqrt2)=(2\pm J)/3$. Comparing the independent columns $f(-1)$ and $f(1)$ in $Bq=sq$ gives equal masses $1/2$, and $s=2/3$. Conversely that distribution gives $\rho=0$. The established two-level certificate applies for all compatible positive ports. This also gives the quantitative necessary constraint $|2/3-s|\le27\sqrt\rho/32$, using the pointwise overlap estimate.

### What the common Gram matrix controls when the scalar cancels

Set $K=C^*C$ and $G_b=B-B^2$. From $H^2\preceq H$ one has $0\preceq K\preceq G_b$. In the $q,z$ directions put
$$
 a=q^*Kq,\quad g=q^*G_bq=s-s^2-\rho,\quad
 b=z^*G_bz,\quad v=z^*G_bq=(1-s)\rho-z^*Bz,\quad \xi=z^*Kq .
$$
The scalar relation is $a=h+s^2+\rho-2s/3+2/9$. In particular $h=0$ forces $\rho\le(2/3-s)(s-1/6)$ by $a\le g$. For $0<a<g$, the two compressed PSD determinants imply
$$
 \frac{|\xi|^2}{a}+\frac{|v-\xi|^2}{g-a}\le b,
 \qquad
 \left|\xi-\frac{a v}{g}\right|^2
 \le\frac{a(g-a)}{g}\left(b-\frac{|v|^2}{g}\right).
$$
At $a=0$ or $a=g$ the corresponding disk reduces to $\xi=0$ or $\xi=v$. For $g=0$, both $\xi$ and $v$ vanish by positivity. Since
$$
 z^*R=\xi+(2/3-s)\rho-z^*Bz,
$$
distance to this disk gives an explicit lower bound on $|z^*R|$ based on the negative Gram block and the measured scalar $h$.

The same constraint also enters $E$. With $d_1=2q/3-m$, $E=(l,d_1)^*H(I-H)(l,d_1)$. The negative block of $H(I-H)$ is exactly $G_b-K$, the PSD difference used in the disk. Its positive block is $A-A^2-CC^*$, and its off-diagonal block is $C-AC-CB$. In particular $E$ is at least
$$
 \left(\sqrt{l^*(A-A^2-CC^*)l}
            -\sqrt{d_1^*(G_b-K)d_1}\right)^2
$$
by Cauchy–Schwarz on this PSD block matrix. The exact formula retains the contribution of the compatible positive completion to $A$. The example below shows that even using the exact $E$ and the exact $\xi$ in just two directions is insufficient on the whole domain.

## Certified obstruction to two directions

Take normalized levels $(-1,-53/100,1)$. Normalize the real negative seed $v'=(37,-67,-65)$. Project the real positive seed $u'=(26,-59,76)$ off that negative port, normalize the result, and fix the phase so $u^*(G/\sqrt2)v<0$. This specifies exact algebraic orthonormal ports on three axes. Their spectral measure supplies both moment pencils, including all singular constraints. The [checker](../../engine/coherent_bridge/verify_critical_two_directions.py) uses exact rational feature data and rigorous Arb intervals for the algebraic normalization. It verifies $1/2<s<2/3$, $\rho>0$, $E>0$, $D>0$, and
$$
 2|h|^2+E-T<0,\qquad \mathcal L_2<-1/2000,\qquad
 -\mathcal P>1/250,\qquad F<-1/250.
$$
The full residual and the original physical form are contracted separately. Their approximate values are $-\mathcal P=0.0049847$ and $F=-0.0052356$, whereas $\mathcal L_2\approx-0.0011360$. The missing positive margin is in the part of $R$ perpendicular to both tested directions. This is an obstruction to the proposed sufficient projection inequality.

## A continuous domain certified by the second direction

Use the anchor at normalized levels $(-1,-51/100,1)$ with seeds $v'=(17,69,70)$, $u'=(21,67,-71)$ and the same orthonormalization and gauge prescription. For this anchor the checker verifies
$$
 2|h_*|^2+E_*-T_*<-1/2000,\qquad
 \mathcal L_{2,*}>1/2000,\qquad \rho_*>1/100 .
$$
Each anchor negative mass is greater than $1/50$. Write its level masses and coherences as $b_i^*,z_i^*$. The following explicit neighborhood is certified in every finite dimension. Keep the endpoint groups fixed at $-1,1$ and allow any number of negative levels within normalized distance $\tau=10^{-9}$ of $-51/100$ in the middle group. Allow aggregate negative masses and coherences satisfying
$$
 \sum_i |b_i-b_i^*|\le\tau,\qquad
 \sum_i |z_i-z_i^*|\le\tau .
$$
Keep the original admissibility and phase conditions. All compatible positive completions are allowed, including positive-only levels anywhere and repeated or colliding levels inside the middle group. The checker certifies the numerical constants in the following bounds.

On each group $|z_i|^2\le a_i b_i$ by the sum of the actual PSD level effects. The sum of minimum positive masses $a_i^{\min}=|z_i|^2/b_i$ is at most one. The anchor is rank one at each occupied level and its minimum positive masses sum to one. Since $b_i^*>1/50$, the identity
$$
 a_i^{\min}-a_i^*=
 \frac{|z_i|^2-|z_i^*|^2-a_i^{\min}(b_i-b_i^*)}{b_i^*}
$$
bounds the $\ell^1$ change in minimum masses by $150\tau$. The remaining positive mass is thus at most $150\tau$. It can be placed anywhere in these estimates.

For the normalized levels $\|f(y)-f(y')\|\le2|y-y'|$, since the nine-feature map is an orthogonal projection of the unit time-kernel vector. Thus $f(y)f(y)^*$ changes by at most $4|y-y'|$. Snap only the band data for the perturbation estimate. As each port has total unit mass and $\sum_y|z_y|\le1$, the bounds on $A,B,C$ are $(300+4)\tau$, $(1+4)\tau$, $(1+4)\tau$. The $A$ bound includes both the change of minimum masses and the residual positive mass. The norm of the common block perturbation is therefore $d_H=\|H-H_*\|\le309\tau$. For the exact defect the normalized-position Lipschitz bound of $W$ is less than 6, from its endpoint kernel product formulas. Moving the actual level effects to the anchor band center costs at most $12\tau$ before comparing the port masses and coherences. At the snapped positions $\|W\|\le9/10$ bounds the remaining change by $(9/10)(300+1+2)\tau$. In total
$$
 |D-D_*|\le(12+(9/10)303)\tau .
$$
The estimate uses the actual defect integral. There is no separation requirement among the negative levels inside the bands and no change to the actual phases.

For clarity, put $q_v=(0,q)^T$, let $J_b=\operatorname{diag}(I,-I)$, and set $g_v=(J_b H+2I/3)q_v$. Then $R$ is the lower block of $Hg_v$ minus $2q/9$, and $E=g_v^*H(I-H)g_v$. Both Gram matrices are contractions, $\|g_v\|\le5/3$ and $\|R\|<2$. Consequently
$$
 |s-s_*|\le d_H,\quad \|R-R_*\|\le8d_H/3,\quad |E-E_*|<10d_H
$$
for $d_H>0$, with equality of values when $d_H=0$. The last estimate uses $\|H(I-H)\|\le1/4$ and $\|H(I-H)-H_*(I-H_*)\|\le3d_H$. The centered negative directions differ by at most $d_H$, so each remains nonzero. After normalization their difference is at most $2d_H/\sqrt{\rho_*}<20d_H$. Telescoping the two squared projections and $E,T$ thus bounds the change of either projected margin by $400d_H+\kappa|D-D_*|<1/5000$. The one-direction margin stays strictly negative and the two-direction margin stays strictly positive throughout this neighborhood. The overlap bounds hold by the same $s$ estimate and the anchor's strict overlap margin.

## Exact region still to be settled

After excluding the earlier certified sets and the $\rho=0$ classification above, the two-direction certificate leaves the common moment tuples with $\rho>0$ and $\mathcal L_2<0$. On that complement the exact unresolved inequality is
$$
 2\left\|R-hq-\frac{z^*R}{\rho}z\right\|^2\ge-\mathcal L_2 .
$$
This retains the original pencils, normalization, phase and actual defect and complementary energy. The counterexample to the two-direction test belongs to this complement and satisfies the exact inequality strictly. No unrestricted conclusion follows from either projected test.
