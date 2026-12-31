# Replay and proof scope

[Overview](README.md) · [Captured replay](evidence/replay.txt) · [File hashes](SHA256SUMS)

## Run

Tested with Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8 with DejaVu fonts, Playwright 1.62.0 with system Chromium, Lean 4.36.0 (Std only), Linux x86-64, Bash, Cargo and the pinned interpreter. Set `CHROMIUM` to override `/usr/bin/chromium`. Use the same versions for byte comparisons. Python assertions must be enabled. Allow time for exhaustive generation of all three trees and all-program execution. No external service is needed during mathematical replay. Toolchains and Cargo dependencies require installation or their caches.

From this directory in a repository with the historical objects, or from the extracted archive, run

```bash
set -eu
tmp=$(mktemp -d)
sha256sum --quiet -c SHA256SUMS
if test -f BUNDLE.sha256; then
    sha256sum --quiet -c BUNDLE.sha256
    (cd compiler/w/fundamental/rust && cargo build --release --locked)
    export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
else
    bash native-build.sh "$tmp/engine"
    export B="$tmp/engine/w/fundamental/rust/target/release/obelisk-lang"
fi
bash replay.sh > "$tmp/replay.txt"
diff -u evidence/replay.txt "$tmp/replay.txt"
```

The bundle contains the historical Rust and stand-in trees, their lockfile, the release, commit ID and an additional hash manifest. To create it from a repository containing both historical trees, run `python3 bundle.py "$tmp/Obelisk-deterministic.zip"` at the committed tip. The archive excludes version-control metadata. Upstream links to the parent directory require the repository. The required replay code and data are in the release itself.

## Evidence boundaries

* [Algorithm](Algorithm.md), [Paired](Paired.md) and [Verification](Verification.md) contain the all-rank mathematical arguments. `hierarchy.acquire(r,T,ask)` accepts a scalar function on three binary integer masks. `paired.recover(d,T,ask)` returns the ordered representative with the last vertex determined by parity. It handles the even paired chart. A spare known axis can be appended. `trials.py` exercises arbitrary-budget recovery, the three arity regimes, the invalid input witness, complete eight-rank clean splitting and the cross-edge obstruction. `paired.py` checks the weight law through d five and the actual scalar implementation. The high-rate BCH variant, general function-field construction and asymptotic list-decoder constants are written results. Their full-scale synthesis is outside these executable checks.
* `bounded.py` evaluates the short relation argument and the full rational-line test on the rank-six positive menu, with multiplicities counted. It measures no physical responses. `Cost.lean` proves local bit and charging facts, chart majority bounds and the six counting inequalities. `Grid.lean` carries the odd-grid collapse from the parent. Neither the full algorithms nor the function-field arguments are fully formalized. The Lean axiom receipts are in the log.
* `finite.py` regenerates all binary tables. `certify.py` checks both children of every reachable rank-eight state using columns computed directly from the cubic. It also checks all rank-six truth and damage combinations. The construction's enumerated basis and menu are public inputs to the finite receivers. Candidate basis enumeration, code and tree generation, all trials and branch checks are offline costs. The checked upper bounds count actual binary requests, separately from the preprocessing. No exponential table generation is charged to the asymptotic polynomial algorithm.
* `transport.py` rebuilds the native bodies and executes every command in a new unmodified interpreter. Six representative programs and twelve controls are saved. Every normal job's source digest, request, receipt, observation and cost are logged. The moving example is checked separately, with the original 40-pair native file. This is a mathematical fixture under stated assumptions. The binary source tables, terminal controller, receipt transport and original endpoint retention are supplied by the experiment.
* `render.py` regenerates all plates and embeds the trees, masks and observations in `index.html`. `browser.py` exercises the viewer without network access, including the three native rank-eight installations and the retry timeline. The full replay compares every output file in data, native and plates and the self-contained HTML.

## Pinned inputs

The upstream repository is [WILLxORxBILLY/obelisk-everything](https://github.com/WILLxORxBILLY/obelisk-everything).

| Revision | Copied scope |
|---|---|
| `4b1e1e26273c38be3e051f0f6b493ca8972523ed` | From `new/noisy-acquisition`, the exact axis code, model, grid Lean proof, split and acquisition helpers, Moving program and build script. Moving replay and native adapter are narrowed locally. Bounded tests reuse the earlier positive enumeration. |
| `3a4cf7c2f9646b407a463aa9e2afb63e1b8ac16f` | `new/integration/report-19/certificates/small.json` |
| `e847cb5957ee26e426e0e5ac0ec94edfcda7a272` | Exact selected files archived in `source/Blueprint19.zip`. The import copies in `source/blueprint-transport`, `source/blueprint-resident` and `source/blueprint-quadratic` come from the same paths under `new`, with terminal empty lines removed. Only the imported functions needed for the job emitter are used. |
| `db0d13cc71836c320bbcb49ae11a5304748e7156` | Papers 07 for the moment and conditional event-monitor theorems, referenced in the proof. |
| `d92abba426b55635cc47e15e88d22c280556e9bf` | Pinned Rust tree `fb4005dcd47245e9395014c049f1dfdba70d6698` and core stand-in `d3fa6b7f50383c662c439463be8903eea9ac8aa5`, exact paths checked by `native-build.sh`. |
