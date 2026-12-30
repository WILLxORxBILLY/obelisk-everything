# Replaying Report 07

Open [visual/index.html](visual/index.html) directly for the offline explorer. The browser does not run the native compiler. It implements the dense plane and rank-four codec, explores the port populations and shows actual receipts from the evaluator.

## Full rebuild

In the extracted ZIP root first run `sha256sum -c SHA256SUMS`. Use Python 3.12 with assertions enabled, Cargo and Rust 1.90 with Clippy, Lean 4.36.0 and the pinned dependency versions. The optional browser check uses Python Playwright with `chromium` on PATH. Cargo needs a populated cache or access to download its locked crates. No Git repository is required in the extracted ZIP. Historical sources, input programs, module files and lockfiles are included. Toolchains, third-party crate caches, browser and compiled binaries are external.

From `new/blueprint-exterior` run

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/native" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -B ../blueprint-dec21/verify_native.py "$d/native"
python3 -Bu verify.py "$d/native" --browser
```

A prior December replay with `target/debug/obelisk-lang`, the scratch compiler sources and `olean/ForceDictionary.olean` can be reused as the last command's argument. Omit `--browser` to skip the interactive checks only. [verify.py](verify.py) builds the release evaluator there and uses a temporary directory for all generated images. Both versions of the dictionary must match. The program tests compare exact byte outputs. Build timing and local paths in [verification.log](evidence/verification.log) are incidental.

## Try a live operation

After the rebuild, in the same shell run

```sh
lang="$d/native/target/release/obelisk-lang"
bins="$CARGO_TARGET_DIR/release"
"$lang" run native/Plane.obl
"$lang" run circuits/Pair.obl
printf '[[0,0,0]]' | "$bins/emit" 4 0 push > "$d/push.obl"
printf '[[0,0,8],[0,0,0]]' | "$bins/wire" "$lang" "$d/push.obl" "$d/in.obl"
printf '[[0,0,0]]' | "$bins/emit" 4 0 pop > "$d/pop.obl"
printf '[[13,0,0]]' | "$bins/wire" "$lang" "$d/pop.obl" "$d/out.obl"
```

The first successful row emits key 13, index zero, domain mask 61680 and displacement 8. Actor zero fails. The inverse reads that successful key and index and returns root key zero, ordinal zero and actor 8. The last zero of the pop input is a format placeholder with no actor pins. Each case must fit the installed field widths. [Wire protocol](NATIVE.md) explains the six result fields. To execute the larger runs and compare every generated digest use

```sh
python3 -B circuits/replay.py "$bins" "$lang" "$d/images" > "$d/wire.jsonl"
diff -u evidence/wire.jsonl "$d/wire.jsonl"
python3 -B circuits/six.py "$bins" "$lang" "$d/images" > "$d/six.jsonl"
diff -u evidence/six.jsonl "$d/six.jsonl"
"$bins/factor" > "$d/factor.csv"
diff -u evidence/factor.csv "$d/factor.csv"
"$bins/product" > "$d/product.jsonl"
diff -u evidence/product.jsonl "$d/product.jsonl"
```

The ZIP also includes prebound rank-four modules in `generated/` at its root. They can be run directly. Each file has a batch of example inputs. The actual sequential transport test regenerates fresh bindings from the preceding outputs. The native and geometric ordinal orders differ as described in [07B](FACTOR.md).

## Reading the receipts

* [scaling.csv](evidence/scaling.csv) has a header. [ranks.csv](evidence/ranks.csv) lists ambient rank, time, actor-span dimension, occupied effects, minimum and maximum fibre sizes and total words. The ZIP verifier compares the lower-rank counts to the pinned Origin files when present.
* [cross.txt](evidence/cross.txt) checks the geometry against the expanded effect graph. [audit.txt](evidence/audit.txt) checks independent literal paths, the pair obstruction, product capacity arithmetic and gate totals. [Pair.json](evidence/Pair.json) contains all 64 native joint computations. [Native checks](native/check.log) include register ablations.
* [Lean](lean/README.md) gives an import-minimal independent proof. The historical native certifier has a separate missing import. See [07C](NATIVE.md) before interpreting the adjusted receipts. Do not add a dummy module to the search path.
* The [peer pins](evidence/peers.tsv) identify external source versions included at `verification/peers`. Some links within those excerpts point beyond the archive.
