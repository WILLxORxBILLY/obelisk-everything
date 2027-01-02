# Replay Blueprint 33

Extract the ZIP. The root directory is `Obelisk-Demand-33`. On Linux use Python 3.12 with assertions, Bash, SHA-256 utilities, Swift 6.0.3, Rust and Cargo 1.90 with the locked crates available, and Lean 4.36.0 with Std. The browser test adds Python Playwright with Chromium, optionally via `CHROMIUM`. Compiler toolchains, browsers and package caches are external. Allow several GiB of memory and several minutes. No GitHub access is needed inside the reconstructed tree.

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-demand33
python3 -Bu replay.py --browser
~~~

Without `--browser` the scripts still regenerate the offline atlas and both plates. Supplying `--exe /absolute/path/to/obelisk-lang --finite /absolute/path/to/finite` skips rebuilding the archive interpreter and Swift bridge and skips the historical transcript comparison. The [cold transcript](logs/cold.log) used both new builds and the historical checks. Independent jobs may finish in another order. The main run uses a temporary output area and compares all files in native, generated and evidence. The three associated studies run their own regenerators and checks.

## Verification map

* [Demand](logs/demand.log) reruns the Swift Core bridge for two comparison instances, nine finite instances and eleven decision applications. It recovers the transitions and 47 formulas from the interpreter, regenerates 65,536 bytes and compares them to the earlier checkpoint. The main set has 26 programs including two intended rejection cases for invalid interfaces. The positive files include both positive and negative assertions. All 71 judgments in the accepted main files are individually reversed and required to fail. See [origin](evidence/origin.json), [sender](evidence/sender.json), [ingress](evidence/ingress.json), [packet](evidence/packet.json), [execution](evidence/execute.json) and [reuse](evidence/reuse.json).
* The context study adds seven programs with fifteen reversed judgments, the arithmetic study five with ten, and the adaptive reader one with one. There are 39 new native files in total. The [adaptive reader](linear/replay.log) includes the separate finite searches used in its all-size proof. [Arithmetic](parity/replay.log) includes independent Rust height scans. [Context](context/replay.log) includes orientation and incorrect mode controls.
* [Rust sender](rust/sender.rs) proves its finite census by full enumeration with overflow checks. [Rust play](rust/play.rs) independently constructs expected return words from the raw fields, derives error positions, issues both signed tapes bit-sliced and verifies all roles on inverse. [Native path E](native/PathE.obl) and [U](native/PathU.obl) separately run one entire forward and backward sample on grades. [Ingress](logs/ingress.log) lists the actual interpreter sample sizes versus the broader packed circuit checks.
* Lean checks four sets of components in `lean/Lift.lean`, `parity/Read.lean`, `context/Selector.lean` and `linear/Robust.lean`. Presentation laws, Boolean guards, split and growth bounds, local restoration and thresholds are separated from the written analyses. Lean does not certify the exhaustive Rust search, the entire interpreter, the analytic asymptotic proof or any physical apparatus.
* Run `python3 -B atlas/check.py --browser` for deterministic regeneration and the offline, two-bank, fault, reversal, reserved-command and viewport controls. The standalone atlas embeds the signed programs, labelled context fixture and numerical data.

## Interfaces

The raw relation has 8,192 little-endian u64 values indexed by key times eight plus request. The sender uses little-endian masks. On the compiled packet the low eight bits are the new label, the following three the request, followed by four checks. In `Pipeline.obl` the test pins are ten raw key bits, three request bits and fifteen channel fault bits. Output is the received word, returned word, old reply and restored received word in widths 15, 15, 64, 15. JSON gate lists use indices 0,1 for constants and then input bits followed by earlier gates.

Each signed program begins with nine little-endian u32 values, namely mutable count, initial work grade, polarity, then the six stage lengths. Every following record is a signed i16 actor and u16 destination with the inverse orientation in the high bit. Negative actor $a$ denotes fixed root $-1-a$. Mutable slots are numbered from zero. Fill 0–14 with received rails, 15–29 with zeros, 30–93 with caller rails, 94–1916 with zero scratch, 1917–1918 with setup grades and 1919–1921 with the three presented labels. The two binary values correspond to the first and second fixed roots. Initial signs are positive. Undo reverses the record order and toggles each orientation. The supplied reference file is a verifier fixture.

For distribution from a clean repository checkout run `python3 -B dist.py /tmp/Obelisk-Demand-33.zip`. Delivery wrappers are excluded. The reader uses Pandoc for MathML, and the PDF uses the original vector plates.
