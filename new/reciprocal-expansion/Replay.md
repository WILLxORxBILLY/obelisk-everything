# Replay and coverage

[Recorded local run](evidence/replay.txt) · [Native receipts](evidence/native.json) · [Lean dependencies](evidence/lean.txt) · [Inputs](evidence/sources.tsv)

Run inside the extracted archive. It contains both pinned native source trees, the new work and the previous comparison theorem.

~~~bash
cd Obelisk-reciprocal-expansion
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/reciprocal-expansion
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a full Git checkout use bash native-build.sh with a fresh absolute build directory. This checks the two pinned source tree IDs before building. Set B to the printed absolute executable path. After committing, python3 bundle.py with a fresh ZIP path packages the experiment. The source bundle requires the external Rust crates, Lean with Std, Python with Playwright and PyMuPDF, Chromium, Pandoc and XeLaTeX with titlesec and fancyhdr. Comparable fonts and browser builds are required for matching visual renders. The offline HTML requires no server or remote library.

## What was actually checked

1. [Expansion.lean](Expansion.lean) verifies the fusion-defect identity, silence on every old representative, strict impossibility, the two-coordinate lift formulas, turn bit, product polarization, pure tensor pairings and transport, action composition on pure factors, and the minimum four-column kernel. Only propositional extensionality occurs among reported axioms. The full dimension, orbit, classification and turn-length theorems are written proofs with finite controls. They have not been completely formalized.
2. [study.py](study.py) checks 33,866 one-column extensions including singular and zero controls. The positive triangle matrices give nullities 2, 5 and 9 on zero-preserving readings. Product orbit dimensions use every pair in each bank. For literal losses the script checks every independent pair at ranks 2 and 4, and one eligible second axis of each kind for each of the 255 first axes at rank 8. It checks every lifted axis on every tensor basis direction and every marked input.
3. [audit.py](audit.py) checks 8,192 two-column completions, the rank-two coherent exception, all axes on both silent quotient spaces, and the absence of invariant hot cosets in the larger banks.
4. [native.py](native.py) runs the hand-written Split control and regenerates four larger programs. SquareFour and SquareEight use 16 and 64 basis ports respectively, with coordinate index i times r plus j for tensor coordinate (i,j). Every product value on marked grades and all output basis comparisons of both candidate words are checked against the host calculation. ForkFour and ForkEight test order on new inputs. Each of 20 judgments is flipped individually. The positive files must exit 0 and each reversed judgment must exit 2 with unchanged values and precisely that failure.
5. [traces.py](traces.py) computes intermediate grades with exact binary arithmetic. [render.py](render.py) exercises all four views, axis controls, mobile layout and exports. Replay regenerates native fixtures, JSON, HTML and the SVG plates byte for byte in a temporary folder. It independently typesets the paper and compares text and page pixels. All tests use declared comparison tables. They do not establish physical sourcing, preparation, or execution.

The proof's turn count charges preconstructed F18 axes. A basis change, tensor input preparation, selecting and retaining a reader, and access to comparison operands are separate tasks. With all r independent bits available, computing x tensor x costs exactly r(r−1)/2 shared ANDs, since the diagonal entries copy inputs, opposite entries coincide and each distinct quadratic monomial is independent modulo linear readings. One product adds at most one new direction to that span. Storing all tensor coordinates explicitly costs r² bits per grade. The construction can compute the axes from a symplectic basis using binary elimination. No physical enlargement or spontaneous invocation has been measured.
