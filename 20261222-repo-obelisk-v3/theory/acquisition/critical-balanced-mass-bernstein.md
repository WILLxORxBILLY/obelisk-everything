---
title: All-spacing critical quartic for every equal outer-mass profile
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-schur-domain.md
  - theory/acquisition/critical-collision-gram.md
  - engine/coherent_bridge/verify_critical_mass_bernstein.py
---

# All-spacing critical quartic for every equal outer-mass profile

At $\eta=2\sqrt2$, take zero spare mass and raw negative ratios $(1,b,1)$ with **any $b>0$**. The actual lifted Gram for the saved physical cap is PSD at every ordered spacing in the fixed normalized interval $[-1,1]$. Consequently the sufficient quartic $\mathcal P\le0$ holds for all compatible complex phases at $1/2\le s\le2/3$ in the critical gauge. The negative middle mass $b^2/(2+b^2)$ takes every value in $(0,1)$. The conclusion includes the requested interval $1/10\le b\le2/3$, the projective phase at infinity, and the collision and lower-support limits. The earlier midpoint, anchor and inward certificates retain their scopes.

## Anchor and inward coefficients

Use the nonnegative spectral chart $(A,R,1,C)$ from the [spectral polynomial certificate](critical-schur-domain.md#an-all-spacing-spectral-coefficient-certificate). Let $P(A,R,C;b)$ be the exact raw degree-four phase Gram multiplied by the common positive spectral denominator. The generator retains the physical $F$ and the actual signed cap $\widehat D_3$, and keeps $b$ symbolic. Separate
$$
 P(A,R,C;b)=P(0,R,0;b)+\sum_{a+c>0} A^a R^r C^c M_{a,r,c}(b).
$$
The first term is the full anchored Gram multiplied by its positive denominator. The previously certified anchored matrix is PSD across all masses on this line. The sign of that term is used as a whole.

Every inward coefficient is a $5\times5$ Hermitian polynomial of degree at most 16 in $b$. The checker groups the two exact real and $i\sqrt2$ parts by their spectral monomial, checks Hermitian symmetry coefficientwise, and multiplies by $1944000$ to obtain integer matrix entries. Write $M(b)=\sum_{j=0}^{16}M_j b^j$ for one such coefficient. For rational endpoints $l,u$ and a common positive denominator $d$, set $x=d l$, $y=d u$. The integer control at index $i$ of the transformed polynomial is
$$
 \sum_{j=0}^{16} d^{16-j}M_j
       \sum_t\binom jt\binom{16-j}{i-t}x^{j-t}y^t.
$$
Here the inner sum ranges over indices where both binomial coefficients are defined. These are exactly the coefficients after the substitution $b=(x+yT)/(d(1+T))$ and clearing $d^{16}(1+T)^{16}$. Thus positive controls imply matrix positivity on the entire mass interval, including $T=0$ and the positive endpoint limit $T\to\infty$. This is the unnormalized Bernstein basis. Positive binomial rescalings preserve the sign.

The exact joint expansion has 2788900 real terms and 1682800 imaginary terms. There are 20776 inward monomials, all of total spectral degree at most 48. The checker verified all 353192 Hermitian controls by positive, outward-rounded LDL pivots at 112 bits. Every monomial passed on the unsplit requested interval $[1/10,2/3]$, and in a separate replay on the entire unsplit direct chart $[0,1]$.

For $b\ge1$, set $t=1/b$ and $E(t)=\operatorname{diag}(1,t,t^2,t^3,t^4)$. Apply the same Bernstein test to the reciprocal inward coefficient matrices
$$
 \widetilde M(t)=t^8 E(t) M(1/t) E(t).
$$
The common scalar and the diagonal phase congruence are strictly positive for $t>0$. Entry $i,j$ maps a term of mass degree $m$ to the power $8+i+j-m$. The checker verifies all these powers lie in $[0,16]$. All 353192 controls passed on the unsplit interval $0\le t\le1$, including its polynomial limit at $t=0$. This proves the entire remaining ray of finite positive $b$.

Hence the entire inward sum is PSD for all nonnegative $A,R,C$. If $A+C>0$, at least the $A$ or $C$ coefficient contributes strictly positive energy. At $A=C=0$ use the exact anchor. Spectra where the chart's right adjacent gap vanishes follow from continuity and the collision theorem. These checks establish the actual lower block and Schur sign through the full Gram. They impose no restriction on the complex projective phase.

## Transfer and remaining scope

For $g\ge37/200$, Gram positivity gives $F\le-2\kappa\widehat D_3$ directly, where $\kappa=11/2700$ and $\widehat D_3\ge D\ge0$. The established two-sided transfer then gives $\mathcal P=F_9+\kappa D\le F+2\kappa D\le0$. For lower gauge use the established low-gauge theorem, with the physical sign following from $F\le F_9+\kappa D=\mathcal P$. There were no negative mass controls or physical counterexample candidates. For independent 192-bit physical replays, use the following exact decimal or rational coordinates in the saved `replay` routine. The columns for the forms are rounded for display.

| Raw middle amplitude | Normalized levels | $g/\sqrt V$ | Circle phase | $\mathcal P$ | $F_9$ | Physical $F$ |
| --- | --- | --- | --- | --- | --- | --- |
| $1/4$ | $(-0.96,0.17,0.93)$ | $0.9$ | $-0.4$ | $-0.00714401022$ | $-0.00740572335$ | $-0.00740578424$ |
| $2$ | $(-0.88,0.32,0.97)$ | $0.7$ | $0.46$ | $-0.08436916983$ | $-0.08587042920$ | $-0.08587196200$ |

The common spectral and mass origin is retained throughout. The remaining general three-level zero-spare problem asks for unequal outer masses outside the earlier certificates. The direct lower block and cleared Schur numerator remain the exact target on that complement. The positive-budget and unrestricted-support problems are outside this result.

Replay from the repository root:

```sh
.venv/bin/python engine/coherent_bridge/verify_critical_mass_bernstein.py --max-depth 0 --full-ray
```

Omit `--full-ray` to replay the requested subinterval alone. The checker binds the preceding spectral generator and direct positive-pivot checker by SHA-256. Its source SHA-256 is `3cc20c4c2d87694d2fe4030eb35cd6f6b90642ffc6656c3a09e80e708edf2f2c`. Both full-ray chart replays and the requested interval replay passed without subdivision. No commit or tag was made.
