# Replaying elementary action

[Results](README.md) · [Run ledger](evidence/replay.txt) · [File digests](SHA256SUMS)

Use Linux x86-64, Bash, Python 3.12.14 with assertions, NumPy 2.3.5, Matplotlib 3.10.8 and DejaVu fonts, Playwright 1.62.0 with Chromium 156.0.8078.79, Lean 4.36.0, Rust and Cargo 1.90.0. Set CHROMIUM for a browser outside /usr/bin/chromium. The large programs run sequentially in one worker. Allow several GiB for the evaluator. Exact plot bytes and the tool version lines depend on the environment.

From the standalone ZIP's Obelisk-action directory use

```bash
set -euo pipefail
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
tmp=$(mktemp -d)
bash replay.sh > "$tmp/log"
diff -u evidence/replay.txt "$tmp/log"
```

Cargo can add `--offline` with the dependency cache populated. The archive includes both pinned source trees, lockfile, all scored fixtures and generated assets. Toolchains and third-party dependency caches are external. Open `index.html` directly for the explorer.

From a checkout of the published commit enter `new/elementary-action`. For an independent build run

```bash
set -euo pipefail
tmp=$(mktemp -d)
sha256sum --quiet -c SHA256SUMS
bash native-build.sh "$tmp/engine"
export B="$tmp/engine/w/fundamental/rust/target/release/obelisk-lang"
bash replay.sh > "$tmp/log"
diff -u evidence/replay.txt "$tmp/log"
python3 bundle.py "$tmp/Obelisk-action.zip"
```

The interpreter and stand-in core are taken from consolidated commit `d92abba426b55635cc47e15e88d22c280556e9bf` at Rust tree `fb4005dcd47245e9395014c049f1dfdba70d6698` and core tree `d3fa6b7f50383c662c439463be8903eea9ac8aa5`. The same trees are used in both builds. No foundation changes are needed.

## Evidence boundary

* [action.py](action.py) uses the parent's [model](source/model.py) for separated rows and positive closure. It checks every pair of inputs for both ranks, both products, the echo expansion, projections, atoms, the four-space obstruction and all 256 composite scalar tests per weight. [bounds.py](bounds.py) separately enumerates orthonormal bases through rank six, minimum unit panels at 4, 6 and 8, and larger partition and adversarial examples. General rank proofs are in [Masks](Masks.md).
* [native.py](native.py) regenerates all three new native files in memory, checks byte equality, interpreter source digest, judgments and scored reads. It also inverts the first proof demand in each and requires a failing judgment. The construction loops lay out a fixed circuit. Modeled results enter only the verification suffix. `Action.obl` contains two explicit wirings and the same literal bank. Its internal wires are audit access, outside the restricted aggregate observer. A model declaration does not certify actual elementary membership.
* [Action.lean](Action.lean) checks the equal-step policy lemma, a coordinate identity for the echo, the general subset atom proof, orthogonality and triple separation on four bits, the panel and arbitrary one-test lower bound and the blind cost recurrence. [The proof ledger](data/proofs.txt) includes imported Blueprint phase, counting and geometry lemmas and Origin's permission progress checks. The full adversary, physical assumptions and their interpretation remain written proofs. The Lean replay uses kernel reduction and rejects `sorryAx` in the reported dependencies.
* [peers.py](peers.py) runs the original P and N programs with eight judgments each, then the six large phase and guard programs, and compares the original input digests. Each large program additionally checks the published digest over all eight scored arrays, 57,072 positions per program. P and N record fresh read digests. The original [guard](source/blueprint/guard.py) and [phase](source/blueprint/phase.py) generator excerpts are included for inspection. Replay executes their archived native outputs directly. No claim to rebuild the entire upstream archive.
* [Origin's feedback driver](source/origin/feedback.py) reconstructs the fixed body and uses the interpreter repeatedly, including the erased shutter, disabled actuator and wrong-wire tests. It compares its step and receipt ledger to the original. The native Controls file also runs. [contract.py](contract.py) verifies the numerical conversion and every admissible within-layer order against the published fold implementation. Its fault filter is a specified product interface, distinct from an upstream device.
* [plates.py](plates.py) regenerates PNG, SVG and the offline explorer from the computed data. [browser_check.py](browser_check.py) runs without network access. It checks both ranks and all input pairs, rotation, apertures, sizes, routes, orders and responsive layouts.

## Upstream file map

The following paths use exact blobs. The native and evidence subdirectories of Blueprint are flattened for this bundle. Their file contents were verified against the Git blobs.

| Local paths | Upstream commit and path |
|---|---|
| `source/model.py` | `1de3bbdb966de3ddeae707baa2409192584df6bf` · `new/dynamical-grounding/source/model.py` |
| `source/blueprint/{Capture.lean,guard.py,phase.py}`, native programs and logs | `c614edacdb2229f35dc0d9cce7c4d2b0b23d9233` · `new/blueprint-pairfold`, `native` and `evidence` |
| Other `source/blueprint/*.lean` | Same commit · `new/blueprint-sparse/lean` |
| `source/origin/*` | `3eda758f10c4892bb90244fb9bc154155ea9f23f` · `new/relational-origin/obligation` |
