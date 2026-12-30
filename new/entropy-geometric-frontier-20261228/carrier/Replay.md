# 20 · Evidence and reproduction

[Report](README.md) · [Reading copy with appendices and eight plates](Report.pdf) · [Standalone atlas](atlas/Atlas.html) · [Plates](atlas/Plates.pdf) · [Check script](verify.sh)

## Starting boundary

The starting tree is `8ec9bc91759ce7f0ae5a849160651d4206a82374`. [Snapshot](heads.txt) · [Report 19](../signed/README.md) · [Original source audit](../fork/sources.log) · [December reconstruction](../fork/README.md) · [Packet](../intrinsic/packet/README.md) · [Public star and controller](../enact/README.md) · [Waiting clocks](../clocks/README.md) · [Receipt and Beal comparisons](../clocks/Bridges.md). The original cited Return executable and native T04 view remain unverified. We use the recovered reading. No transcript was edited.

* [Algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c675c0adaeb22f5d374cffd6f8806888fa2f260c/algorithm-20261223/ALGORITHM.md) and [register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/). The selection, available gates, inputs, joint outputs, costs, composition and layer are qualified in sections 2–3 and the appendices. The added comparisons introduce no new native rule.
* [Integration 03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b6253222ee43157f3d0345a596e17a95190595e/new/integration/report-03/README.md) and [Blueprint 03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-cyclic/REPORT-03.md). [Capacity](Capacity.md) distinguishes partial menus, normalized nonnegative answers, closed clocks and inverse access. Its driver verifies six cited source digests with `--git`. This uses only local Git objects. The implementation costs in these contracts do not identify an observed time or an intrinsic distribution.

## Proof boundaries

[Lean replay](replay.sh) · [Lean log](lean.log). Lean 4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, warnings fatal with both auto-implicit modes off. The four modules print 28 axiom reports using at most `propext`, `Classical.choice` and `Quot.sound`. No added axiom, placeholder or native decision escape. Repeated compilations use fresh output directories.

* [CarrierCost](CarrierCost.lean) proves the measured polynomial and sum identity, a weighted bound given pointwise half bounds, the two-point square test, five-dimensional witness arithmetic, integer recurrence bound, sideband algebra and robust error budget. The choice of two cyclotomic automorphisms and its general application are written proofs.
* [Dispatch](Dispatch.lean) proves the signed estimator formula and variation lower bound, binary obstruction, excess inequality, isometry and innovation identities, explicit rational columns and the divisibility obstruction for six. The dimension, encoding and matching arguments are written.
* [Phases](Phases.lean) checks the joint telescoping identity from the conditional recursion, exact two-moment correction, paired survival formula and a summed allocation inequality. The positive approximation, inverse norms, asymptotic rates and stationary source constructions in [Waiting](Waiting.md) are written proofs.
* [Path](Path.lean) checks the first marginal difference, the sharp TV interval identity, the finite bounded-test inequality and two rational tangent identities after clearing denominators. The full stationary and finite-source limits are proved in [Path](Path.md).

The general entropy, analytic, number-field, capacity, inversion and physical-interface results extend beyond the formal statements. No experimental hardware, quantum gate availability, transition precision or actual independent random tape is certified here.

## Native checks

[Native report](Native.md) · [Programs](words.py) · [Driver](native.py) · [Log](native.log) · [Independent evaluation](independent.log). [Triple](Triple.obl), [Threshold](Threshold.obl) and [Steer](Steer.obl) use existing local operations. The stand-in evaluator ran 24 judgments. Each isolated reversal failed at the changed index. The independent evaluator checked all 24, including three derived formulas, without skips. The [archival limitation](../native/README.md#reproducing-the-checks) persists. Unmodified `certify` writes the Lean certificates and exits 2 because the unused `StandardComplexity` import is unavailable. The driver confirms that diagnostic and checks scratch copies with only that import removed, preserving the proof bodies. Both hashes are recorded.

Python composition applies the returned tables to the actual word and copy states, checks the two prior CSV digests, the controllers, all 2,048 odd masks and the 1,104 overlap witnesses. The whole enumerator is external to the local native certificates. [Data](native.json) · [Traces](atlas/traces.json). The latter stores every early input indexed by copy, pair index and sign, with bin and action encoded by its documented alphabet. Each flat holds. [Atlas builder](site.py) independently checks opposite endpoints and counts, recomputes both kinds of posterior loss in [routes](atlas/routes.json) and compares all rotation and measurement samples through lag 16 before publication.

## Exact and numerical controls

* [Geometry](geometry.py) · [log](geometry.log) · [data](atlas/source.json). Integer counts, rational moments, dimension tests through H=17, recurrence optima through H=39, sideband units and trace checks through 10,000, an order-12 quadratic field witness, and signed-matrix controls. The finite scans supplement general proofs. Only entropy fields and plot conversions use floating point here.
* [Capacity](capacity.py) · [log](capacity.log) · [data](capacity.json). Rational measurement, inversion, seed and schedule checks. [Transcript enumeration](path.py) · [log](path.log) · [data](atlas/path.json) compare all sign words through nine ticks against the open construction.
* [Waiting](waiting.py) · [log](waiting.log) · [data](waiting.json). Exact rational checks of inverse and norm controls, root intervals, alternating weights, predictive rank and forward generator. The tail example uses separate rational parameters. The plotted all-ready rates use numerical slopes from [report 19](../signed/atlas/information.json), with the stated finite-delay approximation. No curve certifies a small-memory crossover.
* [Figures](figures.py) · [HTML](template.html) · [Chromium checks](browser.py) · [log](browser.log) · [PDF renderer](render.py). Desktop and mobile widths 1,260 and 375, offline with no requests. The control checks include raw inverse paths and the two earlier nested atlases. Wide diagrams scroll on small screens. PDF, mobile and desktop renders were inspected.

## Reproduction

Run from this directory in the extracted study tree. `bash verify.sh` checks the finite controls, regenerates the HTML and compares data using the Python standard library. The browser needs only the HTML file. The study ZIP includes the earlier studies, their shared inputs and all report 20 sources. It excludes the archival repository, peer Git objects, native dependencies and build toolchains.

For the extended check use a repository checkout with the pinned Integration, Blueprint and Algorithm commits locally available and the [native preparation](../native/README.md#reproducing-the-checks). Set `MATHLIB` to the prepared checkout and `WORKDIR` to the absolute scratch directory containing `verified`. Use the pinned Lean environment. The recorded build used Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, Playwright with Chromium 156.0.8078.79, Pandoc and XeLaTeX. Build hashes and final numerical digits can be platform specific.

~~~bash
bash verify.sh
export WORKDIR MATHLIB
bash verify.sh --full
~~~

The second command sequence additionally replays Lean, checks the six peer files, runs both native evaluators with the controls above, regenerates plates and HTML, checks the browser log and builds the report PDF. To regenerate exact fixtures deliberately, use `python3 -I geometry.py --build`, `python3 -I native.py "$WORKDIR/verified" --write`, `python3 -I site.py` and `python3 -I path.py --build` in that order with existing shared inputs. The capacity and waiting drivers write their corresponding files. The ordinary check compares fixture hashes before and after.
