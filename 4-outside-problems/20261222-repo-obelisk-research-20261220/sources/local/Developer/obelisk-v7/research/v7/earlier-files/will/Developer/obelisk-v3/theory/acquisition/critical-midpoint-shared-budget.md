---
title: Shared midpoint budget and an explicit high-gauge interval
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-midpoint-disk.md
  - theory/acquisition/critical-witness-remainder.md
  - engine/coherent_bridge/verify_critical_midpoint_shared_budget.py
---

# Shared midpoint budget and an explicit high-gauge interval

At $\eta=2\sqrt2$ the entire midpoint family with
$$
 \sqrt{1-1/4000000000000}\ \le g<1
$$
satisfies $F\le-D/18$ and $\mathcal P\le-139D/2700$. This is uniform over the complex coherence disk and every compatible positive-port completion in finite dimension. The quantitatively controlled margin vanishes proportionally to the actual $D$. The interval is small and explicit. The complete $g\le2/5$ branch, the earlier high-gauge neighborhood, and the endpoint-only $\gamma_0=0$ certificate with $F_9\le F$ are preserved at the parent checkpoint. The full midpoint family is settled by [the full midpoint quartic certificate](critical-midpoint-high.md), which proves $\mathcal P\le0$ for the entire admissible family.

## Shared budget and exact phase reduction

Use normalized levels $-1,0,1$, masses $b_-,b_0,b_+>0$ of unit sum, and $a=b_+-b_-$. Put $V=1-b_0-a^2$, $\beta=b_-b_0b_+$, $\Delta=V-g^2$. The phase convention gives $g\ge0$. The three coherences are $(g/2+\omega,-2\omega,-g/2+\omega)$. With $r$ the positive mass remaining after the minimum masses $|\gamma_i|^2/b_i$,
$$
 \chi=\frac{g^2}{V}+\frac{V}{\beta}\left|\omega+\frac{g b_0a}{2V}\right|^2,
 \qquad r=1-\chi.
$$
Multiplying gives the exact common constraint
$$
 \left|V\omega+g b_0a/2\right|^2+\beta Vr=\beta\Delta .
$$
The checker verifies the expanded identity symbolically modulo $b_-+b_0+b_+=1$. The two moment PSD constraints and unit orthogonal ports are realized by these same PSD level effects and an arbitrary distribution of the residual positive norm. They require $b_0\le3/4$ in the overlap interval and $g^2\le V$. In the remaining region $g>2/5$, division by $V$ costs at most $25/4$. No division by $\Delta$ is needed.

Set $u+i\sqrt2 v=V\omega+g b_0a/2$. Then
$$
 0\le r\le\Delta/V,\qquad |u|^2\le\beta(\Delta-Vr),\qquad
 v^2=L=\big[\beta(\Delta-Vr)-u^2\big]/2 .
$$
All real parameters obeying these constraints and either sign of $v$ are feasible. When $\Delta=0$ they force $r=u=v=0$. A zero spare mass is allowed at any $\Delta\ge0$, and a completion axis can coincide with any occupied level.

After the exact one-site completion reduction, let $H_{24}(Y)=-\mathcal P(Y)N(Y)A(Y)$ be the [saved midpoint polynomial](critical-midpoint-reduction.md). Here $N,A$ are products of squared moduli of nonzero kernel denominators and strictly positive on $[-1,1]$. Substitute
$$
 x=(u-g b_0a/2)/V,\qquad k=v/V,qquad \omega=x+i\sqrt2 k
$$
in the polynomial, using the same $r$ in the positive mass and defect contributions. At fixed masses and gauge the resulting polynomial has an exact normal form
$$
 H_{24}(Y)\equiv H_{\rm even}(u,r,Y)+v H_{\rm odd}(u,r,Y)
                       \pmod{v^2-L}.
