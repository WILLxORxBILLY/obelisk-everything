# Checkpoint and replay

[Result](README.md) · [Checksums](SHA256SUMS) · [Run ledger](evidence/replay.txt) · [Lean axiom output](data/axioms.txt) · [3D laboratory](index.html)

## Standalone archive

Enter the extracted `Obelisk-operational` directory. Source, native controls, generated examples and the two pinned compiler trees are included. Toolchains and third-party packages are external. Previously downloaded dependencies permit `cargo build --offline --locked` as well.

```bash
set -euo pipefail
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
(cd compiler/w/fundamental/rust && cargo build --locked)
export B="$PWD/compiler/w/fundamental/rust/target/debug/obelisk-lang"
tmp=$(mktemp -d)
bash replay.sh > "$tmp/run"
diff -u evidence/replay.txt "$tmp/run"
```

## Repository checkout

From `new/operational-geometry` with access to the pinned historical tree run

```bash
set -euo pipefail
sha256sum --quiet -c SHA256SUMS
tmp=$(mktemp -d)
bash native-build.sh "$tmp/build" "$(git rev-parse --show-toplevel)"
export B="$tmp/build/w/fundamental/rust/target/debug/obelisk-lang"
bash replay.sh > "$tmp/run"
diff -u evidence/replay.txt "$tmp/run"
```

The reference environment used Linux x86-64, Rust and Cargo 1.90.0, Python 3.12.14 with assertions enabled, Lean 4.36.0, Matplotlib 3.10.8 with DejaVu, Playwright 1.62.0 and Chromium 156.0.8078.79. The mathematics checks require only the Python standard library and Lean Std. The image and browser passes require the listed graphics and test packages. Use `CHROMIUM` to override `/usr/bin/chromium`. `CHECK_UI=0 bash replay.sh` omits the browser check. Plot and transcript bytes can change across versions. Open the downloaded HTML directly, with no external library, service, or network connection.

## Checks and limits

The commands below ran locally and exited 0. See the run ledger for counts and source hashes. The expected failed judgments in the inverted controls are part of the pass criterion.

* `lean Operational.lean` reports thirteen declarations. Eight use no axioms, four use `propext` and `Quot.sound`, one also uses `Classical.choice`. No placeholders, native decision axioms, custom axioms or Mathlib. The seven-probe elimination and the 120-charge tuple criterion run by kernel reduction. The proof assumes the supplied five-site path, the meaning of the exterior bits and the stated charge count. The arithmetic gauge lemma checks the integer cancellation, with the real result proved in the text. The full census, acquisition minima, general reconstruction and hardware boundary have written proofs and executable controls rather than a claim of end-to-end formalization.
* `python3 native_check.py "$B"` regenerates the two small sources in memory, checks and runs both and the original entropy control. It compares input digests, all 83 judgments and 1,324 trial bits, and flips one real conclusion per file to require failure. `python3 processor.py "$B"` verifies the lifted bank and regenerates the compressed sources, checks and runs the upstream service with two payloads, compares 30,498 bit results and checks four more judgments. The core interpreter is used for the algebra. Only the declared response channel is charged to the classifier. Test instrumentation can see additional data.
* `python3 independent.py` changes individual inputs, checks eight disjoint rival obstruction sets, counts charges from scratch over every surviving boundary triple, checks interval lower bounds by direct subset search, tests the entropy identity in exact arithmetic, the 64-class representation and the growing hidden-link family.
* `python3 audit.py` enumerates all triples afresh, checks the pinned catalogue, tests every symmetric output partition, optimizes both interval and arbitrary-sum panels, and evaluates all 378 reader-assisted tests over the actual lifts. The latter are grouped only after computing their joint records. `data/lab.json` contains the display models, pinned records and multiplicities of mixed-test answers. Programs use the bank masks in the parent order, the exterior three slots in canonical column order for the audit and the actual displayed order in each illustration.
* `python3 plates.py` produces two static SVG and PNG pairs and an offline interactive laboratory with synchronized three-dimensional projections. `python3 browser_check.py` checks 30 responsive layout combinations, 140 mode and model views, the complete panels, rotation, undo, reset, three role settings and script errors. The laboratory offers an audit view of hidden inputs, not an information source available to a blinded device.

## Provenance

The parent is [205315ff](https://github.com/WILLxORxBILLY/obelisk-everything/tree/205315ff8f069cc7f62ba44630e46e5d85cb8e47/new/geometry-identifiability). The following inputs were byte-compared with the cited source commits.

* `source/model.py` and `source/pins.tsv` are the parent's model and `evidence/pins.tsv`.
* `source/blueprint/{access,couple,echo,geometry,machine}.py` are from [Blueprint 12](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact). Only the direct service and its dependencies are invoked. The packet-coupling and historical delivery scripts aren't required.
* `source/Incidence.obl` is from [entropy Report 28](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89bbc4144e756157d0945c633e8afc4508d3f894/new/entropy-geometric-frontier-20261228/glue/native/Incidence.obl).
* The [language tree](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust) at `fb4005dcd47245e9395014c049f1dfdba70d6698` uses the [archive stand-in](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d92abba426b55635cc47e15e88d22c280556e9bf/obl-20261223/obl/obelisk-core-stand-in) at `d3fa6b7f50383c662c439463be8903eea9ac8aa5` for the unavailable original core. Both are extracted unchanged at `d92abba426b55635cc47e15e88d22c280556e9bf`. The build script and archive packer follow the parent checkpoint.
* [Origin 35–37](https://github.com/WILLxORxBILLY/obelisk-everything/tree/abee4abf4163173bb34f3970cf8d37a7c98df32e/new/relational-origin) distinguish a local service premise, persistent ordered construction identities and the erasure of occurrence information even from continuing value receipts. The cohort premise here pertains to a specified trial and never certifies global service. [Observer 33–35](https://github.com/WILLxORxBILLY/obelisk-everything/tree/910784a0b4295e16e9ff8af03d473c9ba7bada44/new/observer-composition) distinguish mixed access, role queries and moving reference execution. Their universal controllers are separate from the selected Blueprint test.

The work claims no external priority, physical realization in hardware, global completion of the universe of calls, or identification of a spacetime dimension.
