# Reproducing report 05

Use Rust and Cargo 1.90, Lean 4.36, Python 3.12 and the locked crates.
Install SymPy 1.14.0 for exact polynomial checks. HTML generation uses the standard library.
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
cargo run --release --locked < example.json
cargo run --release --locked < precision.json
cargo run --release --locked --example export
cargo run --release --locked --example compose
cargo run --release --locked --example scaling
python3 -B audit.py
python3 -B gap_check.py
python3 -B width_check.py
python3 -B size_check.py
cargo test --release --locked
cargo clippy --locked --all-targets -- -D warnings
```

As in [04](../blueprint-binary/REPLAY.md), supply `states` and incoming `rows` of the form `[letter,target,sources]`. Labels are zero-based. The alphabet is 0 and 1. Each listed fibre is nonempty and complete. A source can have at most one destination per letter. Unlisted calls are disabled. Use radix 2. Optional `probes` each give a letter, label and decimal-string copy. A successful result is a target, local copy and reversal digit, checked by undo. A disabled or out-of-range proposal gives null.

The default solver prices the [selective marks](GUARDS.md). Optional positive integer `precision` requests relative bit excess at most its reciprocal, using lower refinements as needed. Large precision may be slow. `exact` certifies equality of the returned vectors. When false the upper may still be optimal. `excess_bits_at_most` counts only the possible excess of the globally packed live index over the optimum. At binary radix two the regime `critical` comes with an obstruction. The other regime supplies the vectors and LP evidence. [Audit](audit.py) checks the emitted bounds for the saved graphs. Its `audit(record)` entry point accepts the graph and bounded allocation record, independently of action probes. Bind the graph to the intended source before trusting the result. Use normal Python with assertions enabled.

## Evidence boundaries

[verify.py](verify.py) repeats the two CLI runs and all examples, remeasures the seven-trial medians and compares timing-independent fields. Each dispatch/undo timing is per call in batches of 1,000. Frozen measurements are retained for deterministic visual rebuilding. The verifier checks eleven SVGs, the offline HTML and optionally Chromium interactions.

[Arms.obl](native/Arms.obl) runs the binary ambiguity example. [Penalty.obl](native/Penalty.obl) computes opposite rounding increments modulo four for singleton child bits and a two-bit parent. The native inputs are data. Neither program extends the language. [check.py](native/check.py) reconstructs both sources and all columns and judgments using the report 04 receipt parser. It also checks collision evidence and source hashes. The verifier replays the earlier Shift, Undo and Sync columns used by the new controls.

With the recovered December evaluator and its inherited obelisk-core dependency, raw certification requests the unavailable `StandardComplexity` import. The verifier compares raw Lean sources, the common diagnostic prefix and the adjusted certificates with only that unused line deleted. Strict Lean then checks those files and reproduces the independent [34 axiom reports](lean/One.axioms.txt). The raw sources, adjusted sources, stderr and logs are under [evidence/cert](evidence/cert/). The peer file named Arms.lean is a distinct source in the archive's verification directory. The peer files were read and hash-pinned. The replay does not build their entire projects.

All commands above run in `new/blueprint-one`. From the extracted archive root first run `sha256sum -c SHA256SUMS`. [Full verification log](evidence/verification.log).
