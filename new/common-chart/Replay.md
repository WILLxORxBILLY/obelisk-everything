# Reproduction and proof boundary

Use [the verified versions and results](evidence/replay.txt). In a case-sensitive filesystem provide Python 3, Lean 4.36 with Std, Chromium, Python Playwright and PyMuPDF, Pandoc and XeLaTeX with titlesec and fancyhdr. Use matching fonts for pixel comparisons. The ZIP contains the pinned interpreter and repository core stand-in sources, the parent atlas and this research directory. External dependencies and Rust toolchain are required. Set CHROMIUM to override the browser executable.

~~~bash
cd Obelisk-common-chart
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/common-chart
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

In a full repository, use bash native-build.sh with a fresh absolute directory and export B to the reported interpreter path. Repackage an already committed revision using python3 bundle.py with a new ZIP name.

## Claims and checking

* The base law and four-locality theorem are in [the parent manuscript](../cascade-price/Proof.md) with [the 32-word register and prior art](../cascade-price/LEDGER.md). This run uses the F12 problem declaration, F14 equality choice, F15 collision, F16 force, F17 product budget, F18 dual action and repeated word semantics of [the Obelisk protocol](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e5cac119df8b72cd8a64168e90d304a7f189ae82/algorithm-20261223/ALGORITHM.md#41-the-protocol).
* [Moving atlas](https://github.com/WILLxORxBILLY/obelisk-everything/blob/749973e6447c9ebb7b4337511f29acb87ca19909/new/joint-acquisition-frontier/core-concordance-v1/MOVING-ATLAS-THEOREM.md) supplies the mathematical classification. The independent generation in test.py starts from ten rows and eight actors, compares against the parent chart file, and evaluates the two representative truth-table obstructions. The kernel elimination and residual orbit traversal are exact, without random trials. The companion [recovered sources](evidence/sources.tsv) include joint core III–V, Origin 91, Master V and comparison lanes. The register records retrieval and Git blob identity. It does not claim independent verification of every source result.
* Origin 91 uses a five-cycle return on a different word service. Here that argument is applied directly to the four historical actors. Its conclusion concerns a possible invariant geometry. The hidden-source no-go follows by observational equivalence of two explicit charts and the separate moving-source construction. Counting truth-table entries, Boolean degree and indistinguishable transcript arguments use established techniques.
* Lean checks the projection collision, the cheap predicate on the pair, the stronger truth table, exact two-step substitution, retreat and abstract nonfactorization. The large censuses, general degree argument, orbit reduction and minimal lengths are independently checkable mathematical or computational proofs outside Lean. All six Lean results use kernel reduction or direct proof. The replay rejects sorryAx and native decision axioms.
* The Rust models use model, case, read, other, change, covers, force, prove and refute. The Clash input quotes the proven two-world fibre. The Logic fixture exhausts the 32 five-bit patterns. The interpreter returns zero on expected success and two on a refuted assertion. Every one of ten fixture judgments is reversed individually. The full sweep retains identical force-zero predicates, supplies the actual input columns, and compares both raw output vectors against independent Python expressions and the verdict against actual chart motion. No candidate index is passed to the predicate.
* Renders use offline Chromium. All 25 rivals in the four-column fibre, all eight cuts across the two histories, four SVG downloads and phone width are exercised. PDF text and raster output are compared separately from the archive byte manifest.
