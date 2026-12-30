# 18 · Evidence and replay

[Report](README.md) · [PDF with all appendices](Report.pdf) · [Offline HTML](atlas/Atlas.html) · [Eleven plates](atlas/Plates.pdf) · [Source data](atlas/)

This study starts at `1267ab1fb5d67a372cd48b40bf315b8fb4088438`. It extends the [waiting experiment](../reciprocal/README.md#43-a-single-stream-clock-that-gives-the-raw-ratio). [Report 17](../reciprocal/Replay.md), [the original recovery ledger](../history/README.md), [block receipts](../fork/sources.log), [verbatim excerpts](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md) and [the midnight chain](../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) separate reconstructed material from historical evidence. This study uses the [reconstructed signed return](../fork/ReturnRead.lean). The original cited Return bytes and exact native T04 view remain unverified. No historical execution is asserted.

## 1. Pins and assumptions

[Starting heads](heads.txt) · [Second snapshot](rechecked.txt) · [Register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/) · [Algorithm steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ebfc81da0fdb1a6cb1f342bb40a72851e9bce5e/algorithm-20261223/ALGORITHM.md#L1226-L1269) · [Language derivation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ab92dfc6336756c9e06d7476d88d85d889930408/obl-20261223/DERIVATION.md#L894-L905)

* [Step 146](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20955b56881f75787d704905585d63559ea9785b/framework-20261223/CHAIN.md#L812-L824) concerns chances conditional on ready comparisons under its locality and invariance assumptions. [Step 162](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20955b56881f75787d704905585d63559ea9785b/framework-20261223/CHAIN.md#L962-L970) adds every ready comparison in rounds and keeps the old items. Its limiting kind shares are for the stipulated growth process. Here a hit clears or exchanges a slot. The counted addresses require the [specific record](../intrinsic/packet/README.md). Neither proof supplies that reset, duration or random path.
* [Appendix C](Bridges.md) links the exact hidden-return, Blueprint and Beal passages. [Fixture pins and independent recomputation](sync.py) verify byte identity at **both** snapshots for each of the three data files. [Log](sync.log) lists the six object IDs and SHA-256 digests. The CSV, JSON and Beal log in [synced](synced/) are copied source evidence, with `transport.csv` derived separately. The other branches are read only.
* [Report 17 input](../reciprocal/atlas/source.json) is the joint source for the packet distributions, incidence, routing, actuator and memory disclosures. Its digest appears in [the atlas log](atlas.log). [Earlier replay](../reciprocal/Replay.md) explains how those inputs were obtained. The seven laws are used as supplied **arrival** masses at a perfect first-hit clock when calculating minimum periods. This does not carry over a different actuator from a source experiment.

## 2. Lean

[Script](replay.sh) · [Hashes, commands and dependencies](lean.log). Lean 4.36.0 and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Fresh builds have identical logs. Four modules, warnings fatal, both auto-implicit settings off. The 28 dependency reports use at most `propext`, `Classical.choice` and `Quot.sound`. No new axioms, placeholders or `native_decide`.

* [Slots](Slots.lean) checks the three transposition cases, inversion, uniqueness from injectivity, sum preservation for every word, stationary input balance and inversion with the rank wire.
* [Flow](Flow.lean) checks normalization, cut ratios, the certain-flat implication, eliminating hidden loss, telescoping on balanced flow and invariance under neutral holds.
* [Shell](Shell.lean) checks the conditional defect identity, pooling of means, the residual gap and its equality case, sign tilt and the sharp endpoint inequality.
* [Locus](Locus.lean) checks the cubic factorization, strict increase, exact root bracket, residual difference, small-bias bound, separation inequality and rational crossing.

The stochastic, ergodic, geometric, topological, spectral, resource and finite-window arguments in the report and appendices are written proofs beyond these formal statements. For example the formal cut theorem takes the stationary balance equation as input, and the formal polynomial witness takes the mean and second moment supplied by the exact computation. The Lean checks do not assert physical admissibility.

## 3. Native checks and negative controls

[Generator and evaluator of readings](words.py) · [Driver](native.py) · [Native log](native.log) · [Second evaluator](independent.log).

[GateSlice](GateSlice.obl), [GateReply](GateReply.obl) and [GatePacket](GatePacket.obl) are described in [Appendix B](Gates.md). [SlotWire](SlotWire.obl) adds all 24 combinations of relative slot (fresh, match, other), active flag, old bit and guest bit. It models a generic bit even on the padded side. The test includes aliasing after three information deletions. All 29 judgments hold. Each of 29 isolated reversals fails at its own index. The independent evaluator checks 18 `force`, eight `covers`, two `derive` and one `perp` with zero skips, including both returned formulas.

The [archived evaluator setup](../native/README.md#reproducing-the-checks) uses its documented core stand-in. Raw `certify` emits Lean files but exits 2 on the unavailable `StandardComplexity` import. Scratch copies with only that unused import removed pass Lean with the emitted proof bodies unchanged. The log records both hashes. No archived dependency was edited.

[Decision diagram](gatecheck.py) · [Output](gatecheck.log). The exact Boolean check interprets the 54 input columns as independent variables, verifies inversion on all bit strings and separately tests admission, reply and address semantics on 2,890,427,215,872 valid triples. The unpadded negative control fails on 598,614,016 inputs. These counts come from a symbolic computation, separate from the finite `.obl` fixture judgments.

## 4. Exact computations and rendering

* [Returns](returns.py) and [log](returns.log) check primitive periods, hidden and visible Markov lifts, all 4,096 active words and correlated marks. [Limits](limits.py) and [log](limits.log) check distortion, sensitivity, delay, the 42-atom involution and shortest calendars through six letters. [Calendar data](atlas/calendars.json) include complete cycles.
* [Window costs](horizon.py) and [log](horizon.log) cross-check the proved formula by propagating path denominators with the diagonal probabilities already added. [Exact periods](atlas/periods.csv) include all families and thresholds. Only the small calendars are enumerated as trajectories.
* [Atlas builder](atlas.py) checks 12 packet laws, [3,528 name rows](atlas/records.csv), 64 combinations of arrival, conditional success and duration, nine periodic paths and 101 samples on each of the two crossing curves. [Source JSON](atlas/data.json) contains exact fractions, with floats for entropy readouts. Plots are illustrative. [Plates](figures.py) and [report renderer](render.py) use Matplotlib, Pandoc and XeLaTeX.
* [HTML template](template.html) · [Offline builder](site.py) · [Browser test](browser.py) · [Results](browser.log). System Chromium uses Playwright `set_content` with all networking disabled and a zero-request assertion. The standalone bytes contain the data and all SVGs. Desktop and mobile tests exercise clocks, paths, 84 packet periods, gate inversions, counters, menus and phase disclosures. The PDF and browser renders were inspected. Wide static plates scroll on small screens.

## 5. Reproduce

Use absolute `WORKDIR` and `MATHLIB` paths after [native preparation](../native/README.md#reproducing-the-checks). Run here in the pinned source repository with the external commits listed in [sync.log](sync.log) and the algorithm object below available. In an offline study copy omit `--git` to verify the stored bytes by digest. The native archive, second evaluator and toolchains are external to the study ZIP. Version lines or binary digests can vary with builds. The checks used Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, Playwright and Chromium 156.0.8078.79. The HTML itself needs only a browser.

~~~bash
set -eo pipefail
export WORKDIR MATHLIB
bash replay.sh | diff -u lean.log -
python3 -I words.py
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
python3 -I gatecheck.py | diff -u gatecheck.log -
python3 -I sync.py --git | diff -u sync.log -
python3 -I returns.py | diff -u returns.log -
tool=$(mktemp)
git show 3ebfc81da0fdb1a6cb1f342bb40a72851e9bce5e:algorithm-20261223/checks/obl_eval2.py > "$tool"
echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tool" | sha256sum -c -
python3 -I "$tool" . | diff -u independent.log -
python3 -I atlas.py | diff -u atlas.log -
python3 -I limits.py | diff -u limits.log -
python3 -I horizon.py | diff -u horizon.log -
python3 -I figures.py
python3 -I site.py
python3 -I browser.py | diff -u browser.log -
python3 -B render.py
~~~

To regenerate rather than check derived CSV and cycle data, use `--build` with `sync.py`, `limits.py` and `horizon.py` before rendering.
