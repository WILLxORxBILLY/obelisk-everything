# Replay Blueprint 31

Use the extracted `Obelisk-Fresh-31` directory. Pinned sources and data are included. Tested on Linux with Python 3.12, Bash, Node 24, Swift 6.0.3, Cargo 1.90, Lean 4.36.0, and the locked Cargo dependencies cached. Keep assertions enabled. No Git checkout is needed for the tests. The optional visual checks require Python Playwright and Chromium. Set CHROMIUM if needed.

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-sweep31
python3 -Bu replay.py --browser
~~~

Without `--browser` the script still runs the JavaScript numerical checks. It builds the archive interpreter and Swift bridge from the pinned sources in temporary directories. Supplying `--exe /absolute/path/to/obelisk-lang --finite /absolute/path/to/finite` skips those builds and the historical payload comparison. The new Rust receiver, generated Lean lists, native judgments, parity synthesis and tape controls still run. The [cold receipt](cold.log) covers the whole mathematical and native suite and the original atlas. The final distributed replay also regenerates the parity studio. Thread completion order and cargo timings can vary.

## Run an actual circuit

~~~sh
echo '{"inputs":2,"gates":[[0,1]],"expect":1}' | python3 -B compiler/strict.py > /tmp/test31.tape
cargo run --locked --release --quiet --manifest-path rust/Cargo.toml < /tmp/test31.tape
echo '{"inputs":2,"gates":[[0,1]],"expect":1}' | python3 -B four/pitch.py > /tmp/compact31.tape
cargo run --locked --release --quiet --manifest-path rust/Cargo.toml < /tmp/compact31.tape
~~~

The five output fields give physical sites, instructions, peak occupied word count, final occupied word count and exact number of histories. The pinned output-one result is one. Change the pin to zero for three. Omit the final question with `"expect":null` for four. See the [format](compiler/README.md). For explicit inverse testing append `===` on a separate line then one line of length digits, one per instruction including zero for a tap-only block. [Cross](checks/cross.py) shows the exact call. This substitution test expects every one-digit change to fail, a property of the specific clearance test.

## Issue a history and run the native controls

~~~sh
echo '{"inputs":2,"gates":[[0,1]]}' | python3 -B compiler/barrier.py > /tmp/formal31.json
echo '{"inputs":2,"gates":[[0,1]],"cases":[0,1,2,3],"minimize":true}' | python3 -B compiler/emit.py > /tmp/issue31.obl
"$OBL" run /tmp/issue31.obl
"$OBL" run native/FusedE.obl
"$OBL" run native/FusedU.obl
"$OBL" run native/Pins.obl
~~~

For manual invocations set OBL to the compiled interpreter. `barrier.py` reads just the circuit. The affine coefficient integer uses bit zero for one, followed by the input bits and then the successive products. In `emit.py`, cases are an explicit list of input words in little-endian variable order for the case-vector interpreter. The generated route is a list of three bits per length, low bit first. The two fused controls include four genuine and four deliberately disturbed lanes each. The pins program acts on row coefficients modulo two.

## Inspect or reproduce the mathematical proof components

~~~sh
python3 -B lean/check.py
lean lean/Pins.lean
python3 -B two/check.py
python3 -B two/canonical.py
python3 -B two/volume.py
python3 -B two/pins.py
python3 -B two/exhibit.py
python3 -B pairs/check.py
python3 -B four/find.py
python3 -B atlas/check.py --browser
~~~

For the longer eight 24-site synthesis controls run `python3 -B two/pins.py --large` and compare [the log](two/extended.log). The integrated replay runs the smaller constructive examples, including the complete five-site transition comparison. [Raw programs](native/), [receipts](evidence/), [local transfer proofs](lean/), [ranked templates](four/) and [the exact tests](checks/) are included. `dist.py` produces a deterministic source ZIP excluding delivery directories. The combined HTML reader is generated separately from the checked-out sources with Pandoc and embeds both interactive programs and all three plates.