$$
The [checker](../../engine/coherent_bridge/verify_critical_midpoint_shared_budget.py) computes these polynomials for rational masses and gauge by replacing each $v^{2j}$ by $L^j$. It verifies the coefficients against the original polynomial for both phase signs, the $\Delta=0$ branch, and a separate saturated-budget example. This retains the original $D$ and the $E$ of the same completed Gram, through the exact residual identity. The sign condition for both phase signs is exactly
$$
 H_{\rm even}\ge0,\qquad H_{\rm even}^2-L H_{\rm odd}^2\ge0 .
$$
For $L=0$, the first condition alone suffices. If a sign is independently certified, only the other sign needs the original linear test. This does not imply the phase extremum lies on the disk boundary.

The reduced odd part still contains the actual defect term proportional to $-32k/27$, the coherence interference proportional to $gk$ in $\|Cq\|^2$, and odd mixed terms in $2r\Re(\bar P L_{\ell})$ and $r^2|L_{\ell}|^2$ from the completed kernel paths. Here $P,L_{\ell}$ are the saved path numerators, distinct from $L=v^2$. The even part also retains the mixed reallocation of the minimum masses, with $r$ fixed by this same constraint. These are signed terms, as illustrated by the prior exact phase examples. The shared reduction eliminates an independent choice of imaginary amplitude or spare mass. It does not establish either of the two required coefficient signs.

## Boundary estimate with a vanishing signed margin

Put $\eta_*=1-g^2$. Assume for the moment $\eta_*\le1/100$, so $g\ge7/8$ and $V\ge3/4$. Write the port measure in the $(L,R)=((v+u)/\sqrt2,(v-u)/\sqrt2)$ coordinates of the [endpoint expansion](critical-witness-remainder.md). Use $L,R$ here for port vectors, independent of the scalar $L=v^2$ above. Separate the three negative axes from all positive-only axes, including those coincident with an occupied level. Denote the core effects by $M_-,M_c,M_+$ and the positive-only measure by $S_p$. The reference $M_*$ has effects $\operatorname{diag}(1,0)$ on the left and $\operatorname{diag}(0,1)$ on the right. For atomic signed matrix measures use the norm given by summing the operator norms of all effects. Upper bounds by splitting mutually coincident atoms are also valid. Write $d=\sqrt D$.

First bound the middle mass and actual defect in terms of $\eta_*$. The relation $b_0+a^2\le\eta_*$ is immediate from $g^2\le V$. The normalized centered negative orbit is $(G/\sqrt2-aI)v/\sqrt V$ and has middle-axis component of modulus $|a|\sqrt{b_0}/\sqrt V$. The positive port has component of modulus $g/\sqrt V$ along this centered orbit. Thus the square root of the required positive mass on the middle axis is at most
$$
 \frac{g|a|\sqrt{b_0}}{V}+\sqrt{\Delta/V}
 \le \frac47\eta_*+\frac87\sqrt{\eta_*}
 \le\frac{10}7\sqrt{\eta_*}.
$$
Here $|a|\sqrt{b_0}\le\eta_*/2$ and $V\ge g^2$. Consequently $\operatorname{Tr}M_c\le4\eta_*$. The shared disk gives $|k|\le\sqrt{\beta\Delta}/(\sqrt2 V)\le(2/(3\sqrt2))\eta_*$ for $k=\Im\omega/\sqrt2$. The exact midpoint defect formula, with $d_u(Y)\le4/9$, therefore gives
$$
 0\le D\le \tfrac89(1-g)+\tfrac{32}{27}|k|\le\tfrac32\eta_* .
$$
This defect estimate keeps the actual phase. It is uniform in the spare-mass allocation.

