# Evidence and replay

[Result](README.md) · [Exact output](evidence/replay.txt) · [Runner](replay.sh) · [File digests](SHA256SUMS)

## What was checked

| Claim | Evidence | Boundary |
|---|---|---|
| Reuse, associativity, spanning-family test and unique atom frame | [Reuse.lean](Reuse.lean), `Reuse.Bank.rigidity` and `unique` | Finite enumeration of the underlying space as a list, separated binary pairing, represented symmetric cubic, diagonal calibration. Existence of its representing map by finite duality is a written step. No supplied unit, atom list or orthonormal frame. |
| Complement cancellation, the compensated four-factor counterexample, weights and bit lemmas | [Return.lean](Return.lean) | Kernel proofs of the displayed subclaims. The extension to arbitrary wiring, counting arguments and reduction of the sixteen-point slice to rank-one and rank-two forms are written proofs. |
| Classification, sharp rejection and all-rank bounds | [Theory](Theory.md) | Written algebra. No all-rank claim that every failure contains the six-vertex example. |
| Exact sizes at ranks 3 through 9 | [links.cpp](links.cpp), [panels.cpp](panels.cpp), [audit.py](audit.py) | Exhaustive compatible-link search and minimum-degree enumeration. Python independently reconstructs all tensors through six and samples the larger catalogues, checks every distinct failure graph for a biclique, verifies all embedded bicliques and checks frame counts against group orders. |
| General directions | [directions.py](directions.py), [directions.cpp](directions.cpp) | Search modulo symmetry for smaller panels with counterexamples, independent tensor evaluation of the winning panels. See [data](data) for the complete rank-six bank, census digests, examples and failed smaller cases. The large catalogues are regenerated temporarily. |
| Positive closure, allowable responses, return costs | [charge.py](charge.py), [routing.py](routing.py), [no_unit.py](no_unit.py) | Independent orthonormal enumeration on both physical banks. Exact comparisons of frames, positive profiles, wiring and panel counts. The model and the proofs are in [Return](Return.md) and [UnitFree](UnitFree.md). |
| Native expressions | [native.py](native.py) and [fixtures](native) | Source regeneration, input SHA-256, exit status, judgments and independent read values. For each new program we reverse the first claim and require rejection with status 2. No proof of physical grounding. |
| Interactive and static output | [render.py](render.py), [browser_check.py](browser_check.py) | Byte reproduction of HTML, SVG, PNG and data. Chromium runs offline across 52 products and 64 selectors, panel deletion, seven wirings per bank, clone control, light and dark at four widths. |

Lean 4.36.0 runs from `Std` with no Mathlib download. The printed dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`. No admissions or added axioms in the new proofs. The replay also checks the peer omission theorem from its reduced matrix hypotheses. Its upstream deprecation diagnostic is omitted from the deterministic log. Full native counts are below. One read position means one entry compared with the independently predicted output.

| Program | Satisfied judgments | Checked positions |
|---|---:|---:|
| Six | 84 | 2,268 |
| Eight | 112 | 3,584 |
| Cubic | 66 | 198 |
| Peer Omit | 0 | 3,456 |
| Peer Shadow | 12 | 5 |

The Omit program issues reads only. The new Cubic program computes adversarial candidates as redundant sums of lawful primitives. It supplies no evidence for their existence as a single elementary installation. Six and Eight exercise the stated wiring with explicit internal connections. Replayed values cannot distinguish an exact external copy. Physical release, routing, persistence and completeness need independent justification.

## Sources and versions

* [Packet at 72909559](https://github.com/WILLxORxBILLY/obelisk-everything/tree/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier). The [selected files](source/packet) include the two original checks and JSON outputs, compared byte for byte. Only the local FOCUS copy trims trailing spaces on two lines. Follow the pinned packet link for its sibling documents.
* [Parent model](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/source/model.py) copied unchanged as `source/model.py`. The little-endian integer `1 << i` denotes axis $i$. Graph endpoints in tables start at zero.
* [Origin aperture files](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c9462f7ec07d00487893bb1cd5bac5a8f4581716/new/relational-origin/aperture) copied unchanged in [source/origin](source/origin). [Return](Return.md) links the exact Observer, Origin and Blueprint reports used in the argument.
* [Build script](native-build.sh) checks the interpreter and core stand-in tree IDs `fb4005dcd47245e9395014c049f1dfdba70d6698` and `d3fa6b7f50383c662c439463be8903eea9ac8aa5` at `d92abba426b55635cc47e15e88d22c280556e9bf`. Only those sources are built in a fresh directory.

Tested on x86-64 Linux with Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8 and DejaVu fonts, g++ 14.2.0 in C++20 mode, Node 24.22.3, Lean 4.36.0, Rust and Cargo 1.90.0, Python Playwright 1.62.0 and Chromium 156.0.8078.79. Set `CHROMIUM` if the binary is elsewhere than `/usr/bin/chromium`. Toolchains, fonts, system libraries and external Cargo registry dependencies are not bundled. Use the matching environment for byte-identical graphics and logs. Keep Python assertions enabled.

## Standalone archive

Run inside the unzipped `Obelisk-reuse` directory. Cargo can use `--offline` with a populated dependency cache.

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

## From the research branch

Start inside `new/reuse-rigidity` with the pinned build trees available in the Git object store. The optional final command builds the standalone archive from committed contents.

```bash
set -euo pipefail
sha256sum --quiet -c SHA256SUMS
tmp=$(mktemp -d)
bash native-build.sh "$tmp/engine"
export B="$tmp/engine/w/fundamental/rust/target/release/obelisk-lang"
bash replay.sh > "$tmp/log"
diff -u evidence/replay.txt "$tmp/log"
python3 bundle.py "$tmp/Obelisk-reuse.zip"
```

A successful replay exits zero with `Replay complete`. The log is captured from this sequence. The shorter tests `lean Reuse.lean` and `lean Return.lean` only need Lean. All normative assumptions are explicit in the written results. No external priority claim is made.
