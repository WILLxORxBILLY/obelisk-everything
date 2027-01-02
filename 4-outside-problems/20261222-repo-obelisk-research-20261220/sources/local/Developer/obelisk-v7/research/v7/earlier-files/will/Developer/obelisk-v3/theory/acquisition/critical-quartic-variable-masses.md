---
title: Variable masses obstruct the critical transfer majorant
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-quartic-profile-sectors.md
  - theory/acquisition/critical-quartic-gram-residual.md
  - theory/acquisition/critical-witness-remainder.md
  - engine/coherent_bridge/verify_critical_majorant_obstruction.py
---

# Variable masses obstruct the critical transfer majorant

The polynomial physical-form margin $F+(11/1350)\widehat D\le0$ fails on an admissible four-level symbol at $\eta=2\sqrt2$. The sufficient quartic $\mathcal P=F_9+(11/2700)D$ and the original $F$ are strictly negative on that symbol. This obstructs the uniform use of the particular polynomial majorant from the [profile certificate](critical-quartic-profile-sectors.md). That certificate, including the all-spacing result for $(1,1,1,9)/12$ and its reflection, is preserved at `critical-quartic-profiles-622c3a8189c1`.

## Exact dependence on the mass variables

In normalized coordinates $y_i=x_i/\sqrt2$, let $b_i$ and $a_i$ be the negative and positive masses and $z_i=u_i^*v_i$ at each level. The exact joint compatibility conditions are
$$
 a_i,b_i\ge0,\quad |z_i|^2\le a_i b_i,\quad
 \sum_i a_i=\sum_i b_i=1,\quad \sum_i z_i=0,\quad
 \sum_i y_i z_i\in\mathbb R_{\le0},\quad 1/2\le s=\sum_i b_i|c(\sqrt2 y_i)|^2\le2/3.
$$
These are the conditions on the level effects in a finite representation of the two moment pencils. In the moment formulation retain both $[S_{i+j}\pm S_{i+j+1}]_{i,j=0}^9\succeq0$ and $S(|P|^2)=I_2$. Conversely the pencils and normalization realize a finite system of these effects of dimension at most twenty, including singular sequences. Both representations retain the same phase condition and overlap bounds.

At fixed $b,z$, the residual positive mass is $r=1-\sum_{b_i>0}|z_i|^2/b_i$. A level with $b_i=0$ has $z_i=0$ and can carry residual mass. For the exact maximum of $\mathcal P$ it suffices to place all residual mass at one arbitrary level $y_*$ by [convexity of the positive marginal](critical-quartic-joint.md). In this representation the majorant is exactly
$$
 \widehat D(b,z,y_*)=\frac89\left(1-\left|\sum_i y_i z_i\right|^2\right)
 +\frac12\sum_{b_i>0}\left(b_i+\frac{|z_i|^2}{b_i}\right)(1-y_i^2)
 +\frac r2(1-y_*^2).
$$
This uses no division at a zero negative mass. In unnormalized amplitude variables $v_i^0=\sqrt{b_i^{\rm un}}$, $u_i^0$ complex, $N_v=\sum|v_i^0|^2$ and $N_u=\sum |u_i^0|^2$ including the exterior axis, the three types of terms in $N_u^3N_v^4\widehat D$ are
$$
 \frac89N_u^3N_v^4,qquad
 -\frac89N_u^2N_v^3\left|\sum_i y_i\overline{u_i^0}v_i^0\right|^2,qquad
 \frac12\sum_i\left(N_u^2N_v^4|u_i^0|^2+N_u^3N_v^3|v_i^0|^2\right)(1-y_i^2).
$$
Clearing the square of the total gap makes these polynomial in gaps and amplitudes. The negative masses are thus actual variables of the coefficient construction.

The exact residual uses $D$ instead of $\widehat D$. More explicitly let $T_i=f(y_i)f(y_i)^*$ for the conjugate nine-filter columns, and let $q$ be the coefficient vector of the overlap. On the one-level positive completion set
$$
 A=\sum_{b_i>0}\frac{|z_i|^2}{b_i}T_i+r T_{y_*},\qquad
 B=\sum_i b_iT_i,\qquad C=\sum_i z_iT_i .
$$
Set $l=Cq$, $m=Bq$, $d=2q/3-m$, $U_0=Al+Cd$, and $V_0=C^*l+Bd$. Then
$$
 \begin{aligned}
 R&=V_0-2q/9,\\
 E&= l^*Al+2\Re(l^*Cd)+d^*Bd-\|U_0\|^2-\|V_0\|^2 .
 \end{aligned}
