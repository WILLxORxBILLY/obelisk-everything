# Replaying Blueprint 13

Start at the extracted archive root. Check `sha256sum -c --quiet SHA256SUMS` and enter `new/blueprint-reference`. A full branch checkout with earlier studies present works from that same subdirectory. Use Python 3.12 with assertions enabled, Rust, Cargo and rustfmt 1.90, Lean 4.36.0, Bash, xz, and the dependencies of the pinned Cargo project. The optional browser check requires Python Playwright and Chromium. The archive includes historical inputs and compiler source. It excludes toolchains and package caches.

## Run from the frozen sources

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

Omit `--browser` to skip interactive browser checks. The default runs one large native file at a time. Add `--jobs 3` if memory allows three concurrent interpreters. The [recorded replay](evidence/recomputed.log) used three. The alternate command `python3 -Bu verify.py --receipts-only --browser` rebuilds the sources, expected outputs, mathematical and UI controls, Rust checks and Lean certificates without invoking the old interpreter. It is explicitly weaker.

To inspect a raw program and run the independent client after building the interpreter, use

```sh
xz -dc native/Twin1.obl.xz > "$d/Twin1.obl"
exe="$d/engine/target/release/obelisk-lang"
"$exe" run "$d/Twin1.obl" > "$d/Twin1.json"
"$exe" run native/Recall.obl
"$exe" run native/Resample.obl
"$exe" run native/LearnOne.obl
"$exe" run consumer/Aliases.obl
python3 -Bu consumer/check.py "$exe"
bash cross.sh "$exe"
```

## What is executed

* [verify.py](verify.py) checks hashes for the historical checker and engine, compares the dictionary and rebuilds the schedule and six single-file programs. [native.py](native.py) requires every named reading, its expected bits, the source digest and the engine result. The six installed test files contain their own input declarations. Python emits, launches and checks. It makes no runtime routing decisions.
* [issuer.py](issuer.py) imports the earlier Dense Open. Running `python3 -B issuer.py "$d"` writes `link.bin` and the JSON ledger with all phase boundaries. The linker specializes a small fixed assignment syntax at build time and keeps named operations intact. The final programs run without the linker. `consumer.py` has no import of the producer.
* [check.rs](check.rs) uses an independent bit-sliced model on 66 batches of 64 calls, verifies pulse targeting, ABI source restrictions, cuts, reversal, link counts, typed starts and the geometry. [identification.rs](identification.rs) checks all 258,048 entry/actor triples and 16,515,072 reconstructed images, including zero. These exhaustive geometry tests do not enumerate the 68-bit population.
* [Lean index](lean/README.md) details the scope of each proof and [printed dependencies](lean/axioms.txt). Use `bash lean/verify.sh` and `(cd consumer && lean -DwarningAsError=true Ticket.lean)`. There is no assertion of a formal end-to-end verified compiler.
* [Consumer checks](consumer/results.log) cover both lifts at every address across two installations, aliasing, a required type rejection and disabled contact or return. [Reuse checks](consumer/reuse.log) cover all 64 initial handles. [Event checks](evidence/boundary.log), [receipt reopening](evidence/recall.log), [probe programs](evidence/ident.log) and [peer controls](evidence/cross.log) separate the trust and observation assumptions.
* [Execution atlas](visual/index.html) runs offline. Its examples and register tape can be inspected with [these instructions](visual/README.md). It is an independent presentation and replay. None of its controls is used as a native selector.

The [six large run records](evidence/native.log) list name, packet, actor A, actor B, lane, private bitset with site 1 at bit zero, source bytes, lines, checked bits, source SHA-256, post-header digest, post-load digest and sorted expected-output digest. The private bitset is part of the test installation. It is never supplied to B as a numeric word.

