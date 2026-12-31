# Replaying Bundle 12

[Results](README.md) · [Reports 61–66](../bridge/Replay.md) · [Short controls](verify.sh) · [Short log](verification.log) · [Upper replay driver](endpoint.sh) · [Combined log](endpoint.log) · [Independent manifest](bulk/coverage.csv) · [Atlas tests](atlas/render.log) · [Hashes](atlas/images.sha256)

Use Python 3.12 with assertions, SymPy, NumPy, python-flint, zstandard, Lean 4.36.0 and matching Mathlib on LEAN_PATH. Export B as the absolute path to the native evaluator following the [native notes](../../REPLAY.md). This run used the documented stand-in for the unavailable v8 dependency. The native language check concerns the triple relations, not the spectral code. The latter uses x86-64 binary64 with AVX-512, GCC 14, OpenMP and dynamic directed rounding. Install Playwright for Python and Chromium on PATH for rendering.

## Inputs

From the repository root the following reads the pinned source without switching branches. In the archive use the supplied Claude-b0e26f1e/finster-20261230 as the absolute src path and start in finster/consistency.

~~~sh
set -eu
p=$(mktemp -d)
git archive b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00 finster-20261230 | tar -xf - -C "$p"
src="$p/finster-20261230"
cd new/open-exploration-20261228/finster/consistency
~~~

## New controls

~~~sh
set -eu
tmp=$(mktemp -d)
sh verify.sh > "$tmp/control"
cmp verification.log "$tmp/control"
sh endpoint.sh "$src" > "$tmp/numeric"
cmp endpoint.log "$tmp/numeric"
~~~

The first driver runs rational and polynomial checks, the native triple experiments and 56 Lean dependency reports. Use a clean copy as several data producers rewrite their own CSV files deterministically. The supplemental and prior tree data are immutable inputs. The [independent topology test](coverage.py) reads both streams and requires every ID exactly once. The [second manifest](bulk/coverage.py) checks the label grid and scalar identities.

The second driver runs the [original partial replay](../bridge/endpoint/README.md) and the [new complement](bulk/README.md) then checks the union. Here the two long numerical jobs were also run in parallel and their byte-matched outputs joined in driver order. The first must give its original exit code 1 **and** exact partial log, as it excludes the original 6,283 IDs. The complement must verify precisely these IDs with exit code zero. The combined driver fails on any other result. Each new tree leaf is checked by native code with the same directed bound library used for discovery and the reverse initial sign. The topology reader is independent of that library. This is a computer-assisted proof with formal scalar controls. The measure arguments and the soundness analysis of the arithmetic are written proofs.

For the supporting Gram, radius and contact proofs and the lower endpoint, also use the prior drivers. They are separate long jobs.

~~~sh
(cd ../bridge && sh verify.sh "$src")
(cd ../bridge/endpoint && sh coverage.sh "$src" lower)
~~~

## Offline atlas

~~~sh
cd atlas
sha256sum -c images.sha256
python3 -B build.py
python3 -B render.py
~~~

The builder reads the exact ledgers and the frozen atlas of Bundle 11. The 71 tabs work offline. Regression covers the 68 main views on mobile and desktop, three embedded older views, all new controls and the previous audit probes. Chart values are rounded. Font and browser differences can change regenerated pixels. Only the proof sources and exact or directed checks decide inequalities.
