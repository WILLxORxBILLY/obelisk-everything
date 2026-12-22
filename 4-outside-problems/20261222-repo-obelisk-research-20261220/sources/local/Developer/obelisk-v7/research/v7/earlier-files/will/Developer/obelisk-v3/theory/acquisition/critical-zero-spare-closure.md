---
title: The critical three-level zero-spare sufficient quartic
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-b-chart-closure.md
  - theory/acquisition/critical-joint-mass-rectangle.md
  - theory/acquisition/critical-collision-gram.md
  - theory/acquisition/critical-two-negative-levels.md
  - engine/coherent_bridge/verify_critical_low_k_charts.py
---

# The critical three-level zero-spare sufficient quartic

**The complete three-negative-level zero-spare branch at $\eta=2\sqrt2$ satisfies $\mathcal P\le0$ and physical $F\le0$.** The sign holds for arbitrary admissible masses, ordered spacings, compatible complex phases, and finite multiplicities in the stated critical gauge and overlap. The low-$k$ proof below closes the last band left by the earlier certificates.

Use the fixed normalized spectral interval $[-1,1]$ at $\eta=2\sqrt2$, the critical gauge $g=-u^*(G/\sqrt2)v\ge0$, and overlap $1/2\le s\le2/3$. If $v$ occupies three distinct spectral levels and there is zero spare positive mass, both ports lie in the span of the three projections of $v$ onto its occupied eigenspaces. The entrywise kernel has no coupling to orthogonal unused axes, so that reduction is exact for finite multiplicities. Choose phase on each axis so that the negative amplitudes are positive, and write their raw ratios as $(1,b,k)$. The lifted degree-four phase Gram covers every compatible positive port in this span, including the phase at projective infinity.

The reflection and conjugation of the established outer-ratio-band proof send $(b,k)$ to $(b/k,1/k)$ and preserve the critical forms. It therefore suffices to handle $0<k\le1$. The [outer-ratio-band theorem](critical-b-chart-closure.md) covers every $b>0$ for $3/4\le k\le1$. The remaining mass domain is $0\le k\le3/4$ with all positive finite $b$, together with its spectral boundary limits. At vanishing negative masses or coincident negative levels the established lower-support proof applies, including any remaining positive-only axes.

## Low outer-ratio tensor controls

Use the same nonnegative ordered spectral chart $(A,R,1,C)$, divided by the positive sum of its four gap weights. The exact raw phase polynomial has the decomposition
$$
 P(A,R,C;b,k)=P(0,R,0;b,k)+
  \sum_{a+c>0} A^aR^rC^cM_{a,r,c}(b,k).
$$
Use the exact full anchor $P(0,R,0;b,k)$ as a single term. The remaining coefficients have mass degrees at most $(16,22)$. The direct chart uses $0\le b\le1$, $0\le k\le3/4$. For $b\ge1$ put $t=1/b$ and use the polynomial congruence
$$
 t^8 E(t)M_{a,r,c}(1/t,k)E(t),\qquad
 E(t)=\operatorname{diag}(1,t,t^2,t^3,t^4),\qquad 0\le t\le1.
$$
Every nonzero entry coefficient $b^m$ gives $t^{8+i+j-m}$ in position $i,j$, with power in $[0,16]$. This is verified termwise by the pinned two-chart generator. The congruence is reversible at all finite positive $b$. It includes the polynomial limit at $t=0$. The zero-right-gap spectral boundary, which is outside the finite gap chart, follows by continuity and the prior collision refinement.

There are 1176 non-anchor monomials on each single-ingress face and 18424 mixed monomials. Each unsplit mass box requires 391 tensor controls per monomial. The actual integer matrix powers, exact mass transforms and outward interval pivots are the same as in the high-$k$ proof, with only the mass box endpoints changed. The two reciprocal faces passed at 1176 leaves each. The two direct faces passed in 1178 and 1179 leaves, respectively, after exact mass subdivision.

The discarded unsplit direct controls at index $(13,18)$ for $CR^{47}$ and $AR^{47}$ are genuinely indefinite. After scaling each matrix by its largest absolute diagonal enclosure, the respective determinants are enclosed near $-1.09366844\cdot10^{-6}$ and $-2.40614688\cdot10^{-6}$. The signed verification reconstructs these controls with the independent separated spectral polynomial. The subdivision certificate proves positivity of the underlying coefficient matrices on the actual mass rectangle. These are failures of the unsplit controls.

