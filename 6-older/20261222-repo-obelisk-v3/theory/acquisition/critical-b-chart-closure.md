---
title: All middle masses on the critical outer-ratio band
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-joint-mass-rectangle.md
  - theory/acquisition/critical-collision-gram.md
  - engine/coherent_bridge/verify_critical_b_charts.py
---

# All middle masses on the critical outer-ratio band

At $\eta=2\sqrt2$, take zero spare mass and raw negative ratios $(1,b,k)$ on three ordered normalized levels in $[-1,1]$. For **every $b>0$ and $3/4\le k\le1$**, the sufficient quartic satisfies $\mathcal P\le0$ in the critical gauge with overlap $1/2\le s\le2/3$, for every compatible complex phase and finite multiplicity. The original physical form also satisfies $F\le0$. Reflection and conjugation extend this to all $b>0$ for $1\le k\le4/3$. The new proof covers $b\ge1/2$ and combines with the [certified rectangle](critical-joint-mass-rectangle.md) for smaller $b$.

## The direct and reciprocal controls

With the spectral gap chart $(A,R,1,C)$, the exact raw degree-four phase Gram multiplied by its positive spectral denominator is
$$
P(A,R,C;b,k)=P(0,R,0;b,k)+
\sum_{a+c>0}A^a R^r C^c M_{a,r,c}(b,k).
$$
Use the proved anchor as a whole. There are 1176 positive-ingress monomials on each single-ingress face and 18424 mixed monomials. The direct chart uses the unsplit box $b\in[1/2,1]$, $k\in[3/4,1]$. Every mass coefficient matrix has degrees at most $(16,22)$, and the two exact Bernstein transforms act after clearing their common positive denominators.

For $b\ge1$ use $t=1/b$, $E(t)=\operatorname{diag}(1,t,t^2,t^3,t^4)$ and take the coefficients of
$$
t^8 E(t) M_{a,r,c}(1/t,k)E(t).
$$
An entry with phase indices $i,j$ and mass power $b^m$ contributes to $t^{8+i+j-m}$. The exponents are verified to lie in $[0,16]$. The same exponent bound is verified termwise in the separated mixed expansion. The scalar and diagonal congruence are strictly positive for $t>0$. The unsplit reciprocal box is $t\in[0,1]$, $k\in[3/4,1]$. Its controls include the polynomial limit at $t=0$.

Both charts passed all 20825 minus 49 inward monomials, with 391 Hermitian controls per monomial, for **16246832** controls in total. All four face runs used exact integer tensor transforms and outward Hermitian pivots. The two mixed runs reused the source-bound separated spectral/port expansion from the joint rectangle, performed the mass substitution in exact integer arithmetic, and assembled the controls by exact integer matrix products. Every mixed pivot test passed with no tensor subdivisions. This certifies the actual Gram and therefore the actual lower block and cleared Schur numerator in the strict interior with positive ingress. Matrix positivity uses no uniform strictly positive floor at the anchor or the collisions.

At $A=C=0$, retain the actual anchor, including its zero phase at the balanced right collision $b^2+k^2=1$. If the right adjacent gap vanishes, use continuity or the established collision proof. The phase at projective infinity follows by homogeneity. Since all positive finite $b$ are included, reflection sends $(b,k)$ to $(b/k,1/k)$ without restricting the reflected middle mass.

## Physical signs and replay

For $g\ge37/200$, Gram positivity gives $F\le-2\kappa\widehat D_3$ with $\widehat D_3\ge D\ge0$, so the two-sided transfer yields $\mathcal P\le F+2\kappa D\le0$. For smaller gauge, the saved low-gauge theorem and the transfer give $F\le F_9+\kappa D=\mathcal P\le0$. Thus the sign of physical $F$ is established throughout the stated domain. No inward coefficient failed the validation. Two independent 192-bit replays directly checked the forms at the following exact-input symbols, with form values rounded for display.

| Levels | Raw negative ratios | $g/\sqrt V$ | Phase | $\mathcal P$ | $F_9$ | Physical $F$ |
| --- | --- | --- | --- | --- | --- | --- |
| $(-0.95,0.20,0.95)$ | $(1,3/4,4/5)$ | $0.91$ | $-0.46$ | $-0.00529777651$ | $-0.00556354030$ | $-0.00556353204$ |
| $(-0.94,0.11,0.96)$ | $(1,2,7/8)$ | $0.77$ | $0.28$ | $-0.07151584998$ | $-0.07276939381$ | $-0.07276886129$ |

```sh
for chart in direct reciprocal; do
  for part in left right mixed; do
    OPENBLAS_NUM_THREADS=1 .venv/bin/python engine/coherent_bridge/verify_critical_b_charts.py --chart "$chart" --part "$part" --max-depth 0
  done
done
.venv/bin/python engine/coherent_bridge/verify_critical_b_charts.py --part physical
```

The checker has SHA-256 `825f917ecb044b6888a6d652326f17eb2355ef2ceff9d5ec859a4ac4c39f82f5` and verifies the source fingerprints of both joint-rectangle generators and their dependencies. The six full polynomial runs and both physical receipts passed. Prior certificates were preserved. The remaining three-negative-level zero-spare problem is outside this outer-ratio band and the earlier covered sets, or $k<3/4$ in the reflection-reduced chart. Positive spare and unrestricted support are outside this result. No commit or tag was made.
