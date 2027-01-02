# Replay and coverage

[Recorded local run](evidence/replay.txt) · [Native receipts](evidence/native.json) · [Lean dependencies](evidence/lean.txt) · [Inputs](evidence/sources.tsv)

Run inside the extracted archive. It contains both pinned native source trees, the new work and the previous comparison theorem.

~~~bash
cd Obelisk-response-law
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/response-law
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a full Git checkout use bash native-build.sh with a fresh absolute build directory. This checks the two pinned source tree IDs before building. Set B to the printed absolute executable path. After committing, python3 bundle.py with a fresh ZIP path packages the experiment. The source bundle requires the external Rust crates, Lean with Std, Python with Playwright, PyMuPDF, ReportLab and pypdf, Chromium, Pandoc and XeLaTeX with titlesec and fancyhdr. Comparable fonts and browser builds are required for matching visual renders. The offline HTML requires no server or remote library.

## Coverage and assumptions

* [Response.lean](Response.lean) uses Lean Std and reports the dependencies of eight results. It checks the forced fusion, general comparison difference, turn invariance, structural induction for scalar indistinguishability, constructive switching and arbitrary paired output, F15 record condition and positive peer witness. Only propext and Quot.sound appear among reported axioms. The full rank, counting, shared optimality and memory theorems are written proofs with finite controls. They have not all been formalized.
* [study.py](study.py) checks the fusion counts, all 256 assignments of the four-grade bank, all movement budgets through half at ranks two, four and eight for the attaining construction, all 36 plane record maps into one to three colors, and reciprocal joint consequences. The rank-eight table uses historical row masks 22, 41, 73, 134, 97, 146, 148, 104.
* [search.py](search.py) enumerates circuit spans of paired evaluations. It checks all 4,096 ordered plane triple pairs and 841 ordered pairs of rank-four triple representatives. The latter are all pairs of the 29 realized combinations of kernel and mutual comparison matrix. Tuples with identical invariants admit the canonical pairing-preserving linear isomorphism on their spans, so they induce isomorphic searches. Each search starts at the free input span. A paid turn of any two members adds its paired output and all sums with it. The recorded cost of a requested subspace is the first dimension increase whose resulting span contains it, including intermediate vectors outside the demand. All 10,264 output-subspace tests matched the theorem.
* [native.py](native.py) runs the handwritten [Plane](native/Plane.obl), regenerates [Pairs](native/Pairs.obl), [Shared](native/Shared.obl) and [Boundary](native/Boundary.obl), checks every requested grade against a separating basis and reverses each of 25 judgments separately. Plane compares against an explicit external b in its last test. Pairs uses the same response formula on each side, substituting x or its turned value. Shared checks all 16,384 first turns against the desired enlarged span in host code. Native code executes the six-turn construction on both configurations. Boundary enacts a fixed choice of target slots. Setup ports and verification probes are excluded from the response gate count. Positive runs exit 0, single reversals exit 2, preserve all values and fail exactly that judgment. The archived fundamental interpreter uses the repository's stand-in core, built with locked Rust dependencies on rustc and cargo 1.90.0.
* [render.py](render.py) tests all 438 lab settings, four mobile layouts and four SVG downloads. [typeset.py](typeset.py) builds nine math pages and assembles four plates. Replay checks regenerated fixtures, Lean output, JSON, HTML and SVG bytes. It compares PDF text and page pixels after rebuilding. None of these runs proves physical access or execution.
