# Verification

[Run record](evidence/replay.txt) · [Native sources](native/) · [Receipts](data/native.json) · [Mathematical proof](Proof.md)

Open [index.html](index.html) directly, or the [figure book](plates/Atlas.pdf). Neither needs a server. Use a separate environment for replay with assertions enabled, Python 3.12.14, CadQuery 2.7.0, Pandoc 3.1.11.1, XeTeX 0.999996 (TeX Live 2025 with titlesec and fancyhdr), Playwright 1.62.0, PyMuPDF 1.26.6, Chromium, Lean 4.36.0 with Std, Rust and Cargo 1.90.0, and standard GNU tools. Set `CHROMIUM` to override the browser executable. The archive includes the interpreter and its core stand-in. Packages, toolchains, fonts and dependency caches are external.

## Repository

From `new/turn-closure` in a checkout with the original source objects, choose a fresh absolute output directory.

~~~sh
sha256sum --quiet -c SHA256SUMS
bash native-build.sh /tmp/obelisk-closure-build
export B=/tmp/obelisk-closure-build/w/fundamental/rust/target/release/obelisk-lang
bash replay.sh > /tmp/obelisk-closure.log
diff -u evidence/replay.txt /tmp/obelisk-closure.log
~~~

The build verifies the interpreter and stand-in tree IDs at `d92abba426b55635cc47e15e88d22c280556e9bf`. Use `python3 bundle.py /tmp/Obelisk-closure.zip` from the committed checkout for a new archive at an unused path. The five earlier releases are included for context, with their own replay guides.

## Archive

From the extracted `Obelisk-closure` directory run

~~~sh
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --offline --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/turn-closure
sha256sum --quiet -c SHA256SUMS
bash replay.sh > /tmp/obelisk-closure-archive.log
diff -u evidence/replay.txt /tmp/obelisk-closure-archive.log
~~~

If the locked Cargo dependencies have not already been downloaded, omit `--offline` for the first build. No private repository access is required for the extracted replay.

## What ran

The script runs in a fresh temporary directory and compares every emitted program, JSON file, the standalone lab, extracted PDF text and rendered pixels to the release. It reads the STEP solids back and checks their dimensions, occupancy and all three projections. The self-contained HTML is loaded as markup in offline Chromium with Playwright, including 370 and 1250 pixel widths. Local file navigation on the build host is managed, so the check uses the file contents.

* Closure.lean proves the row propagation argument via move, shared, start, step, saturation and rectangle. All six printed results depend on no axioms. The Bank fields specify the elementary turn laws used. No holes. The other theorems have written proofs.
* words.py closes all plane pair subsets with full projections and checks all connected pairs of tables through four roles. histories.py also checks a four-way 10,000-state product, ternary dependence through seven cuts and an omitted control function.
* native.py and resident.py run 44 saved programs with the repository interpreter and individually reverse 610 judgments, requiring exit 2 with just the indicated failure. They exercise the actual E/U input lists in the order of the [parent traces](../forced-joins/inputs.json), including the 43 single-edge changes of the two E proposals. Positive files must return exit 0. [Resident results](data/resident.json) and [native judgments](data/nativeResident.json) include basis probes for both selective requests on both installations. These probes are test equipment, absent from the executing word.
* gates.py constructs the selector and arbitrary maps. audit.py exercises all 32,767 nonzero output and target-table combinations through five roles on the target branch, all 61,901 triples of proposal, nonzero output and offered table through four, and four deterministic maps per size through five. It checks 200 inverse witnesses and the first disagreement in the live execution. It also parses 35 emitted programs independently and computes their results as sets of ports. For the joint words, independently computed paths and distance differences across 122,976 directed edges give upper and lower certificates.
* The STEP drawing is a compound in illustration millimeters, with sphere radii 2 and 5 on pitch 30. A large radius means the triple occurs. Every projected point appears as a short post. The assembly is intended for inspection, with no mechanical or spacetime interpretation.

The archive contains the sources of the pinned fundamental interpreter and its core stand-in. The transcript covers this release. No actual physical execution, hidden input access, external source binding, automatic scheduling or equivalence to other core versions is claimed.
