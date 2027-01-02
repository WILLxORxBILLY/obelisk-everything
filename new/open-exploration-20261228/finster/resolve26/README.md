# 26 · Where ten words give way to twenty-six atoms

[Offline atlas](atlas/Frontier.html) · [Proof replay](Replay.md) · [Source pins](sources.tsv) · [Cross-session handoff](Handoff.md) · [Parent](../advance25/README.md)

**The first constrained phase above the ten words is now identified exactly. The unrestricted multiplier crossing is still open.** These are different problems even for the same matrix family. This release follows [assignment 8, “Explain current state and priorities”](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98474f95c671f7ba8bc43123c2b982c4122d6f6f/new/joint-acquisition-frontier/NEXT-IDLE-WAVE-20270102-0048.md) from [ce21deacd7](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ce21deacd759e759e81c604d0d0d60ed85d92bd5/new/open-exploration-20261228/finster/advance25).

## 1. What follows

**Actual optimizer.** With integrable mean trace one, allow all Borel probabilities on Hermitian four by four matrices with at most two strictly positive and two strictly negative eigenvalues. Use two independent draws from one probability throughout. If the size budget T is increased sufficiently little above $9/80$, the unique action minimizer up to common unitary has **26 atoms**. Ten old sites move, sixteen new ones enter. The proof [167](rigid/README.md) collapses arbitrary conditional distributions around the sites and gives the exact matrices, weights and action as algebraic functions of a parameter. The global interval has positive but presently ineffective width. At parameter $9/400$ an explicit [32-atom rival](rigid/Endpoint.md) already saves over $12/10^9$ in action and $34/10^9$ in size. The 26-site law still wins among all weights on its 42 moving sites at that point. That restricted test first fails beyond budget $0.16411425764\ldots$, later than the demonstrated global failure below $0.16350770003027$.

![Algebraic optimizer and the added sites](atlas/182.png)

**Actual crossing on all 42 rays of the bank.** The ten signed axes W and the two 16-point half-cubes $D_+,D_-$ arise from one binary sign table. At $\kappa=7/172$ on those rays, including both parities together, arbitrary radius distributions, dependence on direction and mean trace, [170](rays/README.md) proves
$$
 S+\kappa T\ge 47/2752
$$
with just the three uniform choices in these coordinates. Mixtures of them do not attain. The 2,267 rational rectangles cover all radii in eleven pair relations. The certificate charges interactions between the two parities missed by a separate proof for each. The 42 **moving sites** in 167 are a different test. At zero parameter their cube radius squared is 10, whereas the optimal half-cubes in 170 have radius squared $5/2$ in trace-four coordinates.

| Actual iid law | S | T | $S+(7/172)T$ |
|---|---:|---:|---:|
| W | $1/80$ | $9/80$ | $47/2752$ |
| Either D | $5/512$ | $23/128$ | $47/2752$ |

**Unrestricted comparison.** W is uniquely optimal up to conjugation on the [directed interval](../advance25/global/README.md) $[23/200,7/50+2/(5\cdot2^{35})]$. The first W price multiplier remains in $[7/172,23/200)$ by [142](../closure23/phase/README.md). The constrained derivative magnitude tends to $1/36$, outside this bracket. There is no proof here of the unrestricted $7/172$ bound or of a cheaper iid law. Four new restrictions on a strict defeat are available.

* [168](cross/README.md) imposes simultaneous integer-sensitive bounds on the whole support and its measurable cuts after optimizing over weights. It allows changing determinant marks and arbitrary spectra.
* [169](boost/README.md) rules out arbitrary spectra meeting an injective determinant assignment to the 42 labels after **any** common boost, with unrestricted diffuse tails above the cutoff. This also explains why the 32-site budget rival does not break the price.
* [171](rays/Transfer.md) transfers the positive reserve of 170 to arbitrary split spectra by projecting to labels with matching determinants. The transfer charges the loss against each interaction before averaging.
* [173](sharp/README.md) proves an optimal relative-error bound on the amount a split can erase, then reduces that error coefficient to zero in the limit of nonsingular contact. It gives the strengthened transfer test for every assignment. The 30 signed Pauli sites expose the missing information. The sharp relative bound on them is $61/150$ in normalized units, far below $47/50$, but the true normalized price is $1721/750$. The ordinary second product trace repairs this example. An inequality combining these measurements over every population is still needed.

