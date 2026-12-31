# Replaying Blueprint 12

Use the supplied archive or this checkout with the earlier studies available. Verify `SHA256SUMS` from the archive root, then run in `new/blueprint-contact`. Python 3.12 with assertions, Rust/Cargo 1.90 with rustfmt and Clippy, Lean 4.36.0, Bash, xz and the dependencies of the locked Cargo packages are external. The optional browser check needs Python Playwright and Chromium. The bundle includes frozen compiler sources and earlier programs. There is no replacement engine.

## Historical interpreter and full verification

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

One interpreter runs at a time unless `--jobs 3` is specified. Several large files can require substantial memory. The verifier builds the locked historical binary, checks the original dictionary, invokes all small programs including a required type error, regenerates every compressed source, and rechecks every named audit bit in the 24 large single-file runs. The archive staging step verifies historical inputs. The receipt mode below repeats the Rust, Lean, visual, mathematical and generation checks without compiling or invoking the old interpreter.

```sh
python3 -Bu verify.py --receipts-only --browser
python3 -B geometry.py
bash lean/verify.sh
cargo test --release --locked -- --nocapture --test-threads=1
CONTACT_COMPACT=1 cargo test --release --locked --test physical
```

Individual full programs decompress to normal .obl source. For example, after the engine build run

```sh
xz -dc native/live/BusOne.obl.xz > "$d/BusOne.obl"
"$d/engine/target/release/obelisk-lang" run "$d/BusOne.obl" > "$d/BusOne.json"
python3 -Bu echo.py "$d/engine/target/release/obelisk-lang"
```

## Directory and wire guide

All command inputs are least significant bit first. Law bits are upper-triangle edges in lexicographic order of axis pairs. The next six bits are the singleton chart values. Replace only the initial constants and input readings of the six arithmetic files for new bindings. Their outputs begin with validity. The live files bind a physical comparison matrix and input profile rails. Each program is a complete command, with static addressing. A passing run also requires the external verifier's exact expected-value checks.

| Native file | Input | Payload on acceptance |
|---|---|---|
| [Pack](native/Pack.obl) | 21 coefficients | 19-bit index |
| [Expand](native/Expand.obl) | 19-bit index | 21 coefficients |
| [Load](native/Load.obl) | 21 coefficients, six-bit fresh name | 45-bit leaf |
| [Join](native/Join.obl) | 21 coefficients, two packets | 45-bit parent |
| [Split](native/Split.obl) | 21 coefficients, one parent | Two 45-bit packets |
| [Open](native/Open.obl) | 21 coefficients, one packet | Six-bit root and three-bit cherry count |

[Small controls](evidence/witness.log) include the three-name triangle, seven-name ambiguity, rejected cast, calibration and the hidden reference. Each small row has a filename, source SHA-256 and expected readout digest or rejection string.

| Source and log | What ran |
|---|---|
| [access.py](access.py) · [12 runs](evidence/live.log) | Load, two successful-only operations, two Open and undo cases, two Splits, two Joins, padded Split, equal-value Join refusal and literal undo of a successful Join |
| [couple.py](couple.py) · [4 runs](evidence/couple.log) | Index cut, coefficient clearance, reconstruction and Open under two contexts, literal packet 11,089 and out-of-range input |
| [echo.py](echo.py) · [4 runs](evidence/echo.log) | Off, address 63, and endpoint 15 with two private answers |
| [small.py](small.py) · [2 runs](evidence/small.log) | Same junction and program under a fresh and a shifted chart |
| [compact.py](compact.py) · [2 runs](evidence/compact.log) | Minimum ordered scratch for both typed exchanges |

Each large log row gives fixture, law, chart, turns, profile sums, assigned expressions, source bytes, checked bits, full source SHA-256, program-body SHA-256 after the model header, sorted expected readout SHA-256, and JSON stage totals. Combined they give 13,848,652 turns, 31,086 sums and 2,151,984 audit bits. Each audit compares against eight spanning vectors. Checkpoints include the bits of all scratch slots where claimed. Repeated reads and source serialization are instrumentation. They never decide which actor to issue.

[Arithmetic and rail test results](evidence/rust.log) separate all 2,621,440 calibration submissions and 3,941,020 typed comparisons from 64-lane turn simulations. [Address tests](tests/contact.rs) cover 9,216 full scans, 580,608 site encounters and 41,803,776 transported triples. The exhaustive statement applies to the indicated domains. Nobody enumerated all 26 trillion packets. [Lean notes](lean/README.md) identify the precise hypotheses of the 116 printed proof dependencies. Coded generation, the geometry enumeration and the actual interpreter checks are independently reproducible tests, outside the Lean kernel.

The branch is `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. The study starts after `aac7d7074db384bcb4fe9e27d01fef81d3e2c591`. [Pinned reports](peers/manifest.tsv) record original paths and byte hashes. Peer Markdown is archival and can contain links relative to its original branch. All active code, proofs and handoff documents are local.
