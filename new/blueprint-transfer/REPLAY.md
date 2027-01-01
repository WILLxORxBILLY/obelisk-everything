# 24 · Replay and falsification guide

Run from `new/blueprint-transfer` in the checkout or standalone ZIP. The ZIP includes the original compiler and historical fixture archives selected by the manifests, current study, exact evidence, print plates and offline HTML. Compiler tools and ordinary Cargo dependencies must be installed or cached. Linux, Python 3.11+, Node, Rust with Cargo and Lean 4.36.0 are sufficient for the core run. The optional browser test uses Python Playwright, Chromium and system fonts. Run with Python assertions enabled and a writable temporary directory. The replay builds in scratch and writes no original source file.

~~~sh
# In the extracted Obelisk-Transfer-24 directory
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-transfer
python3 -Bu replay.py --browser
python3 -B footprint.py | diff - evidence/footprint.log
python3 -B visual/pins.py | diff - visual/menu.log
~~~

Omit `--browser` and the separate `visual/pins.py` command to skip Chromium. `--operational-only` skips Lean. `--exe /absolute/path/to/obelisk-lang` skips the historical rebuild and baseline. The [Lean suite](lean/README.md) and [Rust service suite](runtime/README.md) can also run independently.

## 1 · One live example

~~~sh
set -eu
work=$(mktemp -d)
python3 -B ../blueprint-dec21/replay.py "$work/engine" > "$work/baseline.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$work/baseline.tsv"
export OBL="$work/engine/target/debug/obelisk-lang"
export TMPDIR="$work"
rustc --edition=2021 --cfg live -O -C overflow-checks=yes runtime/service.rs -o "$work/gate"
"$work/gate" --live E ABCDEDABC 1 1 0 > "$work/trace.json"
python3 -m json.tool "$work/trace.json"
"$OBL" run native/EABCDEDABC_011.obl > "$work/whole.json"
"$OBL" run native/PopE.obl > "$work/pop.json"
python3 -B compile24.py U ABCDEDCBA --orientation 1 --target 1 > "$work/other.obl"
"$OBL" run "$work/other.obl" > "$work/other.json"
~~~

The live command takes layout, prospective word, injected target flip, injected reference flip and initial orientation mask. Bits 0 through 7 of the mask index starting residents. The filenames for the whole programs end in the starting sign of X, target flip and reference flip, in that order. Faults are injected by the test driver. The repair API receives neither flag. The [Rust adapter](runtime/native.rs) requires the archived interpreter's compact JSON format. Mismatched output aborts or refuses the handoff. No network service is needed once the toolchain and dependencies are available.

For the example above, read `forward[4]` and `inverse[4]`. The fifth element of each is the hit bit, zero. The old and new codes at offsets 7 and 10 exchange positions. At the terminal the prediction is 1, the relative read 1 and the temporal read 0. The diagnosis corrects **both** signs. The first pop recovers C. The restored array lists the exact initial eight. [RejectRepeat](native/RejectRepeat.obl) and [BeforeSample](native/BeforeSample.obl) intentionally return status 2 with unsatisfied judgments. These are required failures.

## 2 · What the full run verifies

| Check | Scope and receipts |
|---|---|
| [Historical build](../blueprint-dec21/replay.py) | Compiler from pinned archive `40b85a58`, unchanged 77 programs and 289 judgments. [Baseline](../blueprint-dec21/evidence/archive.tsv) |
| [Runtime](runtime/replay.py) | 90,112 runs per sampling policy over every orientation of all eight inputs, both banks, 44 words and four fault pairs. 180,224 pure Rust runs. Negative cases at all 88 canonical E cuts include cloned legs, another silent actor, broken handoffs and mismatch. Three misuses must fail Rust compilation. [Log](runtime/rust.log) |
| [Peer and adversity](controls.py) | 41 source and blob digests, exact peer replay, 8 native cases, 49 opposite judgments. [Log](evidence/controls.log) |
| [Live and whole](verify.py) | 704 independent tests across 2 banks × 44 words × 2 initial X signs × 4 fault pairs. 12,672 pre-commit CLI calls, 6,336 without an input letter. Also 704 whole programs and 2,112 opposite judgments. [Traces](evidence/live.jsonl) and [receipts](evidence/native.jsonl) |
| [Kernel sweep](kernels.py) | For every prefix, bank and initial X sign, offer five letters and request pop. 4,620 pushes with 920 commits. 924 pops with 920 commits. Each direction contains 96 committed misses. All 3,704 denials stay put. 5,544 individual inversions. [Receipts](evidence/frames.jsonl) |
| [Fault menu](channels.py) | Eight finite code tables with eight opposite judgments and 2,000 decoder checks. All applicable recorded paths transported. [Log](evidence/channels.log) |
| [Corpus](corpus.py) | [Compressed native inputs](native/bodies.tar.xz) for 6,264 labelled runs, including repeated controls. Verifies hashes and reconstructs 7,713 opposite sources. [Log](evidence/corpus.log) |
| [Supplement](footprint.py) | Rebuilds every CLI input from trace fields, checks coverage by the entire admitted kernel set and verifies signed trace digests. [Per-layout totals](evidence/footprint.log) |
| [Lean](lean/replay.py) | Eleven modules, 63 printed theorem receipts, no trusted native decision procedure. [Axiom inventory](lean/axioms.txt) |
| [Visual cross-check](visual/check.py) | All 6,336 transfers in 352 canonical paths compared to separate JavaScript execution. Eight responsive views, exact inverse, collision and layout checks. [Browser log](visual/audit.log) and [cross-check](visual/cross.log) |

[trials.py](trials.py) validates each evaluated source digest, expected return status and exact failing judgment set. It inverts just one prove/refute directive at a time and requires the symmetric difference of that single index with no change in any returned value. This is a polarity test. The separate native, Rust, finite and Lean checks supply the mathematical controls. The historical baseline is counted separately.

## 3 · Evidence boundaries

The immutable controller layout and instantiated native fixtures are available for inspection. `.in` files contain an input placeholder, so run an instantiated `.obl` or use the service. The [compressed sources](native/bodies.tar.xz) include every successful and denied frame. A denied frame uses a totalized arithmetic expression with an unsatisfied admission assertion. It has no occupied event. The tests compare data and perform actual Rust mutations under exclusive borrowing. They do not certify a physical source outside that boundary.

The [fault explorer](visual/causality.html) derives its colours directly from the eight native tables. [Its checks](visual/menu.log) select all 118 input pairs per channel and all 2,000 permitted observations. The [offline explorer](visual/index.html) recomputes transitions with its own signed arithmetic. It is a visualization of the service, separate from the executed Rust and native tests. The [print edition](visual/plates.pdf) contains eight vector plates. The exact inputs, claims and costs are indexed in the [report](REPORT-24.md), [claim ledger](LEDGER.md) and [cost ledger](COST.md).

