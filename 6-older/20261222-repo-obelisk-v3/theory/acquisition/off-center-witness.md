---
title: The Prescribed Witness on Two Endpoints and Any Third Level
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/verify_off_center_witness.py
  - theory/acquisition/three-level-witness.md
---

# The prescribed witness on two endpoints and any third level

**Theorem.** Let $0\le h\le\sqrt 2$ and let the centered spectrum of $G$ be contained in $\{-h,hs,h\}$ for any $s\in[-1,1]$, with any finite multiplicities. For every orthonormal complex pair $u,v$, set $X+i[G,X]=uu^\dagger-vv^\dagger$, $a=(1+4h^2)^{-1/2}$ and
$$
 \xi=c(G)v,\qquad c(x)=\frac{(1+1/a)/2+ix}{(1+ix)^2+h^2}.
$$
Then $\phi=X\xi$ is nonzero and $\phi^\dagger(X+aI)\phi\le0$. The location of the third level, its occupation by either port, and their relative phase are all free. The nonzero norm follows from the [overlap disk bound](three-level-witness.md#why-the-witness-is-nonzero). The general eigenvalue floor was already proved with a different vector. [Pure-state readout](negative-eigenvalue-floor.md)

## Reduction to one phase and one exterior mass

At $h=0$ one has $\phi=-v$ and the form is zero. Take $h>0$ and reflect $G$ and conjugate the ports together to put $s\in[0,1]$. This preserves the form because $c(-x)=\overline{c(x)}$. Choose one axis at each level along the projection of $v$. With the three projections nonzero, write the unnormalized $v_0=(1,b,k)$ in level order $(-h,hs,h)$, with $b,k>0$. The real vectors
$$
 L=(k,0,-1),\qquad N=(-b,1+k^2,-bk)
$$
are orthogonal and span its perpendicular plane over $\mathbb C$. Up to a common complex scale, the projection of $u$ onto these axes is $L+\zeta N$ for $\zeta\in\mathbb C$.

The [convexity in the exterior mass of $u$](three-level-witness.md#coherence-confined-to-the-endpoints) bounds the form by its largest value with that mass on one further axis. The axis must be at one of the three given levels. Thus it suffices to use the unnormalized ports $(v_0,0)$ and $(L+\zeta N,\sqrt E)$, $E\ge0$, at each of the three possible placements. Normalize the ports separately. These coordinates cover a dense set, and missing projections, vanishing coefficient of $L$, and coincident levels follow by continuity, padding unused axes if needed.

## Hermitian matrices for the phase

Set $t=(1/a-1)/2$, $r=1+2t$, so $0<t\le1$, $h^2=t(1+t)$ and $a=1/r$. Put $D_\pm=1+h^2(1\pm s)^2$ and $D=r^2D_+D_-$. For the two unnormalized squared norms $n_u,n_v$, form
$$
 Y=Dn_un_vX,\qquad w=Dc(G)(v_0,0),\qquad y=Yw .
$$
All denominators in $Y$ and $w$ divide $D$ after rationalization. The checker forms the following real polynomial by exact division:
$$
 F=\frac{-y^\dagger(Y+Dn_un_v I/r)y}{h^2r^6D_+^3D_-^3}.
$$
Its sign is opposite to that of the prescribed form. Keeping $\zeta,\bar\zeta$ as two formal variables and writing $\mathbf z_d=(\zeta^d,\ldots,\zeta,1)^T$ (with $\mathbf z_0=(1)$), expansion gives
$$
 F=\sum_{e=0}^3 E^e\,\mathbf z_{3-e}^\dagger H_e(k,b,s,t)\,\mathbf z_{3-e}.
$$
The entry $(i,j)$, indexed by its two monomial powers, is the coefficient of $E^e\bar\zeta^i\zeta^j$. The integer calculation uses pairs for the real part and the coefficient of $ih$, with $(ih)^2=-t(1+t)$. It checks Hermitian symmetry for every matrix. The $4$-by-$4$ matrix $H_0$ is independent of the exterior placement.

## Signs of the leading principal minors

For each $H_e$ the checker computes every leading principal minor by determinant expansion. It removes positive integer content and powers of the positive factors $1+k^2$, $1+b^2+k^2$, $r$, $t$, $1+t$, $D_\pm$, $b$ and $k$ whenever they divide exactly. In each resulting polynomial substitute $t=1/(1+d)$ and clear the denominator. For each coefficient in $d$, the following change of variables covers all positive $k,b$:
$$
 (1,b,k)\ \propto\ \big(R(1+2j+2j^2),\;2j(1+j),\;1+2j\big),\qquad R,j>0 .
$$
Indeed $b/k=2j(1+j)/(1+2j)$ increases continuously from zero to infinity. Then $k$ fixes $R$. The checker homogenizes the coefficient to its total degree in $k,b$ before substituting these coordinates. This multiplies its value by a positive power of $R(1+2j+2j^2)$. It also sets $s=x/(1+x)$.

Cover $R>0$ by $R=1/(1+p)$ and $R=1+p$. If a polynomial on either chart still has a negative coefficient, put $p=qj^2$ and split $q$ at $1,2,4,8$. A bounded interval $[\ell,u]$ is parameterized by $(\ell+u z)/(1+z)$ and the last interval by $8+z$. Every denominator cleared in these steps is positive. The checker verifies that every resulting polynomial is nonzero and has positive integer coefficients on its support. Thus the minors are strictly positive on the dense open interior of the charts. Sylvester's criterion gives $H_e\succ0$ there, and continuity gives $F\ge0$ on the boundaries. The checker verifies 232 polynomial charts for $H_0$ and another 212 for each exterior placement, 868 in total. This proves the theorem. [Standalone integer checker](../../engine/coherent_bridge/verify_off_center_witness.py)

A fourth distinct level can give the negative port a fourth independent projection. Then the perpendicular plane used above has higher dimension and these phase matrices no longer describe the prescribed form.
