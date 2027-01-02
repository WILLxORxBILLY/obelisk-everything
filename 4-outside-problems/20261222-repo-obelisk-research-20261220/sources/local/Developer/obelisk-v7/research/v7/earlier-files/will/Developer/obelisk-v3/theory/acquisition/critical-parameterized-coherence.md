---
title: Parameterized level-coherence bounds for the critical residual
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-orthogonal-residual.md
  - theory/acquisition/critical-two-residual-directions.md
  - engine/coherent_bridge/verify_critical_parameterized_coherence.py
---

# Parameterized level-coherence bounds for the critical residual

At $\eta=2\sqrt2$, the shared coherence certificate extends to a continuous domain violating all three projected-entry cutoffs of the previous certificate. The exact parameterization below keeps the projected components and the unprojected component in one coherence quadratic form. The unrestricted quartic remains open.

## What survival forces on the projected entries

The earlier certificate at the saved real three-level symbol uses precisely
$$
 t_0=q^*C^*Cq\ge89/500,\qquad
 \Re t_1=\Re(z^*C^*Cq)\ge69/10000,\qquad
 \Im t_1\le1/10000 .
$$
It also requires its mass and gap boxes and the separate window $-1/250\le\mathcal L_2<0$.

Use the same common moment sequence with both pencils $[S_{i+j}\pm S_{i+j+1}]_{i,j=0}^9\succeq0$, $S(|P|^2)=I_2$, the phase gauge and the original overlap interval. Write $\mu_j=q^*B^jq$, $s=\mu_1$, $z=Bq-sq$, $\rho=\mu_2-s^2>0$ and
$$
 \boldsymbol{t}=(t_0,\Re t_1,\Im t_1)^T,qquad
 \boldsymbol{c}=(\mu_2-2s/3+2/9,\ \mu_3-s\mu_2-2\rho/3,\ 0)^T .
$$
Then $h=t_0-c_0$ and $z^*R=t_1-c_1$. Set $W_p=\operatorname{diag}(1,1/\rho,1/\rho)$. In particular the precise projection condition is
$$
 \mathcal L_2
 =2(\boldsymbol{t}-\boldsymbol{c})^T W_p(\boldsymbol{t}-\boldsymbol{c})+E-T<0 .
$$
Thus $E<T$, and the three projected components are jointly restricted to an open ellipsoid with squared scaled radius $(T-E)/2$. The Gram constraint adds $0\le t_0\le s-\mu_2$ and the two-direction disk for $t_1$ from $0\preceq C^*C\preceq B-B^2$.

None of the three old numerical cutoffs on $t_0,t_1$ follows from survival. A single admissible example violates all of them. At normalized levels $(-1,-33/100,1)$ normalize $v'=(-53,-69,-67)$, project $u'=(54+3i,80+13i,-18+6i)$ orthogonally off $v$, normalize, and fix the gauge phase. The checker verifies $\mathcal L_2<-1/1000$, $\rho>0$ and
$$
 t_0\approx0.156270,qquad
 t_1\approx0.005414+0.0002974i .
$$
Within the surviving admissible domain, the complement of the old three cutoffs is therefore the intersection with the union $t_0<89/500$ or $\Re t_1<69/10000$ or $\Im t_1>1/10000$. The additional local box and window restrictions apply only to the old certificate. The new bound below does not assume those restrictions.

## A parameterized Hermitian support bound

Realize the moment sequence by its finite level effects. At the occupied negative levels let $b_i>0$ and $\gamma_i=u_i^*v_i$. Write
$$
 \gamma_i=\sqrt{b_i}\,x_i,\qquad
 (\sqrt b)^*x=0,\qquad\|x\|\le1 .
$$
The last inequality follows from $|\gamma_i|^2\le a_i b_i$ and the unit positive mass. Keep the gauge $\sum y_i\sqrt{b_i}x_i\in\mathbb R_{\le0}$. Zero negative masses carry zero coherence and are omitted from this change of variables. They can still carry positive mass and enter $E,D$. Repeated levels use their aggregated level effects.

Let $F_b$ contain the conjugate filter columns at those levels. For any direction $w$ set
$$
 P_w=\operatorname{diag}(\sqrt b)\operatorname{diag}(\overline{F_b^*w})
       F_b^*F_b\operatorname{diag}(F_b^*q)\operatorname{diag}(\sqrt b).
$$
Then $w^*C^*Cq=x^*P_w x$. In particular the three Hermitian measurements come from $P_q,\operatorname{Re}_H P_z,\operatorname{Im}_H P_z$, denoted $N_0,N_1,N_2$. Every matrix uses the actual gaps. Compress all forms onto $(\sqrt b)^\perp$. For any nonzero $w\perp q,z$, real $\lambda=(\lambda_0,\lambda_1,\lambda_2)$ and $\beta\ge0$ with
$$
 \beta I+\sum_j\lambda_j N_j-\operatorname{Re}_H P_w\succeq0
$$
on this hyperplane, the same admissible $x$ gives $\Re(w^*C^*Cq)\le\lambda^T\boldsymbol t+\beta$. One may set $\beta=\max(0,\lambda_{\max}(\operatorname{Re}_H P_w-\sum_j\lambda_jN_j))$ on the compression. Thus the bound can be optimized in both the direction and its multipliers. If $d_w=\Re(w^*B^2q)$,
$$
 2\|R_\perp\|^2\ge
 \frac{2(d_w-\beta-\lambda^T\boldsymbol t)_+^2}{\|w\|^2}.
