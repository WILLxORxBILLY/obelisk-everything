# Replay and proof status

In the ZIP verify `sha256sum --check --quiet SHA256SUMS` from the extracted root. Then enter `new/blueprint-resident` in that bundle or the published branch. The toolchain used here is Python 3.12 with assertions, Node 24, Bash, Rust and Cargo 1.90, rustfmt and Lean 4.36.0. Have the pinned Cargo dependencies available. The optional browser pass needs Python Playwright and Chromium. The illustrated reader uses Pandoc.

## Complete replay

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

The setup builds the original interpreter and checks 77 historical programs with 289 judgments. The verifier checks the source pins, original 32-word dictionary and both packet scripts, recompiles Rust and Lean, generates the native sources without overwriting them, compares every source and receipt, executes every program and individually inverts each judgment. The [reference output](evidence/replay.log) includes version lines. Native runs require correct exit status, source SHA-256, judgment count and exactly the expected failing index on each reversal. Expected bits are diagnostic only. A native Force assertion tests the observed differences from the expected word on a constant fibre. Both verdict and intermediate scalar streams are checked separately in the candidate circuit.

After setup, for individual jobs run

```sh
exe="$d/engine/target/release/obelisk-lang"
"$exe" run native/Plane.obl > "$d/plane.json"
"$exe" run native/Bus8Uok.obl > "$d/bus.json"
"$exe" run native/USurvey.obl > "$d/survey.json"
"$exe" run adversary/Panel.obl > "$d/fixtures.json"
```

For a reduced check use `python3 -Bu verify.py --receipts-only`. This skips historical binary execution and actual judgment inversions. For print and browser checks use `python3 -B visual/check.py --browser --snapshots "$d/visual"`. Check [the visualization guide](visual/README.md) for display conventions and differences between controls. The atlas is an independent simulation and comparison to native evidence.

## Evidence and scope

| Check | Sources and results | Status |
|---|---|---|
| Shared packet | [Version index](evidence/dependencies.tsv), [checks](evidence/upstream.log), [scripts](packet/reuse-check.mjs) | Exact bytes and Git blob IDs. Both Node outputs reproduced |
| Three earlier positive experiments | [Action](packet/Action.obl), [Minimum](packet/Minimum.obl), [Tap](packet/Tap.obl) | Historical interpreter, 247 individual inversions |
| Echo, two pilot tests and actual wiring logic | [Native generator](emit.py), [57 records](evidence/native.jsonl), [Lean](lean/README.md) | Executed. General lemmas conditional on stated algebra and installation |
| Last-displacement certification | [Lean](aggregate/Last.lean), [six dependency lines](aggregate/last.txt), [terminal](terminal.py), [30 records](evidence/terminal.jsonl) | Algebra and capacity components kernel checked. Assembly, lower bounds and frame applications written and independently tested |
| Both probes on one wire | [Bus](bus.py), [24 records](evidence/bus.jsonl), [Rust rack](bank.rs) | Directly executed acquisition, feedback, diagonal and return. No physical endpoint certification beyond the named model |
| Actual calibration survey | [Survey](survey.py), [4 records](evidence/survey.jsonl) | Each ordered rank-six basis pair executed twice in each full survey. Both use the same defined roster and recovered input |
| Rank-six controls | [Classification](adversary/README.md), [native candidate circuit](adversary/Panel.obl), [checks](adversary/checks.log) | 12,324 observed bits, 52 arithmetic candidates, two inverted verdicts. The partition formula, general lower bound and production-minimum argument are written proofs with the stated finite checks |
| Independent check | [Source reader](read.rs), [log](evidence/read.log), [rack tests](evidence/bank.log) | Reads every new resident program using formal sums of the declared names. The separate rack regenerates ordered contacts, actual register returns and full-vector answers on 139,264 input pairs |
| Storage | [Ledger](ledger.py), [indexer](information.py), [results](evidence/retention.log) | Exact bucket counts and written proof. Sample and boundary checks of the offline codec. No native claim for the indexer |

In total the new resident programs have 115 jobs and 46,985 scored bits. The candidate circuit and three historical sources bring this to **119 native instances and 364 individual inversions**. The Lean modules print 41 theorem dependency lines. They do not prove the archived interpreter, real physical provenance, the full finite census in the kernel or spontaneous service. [Last.lean](aggregate/Last.lean) is independent of the seven modules in [lean](lean/README.md).

The [dependency TSV](evidence/dependencies.tsv) pins 25 inputs including the exact FOCUS and Reuse-rigidity texts, Origin 44, Observer 39, elementary-action documents and programs, and the earlier compiler manifests. Upstream internal links in the byte copies refer to their original paths. The source revision and path columns resolve them in the original repository. [Source reader](read.rs) adapts Blueprint 16's pinned subset reader. The verified compiler remains untouched. All trial definitions, commands, input tables and synthetic adverse routings are visible in the emitted sources. The program shapes themselves supply scheduled calls. The ordinary valid runs use a fixed body for E and U at the same rank.