Next decompose the perturbation into the zero-cost tangent and a controlled error. The sum of the two wrong endpoint diagonal masses is at most $9D/8$ by the endpoint values of $W$. The sum of absolute endpoint off-diagonal entries $k_-,k_+$ is at most $3d/2$ by positivity and the unit total measure. At the midpoint, let $e_c=(\omega_*,1)/\sqrt2$ with $\omega_*=(1+2i\sqrt2)/3$. Write $M_c=2t e_ce_c^*+E_c$ with $2t=e_c^*M_ce_c$. Its perpendicular mass is at most $9D/4$ and so
$$
 \|E_c\|\le(9/4)D+3\sqrt{\eta_*}d .
$$
The positive-only measure has real off-diagonal entries $-r_y/2$ and both diagonal entries $r_y/2$. Its defect weight satisfies $d_u(Y)\ge5/18>1/4$ by the exact formula, so its trace mass $r$ is at most $4D$. The imaginary parts of the endpoint off-diagonals are equal by the gauge. Their sum cancels the middle and positive-only entries. Thus
$$
 t\le(3/2)d+2D+\|E_c\|\le(5/2)d .
$$

Put $z_0=(\Re k_--\Re k_+)/2$ and define the signed tangent measure $V_t$ by the three effects
$$
 H(-t,0,z_0-t\omega_*/2),\qquad H(t,t,t\omega_*),\qquad
 H(0,-t,-z_0-t\omega_*/2),
$$
where $H(a,b,k)$ has diagonal $(a,b)$ and upper-right entry $k$. This is exactly the tangent in the saved contraction. The bounds $|z_0|\le3d/4$, $t\le5d/2$ give $\|V_t\|\le14d$. On each endpoint the diagonal error is at most $9D/8+r/2+\|E_c\|$ and the off-diagonal error at most $r/4+\|E_c\|/2$, by the total effect identity and the gauge. Including the middle and positive-only errors yields
$$
 \|M-M_*-V_t\|\le4\|E_c\|+49D/4
       \le39\sqrt{\eta_*}d,\qquad
 \|M-M_*\|\le18d .
$$
All constants hold for $\eta_*\le1/100$, with no assumption on which phase or radial boundary maximizes the completion.

Finally expand the physical form in the common measure. Its exact first variation is $-D/9$. Its quadratic term on $V_t$ is $-20t^2/243$, checked by exact path contraction. The kernels have modulus at most one and the overlap has modulus at most one. With the measure norm above, the cubic path contraction has multilinear norm at most one on four arguments and the $X^2/3$ path contraction at most $1/3$ on three. The reference has norm two. Therefore the quadratic error from replacing $M-M_*$ by $V_t$ is at most
$$
 26(18+14)d\,39\sqrt{\eta_*}d .
$$
The terms of degrees three and four cost at most $(25/3)(18d)^3+(18d)^4$. Using $D\le3\eta_*/2$, all errors sum to at most $109000\sqrt{\eta_*}D$. In particular
$$
 F\le-\frac D9-\frac{20t^2}{243}+109000\sqrt{\eta_*}D .
$$
For $\eta_*\le1/4000000000000$, the last coefficient is less than $1/18$. This proves the stated $F\le-D/18$. The midpoint one-sided transfer $F_9\le F$ then gives the quartic margin. Zero defect is handled by the exact same expansion or the established balanced endpoint equality. Zero masses use the earlier lower-support results. The proof allows any finite positive completion, including zero spare mass and coincidences.

## Remaining exact domain

After the previous certificates and the new interval, keep positive masses of unit sum with $0<b_0\le3/4$, $2/5<g<\sqrt{1-1/4000000000000}$ and $g^2\le V$. Keep nonzero $\omega$ and the feasible $(u,r,L)$ above, with actual $D,E$ and all earlier admissibility constraints. Outside the saved neighborhoods the exact remaining test is $H_{\rm even}+v H_{\rm odd}\ge0$ on $[-1,1]$ for the still-uncovered admissible phase signs. The full midpoint family is settled by [the full midpoint quartic certificate](critical-midpoint-high.md). The general off-midpoint determinant work is unchanged in the parent checkpoints.