$$
This certifies the target at any admissible tuple for which the right side is at least $-\mathcal L_2$.

There is also a uniform version over projected parameters. For each admissible completion keep $E,T$ from its actual Gram and defect. Write $\theta=d_w-\beta-\lambda^T\boldsymbol c$. Minimizing the sum of the projected energy and the last displayed lower bound over all real $\boldsymbol t$ gives
$$
 -\mathcal P\ge E-T+
 \frac{2(\theta_+)^2}{\|w\|^2+\lambda_0^2+\rho(\lambda_1^2+\lambda_2^2)}.
$$
To check the minimum, change variables to $y=\sqrt{2W_p}(\boldsymbol t-\boldsymbol c)$. The scalar linear functional on $y$ has squared norm $(\lambda_0^2+\rho(\lambda_1^2+\lambda_2^2))/2$. Minimizing the squared norm plus a positive-part square reduces to its line, with the positive-branch minimum at the stationary point for $\theta>0$. The value is zero when $\theta\le0$. This supplies a criterion independent of the individual old cutoffs, even when the projected energy is small. The sharper pointwise version may pass when this uniform version is inconclusive.

No value of $E$ or $D$ is relaxed in these tests. In particular $M=B-B^2-C^*C$ is the negative block of $H-H^2$ with $H=[U,V]^*[U,V]$, while $E=(Cq,2q/3-Bq)^*(H-H^2)(Cq,2q/3-Bq)$. Both use the same $x$ and compatible positive completion. The zero-variance case is already classified. If $d=\Pi_\perp B^2q=0$, use another nonzero direction in $\{q,z\}^\perp$ or the exact residual. A zero direction supplies no quotient or certificate. One- and two-level negative supports have their own earlier certificate.

## An explicit continuous extension

Take negative levels $(-1,y,1)$ with $|y+33/100|\le10^{-7}$ and each negative mass within $10^{-7}$ of the corresponding entry of $(2809,4761,4489)/12059$. All compatible complex coherences and all positive completions in finite dimension are allowed under the following measured inequalities:
$$
 t_0\ge3/20,qquad
 \Re t_1\ge1/200,qquad
 \Im t_1\le1/2500,qquad
 -3/1000\le\mathcal L_2<0 .
$$
Use $w=d=\Pi_\perp B^2q$. For these mass and gap intervals the checker verifies the compressed Hermitian inequality with
$$
 (\lambda_0,\lambda_1,\lambda_2,\beta)=(-21/4000,-101/1000,359/2000,9/12500).
$$
It uses equivalent coordinates $\gamma=Sg$, where the columns of $S$ are $(1,0,-1)^T,(0,1,-1)^T$. Then the norm-budget term is $\beta S^*\operatorname{diag}(1/b_i)S$, and the compression is congruent to the one on $(\sqrt b)^\perp$. Rigorous Arb intervals enclose both leading minors strictly above zero throughout the box. They also give $\rho>0$ and $\|d\|>0$.

The three measured bounds give $\Re(d^*C^*Cq)<-1/2000$. Hence $2\|R_\perp\|^2\ge2(\|d\|+(1/2000)/\|d\|)^2\ge1/250$. The actual $\mathcal L_2$ window gives a full residual margin at least $1/1000$. The example above satisfies the new constraints strictly and violates the old three. Its full residual margin is approximately $0.0055002$, independently verified to be positive. Positive-only completion changes are allowed subject to the same measured conditions. Phases, masses, and gap can vary continuously near the anchor. To realize nearby complex coherences with room in the budget, scale them slightly into $\sum|\gamma_i|^2/b_i<1$ and use the residual positive mass on orthogonal axes.

## Exact three-level compatibility after projection

In the same three-level coordinates let $Y=gg^*$ and $\chi=\sum|\gamma_i|^2/b_i$. The four real values $t_0,\Re t_1,\Im t_1,\chi$ are linear measurements of the four real entries of the order-two Hermitian matrix $Y$. The checker verifies their linear map has strictly positive determinant in the stated mass and gap box, in the basis of its two diagonals and real and imaginary parts of the upper off-diagonal. Consequently for fixed $\boldsymbol t$ the matrix $Y(\chi)$ is an explicitly determined affine function of $\chi$.

Exact compatibility requires $0\le\chi\le1$, $Y(\chi)\succeq0$ and $\det Y(\chi)=0$. Conversely these conditions give $g$ up to common phase, including $g=0$. Choose the gauge by its first moment. When the mean is zero, retain all phases for evaluating $D$. The minimum positive masses are $|\gamma_i|^2/b_i$ and the remaining mass $1-\chi$ can occupy arbitrary compatible positive axes. This recovers the exact port effects and hence both moment pencils. Thus fixing the projected values leaves at most two candidate Gram matrices of the coherences when the determinant polynomial in $\chi$ is nonzero. If it vanishes identically, retain the feasible interval. If the measurement map is singular, retain its linear equations and rank condition. Discarding the determinant condition can introduce rank-two matrices that have no single coherence vector. The shared Hermitian bound above is valid without declaring such relaxed points admissible.

## Remaining domain

The unrestricted question remains $2\|R_\perp\|^2\ge-\mathcal L_2$ on the admissible domain $\rho>0$, $\mathcal L_2<0$ outside the previous certificates and the new parameterized bounds. In particular the three-level determinant reconstruction is a compatibility reduction, and its remaining completion inequalities have no global sign proof here. No admissible positive quartic was obtained.
