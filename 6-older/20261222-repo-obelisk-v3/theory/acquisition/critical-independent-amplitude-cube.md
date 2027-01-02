---
title: The Four-Level Pullback on the Independent Amplitude Cube at the Critical Diameter
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/certificates/independent_amplitudes/verify_reversed.py
  - theory/acquisition/critical-independent-pullback.md
  - theory/acquisition/prescribed-witness-spectrum.md
---

# Independent endpoint and interior amplitudes

**Theorem.** Let $G=\sqrt2\,\mathrm{diag}(-1,s,r,1)$ with $|s|\le r\le1$. Normalize $v\propto(1,\sigma,\tau,\kappa)$, where $(\sigma,\tau,\kappa)\in[0,1]^3$. For every complex unit $u\perp v$, define $X+i[G,X]=uu^*-vv^*$ and $\phi=Xc(G)v$, with $c(x)=(2+ix)/((1+ix)^2+2)$. Then
$$
 F=\phi^*(X+I/3)\phi\le0.
$$
Unitary changes of basis within the eigenspaces of $G$ absorb the phases of $v$. For distinct levels the same result holds in arbitrary finite multiplicities when the projections of $v$ have the stated norm ratios.

**Reversed amplitudes.** The case $\sigma\le\tau$ is proved in the [independent interior amplitude certificate](critical-independent-pullback.md). For $\tau\le\sigma$ put $T=\sigma$, $\tau=bT$, $D=1-\kappa$, and $s=\pm rQ$, where $b,Q\in[0,1]$. Keep both ports fixed and move the third level to $+1$ in normalized units to obtain $F_1\le0$. Use the same exterior-mass reduction, complex port coordinates, and translation by $-i(\sigma,\tau)/\sqrt2$ in the zero-exterior block. For the three positive powers of the exterior mass $E$, a term $b^iT^{i+j}$ in the earlier parametrization becomes $b^jT^{i+j}$ in this one. The twelve resulting coefficient matrices certify the corresponding terms of $r^{12}F_1-F$ on the entire box. [Merged-face expansion](critical-independent-pullback.md)

**The zero-exterior block.** Generate the order-ten matrix using the physical amplitudes $(T,bT)$ and signed spacing $s/r$. In addition to $1-r$, each cleared path difference is divisible by
$$
 C(s)=\bigl(1+2(s+1)^2\bigr)^2\bigl(1+2(s-1)^2\bigr)^4>0.
$$
The generator checks the division over the rationals. The table shows the substitutions for $(r,T,D)$ and the divisor for the constant monomial's row and column. All chart variables range over $[0,1]$.

| Region | $(r,T,D)$ | Divisor |
|---|---|---|
| $r\le T,\ D\le T^2$ | $(UV,U,U^2W)$ | $U^2$ |
| $\max(r^2,T^2)\le D$ | $(UV,UW,U^2)$ | $U^2$ |
| $T\le r,\ Tr\le D\le r^2$ | $(U,UVW,U^2V)$ | $U^2V$ |
| $T\le r,\ D\le Tr$ | $(U,UV,U^2VW)$ | $U^2VL$ |

In the last row $L=\max(Q,b,V,W)$. Choose each of the four variables in turn as the maximum, and write each other variable as $L$ times an independent ratio. This extra factor accounts for the vanishing at $Q=b=V=W=0$. The checker verifies every exponent after division. The diagonal congruences preserve the sign in the chart interiors, and the original physical form is continuous on their boundaries.

In each of these seven charts $|s|$ is a product of at most three unit-interval coordinates. When every factor is at least $31/32$, $|s|\ge(31/32)^3>\sqrt3/2$ and $r\ge|s|$. Both interior levels then satisfy $2(2-x^2)\le1$ in physical units, so the spectral criterion gives $F\le0$ directly. On the complement, take the first factor at most $31/32$ in a fixed order. These boxes cover the complement, including the dividing faces. [Spectral criterion](prescribed-witness-spectrum.md#range-in-the-diameter-and-negative-port-measure)

Across the 38 boxes for the two signs of $s$, every Bernstein matrix of the divided zero-exterior block on the accepted subdivisions has a positive-definite lower bound after accounting for arithmetic error. Nonnegative Bernstein weights and $E\ge0$ give $F\le r^{12}F_1\le0$ on these boxes for each concentrated exterior placement. At $r=1$ the two forms coincide. Convexity in the exterior mass gives the stated result for arbitrary complex ports. [Bernstein verifier](../../engine/coherent_bridge/certificates/independent_amplitudes/verify_reversed.py) · [Arithmetic bounds](../../engine/coherent_bridge/certificates/independent_amplitudes/enclosure.cpp)

Run the extension and its twenty exact direct matrix checks from the repository root.

```sh
.venv/bin/python engine/coherent_bridge/certificates/independent_amplitudes/verify_reversed.py --work-dir /tmp/obelisk-independent-amplitudes
.venv/bin/python engine/coherent_bridge/certificates/independent_amplitudes/check_matrix.py --sigma-larger
```