The direct and reciprocal mixed runs each passed all 18424 monomials without subdivision. They assemble integer tensor controls from the pinned separated spectral and mass factors, then verify Hermitian pivots with the same outward binary64 or Arb tests as the earlier joint proof. The total accepted mass leaves across all six runs are 41557, giving 16248787 accepted tensor controls. Each covers its associated mass rectangle or subdivision cell. Thus every inward coefficient is PSD across the two low-$k$ charts. Summing against nonnegative spectral monomials and restoring the exact anchor proves PSD for the full phase Gram. Where the finite spectral chart has positive ingress, at least the linear $A$ or $C$ coefficient contributes strict positivity. The lower block and cleared Schur numerator there are consequently positive. The anchor and spectral collision limits retain their exact zeros. Reflection and the earlier high-$k$ theorem now cover every positive outer ratio.

For $g\ge37/200$ the actual Gram bound gives $F\le-2\kappa\widehat D_3$ with $\widehat D_3\ge D\ge0$. The two-sided transfer gives $\mathcal P=F_9+\kappa D\le F+2\kappa D\le0$. Below that gauge the saved low-gauge theorem gives $\mathcal P\le0$, and the same transfer gives $F\le F_9+\kappa D=\mathcal P$. This proves the physical sign throughout the theorem's overlap domain.

## Independent physical and equality receipts

The exact-input physical evaluations use the original kernel as well as the nine-filter kernel. At 192 bits the following two replays certify all three signs independently. The displayed form values are rounded.

| Levels | Raw ratios | $g/\sqrt V$ | Phase | $\mathcal P$ | $F_9$ | Physical $F$ |
| --- | --- | --- | --- | --- | --- | --- |
| $(-0.96,0.19,0.93)$ | $(1,3/4,3/5)$ | $0.89$ | $-0.46$ | $-0.01127950912$ | $-0.01168078475$ | $-0.01168083339$ |
| $(-0.94,0.11,0.96)$ | $(1,2,1/2)$ | $0.77$ | $0.28$ | $-0.08395792689$ | $-0.08526027376$ | $-0.08525980414$ |

At the low-$k$ collision $(y_1,y_2,y_3)=(-1,1,1)$ with $b=4/5$, $k=3/5$, the positive port proportional to $(1,-b,-k)$ gives the balanced critical two-level symbol. The exact field calculation gives $Xw=-w/3$, while both occupied energies are filter nodes and $D=0$. Thus $\mathcal P=F_9=F=0$. The same checker verifies that the actual raw Gram annihilates the phase monomials $(1,Z,Z^2,Z^3,Z^4)$ at $Z=-2/3$. This retains the collision zero directly in the lifted matrix.

## Replay and scope

```sh
for part in left right; do
  .venv/bin/python engine/coherent_bridge/verify_critical_low_k_charts.py --chart direct --part "$part" --max-depth 10
  .venv/bin/python engine/coherent_bridge/verify_critical_low_k_charts.py --chart reciprocal --part "$part" --max-depth 0
done
for chart in direct reciprocal; do
  OPENBLAS_NUM_THREADS=1 .venv/bin/python engine/coherent_bridge/verify_critical_low_k_charts.py --chart "$chart" --part mixed --max-depth 0
done
.venv/bin/python engine/coherent_bridge/verify_critical_low_k_charts.py --part coarse-faces
.venv/bin/python engine/coherent_bridge/verify_critical_low_k_charts.py --part physical
```

All six polynomial runs, both indefinite-control receipts, and the physical and equality checks passed. The new checker has SHA-256 `5376066c1b79edf6a16b73561ee4f72487d8cd7ef932fc25c0c5a4dfccade6ed`. It binds the prior direct-reciprocal, mixed-polynomial and source generators by hash. No commits or tags were created.

This closes the zero-spare endpoint $C(1)$ of the [three-level budget problem](critical-three-budget.md). The remaining three-negative-level problem requires the surviving **positive-spare** budget minima. Unrestricted negative support and the extension of the prescribed witness to smaller diameters lie outside this theorem. The established floor and ratio results retain their prior scopes.
