---
title: Corrected Witness on the Endpoints and Midpoint
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/verify_three_level_witness.py
  - engine/coherent_bridge/verify_endpoint_coherence_witness.py
  - theory/acquisition/coactivity-overhead-bound.md
---

# Corrected witness on the endpoints and midpoint

**Theorem.** Let $0\le h\le\sqrt2$, $a=(1+4h^2)^{-1/2}$, and suppose the centered spectrum of $G$ is contained in $\{-h,0,h\}$, with arbitrary finite multiplicities. For every orthonormal complex pair $u,v$, let $X+i[G,X]=uu^\dagger-vv^\dagger$. With the endpoint overlap $c(x)=(d+ix)/((1+ix)^2+h^2)$, $d=(1+1/a)/2$, put $w=c(G)v$. Then
$$
 (Xw)^\dagger(X+aI)(Xw)\le0.
$$
This gives the requested normalized inequality since dividing $w$ by its norm multiplies the form by a positive scalar. At $h=0$, $Xw=-v$ gives equality. The argument below treats $h>0$.

## Reduction to six coordinates

At each level $x$, the projections of $u$ and $v$ span at most two dimensions. The entry formula $X_{ij}=T_{ij}/(1+i(x_i-x_j))$ shows that their direct sum contains $w$ and $Xw$ and is invariant under $X$. Choose the first axis of each level along the projection of $v$. Reflect the spectrum and conjugate both ports together if necessary to put the larger endpoint mass on the left. This preserves the form because $c(-x)=\overline{c(x)}$.

Up to normalization the three first-axis coordinates of $v$ are $(1,b,k)$, with $b\ge0$, $0\le k\le1$. An orthogonal basis of their perpendicular plane consists of
$$
 L=(k,0,-1),\qquad N=(-b,1+k^2,-bk).
$$
Up to a common complex factor the first-axis part of $u$ is $L+(p+ihq)N$, with $p,q\in\mathbb R$. The other three coordinates of $u$ can be made real and nonnegative by independent choices of the second axes. Write their squared amplitudes as $e_-,e_0,e_+\ge0$. The charts cover a dense set of pairs. Vanishing endpoint projections or a vanishing coefficient of $L$ follow by continuity. Absent axes may be padded with zeros.

The checker uses the equivalent weighted coordinates in which the last three entries of $u$ are $1$ and the scalar product has diagonal weights $(1,1,1,e_-,e_0,e_+)$. Thus the squared norms $n_u,n_v$ of these unnormalized ports are polynomials and the residual amplitudes enter without square roots.

## Exact sign certificate

Write $t=d-1$, so $h^2=t(1+t)$, $r=1+2t=1/a$, and $0<t\le1$. Put $D=r^2(1+h^2)$. The possible resolvent denominators after rationalization are $1,1+h^2,r^2$, each a divisor of $D$. Moreover,
$$
 c(-h)=\frac{d+2h^2+ihr}{r^2},\qquad c(0)=\frac d{1+h^2},\qquad c(h)=\overline{c(-h)}.
$$
Writing $v_0$ for the unnormalized port, form $M=Dn_un_vX$, $w_0=Dc(G)v_0$, and $y=Mw_0$. The polynomial whose sign is certified is
$$
 F=-\langle y,(M+Dn_un_v I/r)y\rangle.
$$
All operations take place over the integers with the relation $(ih)^2=-t(1+t)$. The sign of $F$ is the opposite of the sign of the witness form.

Substitute $t=1/(1+s)$ and clear the positive denominator. Expand in $s,e_-,e_0,e_+$. There are 520 nonzero coefficient polynomials in $k,b,p,q$. For each, substitute $k=1/(1+z)$ and clear the denominator. Use both signs for $p$ and cover the $(b,q)$ half-plane by the substitutions
$$
 (b,q)=(B,-Q),\quad (B+4Q,Q),\quad (4B,B+Q),\qquad B,Q\ge0.
$$
All four remaining variables on each chart are nonnegative.

For a chart polynomial $H=A-B'$, split its coefficients into positive and negative parts, so that $A,B'$ have nonnegative coefficients. Multiplying $H$ by $A+B'$ preserves its sign in the open orthant. Repeat until every coefficient is nonnegative. Of the 3,120 charts, 1,886 already have nonnegative coefficients, 1,128 take one multiplier, 105 take two and one takes three. For the last multiplication it suffices to check monomials in the support of $(B')^2$. For each it exhibits two positive coefficients of $A$ whose product already bounds the required coefficient. All boundary signs follow by continuity. Consequently every coefficient in the expansion in $s,e_-,e_0,e_+$ is nonnegative on its domain, and $F\ge0$. The [standalone integer checker](../../engine/coherent_bridge/verify_three_level_witness.py) runs with `.venv/bin/python engine/coherent_bridge/verify_three_level_witness.py`.

