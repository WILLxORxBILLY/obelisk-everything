# Reproducing report 06

Use Rust and Cargo 1.90, Lean 4.36, Python 3.12 and the locked crates.
HTML generation uses the standard library.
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

## Try it

```sh
export CARGO_TARGET_DIR="$(mktemp -d)"
python3 -B boundary.py > "$CARGO_TARGET_DIR/ports.jsonl"
cmp cases.jsonl "$CARGO_TARGET_DIR/ports.jsonl"
cargo run --release --locked < cases.jsonl > "$CARGO_TARGET_DIR/plans.jsonl"
cmp evidence/allocations.jsonl "$CARGO_TARGET_DIR/plans.jsonl"
python3 -B audit.py
python3 -B checks.py "$CARGO_TARGET_DIR/release/blueprint-port"
grep '"name":"guard-7-0"' cases.jsonl | python3 -B dispatch.py "$CARGO_TARGET_DIR/release/blueprint-port" 1 64
cargo run --release --locked --example scaling
cargo test --release --locked
cargo clippy --locked --no-deps --all-targets -- -D warnings
python3 -B glue.py
python3 -B width_check.py
python3 -B visual/check.py
```

## Input and output

The CLI reads one JSON object per line and produces one JSON object per line. This minimal example drops three readable bits on a known call.

```json
{"widths":[3,0],"edges":[[0,0,1]],"budget":0,"probes":[[0,"5"],[0,"8"]]}
```

The first probe maps source 5 to global destination 10 with digit 1. The second attempts a disabled call and returns null. All twelve codes, including four terminal copies, fit in four bits.

* `widths` gives actual residual payload bits per required mode. `edges` lists triples `[letter,source,target]`. Modes are zero based. Calls absent from the list are disabled. No source can have two targets for one letter. The input and receipt alphabets are binary.
* Optional `charts` override the default low-bit projection per edge using `[letter,source,rows,translation]`. Masks in `rows` and the translation are nonnegative decimal strings. Row zero produces the low output bit. The Rust library checks full row rank. The Python front end [boundary.py](boundary.py) first derives observable input coordinates from a raw affine specification and emits `bases` and `reads` for the caller. The Rust CLI consumes the reduced specification. It does not infer original domain equations from port names.
* `budget` is the maximum strict lower sweeps per transient solve. Each optional probe `[letter,decimalGlobalCode]` uses the feasible upper allocation. Success returns the destination global code and the digit after checking the inverse. Bad graphs and charts give error records. A non-surjective map can require explicit expansion. [dispatch.py](dispatch.py) takes the executable, desired excess bits and a sweep cap. Use it on legal feasible inputs. It rechecks each allocation with [audit.py](audit.py) and returns `reached`. A missed target can still have an executable upper.
* `bits` and `lower_bits` bracket the exact live optimum. `gap` measures certified possible excess. `equal` checks equality of the lower and upper **vectors**. The certificate verifier for the saved positive cases checks allocations independently of the optimizer. The negative test checks the particular saturation leak. Bind the graph and charts to the intended interface separately. Do not disable Python assertions.

## Verification boundaries

All paths are relative to `new/blueprint-port`. In the ZIP, verify `sha256sum -c SHA256SUMS` at the extracted root first. [verify.py](verify.py) reruns the evidence in a fresh temporary folder, honoring a caller-supplied Cargo target directory. It reproduces all 16 CLI examples, checks 12 dispatch trials and four mutations, compares 11 rows of exact scaling counts and remeasures the seven-batch medians. Wall times are samples. The HTML build uses the frozen [scaling data](evidence/scaling.csv) and [allocations](evidence/allocations.jsonl). Browser checks run offline.

[Boundary.obl](native/Boundary.obl) and [Erase.obl](native/Erase.obl) are executable finite controls. [native/check.py](native/check.py) regenerates source and independently checks columns, evidence, source digests and judgments using the Report 04 receipt reader. The earlier Sync, Shift and Undo data are also replayed. The inherited December compiler asks for an unavailable `StandardComplexity` module on certification. Each raw certificate is reproduced byte for byte and its diagnostic prefix checked. The sole change in each adjusted source is removal of that unused import. Strict Lean checks both adjusted files and the separate [integer-table proofs](lean/README.md). See [raw and adjusted evidence](evidence/cert) and [verification log](evidence/verification.log). No compiler source was changed. The graph reduction, sharper spare-depth arguments and escape theorem are written mathematical proofs with executable checks, outside the Lean formalization.

The archive includes selected [peer sources](evidence/peers.tsv) in `verification/peers`. Some of their own links point outside the selection. Their original commits are identified in the [report](REPORT-06.md). External toolchains and binaries are excluded.
