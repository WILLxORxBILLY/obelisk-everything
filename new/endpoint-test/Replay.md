# Replay and verification

[Exact ledger](evidence/replay.txt) · [Finite outputs](evidence/study.json) · [Native judgments](evidence/native.json) · [Source identities](evidence/sources.tsv)

## Start

The package uses Python 3.12, Lean 4.36 with Std, Rust and Cargo 1.90, Chromium with Python Playwright, PyMuPDF, Pandoc, XeLaTeX, titlesec and fancyhdr. The source archive supplies the pinned Rust interpreter and the repository's core stand-in. External packages, Cargo dependencies and compatible fonts are required. The current experiment has no runtime dependency on the previous papers.

~~~bash
cd Obelisk-endpoint-test
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/endpoint-test
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

For a full Git checkout, bash native-build.sh with a fresh absolute destination checks the two pinned source objects. Export B with the absolute path printed by the build. After committing, python3 bundle.py with an unused ZIP path packages the release, the preceding whole-change paper and the two compiler trees. Python and Rust package dependencies are external. Replay in the release folder. The preceding study is included only for context.

## What is verified

* [Endpoint.lean](Endpoint.lean) imports Std. It proves the two-character construction, necessity, uniqueness after labeling, the finite point representation using an exhaustive list and the symmetric record obstruction. The three standard axioms reported by Lean include classical choice in the finite representation proof. The cost and symmetry arguments are written proofs with finite controls.
* [study.py](study.py) checks all monomials at ranks two, four and the supplied eight, all 67 quotient subspaces for the four-pair example, and exact decision-tree optima for one and four pairs. The moment test sums over the support of all moving states, so it tests every singleton against its complement in one operation per monomial. [costs.py](costs.py) checks ranks of accepting equations, and tests every odd mask up through 16 pairs.
* [native.py](native.py) uses the pinned interpreter on three explicit mathematical fixtures. Plane checks the direction collision. Aliases computes the eight odd masks using the same four generated positive pairs. The two-query adaptive policy reads d1, then d3 when d1 is zero or alternate when d1 is one. The complete table includes both alternatives to cross-check the policy. Historical generates all 64 pairs at axis 32 with the original eight-row bank from f2ed1048. Every judgment is inverted individually and must fail with exit code 2, unchanged values and only that failure. Positive runs require exit code 0.
* [replay.sh](replay.sh) works in a temporary directory, regenerates the tables, generated native files, interactive HTML, four exported SVGs and both PDFs. It compares PDF text and rendered pixels, checks the mobile layout and varies every historical actor. Replaying the renderer requires compatible Chromium, TeX and fonts. The HTML itself works offline without libraries.

A static table has access to all named cases by construction. Only the abstract cost argument restricts what is revealed per query. No source continuity, temporal direction or paid physical sampler is tested.
