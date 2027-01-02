# Replay and coverage

[Recorded local run](evidence/replay.txt) · [Native receipts](evidence/native.json) · [Lean dependencies](evidence/lean.txt) · [Inputs](evidence/sources.tsv)

Run inside the extracted archive. It contains both pinned native source trees, the new work and the previous six comparison studies.

~~~bash
cd Obelisk-realizations
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/realizations
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a full Git checkout use bash native-build.sh with a fresh absolute build directory. This checks the two pinned source tree IDs before building. Set B to the printed absolute executable path. After committing, python3 bundle.py with a fresh ZIP path packages the experiment. The source bundle requires the external Rust crates, Lean with Std, Python with Playwright, PyMuPDF, ReportLab and pypdf, Chromium, Pandoc and XeLaTeX with titlesec and fancyhdr. Comparable fonts and browser builds are required for matching visual renders. The offline HTML requires no server or remote library.

## Coverage

* witness.py calculates the full grade maps on the four named preparations in two banks. It builds the graph family and decodes all 142 connected types of sizes two through six for 7,956 single-or-double exposure patterns. A single exposed member may be either end, which differs by a permutation. For sizes up to four, independent grade calculations also check the direct graph construction. The four named preparations are checked in all 216 local phase assignments. The order histograms use every block permutation and both orientations of each block at launch. Invariance under further independent direct crossings follows by the proved product identity.
* Worlds.lean proves the positive crossing identity, return and charge-independent preservation of block contact in both arguments. It also proves exact basis-power tests and the separating scalar in the kernel on the listed bit masks. The fixed row-mask inputs are extracted from the historical binary comparison and are checked independently by the native results. The graph reconstruction, parity and counting proofs are written arguments. They have no claim of full Lean formalization.
* native.py generates five programs. The Rust interpreter evaluates 23 judgments, then 23 single inversions. Each inversion must exit 2 with exactly the flipped judgment unsatisfied and unchanged values. Each normal program must exit 0, match its source hash and return the expected values. Every positive pair in each principal fixture is checked with braid on each of three steps. The next operands are computed by turn and argument reuse. Full basis outputs for all powers through the reported order are compared against independently evaluated expectations. The rank-six test at power 12 reduces modulo the proved order for the triangle. The rank-eight power-six test runs directly in both programs.
* render.py checks all individual graph phases twice with and without labels, 16 product powers, independent side selection, narrow screens, text bounds and three SVG exports. typeset.py checks nine pages against regenerated text and page images. The HTML runs offline and reuses verified numerical data.
* The locked Rust sources are pinned by tree ID in native-build.sh. The pre-existing and fresh local compiler binaries differed in bytes. Their native result receipts agreed. The released replay uses the fresh build and checks the sources, outputs and verdicts. Byte identity of compiled executables is not claimed.

## Resources and controls

Generating the rank-eight hyperbolic basis from the unit axes in the literal source takes eleven binary additions if each mask is folded independently. Four more give the residents. There are four turns per synchronous update under wire reuse. The diagnostic product takes eight turns per application. A specified sixfold trial with one comparison therefore costs 48 turns plus one read after preparation. Reading one named launch edge instead costs one comparison when the roles are known. No acquisition of labels or physical source continuity is inferred.

The programs deliberately perform additional work to certify every basis column, verify tables, compare two charged one-target hits with the other preparation, and test the crossing identities. These are controls. The two bridge actors are 1 and 103. Both are generated from current residents and are charged. A positive hit on only one resident can alter the graph. Simultaneously applying one isometry to all residents preserves it. The reported disjointness concerns the specified ongoing law and comparison-preserving equivalence.
