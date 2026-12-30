# 08 · Across the demicube

[Offline atlas](atlas/Across.html) · [Reproduction](Replay.md) · [Verification log](verification.log) · [Previous bundle](../triple/README.md) · [Starting snapshot](https://github.com/WILLxORxBILLY/obelisk-everything/commit/c6a680604b45f88b342888fd3e9cf9e1a95c113c)

**The crossing holds in a uniform neighborhood of both previously solved spectral ranges, even with split spectra and arbitrary correlations.** The proof gives existence of a width. A separate explicit two-sided interval uses one measurable cubic moment. The unrestricted problem at $\kappa=7/172$ remains open. No strictly cheaper admissible law has been found.

## 1. What a cheaper law would have to do

Scale the positive-trace part by squared trace and normalize it as in [Report 15](../support/mixed/README.md). Write $\mu$ for that probability on trace-four shapes X. The supplied price is $L=64(S+\kappa T)/(1+4\kappa)$ on the corresponding trace-one matrices. For a lower bound on the original physical price multiply by the square of the total squared-positive-trace mass. For mean trace one this factor is at least one. All variational comparisons sample independently from one law.

| Realized reference | S | T | $S+(7/172)T$ | L |
|---|---:|---:|---:|---:|
| W, ten words | $1/80$ | $9/80$ | $47/2752$ | $47/50$ |
| D, sixteen signs | $5/512$ | $23/128$ | $47/2752$ | $47/50$ |

The [global budget proof](../residual/README.md) still gives $S+T/8\ge17/640$ and the unique optimum W for $T\le9/80$. D lies outside that budget. The lower multiplier endpoint is a separate question. The current [inner and outer bounds](../structure/README.md) remain in force. Geometry, the supplied objective, and the selection experiment play distinct roles.

For group spectra $1+R\pm p,1-R\pm q$, set $e=\max(p,q)$. [Report 48](isolation/README.md) proves that some fixed $\epsilon>0$ works simultaneously for
$$
 I_-=[\sqrt2,\sqrt{5/2}],\quad I_+=[\sqrt{5/2},\infty),\qquad
 b_I=\mathbb E_\mu\min\{1,\operatorname{dist}(R,I)^2+(p^2+q^2)/2\}.
$$
A new law tying or beating the target, outside the common unitary copies of W and D, requires **both** $b_{I_-}>\epsilon$ and $b_{I_+}>\epsilon$. Arbitrarily rare outliers cannot achieve this, however large they get. Within either neighborhood the excess controls the fourth power of the quadratic transport distance to W or D. A change in just two atom weights proves the exponent sharp. The width and prefactor are not evaluated numerically.

![Weight transfer and physical budget](atlas/55-sharpness.png)

## 2. What the third draw buys

[Report 44](stability/README.md) extends the sharp five-point cap to arbitrary mixed spectra. Fourteen almost full caps with two opposite anchors omitted force every point of D in the limit. The proof uses incidence counts, a rank-nine matrix on ten remaining columns, and the unit norms to remove its last free direction. A six-coordinate vector test also detects a mixed law for which every scalar test admits the same fictitious lower price. [Report 48](isolation/README.md) extends the stability conclusion to approximate stationarity in mean absolute error.

![Fourteen caps](atlas/51-completion.png)

[Report 47](wide/README.md) proves a different inequality on the full support. Charge each leaf by its positive interaction with an independent third point, then compare both orders of the original pair. The resulting cap inequality is exact at W and D. A polynomial comparison on the whole two-sided box leaves just one indefinite radial term.

In this test $a=R^2$, $A=\mathbb E_\mu a$, $d\nu=a\,d\mu/A$, $x=.8-2/a$. For projected planes with cosine m and wedge norm d let
$$
 V=\mathbb E_\nu x^2,\qquad B_3=\mathbb E_{\nu^2}xx'(m^3+md^2-3m/7).
$$
For every law on $[1250135003645/518107029458,1250135003645/482108973458]$ in a, approximately $[2.413,2.593]$, the following bound holds.
$$
 L\ge .94+\frac{9A^2}{25}(V/50-26B_3)-70664\mathbb E_\mu e^2 .
$$
Thus a cheaper balanced law there needs $B_3>V/1300$. The norm uses the [corrected harmonic lift](../support/codes/README.md), including the wedge contribution. The [ledger](wide/ledger.csv) and [split reserve](wide/transfer.log) use 49,606 rational Bernstein signs. [Independent interpolation](wide/replay.py) reproduced all 118 arrays and their scaled minima.

![Angular comparison](atlas/48-mixed-band.png)

This criterion has a verified blind spot. Uniform sign rows in $\nu$ marked by a single sign times a small amplitude give $B_3/V=16/875$. They fail the sufficient test while their actual price increases. They are arbitrarily close to D, where the existential theorem applies. A next step is to bound the missing contribution from the positive hinge on adjacent rows for general planes. Treating small $B_3$ as an identity would exclude actual nearby laws.

## 3. Independent restrictions at all radii

Here the full squared traceless radius is $a_{\rm full}=\operatorname{tr}(X^2)/4-1=R^2+(p^2+q^2)/2$.

* [Report 45](split/README.md) combines the first three symmetric powers. Every law with $a_{\rm full}\ge15/8$ satisfies $L\ge.9401-.192(\mathbb E_\mu\sqrt{\operatorname{tr}(X^2)\sqrt{\det X}})^2$. This excludes all singular laws in this range and nearby full-rank examples, allowing arbitrary orientation changes.
* [Report 46](attack/README.md) gives an all-radius balanced comparison with 53 sufficient vector cancellations, including reversal at each radius. A separate split estimate forces effective rank above $9/4$ in any contender, or above $31/10$ in the specified weighting under reversal. These are necessary restrictions on the relevant classes.

## 4. The exact selector bridge

[Report 49](selector/README.md) tests the original [December 21 experiment](../../beal/Experiment.md) with a declared radius mark on the sixteen native comparison rows. The mark is an alternating four-cycle of pair characters. For exact selectors of arbitrary a.s. finite length, the resulting cubic statistic distinguishes three protocols even if the count distribution changes between them.

| Context | Sharp range of $B_3/V$ |
|---|---|
| Independently sampled histories and counts | $27/49000$ |
| One shared count | $[364617/200704000,99/28000)$ |
| One retained history | $(242/6125,36/875]$ |

Only the first is the iid functional of the averaged law. The others average over retained context. A direct estimate puts every actual price above the crossing. The original [exact attainment theorem](../../beal/Proof.md) is unchanged. These observations concern shared information. They do not count enacted turns or identify an entropy rate.

![Three separate ranges](atlas/56-selector.png)

The [atlas](atlas/Across.html) includes 44 views. The new controls cover both sides of the boundary, scalar and vector tests, two split spectra at once, all-radius proof coverage, the cubic obstruction, budget and stability curves, and the selector. All designations of proof status come from the mathematical arguments or exact readers. Rendered continuous plots are illustrations.
