---
title: The Four-Level Pullback at Every Ordered Spacing at the Critical Diameter
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/certificates/independent_amplitudes/verify_left.py
  - theory/acquisition/critical-independent-amplitude-cube.md
---

# The amplitude cube at every ordered spacing

**Theorem.** Let $G=\sqrt2\,\mathrm{diag}(-1,s,r,1)$ with $-1\le s\le r\le1$. Normalize $v\propto(1,\sigma,\tau,\kappa)$ for independent $(\sigma,\tau,\kappa)\in[0,1]^3$. For every complex unit $u\perp v$ let $X+i[G,X]=uu^*-vv^*$ and $\phi=Xc(G)v$, with $c(x)=(2+ix)/((1+ix)^2+2)$. Then $F=\phi^*(X+I/3)\phi\le0$. Phases of $v$ can be absorbed into the eigenspace bases. At distinct levels the same assertion holds for arbitrary finite multiplicities when the projection norms have the stated ratios.

**Left endpoint comparison.** The existing amplitude-cube certificate covers $s+r\ge0$. For $s+r<0$, put $R=-s$ and $x=r=Rq$, so $0<R\le1$ and $|q|\le1$. Exchange the two interior axes. In this order the levels are $(-1,x,-R,1)$ in units of $\sqrt2$, and the unnormalized negative port is $(1,A,B,\kappa)$ with $A=\tau$, $B=\sigma$. Move $-R$ to $-1$ with both ports fixed. The resulting three-level form $F_L$ satisfies $F_L\le0$. [Earlier half of the spacing triangle](critical-independent-amplitude-cube.md) · [Three-level theorem](off-center-witness.md)

As in the earlier certificate, convexity reduces exterior mass $E$ to one axis at any of the four levels. That axis follows its level in the comparison. Set $D=1-\kappa$ and use the unnormalized positive port $(-Az-By-\kappa,z,y,1,\sqrt E)$, $z,y\in\mathbb C$. The generator expands $R^{12}F_L-F$ with the positive normalization and path-denominator factors of the [merged-face expansion](critical-independent-pullback.md). It divides each signed path numerator exactly by
$$
 (1-R)\bigl(1+2(x-1)^2\bigr)^2\bigl(1+2(x+1)^2\bigr)^4 .
$$
This factor is positive for $R<1$. At $R=1$ the physical forms coincide.

**Certificate.** The coefficients of $E^0,E^1,E^2,E^3$ have Hermitian matrix orders $10,6,3,1$. For $e>0$ the verifier keeps $A,B$ independent. It checks each of the four exterior placements over both signs of $q$. For $e=0$ it translates $(z,y)$ by $-i(A,B)/\sqrt2$. With $T=\max(A,B)$ and $b=\min(A,B)/T$, it uses the [four charts](critical-independent-pullback.md) when $B\ge A$ and the [seven charts](critical-independent-amplitude-cube.md) when $A\ge B$. The constant row and column are divided by their chart factors after substitution. Every remaining exponent is checked.

In each chart $|x|$ is a product of two or three unit-interval coordinates. For two factors the cutoffs are $(15/16,15/16)$, and for three they are $(31/32,31/32,119/128)$. When all factors exceed their cutoffs, $|x|>\sqrt3/2$ and $R\ge |x|$, so the spectral criterion gives $F\le0$. The remaining boxes are indexed by the first factor at or below its cutoff. Across both signs of $q$ the verifier checks the zero-exterior block on all 58 boxes. Positive-definite lower bounds on the subdivided Bernstein matrices, nonnegative basis weights, and $E\ge0$ give $F\le R^{12}F_L\le0$ there for each exterior placement. Exterior-mass convexity and continuity cover general ports, vanishing amplitudes, and level collisions. [Spectral criterion](prescribed-witness-spectrum.md#range-in-the-diameter-and-negative-port-measure) · [Bernstein verifier](../../engine/coherent_bridge/certificates/independent_amplitudes/verify_left.py)

From the repository root, the first command regenerates and checks the polynomial certificate. The second compares it with direct matrix arithmetic in increasing level order at five parameter choices and all four exterior placements.

```sh
.venv/bin/python engine/coherent_bridge/certificates/independent_amplitudes/verify_left.py --work-dir /tmp/obelisk-independent-amplitudes
.venv/bin/python engine/coherent_bridge/certificates/independent_amplitudes/check_matrix.py --left-face
```
