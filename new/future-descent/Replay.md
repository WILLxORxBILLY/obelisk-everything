# Exact replay

Use an isolated copy. Run with assertions enabled. The run log is [here](evidence/replay.txt). This service uses the local Obelisk interpreter and repository stand-in for the core, never a physical device. The reported run used Lean 4.36.0 with Std, Python 3.12.14, CadQuery 2.7, PyMuPDF 1.26.6, Playwright 1.62, Chromium 156, Pandoc 3.1.11.1, XeLaTeX with fancyhdr and titlesec, Git and GNU command-line tools. The archive contains both Rust source trees. External toolchains, fonts, Cargo dependencies and Python packages are needed. Set CHROMIUM if the executable has another name. Content comparisons against the archived render expect matching versions and fonts.

## From the ZIP

~~~bash
cd Obelisk-future-descent
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --locked --release)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/future-descent
sha256sum --quiet -c SHA256SUMS
bash replay.sh > run.log
diff -u evidence/replay.txt run.log
~~~

The verification build also used --offline with a populated dependency cache. The ZIP root records the source commit. From an original repository with the object database, run python3 bundle.py with a new absolute output path ending in .zip. The previous research directories are included for context, with no dependency on their generated receipts.

## From Git

At the pinned release, change into new/future-descent. Choose a fresh output path.

~~~bash
sha256sum --quiet -c SHA256SUMS
bash native-build.sh "$HOME/obelisk-future-build"
export B="$HOME/obelisk-future-build/w/fundamental/rust/target/release/obelisk-lang"
bash replay.sh > run.log
diff -u evidence/replay.txt run.log
~~~

## Audited boundaries

* core.py derives the affine hull from the original phases. It recomputes the 729 old preparations, checks the two resident realizations and all 89 alternate first writes, and enumerates the full binary span. Packed witness entries are in consecutive two-bit fields, low field first, in the phase order L in core.py. The 100-instruction witness is a certificate. Its discovery search is unnecessary for the lower bound. The literal table and word are in §6.
* compiler.py exhausts chart restrictions, reconstructs every listed output and audits the three-node miss. install.py checks the 212-node generic alternative and the improved 15-node straight-line constructor. It also generates the full two-code combiner. native.py and install.py use the interpreter for all 21 files with expected exit 0. Each of 46 reversed judgments and the explicit silent substitution requires exit 2. Every reversed judgment must fail alone. Intermediate native answers and terminal bank checks use the actual relation table. Syntax for the standalone fixtures is available with the run command of the built executable.
* formal.py regenerates Descent.lean from the template and certificate. Lean confirms F18, the affine recurrence and closure, mixed parity obstruction, the outside-row exclusion step, all symbolic loader outputs and all 27 advance cases, the integer collision arithmetic and the strict fraction comparisons. No sorry, native_decide or new axiom. The log reports the use of propext and Quot.sound. Dimension arguments, upper and lower channel bounds and the general construction are mathematical proofs outside Lean.
* coherent.py compares two exact occupancy counts, checks Gram restrictions, and certifies the translation-coset weights for two and three arms. route.py compares the entire distribution obtained by the sequential protocol and the optimal channel, with the missing-marker negative control. No unstable numerical feasibility solver is used.
* peer/petersen.py is the untouched v6 file. The harness checks its blob identity. The upstream positive control is K3,3. The replay does not re-prove the CPTP-to-edge reduction.
* render.py builds the lab offline, checks desktop and small-screen layouts including scrollable figures, verifies 54 displayed advances, all state preparations and 48 points of the formula, checks failure views, eight SVG downloads and a matrix selection. It prints a vector atlas. Each page is compared by text and raster, including the independently typeset proof. STEP is checked by geometry extraction and address reconstruction because CAD exporters can change timestamps.
* Require successful process status and the final pass line. If colors, installed order, observation menu, phase reference or permitted contacts differ, run a new formulation. These results concern exactly the contracts in Proof.md.
