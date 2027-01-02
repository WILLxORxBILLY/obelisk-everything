# 30 · Which local price tests survive a common population?

[Previous release 29](../recovery29/README.md) · [Offline interactive atlas](graph/atlas/Population.html) · [Replay](Replay.md) · [Source commits and blobs](sources.tsv) · [Handoff](Handoff.md)

**The unrestricted sign at $\kappa=7/172$ remains open.** W and D both attain $47/2752$. No admissible iid saving was found. This release breaks the earlier two-block certificate threshold, proves the crossing for every population carried by five arbitrary sign planes and extends the pure-action theorem from ten individual sites to overlapping sets of whole populations. The diagonal and full old matrix dual together can still give a false saving. We prove exactly how much extra contact information repairs one such failure.

![Exact and relaxed prices on twenty actual sites](graph/atlas/232.png)

## Problem and units

Take Hermitian $4\times4$ matrices with at most two strictly positive and two strictly negative eigenvalues. On two independent draws from one Borel probability of mean trace one use the four moduli of product eigenvalues, counted algebraically. Finster's size T averages their sum squared and S averages the sum of their squares minus one quarter of that squared sum. See the [primary-work comparison](../frontier24/primary/README.md). The finite-dimensional model, the functional, the trace constraint, the sampling and the multiplier are all supplied.

Following [15](../support/mixed/README.md), retain positive traces, weight by squared trace and normalize to a probability on trace-four shapes. Write the shape eigenvalues $1+R\pm p,1-R\pm n$ with $R\ge1$, $0\le p\le1+R$, $0\le n\le R-1$. M and Q denote the mean modulus and mean squared modulus of their four product roots. At the crossing the iid shape price is $L=E(.86Q-.72M^2)$. The physical lower bound is $(1+4\kappa)L/64$ times the square of the positive-trace-square mass, at least one. Equality at a positive sharp bound requires trace one almost surely. The target in shape units is $47/50$.

| Uniform law | Squared radius | S | T | L at crossing |
|---|---:|---:|---:|---:|
| W, ten signed Clifford axes | 2 | 1/80 | 9/80 | 47/50 |
| D, sixteen demicube sites | 5/2 | 5/512 | 23/128 | 47/50 |

## What changed

| Report | Established scope |
|---|---|
| [198](stationary/README.md) | Exact simultaneous diagonal reduction by one rank-one inversion. Sharp projected threshold $1.961489897\ldots$ for $R^2\le2$ pointwise. A modified test allows unbounded radii at equal rows and $ER^2\le2$. |
| [199](counter/README.md) | Removes **both** conditional moment restrictions of 177 on any five unordered sign planes, all splits, dependence and weights. More generally tilted collision at least $1/5$ suffices. A four-coordinate correction gives a sharp ten-versus-eleven limit for that particular equal-tilt test. |
| [200](operator/README.md) and [200b](operator/Tangent.md) | A shifted product determinant recovers the missed linear cost. The sharp coefficient $8/[5(2+\sqrt3)]$ for fixed-axis splitting survives arbitrary tangent motions on the sign-averaged transformed split. Mean-zero modes require more information. |
| [201](graph/README.md) | Quantitative angular transport to moving sign planes and an eigenvalue test. Native price control for fixed five-bit output. |
| [202](floor/README.md) | Sharp scalar threshold $1.151656305\ldots$ with the determinant floor, $ER^2\le2$, **no** stationarity or pointwise radius cap. |
| [203](profiles/README.md) | Pure $S\ge1/80$ on ten conditional populations passing explicit tests. Includes ten independently oriented ordered planes with one radius per plane and arbitrary internal matrices. Also applies by conditional positive index. |
| [204](fractional/README.md) and [205](fractional/Circles.md) | An overlapping fractional cover of cost ten suffices even when an ordinary cover needs twelve. Exact threshold on a continuum, complete optimizer family there. |
| [206](contacts/README.md) | Four distinct off-diagonal entries can repair the twenty-site false saving with all weights free. Any three fail. A compatible vertex cover determines which four work. |
| [207](blocks/README.md) | A one-sided local capacity dual includes both W and D at equality. Exact minimum local order on fully active supports. The obstruction in 200 needs four-site blocks for the sign and twenty sites for the exact value. |
| [208](readout/README.md) | Exact seed-state and entropy thresholds for balancing the native readout. Explicit F18 implementation costs under declared reset and iid assumptions. |

![Spectral thresholds](graph/atlas/230.png)

For the two-block tests without diagonal spending the measured ratio is
$$
 \rho=\frac{(R^2-1+pn)^2+((R-1)p+(R+1)n)^2-(R^2-1)^2}
 {(R-1)^2(p^2+n^2)} .
$$
Use the undivided inequalities in the reports at zero denominators. Under the same **mean** bound the old threshold $1.002397349\ldots$ of [197](../recovery29/dual/Cone.md) increases to $1.151656305\ldots$. For example the sufficient slope multiplier in $n\le\alpha (R-1)p/(R+1)$ increases from $1/1700$ to $.036$. These are sharpness statements for specified bounds on L, not boundaries of optimality of W.

## Which conclusions transfer?

A strictly cheaper normalized population would have to fail 199 and 201 for **every** eligible grouping. It would also have to fail 203 and 204. A finite minimal witness with $ER^2\le2$ must evade the stationary inequality as well as 202, even with the available diagonal payments. Such a witness would need a genuinely compatible price table. The 11-label table in 203 has apparent price $115913/125000<.94$ and each pair is realizable. Simultaneous realization would require eleven anticommuting generators on $\mathbb C^4$ and is impossible.

![Overlapping cover and actual independent-product matrix](graph/atlas/234.png)

The finite list hierarchy of 207 avoids the pure-action limitation near D. Its nonnegative error consists of a scalar mismatch, uncovered interactions and local optimization errors. The missing result is a uniform upper bound $U_k\le50/47$ on every active list at some adequate order or a genuine cheaper population. The older [budget theorem](../residual/README.md), [global higher interval](../advance25/global/README.md), [conditional W/D comparison](../recovery29/restitution/README.md) and original Beal exact-attainment work are unchanged. No conclusion about an occurrence scheduler, physical authentication or new primitives is drawn.
