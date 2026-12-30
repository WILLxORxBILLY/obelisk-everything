# Reproducing report 01

Use Rust and Cargo 1.90, Lean 4.36, Python 3.12 and the locked crates.
The graph checks and HTML generation use the Python standard library.
For UI tests install Python Playwright and provide a local Chromium on
PATH. No network access is required with a populated Cargo cache.

From this directory, with a prior [December 21 replay](../blueprint-dec21/README.md)
that contains `target/debug/obelisk-lang` and `olean/ForceDictionary.olean`,
run the following command. Omit `--browser` to skip only the optional
Chromium interactions.

```sh
python3 -B verify.py /path/to/dec21-replay --browser
```

To create the dependency replay from the extracted bundle, use a fresh
scratch directory as follows.

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/native" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -B ../blueprint-dec21/verify_native.py "$d/native"
python3 -B verify.py "$d/native" --browser
```

The archived evaluator uses the repository's obelisk-core stand-in. The
native command emits a [raw Lean certificate](evidence/cert/Memory.raw.lean)
and fails on its unavailable unused StandardComplexity import.
[Original diagnostic](evidence/cert/Memory.stderr). The verifier checks
that exact failure and compares the raw certificate to the new emission.
It removes only that import when comparing against the
[checked copy](evidence/cert/Memory.lean). Lean checks this copy using
warnings as errors. The certificates cover evaluated judgment columns.
They do not certify the entire compiler, generator or Rust receiver.

For independent checks run these from the study directory.

```sh
cargo test --release --locked -- --nocapture --test-threads=1
cargo run --release --locked --example native
cargo run --release --locked --example scaling
cargo run --release --locked --example limit
python3 -B graph/check.py
python3 -B graph/integer.py
python3 -B visual/check.py
```

The [combined log](evidence/verification.log) was captured with the
prebuilt evaluator and offline Cargo. The verifier rebuilds Joint from
its unchanged source, runs the two Lean developments, regenerates Rust
rows, checks the native generator and all outputs, checks the integer
and graph data and regenerates the explorer and six SVGs in scratch.
All deterministic benchmark fields are compared bytewise or as CSV
fields. Wall times are remeasured and checked for positivity. The
figures preserve the original measurements. The browser
test loads HTML bytes directly in Chromium, watches for unexpected
network requests, and exercises the controls without hosting a service.

## File map

* [Numbered report](REPORT-01.md) · [explorer](visual/index.html)
* [Receiver](src/lib.rs) · [restricted menus](src/menu.rs) · [tests](tests/receiver.rs)
* [Unit and aggregate proofs](lean/Memory.lean) · [integer lifting](lean/Integer.lean)
* [Native cases](native/README.md) · [native source](native/Memory.obl)
* [Joint labels and adaptation](graph/OBSERVABLE.md) · [integer cases](INTEGER.md)
* [Peer source hashes](evidence/sources.txt) · [benchmark inputs and output](evidence/scaling.csv)
