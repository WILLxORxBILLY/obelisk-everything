---
title: The Four-Level Pullback on the Equal-Endpoint Amplitude Square
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/verify_four_level_amplitude_square.py
  - theory/acquisition/prescribed-witness-spectrum.md
  - theory/acquisition/three-level-witness.md
---

# Two free interior amplitudes

**Theorem.** Let $G=h\,\mathrm{diag}(-1,s,t,1)$ with $-1\le s\le t\le1$ and $0\le\eta=2h\le2\sqrt2$. For $0\le\sigma,\tau\le1$ set $v=(1,\sigma,\tau,1)/\sqrt{2+\sigma^2+\tau^2}$. For every complex unit $u\perp v$, define
$$
 X+i[G,X]=uu^*-vv^*,\qquad a=(1+4h^2)^{-1/2},\qquad
 c(x)=\frac{(1+1/a)/2+ix}{(1+ix)^2+h^2}.
$$
Then $F=(Xc(G)v)^*(X+aI)Xc(G)v\le0$ on the whole amplitude square. At distinct levels, arbitrary finite multiplicities and phases of the projections of $v$ are allowed when their norms have the stated ratios.

**Port coordinates.** Relabel the interior axes so the larger amplitude comes first. Write their squared amplitudes as $R,RK$ with $R,K\in[0,1]$. Reflection of $G$ together with conjugation allows the first interior position to be nonpositive. The checker therefore uses normalized positions $(-1,-S,\pm T,1)$ with $0\le S,T\le1$, allowing both orders of the interior axes. In level bases along $v$, use unnormalized ports
$$
 v_0=(1,\sqrt R,\sqrt{RK},1,0),\qquad
 u_0=(-1-Rz-RKy,\sqrt R\,z,\sqrt{RK}\,y,1,\sqrt E).
$$
Here $z,y$ are complex. The first entry enforces orthogonality. The last axis accounts for the part of $u$ perpendicular to the four axes of $v$. Convexity in its mass reduces the proof to each of the four possible level placements. These coordinates are dense, and continuity covers zero amplitudes, a vanishing fourth component of $u$, and level collisions. [Exterior-mass reduction](three-level-witness.md#coherence-confined-to-the-endpoints)

Let $n_u,n_v$ be the squared port norms. The checker expands $-n_u^3n_v^4F$ along the 320 paths of $X^3+aX^2$. In coordinates with weights $(1,R,RK,1,E)$ every vertex contributes its weight and the remaining port entries are polynomial. Collect $E^e$ and the monomials in $z,y$ of degree at most $3-e$ into a Hermitian form, as in the [spacing-triangle expansion](../../engine/coherent_bridge/certificates/spacing_triangle/spacing-triangle.md). The four matrix orders are $10,6,3,1$. At $e=0$ the form vanishes at $R=0$ because the balanced endpoint pullback is a $-a$ eigenvector there. Divide this block by $R$ after removing its identically zero constant form.

**The limiting coefficient.** For $e=0$ put $r=\sqrt R$ and fix $K,z,y$. At $r=0$ the ports are the balanced endpoint pair. The first derivative of $F$ vanishes in every tangent direction there. For endpoint variations this follows from equality in the two-level sign. For exterior variations it follows by reversing the signs of all exterior axes. Consequently curves of orthonormal ports with the same first derivative give the same second derivative of $F$.

Change the overall sign of $u$ to match the odd port in the [simultaneous perturbation formula](prescribed-witness-spectrum.md#simultaneous-perturbations-into-arbitrarily-many-levels). The two exterior rows $(A_j,B_j)$ in that formula are $(1-z,1+z)/2$ and $\sqrt K(1-y,1+y)/2$. Writing $b_j=(A_j,B_j)^T$ for these rows as columns and $H(x)$ for the matrix in that formula, the constant term after division by $R$ is
$$
 -64a\,\frac{1+a}{2}\sum_{j=1}^2 b_j^*H(x_j)b_j\ge0.
$$
Indeed $n_u=n_v=2$ and $\|Xc(G)v\|^2=a^2(1+a)/2$ at the reference pair, and $H(x_j)\preceq0$ throughout the interval. This includes a midpoint at the critical diameter, where the second variation can vanish.

**Finite amplitudes.** For $e=0$ the divided polynomial has bidegree $(9,10)$ in $(R,K)$. Convert it exactly to the tensor Bernstein basis on each quarter of the $R$ interval and the whole $K$ interval. On the first quarter keep the Bernstein row at $R=0$ together and apply the preceding argument to its full value. For $e=1,2,3$ the bidegrees are $(8,8),(6,6),(4,4)$, respectively, and one mass square suffices for each.

For the spectral coefficients put $p=(3+4d)/(4+4d)$ and $h=\sqrt2\,p/(2-p^2)$. Each path has the product of its directed kernels and the two end overlaps. The maximum denominator multiplicities agree on reversed edges, so clearing the common denominator multiplies by a strictly positive real polynomial. The checker takes the 55 coefficients in $d\ge0$ and uses degree-$(12,12)$ tensor Bernstein coefficients in $S,T$, with dyadic subdivision as needed. If both $S,T\ge7/8$, then for every occupied position $x$, $((1+1/a)/2)(h^2-x^2)\le 2\cdot2(1-49/64)<1$. The spectral criterion certifies the full form on that box. It also covers $p\le3/4$ since $((1+1/a)/2)h^2=4p^2/(2-p^2)^3<1$ there. Continuity covers $p=1$. [Spectral criterion](prescribed-witness-spectrum.md#range-in-the-diameter-and-negative-port-measure)

The standalone checker verified 24,483,030 coefficient matrices on 2,634 accepted boxes. It uses positive diagonal congruences and entrywise integer error bounds. Its binary64 dot products have integer operands and absolute partial sums below $2^{53}$, hence are exact. It charges all discarded low bits and subdivision remainders before the integer Schur test. Only identically zero rows and columns are omitted. Positive semidefinite coefficient matrices and nonnegative basis functions give the claimed sign. [Standalone checker](../../engine/coherent_bridge/verify_four_level_amplitude_square.py)
