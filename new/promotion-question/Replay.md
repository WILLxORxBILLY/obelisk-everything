# Replay and coverage

[Recorded local run](evidence/replay.txt) · [Native receipts](evidence/native.json) · [Lean dependencies](evidence/lean.txt) · [Inputs](evidence/sources.tsv)

Run inside the extracted archive. It contains both pinned native source trees, the new work and the previous comparison theorem.

~~~bash
cd Obelisk-promotion-question
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/promotion-question
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a full Git checkout use bash native-build.sh with a fresh absolute build directory. This checks the two pinned source tree IDs before building. Set B to the printed absolute executable path. After committing, python3 bundle.py with a fresh ZIP path packages the experiment. The source bundle requires the external Rust crates, Lean with Std, Python with Playwright and PyMuPDF, Chromium, Pandoc and XeLaTeX with titlesec and fancyhdr. Comparable fonts and browser builds are required for matching visual renders. The offline HTML requires no server or remote library.

## Verification boundaries

1. [Reuse.lean](Reuse.lean) proves the displacement identity, encoding, diagonal reciprocity, impossibility of a fixed reader, the universal gate, the controlled update and reversibility. The axiom report contains only propositional extensionality or no axioms. There are no placeholders. The dimension, program classification and cost theorems are written proofs with finite checks. Full formalization of those theorems is outside the coverage of this file.
2. [study.py](study.py) verifies the gate on all triples at ranks two and four and the reversible controls at ranks two, four and eight where applicable. It compares exhaustive menu enumeration against the linear restriction formula on every zero-preserving rank-four function. [audit.py](audit.py) checks every positive unordered pair at the three ranks, reconstructs it from its code and verifies distinct truth tables. [continuation.py](continuation.py) computes the 16-state machine, continuation partitions and the silent projection test independently of the proof.
3. [search.py](search.py) searches vector functions as binary truth tables. It retains all free linear combinations, so one paid turn adds at most one generator. Swapping a target C for C+A keeps P(A,C) unchanged. At the final step of a two-turn search, each independent span modulo the initial space is recorded by the three nonzero cosets, using least unsigned representatives. These are linear remainders, obtained by eliminating leading bits of a triangular basis. Redundant turns give only earlier spans. The rank-two gate and the rank-four conditional update each first occur at three turns by the explicit constructions. The paper also gives lower bounds without the enumeration.
4. [native.py](native.py) runs the hand-written Plane and regenerates Gate, RankFour and RankEight. The short plane circuit is compared with the two-turn one using both separating basis probes. Gate checks both output coordinates of every triple. Larger models compare against F9 and use full basis readings to test the result, the reversible action and the restored second register. The native programs are finite unrollings with explicit inputs. Each of 21 judgments is separately reversed. Exit status must change from 0 to 2 with identical data, correct source digest and exactly the selected judgment failing. The compiler is the archived Rust fundamental interpreter with the repository's stand-in core, built using rustc and cargo 1.90.0.
5. [render.py](render.py) verifies 400 interactive states, mobile layouts and SVG downloads. The replay checks byte identity for regenerated fixtures, JSON, Lean output, HTML and plates. [typeset.py](typeset.py) checks the eight-page proof for missing glyphs, overflows, page bounds and equal rendered pixels and text. Run the replay with normal Python assertions enabled.

No count of semantic turns is a time measurement. The interpreter exercises the declared tables, including the historical matrix with row masks 22, 41, 73, 134, 97, 146, 148, 104. It does not authenticate a physical encounter, supply independent access to directions or implement a physically reversible circuit.
