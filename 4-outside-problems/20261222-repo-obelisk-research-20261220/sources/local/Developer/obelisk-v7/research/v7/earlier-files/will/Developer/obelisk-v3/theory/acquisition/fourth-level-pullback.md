---
title: The Pullback with One Coherent Interior Level and a Free Fourth Level
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/verify_fourth_level_pullback.py
  - theory/acquisition/off-center-witness.md
  - theory/acquisition/three-level-witness.md
  - theory/acquisition/prescribed-witness-spectrum.md
---

# The pullback with one coherent interior level and a free fourth level

**Theorem.** Let the spectrum of $G$ lie in $[-h,h]$, $0\le h\le\sqrt2$, and let $u,v$ be orthonormal complex ports. Suppose $v$ is supported on $-h,hs,h$ for some $s\in[-1,1]$. With $X+i[G,X]=uu^*-vv^*$, $a=(1+4h^2)^{-1/2}$ and $c(x)=((1+1/a)/2+ix)/((1+ix)^2+h^2)$, one has
$$
 F=(Xc(G)v)^*(X+aI)Xc(G)v\le0 .
$$
The projection of $u$ onto the interior axis of $v$ is arbitrary. A fourth level $hx$ occupied by $u$ can lie anywhere in the interval. The established convexity in the exterior mass then allows any finite number of levels occupied only by $u$. [Exterior-mass reduction](three-level-witness.md#coherence-confined-to-the-endpoints)

**Ports and exterior mass.** Take one axis along each nonzero level projection of $v$. Convexity reduces the remaining mass of $u$ to one axis at $hx$. Reflection and conjugation together allow $s\ge0$. On the three axes of $v$, use diagonal phases to make $v$ nonnegative and place its largest amplitude first. Up to separate normalization the ports in this order are
$$
 v_0=(1,b,k,0),\qquad u_0=(-b\zeta-k,\zeta,1,\sqrt E),
 \qquad b,k\in[0,1],\quad \zeta\in\mathbb C,\quad E\ge0 .
$$
Orthogonality fixes the first component of $u_0$. These charts are dense, and the original form is continuous at missing components and coincident levels. Write $n_u,n_v$ for the squared norms. With $m_j=(1,\zeta,\ldots,\zeta^j)^T$, the checker expands
$$
 -n_u^3n_v^4 F=H_0(\zeta)+\sum_{e=1}^3 E^e\,m_{3-e}^*H_e m_{3-e}.
$$
At $E=0$ the [three-level theorem](off-center-witness.md) gives $H_0(\zeta)\ge0$. The three new matrices retain the full kernel $K(hs,hx)=1/(1+ih(s-x))$.

**Coefficient construction.** In a path $I=(i_0,\ldots,i_L)$ for $X^L$, the first and last indices are axes of $v$, and each internal index runs over all four axes. Use $L=3$ and $L=2$ for the cubic and shifted quadratic terms. The spectral weight is
$$
 \overline{c(x_{i_0})}c(x_{i_L})\prod_{j=1}^L K(x_{i_{j-1}},x_{i_j}),
$$
multiplied by $a$ for $L=2$. For the port weight, put $\hat u=(u_{0,1},u_{0,2},u_{0,3},1)$ in chart order and $S=n_v\hat u\hat u^*-n_u v_0v_0^*$. Multiply the source entries along the path by $-v_{0,i_0}v_{0,i_L}$ and one $E$ for each visit to the exterior axis. Include $n_un_v$ for $L=2$. This accounts for every normalization and every power of $\sqrt E$. The coefficient of $E^e\bar\zeta^i\zeta^j$ supplies entry $(i,j)$ of $H_e$. Path reversal gives Hermitian symmetry.

**Sign certificate.** Write $h=\sqrt2\,p/(2-p^2)$. The [spectral criterion](prescribed-witness-spectrum.md#range-in-the-diameter-and-negative-port-measure) covers $0\le p\le3/4$, since $((1+1/a)/2)h^2=4p^2/(2-p^2)^3<1$ there. For the rest use
$$
 p=\frac{3+4d}{4+4d},\qquad s=\frac{j}{1+j},\qquad x=\pm\frac{\ell}{1+\ell},\qquad d,j,\ell\ge0 .
$$
The 180 spectral weights have a common positive denominator. The checker pairs each directed kernel denominator with its conjugate at the maximum multiplicity used by the paths. The other denominator is a positive multiple of $2+p^2$. Clearing this product gives at most degrees $(42,10,6)$ in $(d,j,\ell)$. For each spectral monomial, expand the port weights in the tensor Bernstein basis on $(b,k)\in[0,1]^2$. The three mass bidegrees are $(12,12),(10,10),(8,8)$.

The checker verifies positive definiteness of **7,370,286 coefficient matrices** across the two signs of $x$, three pivots, and three positive powers of $E$. It takes the top bits of each integer spectral coefficient in a common scale per monomial. The discarded part has magnitude less than one in that scale, so the sum of the absolute integer port weights bounds the error of each entry. The [integer Schur-complement test](four-level-witness-spacing.md#exact-matrix-checks-and-the-neighborhood) includes this error before checking pivots. Nonnegative monomials and Bernstein basis functions now give $H_e\succeq0$ throughout the charts. Continuity includes $p=1$ and the level endpoints. [Standalone checker](../../engine/coherent_bridge/verify_fourth_level_pullback.py)
