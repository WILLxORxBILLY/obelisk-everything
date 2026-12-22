---
title: The Prescribed Witness on Four Equispaced Levels and Nearby Spectra
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/verify_four_level_witness.py
  - theory/acquisition/off-center-witness.md
  - theory/acquisition/prescribed-witness-spectrum.md
---

# The prescribed witness on four equispaced levels and nearby spectra

**Theorem.** There is an $\varepsilon>0$ independent of the finite dimension, the ports and the diameter with the following property. Let $0<h\le\sqrt2$. In addition to the endpoints $\pm h$, allow any finite number of levels in
$$
 h[-1/3-\varepsilon,-1/3+\varepsilon]\ \cup\
 h[1/3-\varepsilon,1/3+\varepsilon].
$$
For every orthonormal complex pair $u,v$ and arbitrary multiplicities, set $X+i[G,X]=uu^*-vv^*$, $a=(1+4h^2)^{-1/2}$, $w=c(G)v$, and $F=(Xw)^*(X+aI)Xw$. Then $F\le0$. Dividing $w$ by its norm gives the prescribed normalized witness. At $h=0$ the result follows from $Xw=-v$.

The proof first treats the exact four-level grid, including a uniform estimate in the total port mass on its two inner levels. The estimate allows those levels to split into arbitrarily many levels. No numerical choice of band width is needed for the existence assertion.

## Exact certificate on the grid

Use $s=\sqrt2\tan(\frac12\arctan(2h))$. Put $L=2-s^2$, $R=2+s^2$. Then $h=\sqrt2\,s/L$, $a=L/R$, $0<s\le1$. For $s\le3/4$ one has $h^2(1+1/a)/2\le1$, so the [spectral criterion](prescribed-witness-spectrum.md) applies to every spectrum. In what follows $3/4\le s\le1$.

Choose at each level a unit axis in the direction of the projection of $v$, with any axis when that projection vanishes. Choose a largest projection as pivot, reflecting the spectrum and conjugating the ports together when necessary. The ordered level coordinates $m$, with $x=hm/3$, are $(-3,-1,1,3)$ for an endpoint pivot and $(-1,-3,1,3)$ for an interior pivot. Write the unnormalized port as $v_0=(1,b,c,k)$ with $0\le b,c,k\le1$. Set $k=1-d$ in the endpoint chart and $k=d$ in the interior chart. Thus $(b,c,d)$ ranges over the closed unit cube.

The part of $u$ on the four axes has the form
$$
 (-b z_1-c z_2-kz_0,\ z_1,\ z_2,\ z_0),\qquad z_0,z_1,z_2\in\mathbb C.
