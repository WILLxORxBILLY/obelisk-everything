# Obelisk 05 · Exact resets and growth across exits

[Interactive atlas](index.html) · [Three regimes](figures/01-banks.png) · [Block correction](figures/02-blocks5.png) · [Origin selectors](figures/03-selectors5.png) · [Bloch channel](figures/12-experiment.png) · [Replay](verify.sh)

Continuation of 8ad09a0ce9be1a1f62cb04573d51be9a65927c77. The controller supplies one legal command at a time. One unitary or permutation per command acts on all counted memory. There is no external clock, receipt, history input, fresh randomness or intermediate report. Each terminal name binds one decoder. The accuracy metric is worst-case trace distance on every demanded word and stop. Missing tests are promises. Actual refusal outputs and their continuations must be included in the presentation. The graph constructions assume independent command generators except where stated.

## Results

**The exact faithful quantum reset law is the maximum Holevo information.** This holds for any finite family on one common support with a positive eigenvalue floor, including noncommuting states. A single internal branch per block suffices to correct every prefix exactly. For the Bloch reset pair $(1/5,0,\pm4/5)$ the rate is $0.542240522847\ldots$ bits per update. This is a last-command qubit, distinct from the two-qubit hidden-predecessor experiment.

**The same ten-vertex graph realizes three different growth orders.** It uses just two requested pure qubit states of squared overlap $1/2$. With $T$ the horizon, $D$ the number of classical states or Hilbert dimension and $e$ the tolerance, the following results hold for both models with preparation randomness allowed.

| Tolerance | Dimension | Bits of memory |
|---|---|---|
| $e=0$ | $\Theta((4/3)^T)$ | $T\log_2(4/3)+O(1)$ |
| Fixed $0<e<1/\sqrt8$ | $2^{\Theta_e(\sqrt T)}$ | $\Theta_e(\sqrt T)$ |
| $e\ge1/\sqrt8$ | 1 | 0 |

The intermediate regime uses only $O_e(\log T)$ bits of preparation entropy or a pure coherent preparation. A classical register with a definite initial point still requires exponential dimension below the midpoint tolerance. With $k$ banks the exact base is $2k/(k+1)$. Delaying the commands gives the corresponding integer roots of these bases.

**For arbitrary reducible finite partial graphs**, a finite saturation of simultaneous profiles gives the robust exponential threshold $e_{\rm rec}$. The group-collision threshold $e_{\rm bd}$ decides boundedness. Below the first threshold both models cost a positive number of bits per step. Between them they have unbounded dimension but zero rate. At the first threshold subexponential realization is possible with error $e_{\rm rec}+o(1)$, but the example above proves that setting the excess to zero can radically change the answer. For deterministic classical registers a discounted transport program gives the exact exponential base. For general zero-error devices the two profile tests in 06 give a bracket, with exact matches on the bank family.

**For the actual hidden-predecessor experiment**, exact and vanishing-error sequential rates now coincide. More generally the rate with readable vertices and faithful conditional experiments of the last edge is the maximum of the internal component values. The unrestricted two-qubit interval remains
$$
 1.270450366546<R<1.270541306944 .
$$
There is a new structural exclusion at zero price. A competitive encoder cannot have even two of the four same-command origin projections preserve the decoded mean under pinching. Such a pair would cost at least $1.270570245$ bits per update. The proof works in arbitrary finite dimensions with strict separation for limiting sequences. No finite cap on the optimizing dimension is assumed.

## Proof guide

1. [Exact reset law and readable graph composition](01-reset.md). The fresh-block correction, the perfect destination register in a truncated code, and the component maximum formula. [An independent construction](01b-operator.md) uses uniform bounds on error operators and explicit corrections for earlier rejections.
2. [Recurrent profile saturation](02-profiles.md). Iterated internal folding, enlarged exit obligations, and a delayed switch with a reversible log. Formal inverses in a proof do not grant executable inverses.
3. [Discounted transport](03-discount.md). A deterministic exponent, including arbitrary overlapping labels. A nine-vertex example needs a second fold after the exit. The individual components miss the conflict.
4. [A universal selector test](04-selector.md). An output-space tangent bound, its link to dimension-free negative-price rigidity, and a separate time-average consequence.
5. [Exact intersections](05-critical.md). Two different sources of pressure on the same subspaces force base $4/3$. Explicit integer allocations attain it and generalize to $k$ banks.
6. [A two-sided rank comparison](06-rank.md). Finite lower and upper tests. Faithful noisy resets separate the tests, so the comparison is not a complete formula for all critical cases.
7. [Sharp stretched exponential growth](07-stretched.md). Pairing opposite conditional biases cancels first-order changes of squared quantum Hellinger distance. Sampling positions just before possible gates gives a matching closed implementation.

## What is and is not transferred

At [observation 45](../pins/45.tsv), compare Blueprint 7ddec84a and 5a69027c with hidden-return b28d9b98. At [observation 46](../pins/46.tsv), Blueprint 76337dd1 still charges mandatory labels and an external undo digit. Its policy-resolvent and live-bit conclusions apply to that accounting. Hidden-return c6fcd103 reports an undecidability result for the existence of a finite seed budget with up to two released colors and physical cancellation. Its discussion of a single terminal color distinguishes a deterministic read of a prepared atom from our terminal channel. We use neither undecidability nor a released transcript to prove the closed bounds. These are cross-read results of the respective branches. Their proofs are not part of this replay.

The classical balanced-flow penalty $I(I;A\mid J,Y)$, [parallel and sequential distinctions](../report-01/README.md), [dimension obstructions](../report-02/README.md), [conditioned-loop reduction](../report-03/02-conditioned.md) and [prior support and clock laws](../report-04/README.md) keep their original contracts. We have not characterized every exact critical tolerance for arbitrary mixed or quantum devices. The robust upper construction does not impose extra physical inverse pairings. The fixed positive error theorem in 07 leaves the optimal leading constant and general shrinking-error law open.

## Verification and data

The general theorems are written proofs. The machine checks have the following narrower scopes.

* [Boundary.lean](Boundary.lean) checks ten finite statements including the two-bank recurrence, allocation, a price inequality, a cancellation identity and the Hellinger cross-term algebra. The [log](certificates/finite.log) prints dependencies. [Boundary.obl](Boundary.obl) checks finite owner selection, tag, gate and bit-product controls. Each of 12 judgments passes, and reversing it produces that sole rejection. No primitive, axiom or unproved lemma was added.
* [Exact controls](check.py) · [Graphs](data/graphs.json) · [Corrections](data/blocks.json) · [Radius data](data/radial.json) · [Potential checks](certificates/potential.json) · [Stretched budgets](certificates/stretched.json). Tests include 180,266 slot assignments for two to six banks, 62 exact qubit corrections, 510 delay checks, 70 rational budgets and 213,357 reachable transition checks with 49 sampling lists.
* [Price verifier](price.py) · [Arb certificate](certificates/price.json). Rational inputs and outward intervals certify the projected-gradient and disturbance estimates. Divide the bracket integers by their recorded scale. No optimizer or fitted slope certifies a claimed rate.
* [Atlas builder](build.py) · [Interaction tests](render.py) · [Render receipt](certificates/render.log) · [Replay receipt](certificates/replay.log). The offline HTML embeds source data. Plotted curves distinguish analytic orders, allocated dimensions, rounded displays and inherited numerical checks. The replay includes all five reports with the pinned interpreter source. Use the archive's toolchain instructions, then run the command below. Historical links outside the selection need repository access.

~~~sh
bash new/integration/report-05/verify.sh --render
~~~
