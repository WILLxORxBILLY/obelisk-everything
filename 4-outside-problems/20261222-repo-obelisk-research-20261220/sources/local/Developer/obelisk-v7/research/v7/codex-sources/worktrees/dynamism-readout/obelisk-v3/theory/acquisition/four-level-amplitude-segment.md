---
title: A Four-Level Pullback Certificate as the Second Interior Amplitude Varies
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/verify_four_level_amplitude_segment.py
  - engine/coherent_bridge/certificates/spacing_triangle/spacing-triangle.md
  - theory/acquisition/off-center-witness.md
---

# Turning on the second interior amplitude

**Theorem.** Let $G=h\,\mathrm{diag}(-1,s,t,1)$, $-1\le s\le t\le1$, $0\le 2h=\eta\le2\sqrt2$, and $v=(1,1,\tau,1)/\sqrt{3+\tau^2}$ for $0\le\tau\le1$. For every complex unit $u\perp v$, let $X+i[G,X]=uu^*-vv^*$, $a=(1+4h^2)^{-1/2}$ and $c(x)=((1+1/a)/2+ix)/((1+ix)^2+h^2)$. Then
$$
 F=(Xc(G)v)^*(X+aI)Xc(G)v\le0.
$$
At four distinct levels the same conclusion holds for finite multiplicities when the norms of the level projections of $v$ have these ratios. Changes of basis within levels allow arbitrary phases of $v$, and continuity includes coalescing levels.

**The amplitude polynomial.** Use the [spacing-triangle path expansion](../../engine/coherent_bridge/certificates/spacing_triangle/spacing-triangle.md). On axes aligned with $v$, unnormalized ports have coordinates $(1,1,\tau,1)$ and $(-z-\tau y-1,z,y,1)$ for arbitrary complex $z,y$. For multiplicities, exterior-mass convexity leaves one further axis of $u$ with squared amplitude $E$ at one of the four levels. This chart is dense and the normalized form extends continuously to its boundary. [Exterior-mass reduction](three-level-witness.md#coherence-confined-to-the-endpoints)

Write $n_u,n_v$ for the unnormalized squared norms. Each source entry $n_v u_i\bar u_j-n_u v_i\bar v_j$ has degree at most four in $\tau$. A cubic path has three such entries and two end amplitudes of $v$. A quadratic path replaces one entry by $n_un_v$. Thus **every port weight has degree at most 14**. The checker reconstructs its full Bernstein expansion on $[0,1]$ exactly from the 15 rational nodes $i/14$. In every evaluation it uses the same scale $v_0=(14,14,14\tau,14)$. The conversion from powers to Bernstein coefficients has entries $\binom{i}{j}/\binom{14}{j}$ for $j\le i$.

**Spacings.** Let $L,M,N$ be the three consecutive gaps in common units. After clearing the positive denominator in the spacing-triangle expansion of $-n_u^3n_v^4 F$, the numerator is homogeneous of degree 20 in these gaps. According to which gap is smallest, write the smallest gap as $w$ and the others as $w+P,w+Q$, with $w,P,Q\ge0$. When $N$ is smallest, further split into $P\le Q$ and $Q\le P$, replacing the larger excess by the smaller one plus a nonnegative difference. This gives four charts. The terms of degree zero in $w$, taken together, evaluate the numerator at a collision. At most three distinct levels remain there, so their sum is nonnegative by the [three-level theorem](off-center-witness.md). At the origin the homogeneous polynomial vanishes.

For the remaining terms set $w=1$ by homogeneity. There are 210 monomials $P^iQ^j$ with $i+j<20$. For each, the checker takes all 57 powers of the nonnegative diameter parameter in the original expansion and all 15 amplitude Bernstein coefficients. The port phases enter as Hermitian forms on monomials in $z,y$ of total degree at most $3-e$ for the coefficient of $E^e$. There are 13 blocks: one at $e=0$ and three more per exterior placement.

The integer checker certifies positive definiteness of all $4\cdot210\cdot57\cdot15\cdot13=9{,}336{,}600$ matrices. In each spectral coefficient it uses one binary scale for all path weights. Truncating each real and imaginary component introduces an error below one in that scale. The sum of the absolute integer port weights bounds the error in the resulting matrix entry, and the [integer Schur test](four-level-witness-spacing.md#exact-matrix-checks-and-the-neighborhood) accounts for this bound before accepting each pivot. Nonnegative monomials and Bernstein basis functions give the sign on the whole segment. [Standalone checker](../../engine/coherent_bridge/verify_four_level_amplitude_segment.py)

The diameter chart covers $24\sqrt2/23\le\eta<2\sqrt2$, and continuity includes the critical endpoint. The [spectral criterion](prescribed-witness-spectrum.md#range-in-the-diameter-and-negative-port-measure) covers the smaller diameters since $((1+1/a)/2)h^2\le1$ there.
