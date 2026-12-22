---
title: A direct critical residual region beyond all truncation cutoffs
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-optimized-comparisons.md
  - theory/acquisition/critical-quartic-gram-residual.md
  - theory/acquisition/critical-quartic-joint.md
  - engine/coherent_bridge/verify_critical_direct_residual.py
---

# A direct critical residual region beyond all truncation cutoffs

At $\eta=2\sqrt2$, the following dimension-independent domain has
$$
 2\|n+2m/3-2q/9\|^2+E-\frac4{27}(2/3-s)-\frac{11D}{2700}
 > E+1/80.
$$
In normalized coordinates $y=x/\sqrt2$, use reference centers $y^*=(-1,-1/3,1/3,1)$. The negative port is supported on the two endpoints and on the two bands of radius $1/500$ about $-1/3,1/3$. Write $b_i$ and $z_i$ for the aggregate negative masses and complex coherences of these four groups. Require
$$
 \sum_i|b_i-1/4|\le 1/200,\qquad
 \sum_i|z_i-\tau(-1)^i/4|\le1/100
 \quad\text{for some }0\le\tau\le1 ,
$$
with the groups numbered from zero. The positive-port completion is arbitrary subject to the original common moment constraints and phase convention. It may have any finite number of additional levels and multiplicities. In particular the theorem allows two independently varying interior locations, complex coherences, and variable masses. Multiple occupied locations in either band and collisions within the band are allowed. Every symbol in this region is missed by the three comparison scores from the preceding checkpoint.

## Compatibility and the reference example

Use both moment pencils $[S_{i+j}\pm S_{i+j+1}]_{i,j=0}^9\succeq0$ and the normalization $S(|P|^2)=I_2$, with the [exact finite realization](critical-quartic-certificate.md). At individual levels the port effects satisfy $|z_y|^2\le a_y b_y$, where $a_y$ and $b_y$ denote positive and negative mass. Normalization is $\sum a_y=\sum b_y=1$, $\sum z_y=0$. Also keep $\sum y z_y\in\mathbb R_{\le0}$. These conditions imply $\sum|z_y|\le1$ and forbid nonzero coherence on positive-only levels. Since the realized ports are orthogonal, $uu^*+vv^*\preceq I$ and $ZZ^*=\Phi_9(uu^*+vv^*)\preceq I$. This gives $E\ge0$ in the same realization used for the other norm.

Write $g_y=c(\sqrt2y)f(y)$, where $f(y)$ is the column of conjugate nine-filter values. In terms of the same port measures,
$$
 l=Cq=\sum_y z_y g_y,\quad m=Bq=\sum_y b_y g_y,\quad s=q^*Bq,\quad
 n=C^*Cq-B^2q .
$$
In particular $\sum z_y=0$ allows $l=\sum_y z_y(g_y-m)$. Here $q$ is unit and $f(y)^*q=c(\sqrt2y)$. Let $R=n+2m/3-2q/9$. The component of the negative-channel residual along the overlap vector is the real number
$$
 q^* R=\|l\|^2-\|m\|^2+2s/3-2/9.
$$
Projection thus gives the direct lower bound
$$
 E+2\left(\|l\|^2-\|m\|^2+2s/3-2/9\right)^2
       -\frac4{27}(2/3-s)-\kappa D,qquad \kappa=11/2700 .
$$
Both squared norms in the scalar are computed using $g_x^*g_y=\bar c(\sqrt2 x)c(\sqrt2 y)K_9(\sqrt2 x,\sqrt2 y)$ at the actual gaps, with their continuous diagonal values. The positive marginal cannot independently change this component of $R$ after the negative marginal and coherences are fixed. It still enters the exact $E$ and $D$.

For the missed four-level example take equal negative masses, $z_i=(-1)^i/4$, and $u=(1,-1,1,-1)/2$ on the four negative axes. The checker obtains $s=1210/2091$, $D=64/153$, and the required right-hand side $62416/4234275$. It finds
$$
 2|q^*R|^2>57/1000,\qquad
 60/1000<2\|R\|^2<61/1000,\qquad
 11/1000<E<12/1000 .
$$
Here $B$ is the equal-mass kernel average, and $Cq$ is its alternating coherence companion. The negative self-correlation $\|m\|^2$ and the shift $2/9$ exceed $\|l\|^2+2s/3$ by more than $1/6$. The main margin is therefore the forced negative-channel projection. Complementary energy adds a positive contribution, fixed by the common $H(I-H)$ rather than adjustable independently of the ports. The total margin exceeds $57/1000$.

