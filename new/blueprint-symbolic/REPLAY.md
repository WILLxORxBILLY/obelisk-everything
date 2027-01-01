# 26 · Running the compiler

The replay archive contains source, historical materials and receipts. Toolchains, Cargo dependencies and browser binaries are external. Verified on Linux with Python 3.12.14, Rust 1.90.0 and Cargo, Swift 6.0.3 in Swift 5 mode, Lean 4.36.0, Node 24.22.3, Bash and GNU sha256sum. Use Python assertions. Chromium on PATH and Python Playwright enable the browser checks. The separate reading edition uses Pandoc.

~~~sh
# From the expanded Obelisk-Symbolic-26 directory
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-symbolic
python3 -Bu replay.py --browser
~~~

The [driver](replay.py) builds the historical Swift routines and December Rust engine in temporary storage, replays the 77 historical programs, compares the five pinned peer scripts, regenerates and byte-compares the gate, symbolic wires, native files and Rust source, and runs the controls. The [blind synthesis](tests/blind.py) repeats generation in a directory stripped of prior tables. The interpreter and the original Core files are unchanged. See the [input ledger](LEDGER.md).

Omit `--browser` to retain Node checks only. Add `--history` to run the two preceding full research suites with browser checks and the freshly built engine. These have independent receipts for [24](evidence/blueprint-transfer.log) and [25](evidence/blueprint-derive.log). With verified binaries in hand, `--exe /path/to/obelisk-lang` skips the December engine build and archive regression and `--finite /path/to/finite` skips the Swift build. The finite binary must include the new force dispatch. The replay bundle needs no Git checkout.

## Direct entry points

~~~sh
python3 -B compiler/join.py AA CB CBAA
python3 -B compiler/join.py AB C CBA
python3 -B compiler/join.py A ACC EE
python3 -B tests/sweep.py | diff - evidence/sweep.log
python3 -B lean/replay.py | diff - lean/checks.log
d=$(mktemp -d)
bash core/build.sh "$d/finite"
rustc --edition=2021 -O -C overflow-checks=yes generated/service.rs -o "$d/service"
printf 'E ? AACB\nU ? CBAA\nE 0 1 0 ABCDEBCDA\n' | "$d/service"
~~~

The [join command](compiler/join.py) compares the product of two blocks to the third, including both signs and a separating start when one exists. The Rust challenge takes a reachable prefix, folds it through the generated wire, actually tries all five requests and undoes successes. The longer form accepts a roster, initial orientation mask, late target and witness flip bits and a complete legal word. The regression harness asserts its preconditions. Unlabelled reversal happens inside the gate. Counts on standard error summarize the batch.

~~~sh
# Set OBL to the December executable and FINITE to the rebuilt Swift binary
export OBL FINITE
export DEST="$d/output" GUARD="$d/guard"
mkdir -p "$DEST"/{generated,native,evidence}
python3 -B guard/build.py --out "$GUARD"
python3 -B compiler/synthesize.py
python3 -B compiler/emit.py
"$OBL" run "$DEST/native/Compose.obl"
"$OBL" run "$DEST/native/Join.obl"
~~~

Use [theorem inventory](lean/README.md), [gate diagnostics](guard/README.md), [recorded joins](evidence/joins.jsonl), [width tests](evidence/sweep.log) and [offline explorer](visual/index.html) independently. The [distribution builder](dist.py) writes a sorted ZIP with normalized timestamps, verifies every entry and excludes the delivery directories. The [static plates](visual/plates.pdf) are supplemented by the [degree threshold](visual/threshold.svg).
