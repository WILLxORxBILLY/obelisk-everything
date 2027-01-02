# Replay and coverage

[Recorded local run](evidence/replay.txt) · [Native receipts](evidence/native.json) · [Lean dependencies](evidence/lean.txt) · [Inputs](evidence/sources.tsv)

Run inside the extracted archive. It contains both pinned native source trees, the new work and the previous four comparison studies.

~~~bash
cd Obelisk-present-actor
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/present-actor
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a full Git checkout use bash native-build.sh with a fresh absolute build directory. This checks the two pinned source tree IDs before building. Set B to the printed absolute executable path. After committing, python3 bundle.py with a fresh ZIP path packages the experiment. The source bundle requires the external Rust crates, Lean with Std, Python with Playwright, PyMuPDF, ReportLab and pypdf, Chromium, Pandoc and XeLaTeX with titlesec and fancyhdr. Comparable fonts and browser builds are required for matching visual renders. The offline HTML requires no server or remote library.

## Verification boundaries

* The locked release build uses the two source trees named in native-build.sh, including the historical stand-in core. The verification run used rustc 1.90.0 and cargo 1.90.0. Command versions are also recorded in the replay log.
* Present.lean checks the inverse for unrestricted turns, positive fibres and uniqueness, exchange, comparison, the common-output construction, constancy, two-hit reachability with freely chosen operands, and the fixed-role collision under explicit algebraic laws. The nine printed dependencies are empty or propext. Orbit enumeration, sharp costs and the interpretation of the observation interface have written proofs and executable checks. They are outside the Lean proof.
* audit.py enumerates all ordered grade pairs at ranks 2, 4, 6 and 8. It checks the profile identity and fibres independently of the language evaluator. It generates actual paths for all 6,720 ordered positive pairs from each supplied roster. The reported maximum preparation lengths concern the paths chosen by this implementation. They are not lower bounds.
* extend.py verifies each of the 14,280 possible distinct ordered pairs of first actor and final grade for each roster. It checks the fixed and adaptive panels across all 6,720 eligible actor and output pairs. The probing interface is additional. The adaptive selector receives the present grade and individual responses. Its simulated actor argument is used only inside the charged response function.
* native.py runs the handwritten Plane and regenerates Path, E, U and Charged. It checks all 14,400 charged comparison entries and the 56 decompositions of grade 3. Each of 76 judgments is reversed separately, requiring exit 2, unchanged computed values and exactly the reversed verdict failing. Successful fixtures return 0. Entries used for diagnostics need no physical interpretation. Neither the interpreter nor the harness supplies evidence of external execution.
* render.py tests all 6,730 display settings, sample text extents and three narrow layouts and exports the plates. typeset.py compares the rebuilt paper by extracted text and rendered page samples. The committed PDF also has a byte checksum. Run bash replay.sh without disabling Python assertions.

The source package includes the four earlier comparison studies for context. Their replay scripts are separate. Rebuilding the distribution with python3 bundle.py requires a Git checkout and an unused ZIP output path. The extracted trial has no Git dependency.
