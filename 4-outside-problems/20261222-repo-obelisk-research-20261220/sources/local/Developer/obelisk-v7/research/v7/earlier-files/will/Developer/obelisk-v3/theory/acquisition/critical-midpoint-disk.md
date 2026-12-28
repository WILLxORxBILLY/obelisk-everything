---
title: The exact midpoint coherence disk and further certified coverage
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-midpoint-reduction.md
  - engine/coherent_bridge/verify_critical_midpoint_disk.py
---

# The exact midpoint coherence disk and further certified coverage

The full endpoint–midpoint quartic at $\eta=2\sqrt2$ is settled by [the full midpoint quartic certificate](critical-midpoint-high.md), which proves $\mathcal P\le0$ for the entire admissible midpoint family. The [saved midpoint reduction and off-midpoint determinant work](critical-midpoint-reduction.md) remain inputs. A validated cover below certifies every compatible symbol with $g\le2/5$, and an independent tensor certificate covers a high-gauge complex region. Neither requires the middle coherence to vanish.

## Physical transfer and full feasible disk

The saved zero-middle-coherence coefficient polynomial bounds the **physical** $F$ by $-D/25$. The midpoint transfer is one-sided. If $L(G)$ is multiplication by the discarded nine-factor product, it annihilates $v$ and $w=c(G)v$ because the negative levels are filter nodes. Thus
$$
 X-X_9=L(G)XL(G)^*=\Phi\big(L(G)uu^*L(G)^*\big)\succeq0,\qquad
 X_9w=Xw.
$$
Taking the quadratic form on that common pullback gives $F_9\le F$. Hence this certificate gives $\mathcal P\le-(1/25-11/2700)D=-97D/2700$. The earlier two-sided transfer alone would give $-43D/1350$.

Keep both moment pencils, port normalization and the exact level effects. Write $b=b_0$, $a=b_-$ and $c=b_+$ for the three positive negative masses, with $a+b+c=1$, $0<b\le3/4$ in the overlap search. In normalized coordinates the gauge moment is
$$
 g=-u^*(G/\sqrt2)v=\gamma_- - \gamma_+\in\mathbb R_{\ge0}.
$$
Let $j=c-a$, $V=1-b-j^2>0$. At fixed masses its full feasible range is $0\le g\le\sqrt V$. Indeed $V$ is the variance in the negative port of $G/\sqrt2$. Orthogonality and Cauchy–Schwarz bound the covariance by $\sqrt V$, and every value is attainable by taking the corresponding component in the direction of the centered negative orbit and placing the remaining norm on perpendicular axes. The union over strictly positive mass triples is $[0,1)$, with $1$ attained only in the lower-support closure.

Set $\omega=x+i\sqrt2 k$. The three coherences are $(g/2+\omega,-2\omega,-g/2+\omega)$. Their weighted squared norm is exactly
$$
 \begin{aligned}
 S&=1/a+4/b+1/c=V/(abc),\
 x_c&=-\frac{g b j}{2V},\
 \chi&=g^2/V+S|\omega-x_c|^2,\
 R_c^2&=(1-g^2/V)/S .
 \end{aligned}
$$
This follows by completing the square in $\chi=\sum |\gamma_i|^2/b_i$. Thus for each admissible $g$ the **entire** phase and amplitude fiber is
$$
 \omega=x_c+\tau R_c e^{i\theta},\qquad
 0\le\tau\le1,\quad 0\le\theta<2\pi,\qquad
 r=1-\chi .
$$
When $R_c=0$ this is a point, and $\tau=1$ gives zero spare mass. At $g=0$ the entire phase remains feasible. The positivity inequality on the same level effects is $a_i^+\ge|\gamma_i|^2/b_i$ for the positive masses $a_i^+$, with total positive mass one. Allocating the remaining $r$ on perpendicular axes realizes exactly these data. Vanishing negative masses or coincident negative levels use the established lower-support results. Positive-only axes can coincide with a negative level.

## Signed terms introduced by middle coherence

