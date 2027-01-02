# Replay and coverage

[Recorded local run](evidence/replay.txt) · [Native receipts](evidence/native.json) · [Lean dependencies](evidence/lean.txt) · [Inputs](evidence/sources.tsv)

Run inside the extracted archive. It contains both pinned native source trees, the new work and the previous two comparison studies.

~~~bash
cd Obelisk-peer-audit
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/peer-audit
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a full Git checkout use bash native-build.sh with a fresh absolute build directory. This checks the two pinned source tree IDs before building. Set B to the printed absolute executable path. After committing, python3 bundle.py with a fresh ZIP path packages the experiment. The source bundle requires g++ with C++20, the external Rust crates, Lean with Std, Python with Playwright, PyMuPDF, ReportLab and pypdf, Chromium, Pandoc and XeLaTeX with titlesec and fancyhdr. Comparable fonts and browser builds are required for matching visual renders. The offline HTML requires no server or remote library.

## Verification boundaries

The [first replay](evidence/base-replay.txt) of 3f605182 used a fresh locked Rust build. It matched the earlier log exactly. The core dependency is the historical stand-in named in native-build.sh. The second study is added under new/peer-audit. The [pinned source list](evidence/sources.tsv) gives commit, path, blob and file hash for the mathematical sources and cross-checks. It does not claim exhaustive review of all private session history.

* cross.cpp enumerates every ordered pair of triples on a separated bank of dimension four, independently of the old Python search. It checks mask counts, common terms and the selector construction.
* audit.py tests all four-label alternating tables, paired chain search and graph distance, the reconstruction algorithm, and shared circuits on finite path controls. Entries in evidence/audit.json use bit masks for grades and zero-based indices for individual labels. An empty path means no distinguishing chain.
* common.py checks the two simultaneous bounds for all 4,032 unequal four-label table pairs and all 64 historical hits. It re-evaluates every formal reader. In evidence/common.json each test is an actor and target mask. Actor zero denotes a raw test. The rank proofs and distance lower bound are written mathematics.
* Peer.lean checks the terminal identity, calibration, the one-turn construction, basis positivity and the all-silent obstruction for arbitrary terms, using only the listed bank laws. Six printed dependency checks report propext. Lean does not certify the full paper, interpreter or archives.
* native.py runs Path, Menu, Split, E and U. It reverses each of 19 judgments separately, demands exit 2, stable values and the exact corresponding single failed judgment. It cross-checks native comparison bits against computed outputs. Path is supplied, and the four other files are generated. All checks exercise the mathematical language. The compiler does not authenticate an external occurrence.
* render.py exports three SVGs, checks all 1,062 interactive settings and three narrow layouts in Chromium. typeset.py checks page count, text extent, glyph diagnostics, content and rendering against the reference PDF. Replaying compares regenerated source fixtures, data tables, SVG and standalone HTML bytewise. PDF metadata may vary.

The new replay takes the previously built executable at the absolute path B. Running the historical replays separately requires using their own directories. Source archive creation requires Git history. Replaying the extracted experiment does not.
