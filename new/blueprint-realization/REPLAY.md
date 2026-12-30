# Reproducing report 02

Use Rust and Cargo 1.90, Lean 4.36, Python 3.12 and the locked crates.
The factor checks and HTML generation use the Python standard library.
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

The archived evaluator relies on the existing December replay's replacement core. The native files use existing grammar. The new Rust code is a separate crate importing the previous Blueprint answer types. It compiles live wires directly from [evaluated Dispatch columns](evidence/dispatch.json). The [signed program](fixtures/Return.obl) and [reference partitions](fixtures/classes.csv) are unchanged peer bytes. See [pinned sources](evidence/peers.tsv).

## Individual checks

```sh
cargo fmt --check
cargo clippy --release --locked --no-deps --all-targets -- -D warnings
cargo test --locked --release
for ex in chain lift pulse signed scaling giant
do
  cargo run --locked --release --example "$ex"
done
python3 -B positive.py
python3 -B native/check.py "$d/native/target/debug/obelisk-lang"
for proof in Reversible Positive Interval
do
  lean -DwarningAsError=true "lean/$proof.lean"
done
python3 -B visual/build.py
python3 -B visual/check.py
```

The integrated verifier runs the tests and all six examples, replays the native programs and both receipts, builds the figures and HTML in scratch, and optionally tests every panel offline in Chromium. The separate formatting and Clippy commands are development checks. All deterministic CSV fields must match. Timings are measured anew. The published plots preserve the recorded measurements.

## Lean boundary

The standalone proofs use Init and print their axiom dependencies. For each native program, raw certification emits a proof then fails at the missing unused `StandardComplexity` import. The verifier checks the failure, exact raw file, removal of only that one line, strict Lean acceptance of the copy and exact axiom output with no sorryAx. Original diagnostics include the build machine's search paths. The diagnostic comparison uses the first two lines. See [both sets of certificates](evidence/cert/). These are checks of the evaluated columns. The global capacity proof and positive cone criterion are in the mathematical report.

[Full recorded log](evidence/verification.log) · [Return to report 02](REPORT-02.md)
