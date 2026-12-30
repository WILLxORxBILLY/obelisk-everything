# Reproducing report 04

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

## Run an allocation

```sh
cargo run --locked --release < example.json
cargo run --locked --release < precision.json
python3 -B spectral.py example.json
python3 -B check.py
cargo test --release --locked
cargo clippy --all-targets --locked -- -D warnings
```

The binary allocator accepts a positive state count `states` and incoming `rows`. Each row is `[letter, target, sources]`. IDs start at zero, each source has at most one target per letter, each fibre is listed once and omitted edges are disabled. Use radix 2 and letters 0 and 1. The optional integer `precision` requests the [bit scheme](ALLOCATION.md). Each optional `probes` entry supplies a letter, source and decimal-string copy ordinal. The response is a target, decimal-string copy and digit, or null for a disabled step or invalid copy. Each successful probe is reversed and checked. No menu of future answers is stored.

Read `exact` as a certificate of equality between the returned lower and upper **vectors**. A false value leaves exact allocation open. A zero `excess_bits_at_most` still certifies optimal bits. `factor` is the proved uniform copy bound. The LP evidence includes the original primal and dual data, sink rays and any auxiliary slack LP. See [03A](../blueprint-cyclic/CERTIFICATES.md) for its integer checking identities. The general growth command accepts arbitrary explicit letters and a positive integer radix. The first 19 graphs are read from the included [earlier data](../blueprint-cyclic/evidence/controllers.jsonl).

## Verification scope

[verify.py](verify.py) executes the four native programs with the inherited December replay, including its replacement obelisk-core dependency. It compares native receipts byte for byte. It reproduces the missing `StandardComplexity` import diagnostic, verifies the raw source and checks the adjusted certificate obtained by deleting exactly that unused import. The first two diagnostic lines are compared because search paths vary. Raw and adjusted artifacts are under [evidence/cert](evidence/cert/). The standalone Lean file uses Init. See [Lean scope](lean/README.md) and [native scope](native/README.md).

The verifier reconstructs spectral records, runs the independent arithmetic checks, Rust tests and two command examples, and repeats timing measurements. It requires equality of the deterministic fields. Timings vary. The atlas rebuild uses the supplied frozen timing CSV. Optional Chromium checks run offline with the rebuilt page. [Exact run log](evidence/verification.log) and [peer file identities](evidence/peers.tsv) accompany the results. Verify the whole extracted archive by running `sha256sum -c SHA256SUMS` from its root.