## Why the witness is nonzero

This step holds for every centered spectrum in $[-h,h]$. Set $z=x^2$ and $\Delta=(1+ix)^2+h^2$. Direct expansion gives
$$
 t|\Delta|^2-r|(1-c(x))\Delta|^2
 =(h^2-z)\bigl[1+t+2t^2-t^3+(1+t)z\bigr]\ge0.
$$
Hence $\|w-v\|^2\le t/r=(1-a)/2$. The squared distance from $v$ to the line through $w$ is at most this value, so for the unit vector $\xi=w/\|w\|$ one has $|\langle v,\xi\rangle|^2\ge(1+a)/2$. Orthogonality gives $\langle\xi,T\xi\rangle\le-a<0$. If $X\xi=0$, both terms of the commutator have zero expectation on $\xi$, which would give $\langle\xi,T\xi\rangle=0$. Thus $X\xi\ne0$.

In fact $\|Xw\|^2\ge a^4\|w\|^2$ for every spectrum here. For the unit $\xi=w/\|w\|$, center $G_0=G-\langle\xi,G\xi\rangle I$. The defining equation yields
$$
 a\le-\langle\xi,T\xi\rangle
 =-\operatorname{Re}\langle(I-2iG_0)\xi,X\xi\rangle
 \le\sqrt{1+4\operatorname{Var}_\xi(G)}\,\|X\xi\|
 \le a^{-1}\|X\xi\|.
$$
The last inequality uses $\operatorname{Var}_\xi(G)\le h^2$. Rescaling gives the claimed squared norm.

The proof covers complex phases, unequal endpoint masses, and arbitrary middle occupation throughout the interval. The [off-center witness certificate](off-center-witness.md) extends this result to any position of the third level with arbitrary multiplicities. Four distinct active levels remain open for general ports.

## Every pair on two levels

A diagonal gauge and one global phase make every orthonormal pair on two levels real. On levels `±h`, with `v = (cos t, sin t)` and `u = (−sin t, cos t)`,

```
⟨Xw, (X+aI) Xw⟩ = −2h² [1 + 16h² (sin²t − 1/2)²] cos²(2t) / (1+4h²)².
```

The bracket is at least 1. The form is therefore at most 0 for every gap and every pair. It vanishes when `h = 0`, and when `cos 2t = 0`, which is the balanced opposite-endpoint crossing. Checked by `test_two_level_witness_is_a_square`.

## One off-center level, odd port, at the threshold

At `η = 2√2`, put the levels at `−√2`, `θ`, `√2` with `|θ| ≤ √2`. Give `v` equal endpoint masses and middle weight `q`, and take `u` to be the normalization of `(−1, 0, 1)` after removing its component along `v`. The witness form is exactly

```
⟨Xw, (X + I/3) Xw⟩ = −q P(q, θ²) / (81 ((θ²−1)² + 8)²),
```

where `w = c(G)v` and

```
P = 16q³z⁴ − 79q³z³ + 313q³z² − 636q³z + 720q³
  − 32q²z⁴ + 245q²z³ − 551q²z² + 648q²z + 432q²
  + 20qz⁴ − 140qz³ + 410qz² − 114qz + 684q
  − 4z⁴ + 28z³ − 64z² + 156z + 108,
```

`z = θ²`. The denominator is positive. On `q ∈ [0,1]` and `z ∈ [0,2]`, write `z = 2u` and pass to the Bernstein basis of degree 3 in `q` and degree 4 in `u`. Every coefficient is nonnegative, and the smallest is 0, so `P ≥ 0`. Thus the form is at most 0. It vanishes at `q = 0`, which is the opposite-endpoint pair with the third level unoccupied. Checked by `test_off_center_odd_port_is_nonpositive` against the `3×3` matrix. The [diagonal scaling proof](negative-eigenvalue-floor.md) gives the general negative-eigenvalue floor with a different vector. Both ratio maxima also follow from the [cubic trace proof](small-gap-ratio.md).

## Coherence confined to the endpoints

**Theorem.** Let $0\le h\le\sqrt2$. Suppose $v$ occupies the endpoints $\pm h$ and at most one interior level $hs$, allowing zero mass at either endpoint. If there is an occupied interior level, assume the projections of $u$ and $v$ onto its eigenspace are orthogonal. Then $\phi^\dagger(X+aI)\phi\le0$ for $\phi=Xc(G)v$, with arbitrary endpoint masses, complex ports, and any number of further levels occupied by $u$. This includes every endpoint-supported $v$ and every symbol on the endpoints and one interior level with endpoint-supported $u$.

