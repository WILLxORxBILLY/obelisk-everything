---
title: Independent Interior Amplitude at the Critical Diameter
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/certificates/independent_amplitudes/verify.py
  - theory/acquisition/off-center-witness.md
---

# Independent interior amplitude at the critical diameter

**Theorem.** Let $G=\sqrt2\,\mathrm{diag}(-1,s,r,1)$ with $|s|\le r\le1$, and let $v\propto(1,\sigma,\tau,\kappa)$ with $0\le\sigma\le\tau\le1$ and $0\le\kappa\le1$. Normalize $v$ and take any complex unit $u\perp v$. For $X+i[G,X]=uu^*-vv^*$ and $c(x)=(2+ix)/((1+ix)^2+2)$, the prescribed pullback satisfies
$$
 F=(Xc(G)v)^*(X+I/3)(Xc(G)v)\le0 .
$$
At distinct levels the same statement holds for arbitrary finite multiplicities when the four projection norms of $v$ have these ratios.

**Merged endpoint.** Let $F_1$ keep both ports fixed and move level $r$ to $+1$ in normalized units. Then $F_1\le0$ by the off-center three-level theorem. The exterior-mass reduction bounds $F$ by its largest value when all of the part of $u$ perpendicular to the four axes of $v$ is placed at one level. For each of the four placements we prove $F\le r^{12}F_1$. [Three-level theorem](off-center-witness.md) · [Exterior-mass reduction](three-level-witness.md#coherence-confined-to-the-endpoints)

Write $s=r(2q-1)$, $\sigma=b\tau$, $D=1-\kappa$. On the concentrated exterior axis the unnormalized ports are
$$
 v_0=(1,b\tau,\tau,1-D,0),\quad
 u_0=(-b\tau z-\tau y-1+D,z,y,1,\sqrt E),\qquad z,y\in\mathbb C,\ E\ge0.
$$
Orthogonality fixes the first component. Normalize the ports separately. This chart covers a dense set after a choice of phases. For the merged form the exterior axis follows its own level.

Expand $\|u_0\|^6\|v_0\|^8 F$ along the directed paths of $X^3+X^2/3$. Let $K_p,K_{1,p}$ be the kernel and overlap weights of path $p$ after clearing the respective positive common denominators, and $A,A_1$ their all-left cubic path weights. Before clearing, that path has weight $|c(-\sqrt2)|^2=2/3$ in both forms. Thus the signed path weight
$$
 (r^{12} A K_{1,p}-A_1 K_p)/(1-r)
$$
represents the desired difference up to a common positive factor for $r<1$. The division is exact. Collect each power $E^e$ into a Hermitian matrix on monomials $z^i y^j$ with $i+j\le3-e$. The four orders are $10,6,3,1$. For $e=0$ translate $(z,y)$ by $-i\tau(b,1)/\sqrt2$. [Exact polynomial construction](../../engine/coherent_bridge/certificates/independent_amplitudes/generate.py)

**Bernstein certificate.** In each row below $U,V,W$ vary independently over $[0,1]$. For $e=0$, divide the constant monomial's row and column by the indicated factor. The resulting entries have nonnegative powers. This is a diagonal congruence in the interior of each box.

| Region | $(r,\tau,D)$ | Factor |
|---|---|---|
| $r\le\tau,\ D\le\tau^2$ | $(UV,U,U^2W)$ | $U^2$ |
| $\max(r^2,\tau^2)\le D$ | $(UV,UW,U^2)$ | $U^2$ |
| $\tau\le r,\ D\le\tau r$ | $(U,UV,U^2VW)$ | $U^2V$ |
| $\tau\le r,\ \tau r\le D\le r^2$ | $(U,UVW,U^2V)$ | $U^2V$ |

These boxes cover the full $(r,\tau,D)$ cube. The other two variables $q,b$ range over $[0,1]$ in every row. The checker converts all five axes to Bernstein form, subdividing dyadic intervals as needed. For $e=0$ it verifies the order-ten matrix on all four charts. For each positive power of $E$ it verifies all four exterior placements in the original cube coordinates $(r,\tau,D)$ with the same two variables $q,b$. Each accepted coefficient matrix has a positive-definite Hermitian lower bound after charging entrywise arithmetic errors. Nonnegative Bernstein weights and $E^e\ge0$ give $F\le r^{12}F_1$ for each concentrated placement. Continuity covers $r=1$, zero amplitudes, vanishing chart factors, and ports with zero fourth component. [Bernstein verifier](../../engine/coherent_bridge/certificates/independent_amplitudes/verify.py) · [Arithmetic bounds](../../engine/coherent_bridge/certificates/independent_amplitudes/enclosure.cpp)

To reproduce all 16 matrix-polynomial sign checks, run the following from the repository root with a C++17 compiler available. The verifier generates the rational coefficients in the scratch directory and checks their integer encodings. The second command compares the polynomial with direct matrix arithmetic at five rational parameter triples and all four exterior placements.

```sh
.venv/bin/python engine/coherent_bridge/certificates/independent_amplitudes/verify.py --work-dir /tmp/obelisk-independent-amplitudes
.venv/bin/python engine/coherent_bridge/certificates/independent_amplitudes/check_matrix.py
```
