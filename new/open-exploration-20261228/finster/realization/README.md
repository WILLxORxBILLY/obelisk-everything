# 13 · The lower crossing and what independent draws force

[Interactive atlas](atlas/Realization.html) · [Proof replay](Replay.md) · [Verification log](verification.log) · [Previous checkpoint](../consistency/README.md)

**The unrestricted crossing remains open.** At $\kappa=7/172$ the ten signed Clifford axes W at squared radius two and the sixteen demicube directions D at squared radius $5/2$ both attain $47/2752$, or .94 in the normalization below. None of the new actual populations beats them. Two different positive-kernel certificates now allow arbitrary dependence between radii and planes. One permits every angle, the other every sign bias. Neither permits both without a restriction. A third theorem handles whole populations with split spectra.

Take two independent draws from one Borel probability on Hermitian four-by-four matrices, at most two eigenvalues of either strict sign, mean trace one. The supplied objective is $S+\kappa T$, with normalized price $L=64(S+\kappa T)/(1+4\kappa)$. W has $(S,T)=(1/80,9/80)$ and D has $(5/512,23/128)$. The [unrestricted upper interval](../consistency/bulk/README.md) and [original budget](../residual/README.md) are unchanged. All new action claims use the lower multiplier. The finite Obelisk relation fixes the available comparisons. It supplies no rule for assigning these physical prices, preparing a measure or executing a turn.

## What a cheaper population must do

Use the squared positive trace weighting of [72](../consistency/charge/README.md). On a normalized trace-four shape write the eigenvalues $1+R\pm p,1-R\pm q$ with the prescribed signs. Balanced means $p=q=0$. Each normalized shape represents a physical trace-one operator after division by four. For a balanced shape the oriented plane records the traceless involution. These statements concern the actual normalized independent population.

| Hypotheses | Lower result | Equality at the target |
|---|---|---|
| [81](reversal/README.md) · balanced, either orientation has conditional probability at least 1/4 given radius and unoriented plane | $L\ge .94+.002 A^2 E_\nu(s-.5)^2$ with $s=R^{-2}$, $A=E R^2$, $d\nu=R^2d\mu/A$ | W |
| [79](competitors/README.md) · balanced, pair cosine almost surely in $\{-1\}\cup[-.6,.2]\cup[.9,1]$ | $L\ge .94$ with explicit radial, angular and wedge reserves | W or D |
| [78](spectra/README.md) · at most ten groups of fixed sign plane with $\operatorname{Var} R\le .001 E q^2$ in each | Pure $S\ge1/80$ for trace-one representatives, $L\ge .94$ also after the trace reduction | W |

All equality orbits here allow a common unitary. The first two results cover continua, arbitrarily large radius and plane pairs with nonzero wedge. Their proofs use [1,259](reversal/cells.csv) and [12,302](competitors/cells.csv) accepted cells, each checked by a second exact implementation, with analytic curvature at every contact. In 78 the number of atoms in each group is unrestricted. A [concrete split example](spectra/fixture.csv) has positive index eleven for the pure action. Counting atoms or positive directions would miss it.

A cheaper **balanced** population would need at least ten separated directions by [74](../consistency/packing/README.md), positive mass outside the angular sectors, and an excess of signed hinge mismatch over the integrated Gram and radial reserves in 81. In particular on a positive-measure set of marked unoriented planes one orientation must have probability above 3/4. D itself is fully polarized, so this last test cannot simply be dropped. For **general splitting** a strict improvement must evade the packet test of 78, the packing and contamination tests of 74 and the quantitative mixed comparison in 79. The uncontrolled term there includes a squared splitting loss. Joining these statements does not prove its sign.

## Which order of tests suffices?

* [75](order/README.md) gives a sharp counterexample at **every finite depth n** to exchangeability plus independence of all disjoint invariant readings. The apparent price can fall to $.94-.8\tan^2(\pi/(2n))$ in the signed-axis family. A pair PSD test or a rooted triple rejects it. In the opposite direction, [68](../consistency/extension/README.md) gives a law passing pair PSD with last exchangeable depth six. The [four-slot variance](../consistency/law/README.md) has another role, detecting varying conditional prices. These are incomparable tests.
* [76](kernel/README.md) sandwiches the unrestricted compact minimum between finite weighted and extension programs with discrepancy $O(n^{-7/6})$, improving $O(n^{-17/15})$. Opposite equal-magnitude eigenvalues can rotate within their shared block at zero quadratic loss. This saves three covering coordinates. The constants are large. Every strict improvement has a finite witness. We do not know a finite order deciding the exact sign for the combined tests.
* [77](probes/README.md) restores the actual Beal retained-frame sampling promise. Four-slot single-actor laws give exactly 168 component rows. Eleven extra fixed disjoint actor settings under those means force the retained star, ten cannot. This comparison uses only the stated common count observable with Ellis. The parity obstruction excludes identifying their target populations. [77B](probes/Radial.md) gives independent radial populations with matching moments to arbitrarily high finite order and different prices.
* [80](controlled/README.md) gives genuine mixed populations arbitrarily close to W on which finite fixed averages miss a price change even with full disjoint invariant factorization. Both prices are strictly above .94. Under pair PSD, two three-slot experiments with a fresh marginal reference give a sufficient exact price test and a quantitative error bound. This requires a separate source of independent reference draws. It identifies a price without solving the minimization.

## Visual evidence

[Conditional orientation and the proof cube](atlas/84-bias.png) · [Angular gaps](atlas/85-angles.png) · [Actual split spectra](atlas/86-split.png) · [Order obstruction](atlas/87-depth.png) · [Actor controls](atlas/88-panel.png) · [Reference experiment](atlas/89-reference.png) · [Uniform error](atlas/90-rate.png) · [Moment twins](atlas/91-radius.png)

The first eight tabs are new. The earlier tabs preserve the prior phase diagram, angle and contact constructions, historical partial coverage and completed audit. The plotted lines are displays of formulas or guides between ledger entries. Continuous inequalities rely on the proof artifacts.