## Exact dependence on the positive completion

The direct bound keeps the actual defect. At fixed $b_y,z_y$, the minimum required positive mass is $a_y^{\min}=|z_y|^2/b_y$ when $b_y>0$, and zero otherwise. There is no division for positive-only levels. Write $\rho=1-\sum_y a_y^{\min}$ and let $\nu$ denote the distribution of that remaining mass. The defect expands exactly as
$$
 D=D_{\min}+\rho\int d_u(y)\,d\nu(y),\qquad
 d_u(y)=\tfrac12(W_{11}+W_{22})(\sqrt2y)-\Re W_{12}(\sqrt2y).
$$
Here $D_{\min}$ uses the minimum positive masses and the original coherences. The completion-dependent coefficient obeys the sharp pointwise bound
$$
 \frac49-d_u(y)=\frac{4(y^2-1)(2y^2-3)}{9(4y^4-4y^2+9)}\ge0.
$$
Thus $D\le D_{\min}+4\rho/9$ if only the negative marginal and coherences are supplied. The upper bound is attainable by putting the remaining mass on an independent positive-only endpoint axis, even at an already occupied endpoint. This gives a direct completion-independent sufficient test using the scalar projection, with $E$ still contributing nonnegative energy. It keeps the exact collision dependence of the level kernels and the defect entries and applies beyond the explicit bands whenever its scalar margin is nonnegative.

## Uniform perturbation bounds for the stated domain

Reference the port data at $y_i^*$ with $b_i^*=1/4$ and $z_i^*=\tau(-1)^i/4$. Put $l_*=\tau l_{\rm ref}$, $m_*=m_{\rm ref}$ and $s_*=1210/2091$. The exact reference check gives $\|l_{\rm ref}\|<21/100$, $\|m_*\|<5/8$, and
$$
 \|l_*\|^2-\|m_*\|^2+2s_*/3-2/9<-1/6
$$
uniformly for $0\le\tau\le1$, because the coherence contribution increases with $\tau^2$.

The filter column is the orthogonal projection of the time-kernel vector onto the nine feature coordinates, up to the common conjugation convention. Consequently $\|f(y)-f(y')\|\le2|y-y'|$. Indeed the exponential bound in the time norm integrates $2t^2$ against $e^{-t}\,dt$ for the squared Lipschitz constant. Since $\|f(y)\|\le1$ and $c=f(y)^*q$, both $g_y$ and $|c(\sqrt2 y)|^2$ are $4$-Lipschitz. Moving each negative component to its own band center for this estimate costs at most $4/500$ in each of $l,m,s$. For $l$ use $\sum_y|z_y|\le1$. This is a bound on evaluations of the same level measures. It does not modify or truncate the positive port. With
$$
 d_m=1/200+4/500,\qquad d_l=1/100+4/500
$$
we have $\|m-m_*\|,|s-s_*|\le d_m$ and $\|l-l_*\|\le d_l$. Thus $q^*R<-d_R$ for the positive rational constant
$$
 d_R=1/6-(5/4+d_m)d_m-(42/100+d_l)d_l-2d_m/3 .
$$
The lower bound on the actual residual margin is therefore
$$
 E+2d_R^2-\frac4{27}(2/3-s)-\kappa D .
$$
Use the established $D\le9/5$ only to infer a uniform numerical margin. Exact rational arithmetic gives $2d_R^2-(4/27)(2/3-s_*+d_m)-\kappa(9/5)>1/80$. It also gives $[s_*-d_m,s_*+d_m]\subset(1/2,2/3)$. All tests and constants are in the [exact checker](../../engine/coherent_bridge/verify_critical_direct_residual.py).

## Outside every comparison cutoff

At most two individual retained levels carry at most $1/2+1/400$ total negative mass, by the four group masses and their $\ell^1$ deviation from the reference. Hence every comparison has $\epsilon_I\ge199/400$. This excludes the local branch. All allowed negative locations have $|c(\sqrt2 y)|^2\le2/3$, including after truncation, since the interior locations obey $|y|<1/2$ and the endpoints have equality. Thus $M_{0,I}\ge\sigma_{0,I}$ for every retained pair. The uniform score has linear coefficient at least $20\sqrt{\sigma_{0,I}}$. With $\sigma_{0,I}\le9/20$, the score is strictly positive because $400\epsilon_I>\sigma_{0,I}$. The tail-only score is positive by $D\le9/5$. The result is therefore a continuous part of the domain left uncovered by the optimized comparisons.

The unrestricted critical inequality remains open outside this region and the earlier certified sets.
