# 32 · What a common adjustment buys at the Finster crossing

[Parent 31](../demi31/README.md) · [Packet atlas](atlas/Population.html) · [Exterior error plot](response/Exterior.html) · [Replay](Replay.md) · [Pinned sources](sources.tsv) · [Handoff](Handoff.md)

**The unrestricted sign at $\kappa=7/172$ remains open.** No cheaper admissible iid population was found. We reduce all the signed adjustments of [215](../demi31/fiber/README.md) to a single fixed ten-word test, prove copositivity on new mixed families, and give an exact elimination of a closed spectral region surrounding both known optimizers. The last test has a finite converse for strict optimality with classification. A ten-word perturbation proves that its uniform error estimate alone cannot certify that conclusion at any exterior level through $10^{820}$.

![Sixteen translated packets with negative entries and one exact zero direction](atlas/253.png)

## Model

Take a probability on Hermitian four-by-four matrices with at most two strictly positive and two strictly negative eigenvalues and mean trace one. For two independent samples, take the four eigenvalue moduli of their product with algebraic multiplicities. S averages the sum of squares minus a quarter of the squared sum. T averages the squared sum. Use the [positive-trace reduction](../support/mixed/README.md), tilting the positive-trace part by squared trace, normalizing the weights and rescaling shapes to trace four. Write M and Q for the mean and mean square modulus in these units. The supplied price and target are
$$
 C=.86Q-.72M^2,\qquad L(P)=\iint C\,dP\,dP,\qquad c=47/50.
$$
A positive lower bound here transfers to $S+(7/172)T$ with multiplier $(1+4\kappa)/64$ times the square of the original positive-trace-square mass, which is at least one. Equality at the target requires trace one almost surely. Strict failures have finite witnesses by [19](../support/rank/README.md).

In a common five-generator Clifford frame write $I+\Gamma(v)$ for the normalized shapes. W is uniform on ten signed axes of length $\sqrt2$, D on the sixteen even five-sign vectors divided by $\sqrt2$. They attain $.94$, or $47/2752$ in physical units. Their $(S,T)$ are $(1/80,9/80)$ and $(5/512,23/128)$ respectively. The [budget theorem](../residual/README.md) and [higher interval](../advance25/global/README.md) remain unchanged. The spectral representation, iid law, functional and multiplier are inputs.

## Results and test boundaries

| Report | What follows |
|---|---|
| [216](flat/README.md) | It suffices to test one fixed W and all lists of packets on at most ten sites charging every word at least $.94$. The ten is sharp. Every packet is individually safe. Arbitrarily many may interact. |
| [217](analytic/README.md) | A common complex reducing two-plane gives $L\ge1.303$ even with both signs and arbitrary splitting. This proves the desired adjusted copositivity up to penalty $.363$. An explicit commutator version handles moving planes. |
| [218](adversary/README.md) | A bivector moment condition gives an independent mixed-law exclusion. Two actual packets sharing the flat D adjustment reach cross excess $-.94$, the smallest possible there. Their equal mixture costs 2. |
| [219](charges/README.md) | Arbitrary D weights plus any external population with a common ordered sign plane are safe. Equality forces uniform D. A sharp tangent bound for individual adjustments and a moving-plane estimate give a sufficient mixture test. |
| [220](band/README.md) | Any strict breach has a finite representative strictly above the target against every balanced probe in the entire radius band. An extremal breach can be chosen with joint support PSD after a rank-one correction. Its diffuse part is restricted to an opposite nonzero eigenvalue pair. |
| [221](sixteen/README.md) | All 2,464 fixed-W extreme packets on D have a full-rank translation orbit. The unique zero within each orbit requires all 16 translates. The best gap on any proper face is computed exactly. |
| [222](response/README.md) | Optimize the entire thickened band against arbitrary exterior laws using at most 619,838 active response sites. The exterior minimum $\beta$ gives the exact trichotomy below. The number of exterior sites has no proved uniform cutoff. |

## What remains

With one unit of exterior mass, and any nonnegative addition from the thickened band of 222, minimize the compact excess. The response is eliminated by a positive definite linear solve with a positivity test. A negative $\beta$ gives a genuine counterexample, zero gives additional equality, and strictly positive $\beta$ proves precisely W/D. The finite level with N exterior atoms converges with a proved error bound. It must retain the same optimizing exterior law in the cross term and the self term.

![Precision obstruction for the two stated uniform bounds](response/255.png)

The obstruction is to these error bars. It says nothing about the necessity of large populations for another proof. The translated W example has strictly **positive** cost excess. The actual geometry of the interaction with the responsive population must enter any attempt to use smaller errors.

[Plates 246–254](atlas/README.md) and [255](response/255.png) are explanatory views. Exact calculations and the scope of the 30 Lean checks are documented in [Replay](Replay.md).
