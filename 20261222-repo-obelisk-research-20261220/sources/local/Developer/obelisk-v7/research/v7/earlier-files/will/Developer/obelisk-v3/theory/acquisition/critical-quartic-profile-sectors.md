---
title: Critical quartic bounds on ordered gap sectors
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/witness-checkpoints.md
  - theory/acquisition/critical-two-negative-levels.md
  - theory/acquisition/critical-quartic-gram-residual.md
  - engine/coherent_bridge/verify_critical_profile_sectors.py
---

# Critical quartic bounds on ordered gap sectors

At $h=\sqrt2$ let $L,M,N$ be the three consecutive gaps between the four spectral levels, including the endpoints $-h,h$. The two physical-form [mass-profile certificates](witness-checkpoints.md) already give $F\le0$ at all spacings. A third profile gives a quartic certificate at every spacing. The following sectors for the three profiles give the stronger conclusion
$$
 F\le-\frac{11}{1350}\widehat D,\qquad
 \mathcal P=F_9+\frac{11}{2700}D\le0,
$$
where the majorant $\widehat D\ge D$ is defined below. The statement holds for all orthogonal complex positive ports on these four levels with arbitrary finite multiplicities, through the boundaries of the specified sectors.

| Negative mass profile | Certified sectors, written as gap orders |
| --- | --- |
| $(1,1,1,1)/4$ | $L\le M\le N$, $M\le L\le N$, $M\le N\le L$, $N\le M\le L$ |
| $(1,1,1,9)/12$ | All six gap orders, and their reflected mass profiles |
| $(4,9,16,25)/54$ | $L\le N\le M$, $N\le L\le M$, $M\le N\le L$, $N\le M\le L$ |

Only $\mathcal P$ uses the search assumption $1/2\le\|c(G)v\|^2\le2/3$, through $|F-F_9|\le11D/2700$. The physical-form margin above has no overlap assumption. For each certified sector the proof also gives an existential open neighborhood of the stated negative mass profile. The proof supplies no numerical radius.

## Polynomial majorant for the defect

Write $y_i=x_i/h$, $a_i=\|u_i\|^2$, $b_i=\|v_i\|^2$, $z_i=u_i^*v_i$ for level projections and $m=\sum_i y_i z_i$. In the chosen port phase $m=-|m|$. Set
$$
 \widehat D=\frac89(1-|m|^2)+\frac12\sum_i(a_i+b_i)(1-y_i^2).
$$
This is phase invariant. To prove $D\le\widehat D$, let $z=y^2$ and $J=9-4z(1-z)\ge8$. From the exact entries of $W$,
$$
 \frac{(W_{11}+W_{22})/2-4/9}{1-z}=\frac{2(10z-9)}{9J}\le\frac1{36},\quad
 \left|\frac{W_{11}-W_{22}-8y/9}{1-z}\right|=\frac{32|y|^3}{9J}\le\frac49 .
$$
Also $|\Re W_{12}|/(1-z)\le1/12$ and $2|\Im W_{12}|/(1-z)\le\sqrt2/3$. The two coefficients of the real and imaginary parts of $z_i$, after taking out the $8y_i/9$ term, therefore have Euclidean norm at most $2(1-y_i^2)/3$. Apply $|z_i|\le(a_i+b_i)/2$ and $|a_i-b_i|\le a_i+b_i$. The total correction to $8/9+(8/9)\Re m$ is bounded above by $(1/36+1/12+1/3)\sum_i(a_i+b_i)(1-y_i^2)$. Since $|m|\le1$ this proves the majorant. At every spacing vertex all levels collapse to the endpoints and $D=(8/9)(1-|m|)$, so $\widehat D\le2D$ there. The identities extend at $z=1$ by continuity.

## Exact sign check

Apply the exterior-mass convexity reduction to $F+(11/1350)\widehat D$. With the negative masses and coherences fixed, $\widehat D$ is affine in the distribution of the positive port's exterior mass. Thus it suffices to place that mass on one extra axis at one of the four levels. Use the original spacing-triangle polynomial construction at the critical diameter. Multiplication by the square of $L+M+N$ clears the additional normalized first moment in $\widehat D$. The checker implements this by setting the diameter constants to $(q,v_{\rm den},\text{drive},a_0,b_0)=(1,3,1,1,1)$. It constructs the degree-22 homogeneous geometry coefficients of $-F-(11/1350)\widehat D$ and evaluates the whole polynomial independently against a rational physical symbol with complex phases, for each of the four exterior placements at each mass profile.

The three pure powers of degree 22 are separated before checking any coefficient matrices. Each pure power evaluates the full polynomial at a spacing vertex. Those terms have the correct sign by the critical two-negative-level margin $F\le-D/25$ and $\widehat D\le2D$. For positive powers of the exterior mass, every nonvertex monomial has a positive definite coefficient matrix in the original gaps. For the zero exterior power, cover all six gap orders by permutations of $(x,x+y,x+y+z)$ with $x,y,z\ge0$. The indicated permutations for each profile have strictly positive definite matrices at every nonzero monomial of the nonvertex polynomial. The checker checks all 275 supported monomials in every ordered sector and all 273 nonvertex monomials for each positive exterior degree. The other permutations have failed coefficient tests, leaving their quartic sign undecided. The missing monomial in each ordered sector is the pure degree-22 term in $z$. It can only arise from a removed spacing vertex and is absent for every profile. Finite strict positivity gives the existential neighborhoods. [Exact checker](../../engine/coherent_bridge/verify_critical_profile_sectors.py)

The global joint test still asks for $2\|n+2m/3-2q/9\|^2+E\ge4(2/3-s)/27+11D/2700$, with $m=V^*w$ in that formula and all quantities derived from the same moment sequence. The sector calculation bounds that full expression through the physical-to-quartic transfer estimate, retaining the complementary energy in the joint problem. [Joint executable and unresolved domain](critical-quartic-gram-residual.md)
