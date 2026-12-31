# Reproducible checkpoint

[Result](README.md) · [Full ledger](evidence/replay.txt) · [File digests](SHA256SUMS) · [Offline atlas](index.html)

## Full replay

Use Linux x86-64, Rust and Cargo 1.90.0, Lean 4.36.0 on the ordinary path, **Lean 4.15.0** including `leanc` for the two original Ellis programs, Python 3.12.14 with assertions enabled, NumPy 2.3.5, Matplotlib 3.10.8 and its DejaVu fonts, Playwright 1.62.0 with Chromium 156.0.8078.79 at `/usr/bin/chromium`. Set `CHROMIUM` to override that path. Tool versions and font rendering affect the ledger and exact plot comparisons. The archive includes source, pinned Rust trees and lockfile. Toolchains, third-party packages and Cargo registry dependencies are external. The 4.15.0 Linux release archive used here had SHA-256 `af71a2569a9f68337de2434829b3008cd8e32c436e9cb6bd8c84a2c2ba3585c9`.

From the extracted `Obelisk-dynamics` directory use the commands below. Adjust the second Lean path to your installation.

```bash
set -euo pipefail
export ELLIS_LEAN=/absolute/path/to/lean-4.15.0-linux/bin
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
(cd compiler/w/fundamental/rust && cargo build --locked)
export B="$PWD/compiler/w/fundamental/rust/target/debug/obelisk-lang"
tmp=$(mktemp -d)
bash replay.sh > "$tmp/run"
diff -u evidence/replay.txt "$tmp/run"
```

With a populated Cargo cache the archive was also built using `cargo build --offline --locked`. In a full Git checkout enter `new/dynamical-grounding`, use the same two Lean installations, and instead run

```bash
set -euo pipefail
export ELLIS_LEAN=/absolute/path/to/lean-4.15.0-linux/bin
sha256sum --quiet -c SHA256SUMS
tmp=$(mktemp -d)
bash native-build.sh "$tmp/build" "$(git rev-parse --show-toplevel)"
export B="$tmp/build/w/fundamental/rust/target/debug/obelisk-lang"
bash replay.sh > "$tmp/run"
diff -u evidence/replay.txt "$tmp/run"
python3 bundle.py "$tmp/Obelisk-dynamics.zip"
```

Packaging uses the committed research directory from HEAD. The archive adds a commit identifier and an expanded manifest. The reference execution exited 0. The HTML has no network dependencies. The source packet's original links to its parent lane refer to the upstream repository.

## What is checked

* [replay.sh](replay.sh) compiles [PairFold](PairFold.lean) directly and checks [Walk](Walk.lean), [Operational](Operational.lean), [Binding](Binding.lean) and [Dynamics](Dynamics.lean) using Lean 4.36.0 and Std. The 37 printed dependency reports include seven new theorems. Only `propext`, `Quot.sound` and `Classical.choice` appear. No added axiom declarations, placeholders or native decision shortcuts occur in these proof sources. The walkthrough's general graph reconstruction, acquisition prices and affine classification have written proofs and exact computational controls. They are not all formalized. Neither the source compiler nor a physical apparatus is verified in Lean.
* [native.py](native.py) reconstructs [Plane](native/Plane.obl), [Aggregate](native/Aggregate.obl), [Residual](native/Residual.obl) and [Fold](native/Fold.obl) byte for byte. It checks native input digests, all judgments, expected read positions and an inverted verdict per generated file. [Alias](native/Alias.obl) and [RankTwo](native/RankTwo.obl) are unchanged controls. Use `"$B" run native/Fold.obl` for a single run. The optional `--write` argument to the Python verifier is excluded from replay.
* Fold carries 11 case lanes in parallel. Ten are the individual unit injections with integer scale eight. The eleventh is the signed 013 mixture with numerator weights $8,9,-3,3$. Literal endpoint names initialize the pair bits. Each tick adds adjacent states by sixteen-bit two's-complement ripple adders, using `other` and `change`. Every intermediate absolute value is bounded by $9\cdot4^5=9216$ through five ticks. The captured integer equals $16\cdot4^t y$ for unit coordinates. For the peer half-pair controls divide by $32\cdot4^t$. The stand-in does not have to execute rational matrix arithmetic or receive an expected answer as its input. Proof rows are added at the end.
* [path.py](path.py) checks the exact scheduled rows, determinant distribution, alternative placements, mixed positive mass preparations, upper bound on all entries, column rays and later responses. [inverse.py](inverse.py) independently expands powers on the two axes, tests rooted recovery, all simple graphs through six vertices against a specified endpoint target, all path orders and fixed-panel minima through six. [graph.py](graph.py) regenerates actual frame support and compares all pin transfer powers through tick 16. [independent.py](independent.py) uses direct NumPy binary matrix multiplication, subset closure and rational elimination from the positive controls. The program assertions are part of the check.
* [ellis.sh](ellis.sh) compiles the two unmodified 4.15.0 programs with `leanc -O3`. Their [observations](data/ellis.txt) are computation, not the output of a kernel theorem. [plates.py](plates.py) rebuilds the three SVG/PNG plates and self-contained HTML, then the replay compares every generated table and image bytewise. [browser_check.py](browser_check.py) runs offline, checks four viewport widths in both color preferences, the ten launches, calibration, center ambiguity, rotation, 310 paired state displays and numerical wave branches.

## Pinned inputs

* [v6 PairFold](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean), [06 Walk](https://github.com/WILLxORxBILLY/obelisk-everything/tree/8c95d95bc14fc9c6fee22a826e8e57540a87ff93/new/paper-frontier/06) and the complete [07 peer fixture](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b2371b26c67a71e43b98698e79f5e2e7bc29f05b/new/paper-frontier/07-walk). The packet generator is replayed in isolated Python. The JSON hash is `d8b7394b4c6b347db525601fc7a4f24a7eec4b9e54763b7c883559e096b1249c`.
* [Site binding](https://github.com/WILLxORxBILLY/obelisk-everything/tree/91eb665ace07d58bde5d238b1f445ea17c336891/new/site-binding) provides the two inherited Lean proof files, the two small native controls, `core.py`, `source/model.py`, `source/pins.tsv` and the build script. [Corrected Ellis inputs](https://github.com/WILLxORxBILLY/obelisk-everything/tree/736fd72d7954470df9ce7e4054fcecd3b29070e9/framework-20261223/checks/ellis/computed) supply `free.lean` and `leaning.lean`.
* The [interpreter base](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d92abba426b55635cc47e15e88d22c280556e9bf) supplies the language tree `fb4005dcd47245e9395014c049f1dfdba70d6698` and **stand-in core** `d3fa6b7f50383c662c439463be8903eea9ac8aa5`. Results concern this execution interface. No assertion of external research priority is made.