**Reduction of exterior mass.** This step works for any support of $v$. Let $S$ be the span of its nonzero projections onto the individual eigenspaces of $G$. Choose a level basis respecting $S\oplus S^\perp$ and fix $v$ and $u_S$. Put $w=c(G)v$, $z=Xw$, and $K(x,y)=1/(1+i(x-y))$. Both $w$ and $v$ are supported in $S$. The entry formula for $X$ shows that $z_S$ is fixed and that on the exterior
$$
 z_j=u_j A(x_j),\qquad A(x)=\sum_{k\in S}K(x,x_k)\overline{u_k}w_k .
$$
Write $\mu=\sum_{j\notin S}|u_j|^2\delta_{x_j}$, of fixed total mass $m=1-\|u_S\|^2$. Since $K(x,y)=\langle k_x,k_y\rangle$ for $k_x(\tau)=e^{ix\tau}$ in the exponentially weighted time space, the form equals
$$
 \left\|\sum_{j\in S}\overline{u_j}z_j k_{x_j}+\int A(x)k_x\,d\mu(x)\right\|^2
 -\left\|\sum_{j\in S}\overline{v_j}z_j k_{x_j}\right\|^2
 +a\left(\|z_S\|^2+\int |A(x)|^2\,d\mu(x)\right).
$$
The first term is convex in $\mu$, the second constant and the last affine. For $m>0$, write $\mu$ as the average of $m\delta_x$ with respect to $\mu/m$. Jensen's inequality bounds the form by the largest form with all exterior mass on one axis at one of these levels. If $m=0$, the form already acts on $S$.

**Four coordinates.** For $h>0$, the reduction leaves levels $(-h,h,hs,hz)$ with $-1\le s,z\le1$. On the first three axes the interior component of $u_S$ vanishes by hypothesis. Its endpoint components are orthogonal to those of $v$. A choice of phases and, if needed, simultaneous spectral reflection and conjugation therefore put the unnormalized ports in the form
$$
 v=(k,-1,\sqrt M,0),\qquad u=(1,k,0,\sqrt E),\qquad 0\le k\le1,\quad M,E\ge0.
$$
Each port is normalized separately. An unused endpoint can be padded with a zero coordinate. If the endpoint component of either port vanishes, the symbol follows by continuity. The case $z=s$ permits orthogonal axes within a repeated interior level.

**Integer certificate.** Set $t=(\sqrt{1+4h^2}-1)/2$, $r=1+2t$, and
$$
 D_x=(1+h^2(1+x)^2)(1+h^2(1-x)^2),\qquad D=r^2D_sD_z.
$$
Then $0<t\le1$, $h^2=t(1+t)$ and $a=1/r$. Write $v_0$ for the unnormalized $v$ above and put $n_v=1+k^2+M$, $n_u=1+k^2+E$. Form $Y=Dn_un_vX$, $w_0=r^2D_sc(G)v_0$, $y=Yw_0$. The fourth coordinate of $w_0$ vanishes, and the source entry between the third and fourth coordinates is zero. Thus the denominators involve only endpoint-to-endpoint and endpoint-to-interior gaps. The checker expands
$$
 \frac{-y^\dagger(Y+Dn_un_v I/r)y}{h^2r^6 D_s^3D_z^2}
$$
as an integer polynomial of degree $(14,4,14,8,3,4)$ in $(k,M,t,s,E,z)$. Its sign is opposite to the prescribed form. Substitute
$$
 k=1/(1+b),\quad t=1/(1+d),\quad s=2/(1+j)-1,\quad z=2/(1+\ell)-1
$$
and clear the positive denominators. After multiplication by $(1+M)^2(1+j)^2$, all 344,850 nonzero coefficients are positive. The missing boundaries follow by continuity, and at $h=0$ the form vanishes. This proves the theorem. [Exact checker](../../engine/coherent_bridge/verify_endpoint_coherence_witness.py)

For a general $v$, the convexity argument still leaves one axis per occupied level of $v$ and at most one extra axis for $u$. The polynomial uses the vanishing interior component of $u_S$ and a single interior axis of $v$. The general eigenvalue floor was proved with a different vector. [Pure-state readout](negative-eigenvalue-floor.md)

## Disjoint port supports on arbitrary levels

If $\overline{u_j}v_j=0$ in a level basis, the subspace supported on the nonzero entries of $v$ is invariant under $X$. On it $X=-B$ with $B=\Phi(vv^\dagger)\ge0$. For $w=c(G)v$, Theorem 10 gives $\langle w,Bw\rangle/\|w\|^2\ge a$. In the spectral probability measure of $B$ on $w/\|w\|$, one has
$$
 E[\lambda^3]-E[\lambda]E[\lambda^2]
 =\tfrac12 E[(\lambda-\lambda')^2(\lambda+\lambda')]\ge0
$$
for an independent copy $\lambda'$, since $B\ge0$. Thus $\langle w,B^3w\rangle\ge a\langle w,B^2w\rangle$, which gives the prescribed sign on this class for every $h\le\sqrt2$. [Theorem 10](coactivity-overhead-bound.md)
