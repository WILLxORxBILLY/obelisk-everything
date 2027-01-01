# 25 · Replay

The standalone ZIP includes this study, exact pins and the archived December language engine, examples and source manifests. Toolchains, Cargo dependencies and browser binaries are external. The run was verified on Linux with Swift 6.0.3 in Swift 5 language mode, Rust 1.90.0 and Cargo, Lean 4.36.0, Python 3.12.14, Node 24.22.3, Bash and GNU sha256sum. Browser inspection uses Python Playwright, Chromium and system fonts. See [Core setup](core/README.md). The optional reading edition uses Pandoc. Enable Python assertions throughout.

~~~sh
# From the expanded Obelisk-Derive-25 directory
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-derive
python3 -Bu replay.py --browser
~~~

The [driver](replay.py) checks the pin hashes, rebuilds Swift Core, exercises its negative controls, rebuilds the archived language in temporary storage, checks the 77 historical programs and runs the Lean, packed calibration and browser controls. It creates two separate compiler directories containing only the compiler sources, contract and prior Rust service. Each starts with no generated, native or evidence files. It rebuilds the exact 35 files in those three directories, including logs, checks every byte and compares the exported controller with the prior SHA-256. No prior TSV or peer transition table is installed. The old Rust source supplies the reusable signed bank code and the after-build regression service.

Omit `--browser` for Node-only visualization checks. With an already rebuilt, verified interpreter, `--exe /absolute/path/to/obelisk-lang` skips the historical engine build and archive regression. In a full checkout with both Git commits, `python3 -B provenance.py` independently checks the upstream source bytes, admission extraction and compatibility export. The ZIP itself requires no Git objects.

## Separate checks

~~~sh
d=$(mktemp -d)
bash core/build.sh "$d/finite"
python3 -B core/smoke.py "$d/finite" | diff - core/smoke.log
python3 -B lean/replay.py | diff - lean/checks.log
python3 -B visual/check.py --browser | diff - visual/audit.log
rustc --edition=2021 -O -C overflow-checks=yes generated/service.rs -o "$d/service"
printf 'E 0 0 0 ABCDEBADC\nU 128 1 1 CBAAEBDDC\n' | "$d/service"
~~~

Each line supplies roster, initial orientation mask, target flip, witness flip and a valid complete word. The sample executable is a regression driver with assertions, including intentional denial tests. Individual requests run in the private gate. Its rollback method takes no previous letter. Each output line contains predicted sign, relative read, temporal read, installed bank, forward events, inverse events and returned bank. [All 704 results](evidence/tableFree.jsonl) also include the job fields.

~~~sh
# Set OBL to the pinned interpreter binary
export FINITE="$d/finite" DEST="$d/fresh"
python3 -Bu compiler/make.py
python3 -B lean/probe.py "$OBL" | diff - lean/probe.log
"$OBL" run native/OrbitE.obl
"$OBL" run native/Progress.obl
"$OBL" run native/ApplyControl.obl
~~~

Each of the 86 judgments on 12 valid generated programs is inverted alone. The interpreter must return exit 2, change precisely that judgment and preserve every value. The two deliberate type rejections have distinct checked diagnostics. The two calibration programs add 34 individual inversions. [Core](evidence/core.json), [program verdicts](evidence/native.json), [calibration](lean/probe.json), [theorem receipts](lean/axioms.txt) and [browser audit](visual/audit.log) support independent inspection. The Lean proofs establish general logical components and the twelve-case calibration result. The full Rust compiler and interpreter are tested executables, outside the Lean kernel.

[Distribution builder](dist.py) creates a sorted, fixed-timestamp ZIP and checks every member against its inputs. Delivery files remain outside their own archive. Open the [atlas](visual/index.html) locally with scripting enabled. The [PDF](visual/plates.pdf) and [static diagrams](visual/README.md) need no script.
