# 14 · What a cheaper independent population would have to do

[Offline atlas](atlas/Survivors.html) · [Replay](Replay.md) · [Verification](verification.log) · [Earlier crossing results](../realization/README.md)

**Open at $\kappa=7/172$.** W and D attain $47/2752$ or $.94$ normalized. This bundle neither proves that they are globally optimal nor finds a cheaper iid population. It gives new constraints on every strict improvement, two explicit ways lower estimates fail even on independent draws, and a method that recovers the missing payment in a neighborhood of D. All reports retain the positive-trace reduction for the supplied objective. No dynamical or occurrence rule is inferred.

## The main calculation

[88 · Split directions and the missing hinge](fourier/README.md) gives a lower bound for arbitrary weights and continuous distributions of both spectral splittings on the sixteen D directions at squared radius $5/2$. Each block may split by up to $1/64$ in trace-four units. On this family
$$
 16(L-.94)\ge3v+2Q_*,
$$
where v measures label imbalance and $Q_*$ averages conditional mean squared split over the sixteen labels. A transport error extends the inequality to arbitrary candidates. The weakest eigenvalue of the lower quadratic form is exactly $156/25$, in a two-coordinate sign mode. The proof keeps the actual same-label price and sums the adjacent positive hinges before bounding the error.

**A separating experiment.** Use both split sizes $t=1/100$ on every D direction with equal weights. Any block eigenbases work. The limiting moment estimate of 87 without its extra spectral term is strictly below $.94$. Keeping the self price and only the determinant on different labels also gives a false saving. The theorem guarantees at least $.9400125$. The [direct matrix experiment](fourier/example.csv) in 88 §6 gives $.95515651288973$ to fourteen places, versus $.93193784626588$ and $.9399895014$ for the two separate floors. The same separation works throughout $0<t\le1/64$. This is an actual product law, with the same matrices in all three tests.

[87 · Conditional second moments](interface/README.md) recovers the positive hinge on the true split matrices with an explicit mesh error. It gives a row test on every support point after finite weight reduction. Against the near-isotropic group A there, every shape in the split region B costs at least $32521/32700$. B against itself costs at least $2023/2000$. For equal A and B shares in their union, a reduced strict witness requires more than $82421/1311941$ of its mass outside. The bound is conditional on the stated moment and spectral regions. The moving D path in 86 enters A.

[86 · Universal first-order loss](tangent/README.md) gives a different obstruction. At a deformed sixteen-point D with two balanced radii and correlated weights the actual normalized gap is $(2059/640)u^2+O(u^4)$. Every continuous invariant positive kernel minorizing price on the original covered sectors and the specified shells incurs at least $(2539/265200)u+o(u)$ of unfavorable pair residual. A fixed fraction of the favorable terms cannot be reserved uniformly. The ledger includes 51 independently enclosed prices.

## Constraints on all survivors

* [82 · Angular gaps and polarization](union/README.md) charges a loss only when an angular gap and sufficient conditional sign bias occur together. For balanced spectra the tests $q\le5/8$ on $.2<|m|<.9$ and $q\ge3/8$ on $.6<|m|<1$ suffice, conditional on radii, absolute cosine and wedge. Only W or D attain equality. For arbitrary spectra there is an exact signed split correction. It can finance a deficit on its own, so one cannot require polarization of every mixed law without first controlling this term.
* [85 · Sharp spectral penalty](spectral/README.md) gives an independent necessary moment inequality with a nonnegative remainder and a finite optimization over spectral marks. The coefficient is sharp on actual individual matrix pairs. Two ratio marks allow the exact weight. Three can already obstruct it. The angular and spectral comparisons must hold on the same population. Their separately estimated gains cannot simply be added.
* [83 · Adaptive extension](adaptive/README.md) improves the uniform finite-support approximation of the compact minimum to $O(n^{-41/35})$ by retaining low moments in isolated resonant cells. Constants are extremely large. This gives a quantitative detection budget for a proposed positive saving, with no finite stopping theorem for zero. [75](../realization/order/README.md) still obstructs disjoint factorization alone.

A strict counterexample must pass all applicable tests. In particular any proposed independently sampled list can be reduced to constant price on its support, then tested by (3) of 87 at each point. The unresolved problem is to recover the remainder in (1) of 87 jointly with the angular and split estimates outside the controlled neighborhoods. The example in 88 explains why refining the conditional moment partition by itself cannot close this gap.

## What an observation determines

[84 · PairFold, fresh reference and Beal controls](observer/README.md) proves the correspondence on the same authenticated table. The graph comparison gives $g/t^2$ for the peer count under sampling with replacement. On fifteen edges with fresh fair signs, its probability detects optimality for mixtures of iid directors. Additional information is needed for general prices. Under the [168-row preparation](../realization/probes/README.md), one full initial PairFold profile in the static order can certify a star, while determining price in that order takes exactly nine ticks. For a single fixed iid law with authenticated labels, its marginal already determines the pair table. The eleven-setting minimum applies to a different menu. The fresh-reference and excess-collision readings together identify the price correction on the full finite bank. These experiments change what is observed, without changing the Finster potential or assigning physical time to a static extremum.

## Plates and status

[92 · joint support](atlas/92-joint.png) · [93 · moving D](atlas/93-debt.png) · [94 · split floor](atlas/94-split.png) · [95 · observation](atlas/95-profile.png) · [96 · budget](atlas/96-budget.png) · [97 · mass outside](atlas/97-rows.png) · [98 · split modes](atlas/98-modes.png)

The proofs identify hypotheses and normalization in each report. The exact computer-assisted claims use rational or algebraic checks and directed intervals. Lean checks 39 selected scalar statements, with the analytic and measure arguments in the reports. The native test checks the finite comparison relation using the documented evaluator build. Rounded plots carry no proof obligations.
