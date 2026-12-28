# What was actually tested

[Interactive demonstration](explorer.html) · [Six readings](Report.md) · [Signed response](Spectrum.md) · [Completed verification](verify.log)

Run `bash verify.sh` in this folder on the original machine. The study uses Python 3, SymPy, Node and the existing [Arb installation](../riemann-flow-01a2913b/deps/) in the previous study. The [launcher](../frontier-01a290db/native/launch.py) points its outputs into this study's native directory. The core and local executables are read-only. No build was performed. The interactive HTML is self-contained. The [static preview](preview.png) covers its first section.

## Inputs and independence

* [Example 13.21](../bsd-reading-01a2913b/source/p813.txt) motivates the determinant test. The port operators are the six explicit rows of the [previous frame calculation](../bsd-reading-01a2913b/Report.md). These rows are a realization chosen for Obelisk. They are not asserted to describe every elliptic curve. The independently permuted grid experiment receives only additions and readings after data generation. The identification between the two sides of the grid is additional.
* [Flow data](../riemann-flow-01a2913b/flow.json) and the [full Fourier convolution](../riemann-flow-01a2913b/flow.py) supply observations. The decoder sees seven control names, a designated reference, a shuffled action table, stretching readings and the option to intervene by quarter turns. It uses no position vectors. The input generator and final validation retain the vectors. The binary Walsh calculation assumes commuting involutions, and the orientation calculation assumes one output per triple in the cosine convention.
* The two ξ schedules use [the exterior evaluator](../riemann-flow-01a2913b/xi.py). The decoder receives the ratio law, a seed group and selected pair readings. The withheld pairs and coordinates validate its answer. This is interval verification of a fixed design. The [signed threshold calculations](pencil.py) use the original positions, so their scale is calibrated.
* The common switch experiment is synthetic. Its inputs are the actual extracted rows. No claim is made that observing one of the three source processes gives a physical switch for another process. The comparison concerns their relation groups. The exact rows are preserved in [common.json](common.json). The order of the matched pairs is a display convention among 48 possible identifications.

## Checks

| Question | Computation | Outputs |
|---|---|---|
| What is visible without coordinates? | [Anonymous grid and flow](run.py) | [Run](run.log) · [port grid](ports.json) · [triads](fluid.json) |
| Which integer relations coincide? | [Smith forms, paired sums and all orientation rivals](common.py) | [Run](common.log) · [native ports](native/bsd.result.json) · [sample pairs](native/riemann.result.json) · [fluid](native/navier.result.json) |
| Can location information be recovered? | [Interval elimination](exterior.py) | [Run](exterior.log) · [sample ratios](exterior.json) |
| Does index subtraction recover a weight? | [Bordered elimination and exact inertia](pencil.py) | [Run](pencil.log) · [control profiles](pencil.json) |
| Which choices are indispensable? | [Direct solves, parity repair, minimax search](audit.py) | [Run](audit.log) · [one-bit decoder](native/indexTwo.result.json) |
| Does the display agree with the data? | [Generator and UI checks](display.cjs) | [Completed verification](verify.log) |

The kernel computes minimum probe panels and finite memory under the supplied actions. All 14 requests were replayed with their expected digests, including multiple steps in the three common experiments. The verification compares both the results and digests. The local compiler independently checks minimum sizes on the repair requests. Multiple canonicalized inputs coincide by design. Their matching receipts are checks of alignment rather than independent replications. The 15-test menu exceeds the 12-probe native limit. Its fixed optimum is independently enumerated over every subset size through eight and a restricted menu including an optimum is submitted to the kernel. The orientation menu uses three independent triples at a time. For three possible output members a binary equality test rules out one at a time, so two fixed comparisons per triple are necessary and sufficient within this menu.

All 729 choices of outputs are examined under the stated orientation promise. The spectral controls are synthetic polynomials and one previously constructed flow family. They do not constitute evidence of a solution to any Millennium problem. The general results are written proofs, not Lean certificates or a claim of publication priority. No global clock or metric is used to compute the minimal record. Analytic continuation, real addition, the Fourier representation and the allowed operations are all separate supplied structure.

## Problem statements and project sources

The central-order target is described in [Wiles's formulation](https://www.claymath.org/wp-content/uploads/2022/05/birchswin.pdf). The [stored rank manuscript](../bsd-reading-01a2913b/source/p001.txt) claims the rank equality. It is not used as a lemma. The critical line is defined in [Bombieri's problem statement](https://www.claymath.org/wp-content/uploads/2022/05/riemann.pdf). The flow example uses the periodic setting of [Fefferman's problem B](https://www.claymath.org/wp-content/uploads/2022/06/navierstokes.pdf). The [earlier boundary investigation](../selection-01a2913b/Reading.md) and [Obelisk recovery theorem](../../obelisk-v7/core/Obelisk/Recovery.lean) motivate comparing the present reading with every allowed continuation.