Compare at the same masses and $g$ to the algebraic endpoint-only base $\gamma^0=(g/2,0,-g/2)$. This base represents an admissible comparison only when its budget is at most one. The following identities hold algebraically with or without that condition. To invoke the earlier endpoint-only sign certificate when its budget exceeds one, use the saved radial projection onto the admissible budget ball. No sign is assigned to the infeasible base.

Restoring middle coherence gives
$$
 \Delta\gamma=(\omega,-2\omega,\omega),\qquad
 \Delta a_i^{\min}=\frac{2\Re(\bar\gamma_i^0\Delta\gamma_i)+|\Delta\gamma_i|^2}{b_i},\qquad
 \Delta r=-g(1/a-1/c)x-S|\omega|^2 .
$$
After eliminating the completion to one axis, keep the same location $Y$ on both sides. Then the defect and completion path increments are
$$
 \Delta D=-\tfrac4{27}\Delta a_0^{\min}-\tfrac{32}{27}k+
               (d_u(Y)-4/9)\Delta r,qquad
 \Delta\ell_Y=\frac{4(t-2)\omega}{3t(t^2+2)},\quad t=1+i\sqrt2 Y .
$$
For the filtered contractions, $B,m=Bq$ are fixed. In the common Gram blocks set $l=Cq$, $p=Al-Cm$, $n=C^*l-Bm$. We have
$$
 \Delta p=(\Delta A)l_0+A\Delta l-(\Delta C)m,\qquad
 \Delta n=(\Delta C)^*l_0+C^*\Delta l .
$$
Writing subscript zero for the endpoint-only base, the exact change is
$$
 \begin{aligned}
 \Delta\mathcal P={}&2\Re(p_0^*\Delta p-n_0^*\Delta n)
                +\|\Delta p\|^2-\|\Delta n\|^2+\kappa\Delta D\\
 &+\tfrac13\Re(l_0^*\Delta p+\Delta l^*p_0+\Delta l^*\Delta p-m^*\Delta n).
 \end{aligned}
$$
In particular some new terms are linear in the phase coordinates. These terms, the signed cross terms in the budget reallocation, and the complex interference in the two squared contractions are the additional terms relative to the saved polynomial. The exact completion polynomial is still $H_{24}=-N A\mathcal P$ with $N=(1+2Y^2)(4Y^4-4Y^2+9)>0$ and $A=\prod_j(1+2(Y-r_j)^2)>0$. Its coefficients at fixed masses and $g$ are polynomials of degree at most six in $(x,k)$, or phase harmonics of order at most six in the disk coordinates. The equality to the residual expression retains the completion's actual $E$. In particular $A$ in the Gram expression stays tied to minimum and spare positive masses from the same coherence.

The [exact checker](../../engine/coherent_bridge/verify_critical_midpoint_disk.py) certifies that restoration can move $\mathcal P$ in either direction. Take masses $(19/40,1/20,19/40)$, $g=19/20$, $Y=1/4$ and $x=0$. Relative to $k=0$, $k=-1/100$ decreases $\mathcal P$ by more than $1/1000$, and $k=1/100$ increases it by more than $1/1000$. All three values remain negative. This rules out a monotone phase correction to the endpoint-only certificate.

## Validated cover of all phases and completions for g at most 2/5

Use the exact normalized overlap, $s=2/3-2b/9$. For $d=j^2$ write
$$
 H_b=\mu_2-2s/3+2/9,\qquad \mu_2=\tfrac{2}{27}(4b^2-4b+3d+6).
$$
Then $-h=H_b-t_0$. The disk gives the exact upper bound
$$
 t_0=\tfrac5{27}g^2+\tfrac{32}{27}|\omega+i\sqrt2 g/8|^2
 \le\tfrac5{27}g^2+\tfrac{32}{27}(\sqrt{x_c^2+g^2/32}+R_c)^2 .
