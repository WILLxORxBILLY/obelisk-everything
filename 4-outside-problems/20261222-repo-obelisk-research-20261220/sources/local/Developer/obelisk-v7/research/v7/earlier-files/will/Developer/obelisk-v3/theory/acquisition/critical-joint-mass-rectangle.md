---
title: Tensor Bernstein certificate for a joint zero-spare mass rectangle
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-balanced-mass-bernstein.md
  - theory/acquisition/critical-unequal-mass-sector.md
  - theory/acquisition/critical-schur-domain.md
  - engine/coherent_bridge/verify_critical_joint_mass.py
  - engine/coherent_bridge/verify_critical_joint_mixed.py
---

# Tensor Bernstein certificate for a joint zero-spare mass rectangle

At $\eta=2\sqrt2$, the zero-spare sufficient quartic $\mathcal P\le0$ holds for every admissible spacing and complex phase at raw negative ratios $(1,b,k)$ in the entire mass rectangle $0<b\le1/2$, $3/4\le k\le1$. The proof establishes PSD of the lifted physical Gram before the overlap cut. In the critical gauge and overlap $1/2\le s\le2/3$, the established two-sided transfer and low-gauge theorem give the sufficient quartic and the physical sign $F\le0$. The scope includes finite multiplicities and the full complex phase circle. Reflection and conjugation also give $1\le k\le4/3$, $0<b\le k/2$. The earlier balanced- and unequal-mass certificates are preserved.

## Exact tensor controls

Use the same degree-four phase Gram $G_{\rm raw}$ and positive spectral denominator $\mathscr D$ as the [direct Schur proof](critical-schur-domain.md). Its exact polynomial $P=\mathscr D G_{\rm raw}$ has spectral variables $(A,R,C)$ in the nonnegative chart with four gaps proportional to $(A,R,1,C)$. Separate the entire proved anchor $P(0,R,0)$, retaining the actual remaining inward coefficients:
$$
 P(A,R,C)=P(0,R,0)+\sum_{a+c>0} A^a R^r C^c M_{a,r,c}(b,k).
$$
The 20776 inward monomials divide into 1176 with $a=0,c>0$, 1176 with $a>0,c=0$, and 18424 with $a,c>0$. Each coefficient matrix has mass degrees at most $(16,22)$ in $(b,k)$. Apply the rational chart
$$
 b=\frac{T}{2(1+T)},\qquad k=\frac{3+4U}{4(1+U)},\qquad T,U\ge0,
$$
and clear the positive factors $[2(1+T)]^{16}[4(1+U)]^{22}$. The corresponding tensor transforms operate on the integer matrices in the basis $1,i\sqrt2$ after the common clearing factor $1944000$. Each mass polynomial has 391 Hermitian controls. Strict positive pivots for all controls establish positivity over the closed mass rectangle, including endpoint limits by the leading controls. The all-spacing certificate uses the proved anchor as a whole, retaining its singular phase on the balanced collision curve $b^2+k^2=1$.

The [joint mass checker](../../engine/coherent_bridge/verify_critical_joint_mass.py) verifies each of the two single-ingress spectral faces independently. It streams every exact power-coefficient array and applies the two integer Bernstein matrices. Both faces passed all 1176 monomials with one mass rectangle per monomial. A separate fixed-spectrum check gives the orthonormal Gram floor $1/10000$ at $(-19/20,1/5,19/20)$ over this same continuous rectangle. It subtracts the physical phase normalization before applying the controls.

## Mixed ingress coefficient calculation

The two-ingress part is evaluated without forming a large seven-variable expansion. Separate the spectral factors, which depend on $(A,R,C)$, from the polynomial port factors in $(b,k,Z,\bar Z)$. In the physical cubic, expand each $w^*X^3w$ and $w^*X^2w$ path. The kernel and overlap factors lie on the spectral side. The two port entries on each edge, the port normalization and the projective lift lie on the mass side. In the signed cap, use four independent formal variables for $h,Y_1,Y_2,Y_3$, the common gap denominator and the three spectral numerators. Expanding the cap in these formal variables and substituting their exact spectral polynomials gives products of the same two kinds. The complex coefficients are kept as real pairs with $J^2=-2$. This is distributivity applied to the saved physical polynomial, including its signed cross term, with no pointwise matrix simplification.

