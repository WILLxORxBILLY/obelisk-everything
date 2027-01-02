# Replay and coverage

[Recorded local run](evidence/replay.txt) · [Native receipts](evidence/native.json) · [Lean dependencies](evidence/lean.txt) · [Inputs](evidence/sources.tsv)

Run inside the extracted archive. It contains both pinned native source trees, the new work and the previous five comparison studies.

~~~bash
cd Obelisk-internal-law
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/internal-law
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a full Git checkout use bash native-build.sh with a fresh absolute build directory. This checks the two pinned source tree IDs before building. Set B to the printed absolute executable path. After committing, python3 bundle.py with a fresh ZIP path packages the experiment. The source bundle requires the external Rust crates, Lean with Std, Python with Playwright, PyMuPDF, ReportLab and pypdf, Chromium, Pandoc and XeLaTeX with titlesec and fancyhdr. Comparable fonts and browser builds are required for matching visual renders. The offline HTML requires no server or remote library.

## Checks and their boundaries

* dynamics.py enumerates all binary alternating tables through six parts. It checks 17,280 simultaneous relabellings and compares direct grade updates with graph updates. small.py independently visits every labelled table through five using edge sets and checks that no such table admits two marks with distinct visible outcomes. The witness establishes the upper bound.
* factor.py distinguishes all 65,535 rank-eight local codes by their first three outputs, verifies returns and tests the recurrence bounds. It checks the local update against 17,280 transitions. closure.py computes the exact full count both from embeddings and from the order of the symplectic group after checking the actual pointwise stabilizers at E and U.
* Internal.lean proves the positive-partner obstruction, order and distinction of the two positive-pair cycles in their additive form, the three local updates, recovery from the initial window, repetition, the two possible three-shape cycles and conservation of distinguishability under return. The combinatorial enumeration, native circuit and symplectic orbit arguments have separate computational and written checks. There is no claim of a Lean formalization of the entire paper.
* native.py regenerates both State programs. The compiler emits all masks without branching on a grade. The harness computes expected answers independently of the emitted runtime and also tests all 4,320 relabelled circuits on the three E shapes and two directions. Within each fixture, both global calculations start with identical grade wires. The short covers test illustrates a projected collision. The common input wiring and the computed output values witness the stronger full-input collision across laws.
* The Rust interpreter reads four cases. The driver checks the source hash, successful judgments and results, then flips all 23 judgments individually. Each inversion must fail on exactly that judgment with identical values and exit 2. Pair checks the full ordered profile results and diagnostic projections. The proof of product equality uses F19. No executable test certifies physical occurrence.
* render.py exercises all 193 viewer settings, text bounds, mobile overflow handling and three SVG exports. typeset.py checks all 12 document pages by text and full rendered samples. SHA256SUMS covers the published bytes. Full replay regenerates all programs, logs and visual materials in temporary storage.

## Accounting

Six independent grade inputs are prepared once. In the literal State sources E uses three positive preparation turns. U uses four turns and explicit sums for its starting grades. The six chosen roles are declared at preparation. Follow one direction and each subsequent global step uses 222 turns and 494 additions with wire reuse. Both directions are unrolled six times for testing. The proof concerns a net single hit, with a computation that evaluates many turn terms.

Each local triple costs two increments extracted by addition from the two current circuit evaluations. These circuits can be shared across all six parts. Each subsequent triple update uses one turn and three additions per part. The five-grade alternative starts from a local triple plus the first forecast and three more forecast computations. The test generator makes three triple updates plus three additions to finish the initial window. Then it uses four additions per application. The separate shape test gates the degree sums on a stationary grade twice, each gate using three turns and six additions. It retains two marks and uses one addition per application.

For each chart the output checks read 576 global comparison bits, 1,728 triple bits, 576 linear-predictor bits, 24 shape bits and four bits for the short collision. The distinguishing probes, expected-answer arrays, validation arithmetic, compilation, preparation, storage of all emitted wires and browser work are separate from the update counts. There is no lower bound claimed on circuit compilation cost, no hidden access to physically bound sites and no timing model.