$$
The actual defect satisfies $D\le D_0-32k/27$ for $D_0=8(1-g)/9-8b/27$, since the minimum positive middle mass term and $r(d_u-4/9)$ are nonpositive. For $k\ge0$ use this disk upper bound for $t_0$ and $D\le D_0$. For $k\le0$ use $t_0\le2g^2/9+8b(1-b)/27$ and $D\le D_0+32R_c/(27\sqrt2)$. The negative phase estimate follows by dropping the nonpositive cross term and applying the budget bound $|\omega|^2\le b(1-b)/4$. A division-free fallback uses $|k|\le9/50$ and $t_0\le2g^2/9+8g/75+8b(1-b)/27$.

The checker covers the rational box $[0,3/4]\times[0,1]\times[0,2/5]$ in $(b,d,g)$ by recursive dyadic bisection. It rejects a box only when $d\le(1-b)^2$ or $g^2\le1-b-d$ is impossible there. Each accepted box verifies a positive lower bound on $-h$ and verifies
$$
 2|h|^2-8b/243-\kappa D>1/10000
$$
by rigorous Arb intervals. The phase-split acceptance requires both signs. The fallback avoids division on boundary boxes where $V$ may vanish. There are 34 infeasible boxes, 1,319 accepted with the fallback and 9,496 accepted with the phase split, after 10,848 bisections. The queue is exhausted. Thus $-\mathcal P>E+1/10000$ throughout this region. The certificate covers the exact positive-mass domain and gives the asserted endpoint limits where the quantities remain defined. It uses no assumption of real coherence.

## High-gauge region and a necessary complementary contribution

At the fixed masses $(159/320,1/160,159/320)$ take $x=0$ and the rectangle
$$
 9948/10000\le g\le9951/10000,\qquad
 14/10000\le k\le31/20000 .
$$
The budget is feasible throughout by monotonicity in $g,k$ on this rectangle, with the maximum checked at the upper corner. The checker verifies $-\mathcal P>1/100000$ for every completion location. It uses degree-six exact interpolation in $g$ and $k$, then Bernstein coefficients in both, with the polynomial $H_{24}-NA/100000$. Every resulting coefficient polynomial has strictly positive Bernstein coefficients on the four equal completion intervals. All 196 tests pass. Convex completion handles every finite distribution of spare mass.

This certificate also holds with margin $1/200000$ in an explicit complex neighborhood. Keep the three negative levels and let the negative masses and the three complex coherences each have $\ell^1$ deviation at most $10^{-9}$ from some indicated rectangle point. Retain the actual admissibility conditions. Because the smallest reference mass is $1/160$, the minimum positive masses change by at most $480\cdot10^{-9}$ in $\ell^1$. Compare at the same completion location after the one-site reduction. The positive minimum and spare mass changes and the coherence change cost at most $961\cdot10^{-9}$ in the Gram block norm. The defect change is at most $(9/10)963\cdot10^{-9}$. The cubic and quadratic witness contraction has Lipschitz coefficient five in the common contractive Gram block. These rational constants give the claimed smaller margin.

At $g=199/200$, $k=31/20000$ and $Y=1/6$ in this region, the exact rationals give
$$
 2|h|^2+2|z^*R|^2/\rho-T<-1/5000,\qquad
 \mathcal L_2>1/50000,\qquad -\mathcal P>1/50000 .
$$
Here the real and imaginary coherence data determine the minimum positive masses and the spare mass at $Y$, so $E$ is evaluated from that actual completion. The example obstructs dropping the complementary energy in this high-gauge projection test. It is not a violation of the quartic.

## Exact surviving polynomial problem

On the remaining midpoint domain the negative masses are strictly positive with $a+b+c=1$, $0<b\le3/4$. Retain $2/5<g\le\sqrt V$, $\omega\ne0$, $|\omega-x_c|^2\le R_c^2$, and exclude the earlier certified neighborhoods and the high-gauge certificate above. The outstanding inequality for each such physical coherence is $H_{24}(Y)\ge0$ for all $Y\in[-1,1]$, with the explicit signed increments above and $r=1-\chi$. This domain includes the applicable zero-spare boundary, coinciding completion levels, and both interval endpoints. Both PSD moment pencils continue to hold through the common realized effects. The full midpoint family is settled by [the full midpoint quartic certificate](critical-midpoint-high.md), which proves $\mathcal P\le0$ for the entire admissible family.
