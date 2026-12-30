# 19 · Evidence and replay

[Report](README.md) · [PDF including the appendices](Report.pdf) · [Offline interactive atlas](atlas/Atlas.html) · [Static plates](atlas/Plates.pdf)

## Source boundaries

Continue from `84f5a069c46dd56edf8d94d15da888ab0fc5a054`. [Starting heads](heads.txt) provide context. The requested integration pin is older than its branch tip in that snapshot. The four comparisons in [lifts.log](lifts.log) use the requested objects and exact file digests. The readings of the two contracts are in [Appendix C](Lifts.md).

* [Integration on the predictive quotient and closed controls](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbb591059736ef0b4bbbfcfa6093f62923e438c3/new/integration/report-02/01-representation.md) and [predictive refinement](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbb591059736ef0b4bbbfcfa6093f62923e438c3/new/integration/report-02/04-refinement.md).
* [Blueprint on commands](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4efcd5ce3e97d15ea0769f9d176a7630a1e3cf9/new/blueprint-realization/REPORT-02.md) and [finite receipt capacities](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4efcd5ce3e97d15ea0769f9d176a7630a1e3cf9/new/blueprint-realization/LIFT.md).
* [Algorithm steps](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1c5acbd3ffd68ee6da022c952c64d1f61d98674/algorithm-20261223/ALGORITHM.md#L1227-L1269), [register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/) and [the ready-odds, round and net-count comparison](Trajectory.md#1-a-clock-obstruction-even-with-fresh-equal-chances). A supplied tape makes the examples deterministic on the complete input. No stochastic generator is a native primitive.
* [Historical evidence](../history/README.md), [Fork source blocks](../fork/sources.log), [original signed reconstruction](../fork/README.md), [word support](../intrinsic/packet/README.md), [Report 17](../reciprocal/Replay.md) and [Report 18](../clocks/Replay.md) fix the earlier claims used here. The original cited executable Return bytes and native T04 view remain unverified. The present results concern the reconstructed reading. No earlier transcript or archived dependency was changed.

## Proof boundary

[Lean script](replay.sh) · [Hashes, commands and dependency output](lean.log). Lean 4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, warnings fatal, auto-implicit and relaxed auto-implicit off. Repeated builds used fresh output directories with identical logs. The 22 axiom reports contain at most `propext`, `Classical.choice` and `Quot.sound`. No new axioms, placeholders or `native_decide` in the three formal modules.

* [Repair](Repair.lean) checks the tangent identity, summed inequality with equality forcing the negative count, support lower bound, the divisibility step, the two exact constructions' arithmetic and the rotation parameter identity.
* [Observe](Observe.lean) checks the prediction loss and zero condition, residual change and rigidity, the local clock and its inverse, and the three-positive five-negative moment relation.
* [Rotation](Rotation.lean) checks the small-conjugates implication using a Mathlib number-field theorem, a smallness bound from the preceding sphere, the quarter-turn identity, second lag, a binary product identity, the tolerance lower bound and equality arithmetic, and the factor six. Applying the rational crossing to every embedding is a written argument. See also the [earlier norm proof](../obligation/Bound.lean).

The topological dimension bounds, cyclic shadow, moment reconstruction, stationary and deterministic path arguments, entropy and information optima, matrix rank lower bound and full resource classifications are written proofs beyond the formal statements. The statement about an exact crossing with a changed observation is witnessed by the actual finite assignments. It claims no new physical law.

## Native and finite checks

[Source generator and composition](words.py) · [Native driver](native.py) · [Native log](native.log) · [Independent evaluator](independent.log). [Appendix B](Native.md) documents [Triad](Triad.obl), [Masks](Masks.obl), [Probe](Probe.obl) and [Bin](Bin.obl). The programs use local bit tables. The driver composes their returned values over the actual 4,096 early words, including 32,768 masks, 32,768 complementary controlled measurements and 131,072 reply paths. It compares both partition files by name, rank, output and count. The independent evaluator checks all 36 judgments without skips, including the three returned formulas. Each of 36 isolated judgment reversals fails with status 2 at precisely its changed index.

The [archived evaluator](../native/README.md#reproducing-the-checks) uses the documented core stand-in. The original `certify` commands write the proofs and exit 2 because `StandardComplexity` is unavailable. The driver verifies that diagnostic and runs Lean on scratch copies with only that unused import removed. The proof bodies are unchanged. Both hashes and the corresponding printed axiom reports are in the log. Those successful checks are distinct from an unmodified archived certification run.

* [Trajectories](trajectories.py) · [log](trajectories.log) · [data](trajectories.json). Includes 27 clocks, window flow checks, sparse median bounds and rational crossing at length 100.
* [Lifts](lifts.py) · [log](lifts.log) · [data](lifts.json). Includes the common-register search, independent small permutations, conditional registers and live receipt bounds. The input [packet atlas](../clocks/atlas/data.json) is pinned by digest.
* [Geometry](geometry.py) · [log](geometry.log) · [exact source](atlas/source.json). The complete [original-word](atlas/partition1.csv) and [auxiliary](atlas/partition13.csv) allocations use low rank bit zero for positive. Counts are microstate masses. In the latter file assign the first seven auxiliary values to the mixed bin when splitting a negative rank. Rational comparisons check the five saved points, isolated roots, shadow counts, angle parameters, partition moments and clock reconstruction. Distance, entropy, [curves](atlas/curve.csv) and plot positions are rounded.
* [Information](information.py) · [log](information.log) · [numeric data](atlas/information.json). Exact rational controls check Hankel determinants and moment correction identities. The illustrated finite-delay optima solve the two scalar equations numerically with absolute moment residual below $10^{-13}$. The plot uses 8,192 letters for the longest delay. The truncation estimate in [Appendix D](WaitInformation.md) concerns the exact finite and infinite dual values. The numerical runs are independent of that proof.
* [Plots](figures.py) · [HTML source](template.html) · [builder](site.py) · [browser checks](browser.py) · [log](browser.log) · [PDF renderer](render.py). Offline Chromium loads the HTML bytes with Playwright `set_content` and asserts zero requests. Tests at 1,260 and 375 pixels exercise the controls and the embedded report 18, including its images and menus. Wide static plates scroll on narrow screens. Both browser and PDF renders were visually inspected.

## Reproduction

Run from this directory after the [native preparation](../native/README.md#reproducing-the-checks). Use absolute paths to the prepared Mathlib and scratch build. The mathematical source ZIP contains the study tree. The archived toolchains, original repository and external commits for cross-checks remain external. Fetch the three exact commits used by `lifts.py --git` and the independent evaluator if absent. Omitting `--git` checks the finite examples without retrieving the source documents. The atlas needs only a browser.

The recorded environment uses Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, Playwright and Chromium 156.0.8078.79, with Pandoc and XeLaTeX for the report. Versions, hashes of builds and last digits of numerical output may vary by platform. The following sequence checks the recorded outputs and regenerates the report. To regenerate the stored trajectory and lift JSON use `--build` on the corresponding scripts.

~~~bash
set -eo pipefail
export WORKDIR MATHLIB
bash replay.sh | diff -u lean.log -
python3 -I trajectories.py | diff -u trajectories.log -
python3 -I lifts.py --git | diff -u lifts.log -
python3 -I geometry.py | diff -u geometry.log -
python3 -I information.py | diff -u information.log -
python3 -I words.py
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
tool=$(mktemp)
git show c1c5acbd3ffd68ee6da022c952c64d1f61d98674:algorithm-20261223/checks/obl_eval2.py > "$tool"
echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tool" | sha256sum -c -
python3 -I "$tool" . | diff -u independent.log -
python3 -I figures.py
python3 -I site.py
python3 -I browser.py | diff -u browser.log -
python3 -B render.py
~~~