The checker matches the separated polynomial against the existing actual Gram at two exact rational mixed-geometry specializations. After taking the lower Hermitian triangle it has 482 separable terms. For each term, the spectral column lists the integer coefficients at the 18424 mixed monomials. The corresponding mass row lists its exact integer tensor controls, with independent real and $i\sqrt2$ slots. The matrix product of these two arrays gives the actual mixed controls. It retains all numerical cancellations as exact integer operations before any sign test.

For the pivot test, each integer is initially enclosed by truncating it in exact integer arithmetic to at most 51 significant bits and enclosing the truncated tail by one grid step. Both endpoints are represented exactly in binary64 after a common power of two scaling. The interval for $\sqrt2$ has rationally verified endpoint squares. Every real interval operation in the complex Hermitian LDL elimination is rounded outward with adjacent binary64 values. Nonpositive or nonfinite pivot enclosures go to the established independent Arb pivot test. Acceptance requires positive lower endpoints for all five pivots. This validates the actual Hermitian controls, including their off-diagonals and the Schur term. It uses no estimate of the form $\|G-G_0\|$.

The mixed replay completed all 18424 monomials. Together with the two single-ingress faces this verifies 8123416 controls on the unsplit mass rectangle. With $A+C>0$ and positive right adjacent gap, at least the linear $A$ or $C$ term contributes strict positivity to the full Gram. Thus the actual lower block and cleared Schur numerator are positive there. At $A=C=0$ use the exact anchored Gram. The right-gap-zero boundary follows by continuity, or by the established collision certificate, and the mass-zero boundary is covered by the established lower-support results. In particular, the proof retains the genuine collision zero set.

## Independent physical values

Two exact-input 192-bit replays evaluate the physical form separately. The normalized levels, raw negative ratios, $g/\sqrt V$ and phase are given below. The three form values are rounded for display.

| Levels | Raw negative ratios | $g/\sqrt V$ | Phase | $\mathcal P$ | $F_9$ | Physical $F$ |
| --- | --- | --- | --- | --- | --- | --- |
| $(-0.95,0.20,0.95)$ | $(1,9/20,4/5)$ | $0.91$ | $-0.46$ | $-0.00741285121$ | $-0.00765807078$ | $-0.00765814169$ |
| $(-1,0.16,0.91)$ | $(1,1/2,7/8)$ | $0.9$ | $-0.42$ | $-0.00518280157$ | $-0.00544208325$ | $-0.00544211542$ |

The physical sign holds uniformly in the stated domain. Where $g\ge37/200$, the Gram yields $F\le-2\kappa\widehat D_3$ and $\widehat D_3\ge D\ge0$, so $\mathcal P=F_9+\kappa D\le F+2\kappa D\le0$. Below that gauge use the prior low-gauge theorem and $F\le F_9+\kappa D=\mathcal P$. There were no failed inward controls or physical counterexample candidates.

## Replay and remaining scope

```sh
.venv/bin/python engine/coherent_bridge/verify_critical_joint_mass.py --face left --max-depth 0
.venv/bin/python engine/coherent_bridge/verify_critical_joint_mass.py --face right --max-depth 0
OPENBLAS_NUM_THREADS=1 .venv/bin/python engine/coherent_bridge/verify_critical_joint_mixed.py
.venv/bin/python engine/coherent_bridge/verify_critical_joint_mass.py --physical-only
```

The normalized fixed-spectrum floor is replayed by running the first checker without flags. The source fingerprints of the joint mass and mixed checkers are `05b7bedadd3e5924c90974220205ba1a6883ce7af3e02556a572644ee6624a32` and `05d26b721d34e3ee929bf9f415afc9ca9c8d611298e795cf5c3eb4af9175b90c`. Both single-ingress face runs, the complete mixed run and the physical receipts passed. A final-source endpoint slice of the mixed run also passed the rational square-root guard and the source bindings.

The general three-negative-level zero-spare problem remains open outside this rectangle, its reflection, and the earlier certificates. In a reflection-reduced chart with $k\le1$, the remaining mass alternatives are $b>1/2$ or $k<3/4$, with the existing physical and certificate exclusions still applied. Positive-spare and unrestricted support lie outside this result. No commit or tag was made.
