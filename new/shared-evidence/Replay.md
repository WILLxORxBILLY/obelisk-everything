# Reproduce the checkpoint

Open [index.html](index.html) locally for the four interactive views. There are no external requests. [The run ledger](evidence/replay.txt) records the pinned versions and exact results. The release uses Python 3.12.14 with Matplotlib 3.10.8, its DejaVu fonts and Playwright 1.62.0, system Chromium, Lean 4.36.0 with Std, Node 24.22.3, unzip, Git and ordinary GNU shell tools. Set CHROMIUM for a different Chromium executable. Exact image bytes require the same rendering stack. Use assertions. CLI builds here used Rust and Cargo 1.90.0, the pinned lockfile and a populated Cargo cache.

From this directory in the repository use a fresh output path.

```sh
sha256sum --quiet -c SHA256SUMS
bash native-build.sh /tmp/obelisk-shared-build
export B=/tmp/obelisk-shared-build/w/fundamental/rust/target/release/obelisk-lang
bash replay.sh > /tmp/shared-replay.log
diff -u evidence/replay.txt /tmp/shared-replay.log
```

Alternatively create a standalone source bundle from the committed checkout with `python3 bundle.py /tmp/Obelisk-shared-evidence.zip`. The output name must be unused. This includes the two pinned upstream Rust source trees and the research directory. In the extracted Obelisk-shared-evidence directory, use

```sh
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --offline --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
bash replay.sh > /tmp/shared-archive.log
diff -u evidence/replay.txt /tmp/shared-archive.log
```

If Cargo dependencies are absent, omit `--offline` for the first build. The language sources, proof operands, controller and trees are included. External compilers, system libraries, browsers and package caches are prerequisites. No GitHub access is needed for an extracted replay.

## What is checked

* [pins.py](pins.py) checks 57 archived input records including Git blob IDs. To independently resolve them in a repository containing all indicated objects, run `python3 pins.py --emit` in a disposable checkout. The original mixed-contact JavaScript is stored unchanged in a small ZIP to preserve whitespace. The controller archive contains the pinned parent subset. The trees are input certificates and are independently traversed. The original search that discovered them is not rerun.
* [replay.sh](replay.sh) works in a fresh temporary directory. It replays both coherent proofs plus the selected-square and seed enumerations. It runs [Shared.lean](Shared.lean) and reports axioms. No holes or custom axioms. Formal scope is the numeric and Boolean lemmas on residual equivalence, merge arithmetic, covering and tail costs, partition parity and observation equality. General proofs, optimality arguments, signed algebra and execution premises remain written arguments or executable finite checks.
* [battery.py](battery.py) validates source hashes and all public judgments, then inverts each judgment singly. Every inversion must fail at exactly the targeted index with all computed values unchanged. A separate denied source must be rejected before judgment. [Native receipts](data/native.json) distinguish these 37 specimens and 197 inversions from dynamically issued jobs without judgment lines. The 460 service jobs in the log exclude four chart captures, two square setups and 32 square data launches, eight seed utility shots, four seed panels and the individual repeated seed inspections.
* [bounds.py](bounds.py), [certificate.py](certificate.py), [slices.py](slices.py), [audit.py](audit.py) and [paired.py](paired.py) verify finite optima, codes, realization and coverage. [contacts.py](contacts.py), [square.py](square.py), [installation.py](installation.py) and [orbit.py](orbit.py) regenerate the contact, transport, sign and chronological records. Full numbers in [data](data/). [browser.py](browser.py) drives the offline atlas at narrow and wide layouts. The script compares every generated JSON, new native source, HTML and plate byte against the committed specimen and exits nonzero on mismatch.
* [LEDGER.md](LEDGER.md) records provenance and scope. The publication receipt is separate so the commit can be identified and checked after publication.
