# 31 · How much of the population must be priced together?

[Previous release 30](../matrix30/README.md) · [Offline atlas](atlas/Population.html) · [Static plates](atlas/README.md) · [Checks](Replay.md) · [Pins](sources.tsv) · [Handoff](Handoff.md)

**The unrestricted crossing at $\kappa=7/172$ remains open.** No cheaper admissible iid law was found. This release gives a new exact dual near D, a quantitative exclusion with arbitrary outliers, an arbitrary single-matrix insertion theorem with all original weights free, and a sharp support theorem for the remaining joint adjustment. The same actual configuration can require two sites for one calculation and sixteen for another. The difference is testable.

![The sign orders of two local price certificates on the full common-radius demicube](atlas/238.png)

## Model and established benchmarks

As in [15](../support/mixed/README.md), take a Borel probability on Hermitian four-by-four matrices with at most two strictly positive and two strictly negative eigenvalues, average trace one. On two independent draws let S average the sum of squared product-root moduli minus one quarter the squared sum of moduli, and T average that squared sum. Count all four roots algebraically. Follow the positive-trace reduction. Weight by squared trace on positive traces, normalize the weights and rescale the shapes to trace four. Let $M,Q$ be the means of the four moduli and their squares on a pair of normalized shapes. Then
$$
 C=.86Q-.72M^2,\qquad L(P)=E_{P\otimes P} C,\qquad c_*=47/50.
$$
A price lower bound on these shapes gives a physical bound by multiplying by $(1+4\kappa)/64$ and by the square of the retained trace-square mass, at least one. Physical equality at the sharp positive value requires trace one almost surely. Use truncation for strict witnesses as in [19](../support/rank/README.md).

In the common Clifford star use the normalized shapes $I+\Gamma(v)$, with five anticommuting Hermitian generators. W uses the signed coordinate axes scaled by $\sqrt2$. D uses the sixteen even sign patterns divided by $\sqrt2$. Both uniform laws give $L=.94$ and $S+\kappa T=47/2752$, with $(S,T)=(1/80,9/80)$ and $(5/512,23/128)$ respectively. The earlier [budget proof](../residual/README.md) and [certified higher interval](../advance25/global/README.md) are unchanged. The geometry, price, iid sampling, trace and multiplier are supplied premises.

## What is now proved

| Report | Scope |
|---|---|
| [209](radial/README.md) | Exact minimum orders in the original fractional dual throughout the common-radius D family. The sequence is 12, 11, 10, 8, 7, 1. The proof checks the whole radius continuum, including the cuts. |
| [210](tangent/README.md) | A seven-label cover proves a coercive inequality in normalized Hilbert–Schmidt balls of radius $4\cdot10^{-9}$ around D. It allows arbitrary conditional laws of split matrices and all label probabilities. The uniform edge threshold is strictly above $67/150$. |
| [211](adverse/README.md) | Any reweighted subset of D plus one arbitrary shape, with all masses free. A second result handles a continuum of balanced additions on any common ordered sign plane at unrestricted radii, and angular variants. Equality requires uniform D. |
| [212](profiles/README.md) | Uneven contact coverage has an equilibrium condition with fifteen degrees of freedom. The sharp single-edge infimum on successful fixed seven-label covers is $4541/27275$. Its first-order witness fails at second order. |
| [213](flow/README.md) | The entry allocation dual obtains the exact minimum on the split tube using only two-label quadratic blocks. For common-radius D it needs at most four for the sign, five for the exact minimum. On the twenty actual split sites of 200 the orders are 2 for the sign, 3 for linear surplus and 4 for exact price. |
| [214](tails/README.md) | Every cheaper population must place more than $10^{-21}$ mass outside the union of radius $10^{-9}$ balls around **every** unitary image of D. No per-ball mass hypothesis or remote moment bound is required. |
| [215](fiber/README.md) | Every compact law decomposes into at most sixteen-site laws preserving the same optimal clipped vector against D. Sixteen sites per component are necessary even in the split tube. A rotated W loses exactly $4056/78125$ under a different premature averaging operation. |

## What the global proof still needs

For any external law P define $u_i=(E_P C(D_i,Y)-.315)/10$ and clip it from above at a common level to obtain a vector $v(P)$ of sum one. The exact criterion for every reweighting with D is
$$
 L(P)\ge .315+10\|v(P)\|^2 .
$$
Uniform validity is equivalent to the unrestricted crossing. Report 215 reduces this to copositivity of the cross-price tables of small packets with one common vector v. **The number of packets is unbounded.** Their individual prices alone miss the interactions between independently sampled packets. The sharp obstruction in 215 shows why merely charging a weighted average of locally optimized thresholds can reject an actual minimizer. Neither that false negative nor a low value in the relaxed matrix test of 213 is a cheaper iid population.

![Projection before pooling incurs a sharp loss](atlas/245.png)

The [native comparison control](profiles/Stencil.obl) uses the original dictionary and charged production bank to reproduce a discrete label observation. Eleven block tests recover the geometric label, with two histories still possible. The observation does not determine the continuous orientation, spectrum, weighting or execution history. No physical authentication or additional axiom is used.