![Contact estimate and singular comparison](atlas/190.png)

## 2. What the experiment supplies

For the eigenvalue moduli of a product of two physical matrices, including all multiplicities, $T=\mathbb E(\sum r_i)^2$ and $S=\mathbb E\sum r_i^2-T/4$. For trace-four representatives $X=4x$ of trace-one shapes the normalized cost is $C=(1-b)V+b m^2$ where $b=4\kappa/(1+4\kappa)$ and $m,V$ are the mean and variance over the four product moduli in representative units. The physical price is $(1+4\kappa)\mathbb E C/64$. Thus $b=7/50$ and the target is $47/50$. General traces require the positive-part and trace-square argument of 170. See [Finster §2.1](https://arxiv.org/pdf/0811.2666v7#page=17) and [the normalization and source-space audit](../frontier24/primary/README.md). C1 prescribes the mean trace. A fixed finite source, prescribed trace at each outcome, fixed mean matrix and fixed spectrum are additional restrictions with potentially different answers.

Apply the historical [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98474f95c671f7ba8bc43123c2b982c4122d6f6f/algorithm-20261223/ALGORITHM.md#41-the-protocol) to the original comparison and production operations. [151](../frontier24/beal/README.md) pins the original 32 dictionary words and D1–D7, F1–F22. The [native replay](charged/Bank.obl) starts with the eight supplied ports. Counting identical occurrences, weighting signatures, choosing a common frame, choosing a Euclidean metric, lifting signs to Clifford matrices and comparing a spectral functional each require stated extra structure. None of these choices is automatic actuation.

## 3. Where observations collide, and the smallest repairs

* [164](charged/README.md) forces one common mate difference, counts 22,680 banks and derives the 32 sign rows twice among 64 sensitive readers. The signed columns give W, the rows give the half-cubes. The table admits a seven-class star too. Eight readers suffice and are necessary for weighted orthogonality. On one parity, adding zero mean forces all sixteen labels equally, leaving their sixteen internal imbalances undetermined. Reusable comparison under the eight turns needs 120 distinct states. The independent five-velocity compass recovers 19 curvature dimensions and needs an extra scalar for 20 under its own calibrated assumptions.
* [165](round/README.md) proves that a single tie decision about one parity needs 15 real linear statistics now, 89 before one complete round, **120 before two**. This holds for arbitrary positive real inputs and unrestricted decoding. The slope decision needs 7, 99 and 120. The graph derivative loses information through its eigenmodes even when two finite count perturbations change the eventual sign oppositely.
* [166](entropy/README.md) proves the exact two collision-probability thresholds near 0.05350600249 and $68/135$ for the action derivative with 80 independently selected frames. In between, the derivative can have **either sign or vanish**. Reusing one uniform frame gives derivative $-1/40$. Resampling independently gives $193/21440$. The one-draw law is the same. Only the second is the product of that marginal. A deterministic fixed frame also gives a legitimate product.
* [172](selector/README.md) answers a finite-source version of the crossing. Use the [December 21 experiment](../../beal/Experiment.md) and its [exact positive mixture](../../beal/Proof.md) at $m=2$. Only h ordered intersection dimensions are visible. For every $h\ge15$, with no extra randomization and all 42 rays allowed, the winning families in residues $0,1,2,3$ are W, W, D, D at fixed trace and **W, W, D, W** at mean trace. The exact $49^{-h}$ scale comes from a denominator and an exceptional congruence. The original convergence law $-\log_2 d(m)=(m+1)(m+2)/2+\log_2(P_\infty/C)+O(2^{-m})$ concerns a different limit. The [quarter-turn and stability conclusions](../../beal/predictive/README.md) require their stationary flow and observation hypotheses. Neither request count nor collision entropy counts enacted changes.

![Winner reversal under mean trace](atlas/189.png)

## 4. What still has to be measured

A proof from the binary orbit alone would have to show why arbitrary competing matrices should lie on those rays. No such implication has been used. On the continuous domain the sharp remaining issue in these tests is to charge **jointly** the split loss of 173, the non-star excess visible to the second product trace, and the consistency of cuts from 168. Taking maxima of valid pointwise bounds is legitimate. Adding the same reserve twice is not. The [handoff](Handoff.md) distinguishes these tests from the independently supplied source and calibration hypotheses.