$$
The [convexity in the exterior mass](three-level-witness.md#coherence-confined-to-the-endpoints) bounds $F$ by a convex combination of values with the entire remaining squared mass $E$ on one extra axis. Its four possible placements are all checked. Use weights $(1,1,1,1,E)$ and fifth port coordinates $u_5=1$, $v_5=0$. Write $n_u,n_v$ for the squared weighted norms of the unnormalized ports. Thus $n_v=1+b^2+c^2+k^2$. One may take $n_u=1$.

Let $A=9L^2+8s^2$, $B=9L^2+32s^2$, $D=R^2AB$. Form
$$
 Y=Dn_un_v X,\qquad w_0=RAB\,c(G)v_0,\qquad y=Yw_0 .
$$
The source polynomial is $-y^*(Y+aDn_un_v I)y$, with the weighted inner product. Its sign is the opposite of that of $F$. The entries are polynomials over $\mathbb Z[i\sqrt2]$ after the indicated scalings. They follow by rationalizing $1/(1+i(x-x'))$ and $c(x)=((1+1/a)/2+ix)/((1+ix)^2+h^2)$. The checker removes common positive scalar factors from the two coefficient polynomials by exact division.

Treat $z_j,\bar z_j$ as formal variables. The source decomposes as
$$
 \sum_{e=0}^3 E^e\,M_{3-e}(z)^*H_e(b,c,d,s)M_{3-e}(z),
$$
where $M_j$ lists all monomials of total degree $j$ in the three complex variables, starting with $z_0^j$. The Hermitian matrices have orders $10,6,3,1$. Their entries are uniquely read off from the powers of the six formal variables. The checker verifies that every term is accounted for and that each matrix is Hermitian.

1. Substitute $s=(3+4t)/(4+4t)$ for $t\ge0$ and clear the common positive denominator of degree 32. This produces 33 coefficient layers. The value $s=1$ is given by the leading layer.
2. For $H_0$ on the endpoint chart, let $\rho=\max(b,c,d)$. On each of the three choices of maximizing coordinate write the other two as $\rho$ times unit-interval variables. Divide row zero and column zero of the matrix by $\rho$, checking divisibility coefficient by coefficient. In the original quadratic form this multiplies the first entry of $M_3$ by $\rho$. The divided entries extend polynomially to $\rho=0$. On the charts maximized by $b$ or $c$, split $\rho$ at $1/2$.
3. Expand every resulting matrix in the tensor Bernstein basis on its three-dimensional cube. In one variable of degree $n$, a power coefficient $a_j$ contributes $\binom{k}{j}a_j/\binom{n}{j}$ to Bernstein coefficient $k\ge j$. The checker performs these transforms, the half-interval splits and fraction-free elimination with integers. Every Bernstein coefficient matrix has strictly positive leading principal minors. Since the Bernstein weights are nonnegative and sum to one, the transformed matrices are positive definite everywhere on their closed cubes.

The block at $E^0$ is the same at every exterior placement, as the checker verifies before reusing it. Overall there are 54,306 coefficient matrices per diameter layer and 1,792,098 in total. This certifies $F\le0$ on the four-level grid. A [separate spacing checker](four-level-witness-spacing.md) tests an explicit mass margin at rational grids using integer enclosures. The checker can be run with `.venv/bin/python engine/coherent_bridge/verify_four_level_witness.py`. [Exact certificate](../../engine/coherent_bridge/verify_four_level_witness.py)

## A uniform bound for the mass on the interior levels

Let $P$ be the projection onto the two inner eigenspaces and let $m=\|Pu\|^2+\|Pv\|^2$ for unit ports. On the grid there is a constant $\gamma>0$, uniform in $s\in[3/4,1]$, such that
$$
 -F\ge\gamma m .
$$
To see this, first concentrate the exterior mass on a single axis. The divided matrices in the certificate have a uniform positive lower eigenvalue bound by compactness, including at $s=1$. Equivalently, divide the diameter expansion by $(1+t)^{32}$ to write it as a positive combination of the layers, with the weights bounded below in sum on the compactified interval. The scalar factors removed from the source are bounded above and below by positive constants there. The same holds for the conversion between that source and $-F$, since $n_u=1$ and $1\le n_v\le4$.

On the interior pivot chart the sum of positive quadratic forms can vanish only if $z_0=z_1=z_2=E=0$, which contradicts $n_u=1$. By compactness it bounds a positive constant and $m\le2$. On the endpoint pivot chart the certificate bounds $-F$ below by a positive constant times
$$
 \rho^2|z_0|^6+
 \sum_{\nu\ne (3,0,0),\ |\nu|=3}|z^\nu|^2+
 \sum_{e=1}^3 E^e\|M_{3-e}(z)\|^2 .
$$
Its only zeros at $n_u=1$ have $\rho=E=z_1=z_2=0$ and $|z_0|=1/\sqrt2$. Near these zeros the displayed expression bounds a positive constant times $\rho^2+|z_1|^2+|z_2|^2+E$ by using the monomials $z_0^2z_1,z_0^2z_2$ and $E|z_0|^4$. The latter sum bounds $m$ up to a constant, since $b,c\le\rho$. Away from the zeros compactness gives the bound. Finally $m$ is affine in the exterior mass measure for fixed $v$ and fixed projection of $u$ onto the four axes. Applying the same convex combination as in the proof on the grid preserves $-F\ge\gamma m$.

## Splitting both inner levels

For a symbol in the two bands, replace every inner level by its band center to obtain $G_0$ in the same eigenbasis. Use $P$ for the projection onto all band coordinates. There is a constant $C$ independent of dimension such that
$$
 |F(G)-F(G_0)|\le C\varepsilon m .
$$
Indeed, expand $w^*X^j w$, $j=2,3$, as a sum over index paths $(i_0,\dots,i_j)$ by inserting the entry formula for $X$. At each vertex there is a product of two port coordinates, possibly conjugated, one from each incident factor (the exterior factors in the product are the two copies of $w$). The sum of the absolute values of each such vertex product is at most one by Cauchy–Schwarz. On inner indices only, that sum is at most $m$. The remaining scalar factor is a product of $j$ kernels and two overlap functions. Its derivatives in all level variables are bounded on the compact domain $0\le h\le\sqrt2$, $|x|\le h$, because both kernels and overlaps have nonzero denominators there. Under the replacement by band centers this factor changes by at most a constant times $\varepsilon$, and it changes only on paths having an inner vertex. Sum over the choice of such a vertex, apply the restricted bound there and the bound one at each other vertex. There are at most $j+1$ choices and $2^j$ port terms. This proves the uniform estimate.

Take $0<\varepsilon<\min(1/3,\gamma/(2C))$. The two estimates imply $F(G)\le-\gamma m/2$ throughout the bands for $s\ge3/4$. The small-diameter spectral criterion supplies the rest of the stated range. The same estimate allows interior levels anywhere if their **port-weighted mean displacement** is small. Assign each interior index $i$ to a nearest grid center and put $d_i=\min(|x_i/h-1/3|,|x_i/h+1/3|)$; put $d_i=0$ on the endpoints. In the preceding product estimate, the change of the scalar factor is bounded by a constant times the sum of the $d_i$ over its vertices. At the vertex carrying $d_i$ use $2|p_i q_i|\le |p_i|^2+|q_i|^2$ for the two port factors. Consequently there is a dimension-independent $C'$ with
$$
 |F(G)-F(G_0)|\le C'\sum_i d_i (|u_i|^2+|v_i|^2).
$$
In particular $F(G)\le0$ whenever that sum is at most $\gamma m/C'$. This includes symbols with a small fraction of their interior port mass at arbitrarily placed levels. The unrestricted spacing problem remains open.