$$
These quantities are from one sequence. The missing joint inequality is
$$
 2\|V_0-2q/9\|^2 + E\  \ge\ \frac4{27}(2/3-s)+\frac{11D}{2700}
$$
on all such masses, coherences and positions. The exact proof of [positive marginal concentration](critical-quartic-joint.md) means it suffices to settle this form for one positive-only axis after fixing $b,z$. The prior two-level tail cutoff and the $E=0$ locus apply as before. The counterexample below identifies an uncontrolled linear surplus of $\widehat D$ over $D$. A bound for that surplus by the available joint residual cannot hold uniformly.

## Exact obstruction along a continuum of mass profiles

Use the critical attaining family in $(L,R)=((v+u)/\sqrt2,(v-u)/\sqrt2)$ coordinates. To avoid overloading the filter vector $q$, write the scalar family parameter as $Q\in[99/100,1)$ and put $t=(1-Q^2)/2$. With $\omega=(1+2i\sqrt2)/3$, use
$$
 M_L=H(g,d_1,-t\omega/2),\quad
 M_0=tH(1,1,\omega),\quad
 M_R=H(d_1,g,-t\omega/2),\qquad
 g,d_1=(1-t\pm Q)/2,
$$
where $H(a,b,z)$ is the Hermitian matrix with diagonal $(a,b)$ and upper-right entry $z$. Each effect is positive rank one and their sum is the identity. The negative center mass is $4t/3$, the positive center mass is $2t/3$, and the normalized coherence moment is $-Q$. At the levels $(-1,0,1)$ all kernels interpolate exactly, hence $F_9=F$. The exact [attaining-family formula](critical-witness-remainder.md#sharp-quadratic-law) gives
$$
 \widehat D=25t/9,\qquad D=\frac49(1-Q)^2,\qquad
 -F=\frac{8(1-Q)^2(1+Q)}{59049}
 (20Q^5+56Q^4-85Q^3-247Q^2+227Q+515).
$$
The bracket lies in $[183,818]$ on the stated interval using the signs of its terms and $0\le Q\le1$. The lower bound gives $F+(11/2700)D<0$. The upper bound and $1-Q\le1/100$ give $F+(11/1350)\widehat D>0$ throughout the interval. In particular no positive constant multiple of this majorant can be uniformly absorbed by $-F$ as $Q$ tends to one.

For four distinct levels take $Q=99/100$, split the central effect equally between $y=-1/10000$ and $y=1/10000$, and keep the endpoint effects. The normalized negative mass profile is $(14801,199,199,14801)/30000$. The exact majorant is $t(25/9-10^{-8})$. The [exact checker](../../engine/coherent_bridge/verify_critical_majorant_obstruction.py) verifies
$$
 F+(11/1350)\widehat D>1/10000,\qquad
 F<-1/100000,\qquad \mathcal P<-1/100000.
$$
All arithmetic for the inequalities is rational. To realize the symbol, for each rank-one effect $H(a,b,z)$ choose coordinates $L_i=\sqrt a$, $R_i=\bar z/\sqrt a$. Use $v=(L+R)/\sqrt2$, $u=(L-R)/\sqrt2$ and $G=\sqrt2\operatorname{diag}(y_i)$. The checker verifies the unit masses, orthogonality, gauge and overlap interval, then contracts the paths separately for the full and nine-filter kernels. This supplies a feasible common moment sequence directly.

## The older omitted gap orders

The ordered-gap checker identifies a strictly negative fraction-free Schur pivot in the zero exterior-power block at monomial $(0,1,21)$ in each of the four omitted order charts. Thus the issue is an indefinite coefficient matrix even before asking about the full weighted sum. This is a coefficient test on a homogeneous gap cone, or on that cone intersected with the unit simplex a Bernstein coefficient test. Individual coefficients constrain arbitrary phase-monomial vectors, whose realizable values are linked across coefficients.

The checker separately evaluates one exact physical symbol in each omitted sector. With gaps in $(L,M,N)$ order, it uses $(1,3,2)$ and $(2,3,1)$ for equal negative masses and $(1,2,3)$ and $(2,1,3)$ for $(4,9,16,25)/54$. In each evaluation the **full** margin $F+(11/1350)\widehat D$ is strictly negative despite the failed coefficient. These examples diagnose the relaxation and leave the full older sectors undecided for the majorant. The variable-mass example above proves an actual failure of the stronger physical-form margin. [Ordered-gap checker](../../engine/coherent_bridge/verify_critical_profile_sectors.py)
