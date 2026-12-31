# Hidden return 17 · What brings a bit back?

[31-page report](Report-17.pdf) · [Article](REPORT-17.md) · [Offline atlas](atlas/index.html) · [Five plates](atlas/Atlas-17.pdf) · [Evidence ledger](LEDGER.md) · [Series](../README.md)

**A regular entrance can force a whole set of histories to meet.** Every proper subset of an arbitrarily large even example has a one-question rescue. The whole set needs two. The [general test](REGULAR.md) decides existence, minimum worst calls, and minimum total receiver points for chronological query rollback without rereads. [Return access](MEMORY.md) gives the sharp joint price with rereads for parity. [Coherent receipts](REFERENCE.md) allow the receipt to select a future question. [Reuse](REUSE.md) charges the distinction between local combination and two separate deliveries.

## Try the atlas

Open `atlas/index.html` directly. It includes the data and needs no server. The outside controls describe a trial, without delivering a clock, hidden history or installation label to its receiver.

| View | Experiment | Exact inputs and static figures |
|---|---|---|
| 01 Return | Change Borrow, rewind, then corrupt the first reread. Check each actual address against the intended path. | [Gates](data/service.json) · [Walsh loss](data/defect.json) · [PNG](atlas/03.png) · [SVG](atlas/03.svg) |
| 02 Aperture | Start E8, switch to U11 after W and tick to blank. Compare current point, filter and retrospective smoother. | [Rows](data/cohort.json) · [Posterior laws](data/infer.json) · [PNG](atlas/02.png) · [SVG](atlas/02.svg) |
| 03 Echo | Reverse an equal copy and compare it with an original execution. | [Signals](data/signals.json) · [Native turns](native/Echo.obl) |
| 04 Reuse | Select 42 and take the sixth reading. Compare adaptive and fixed identity. | [Failures](data/reuse.json) · [Policies](data/panel.json) · [PNG](atlas/05.png) · [SVG](atlas/05.svg) |
| 05 Reference | Increase the permitted error to a third. Select each exact Gram control at zero error. | [Grams](data/fidelity.json) · [PNG](atlas/04.png) · [SVG](atlas/04.svg) |
| 06 Collision | Change the parity mask. A conflicting row survives every choice. | [Regular cases](data/languages.json) · [Compiled costs](data/cost.json) · [PNG](atlas/01.png) · [SVG](atlas/01.svg) |
| 07 Boundary | Keep 42 at age five and toggle local XOR. Compare what crossed the boundary on every path. | [Both complete permutations](data/seam.json) · [Sharp proof](REUSE.md) |

The views display actual incidence and arithmetic on the stated models. There is no established 3D embedding of the seven experiments. The [previous signed atlas](../16/atlas/index.html) retains its separate proved coordinates.

## Use the decision procedures

From this directory run the following example. All output describes mathematical receivers. The actual source, delivery and ability to apply inverse letters are independent prerequisites.

~~~sh
python3 -c 'import json; print(json.dumps(json.load(open("data/languages.json"))["examples"]["circuit4"]))' > /tmp/entrance17.json
python3 closure.py /tmp/entrance17.json
python3 budget.py /tmp/entrance17.json
~~~

JSON has a nonempty `rows` list. Each row gives `lang`, a string or integer target `want`, and a `read` object mapping legal question names to delivered symbols. Use a single type of reply alphabet, preferably strings. Missing questions are illegal. Optional top-level fields are a nonnegative integer `budget` and a `reset` language. Each automaton is an array of state count, initial index, accepting indices and edges. States run from zero. Each edge lists source, letter, destination. Lowercase ASCII letters are generators, uppercase inverses and the empty string silence. Use only well-formed inputs.

`closure.py` minimizes depth, then prelude carrier at that depth. `budget.py` minimizes total point count at the supplied cap. Its `minDepth` field is the problem optimum, which can differ from the depth used by the least-point program. The default cap is the row count. For each candidate installation specify all its joint rows, charge the required exterior and combine with the returned point and call costs. Search is terminating and can be expensive.

## Complete replay

Extract in a clean directory and work in the extracted `Obelisk-17`. Pass a fresh absolute scratch path outside that directory.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 17
sha256sum --quiet -c SHA256SUMS
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-17"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Replay](replay.sh) · [Packaging](../checks/package17.py) · [Pinned commits and blobs](checks/sources.log). Linux with Python 3.12.14, [common requirements](../requirements.txt), [SymPy](../16/requirements.txt), Chromium 156, Node 24.22.3, Rust and Cargo 1.91.1, Lean 4.36.0, Pandoc, XeLaTeX with Latin Modern and [these packages](checks/report.sh), Poppler and shell tools. The archive supplies project sources, pinned historical compiler and Lean inputs. It does not bundle system toolchains or the locked Cargo cache needed for offline builds. Binary fonts, renderer versions and Lean installation paths in raw diagnostics can affect byte equality. The [ledger](LEDGER.md) distinguishes the archived certifier failure and successful separate checks. No prior study is edited by replay.
