# Replay and verification

[Exact ledger](evidence/replay.txt) · [Finite outputs](evidence/results.json) · [Native judgments](evidence/native.json) · [Source identities](evidence/sources.tsv)

## Start

The package uses Python 3.12, Lean 4.36 with Std, Rust and Cargo 1.90, Chromium with Python Playwright, CadQuery, PyMuPDF, Pandoc, XeLaTeX, titlesec and fancyhdr. The source archive supplies the pinned Rust interpreter and the repository's core stand-in. External packages, Cargo dependencies and compatible fonts are required. The current experiment has no runtime dependency on the previous papers.

~~~bash
cd Obelisk-whole-change
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/whole-change
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

In the repository, use bash native-build.sh with a new absolute destination to check both input objects and print the compiled executable path. The sibling work is bundled for provenance by python3 bundle.py with a fresh ZIP path after committing. Rebuild the STEP chart with python3 cad.py if desired. Export timestamps may differ.

## Proof and test boundaries

* Whole.lean uses only Std. Eight general results cover separation by a new probe, the pointwise choice criterion, additive rigidity, the cycle criterion, the polar defect and its complement ambiguity, the hot-detour witness, and group divisibility. The ledger records used axioms. There are no custom postulates, sorry or unchecked native_decide calls. The general quadratic acquisition bounds and circuit minima combine written proofs with exact computation outside Lean.
* study.py enumerates all 24 plane permutations, all 256 response masks on the rank-four turn and all 65,280 rank-eight pairs of nonzero displacement and candidate difference. It checks the two-test construction on the 128 readers charging each of 255 actors. The signature search counts shared binary profile nodes. It is a small exhaustive synthesis procedure. Full tables scale exponentially in rank.
* audit.py independently builds the historical pairing from the ten row masks, checks all 120 elementary selection costs by subset search and checks the tree and universal pair results on raw signatures. Candidates missing more than two of eight probes are pruned by the dimension bound. The finite rank-eight proof uses the historical numbered basis and makes no identification with spatial points.
* native.py invokes the pinned Rust engine on six fixtures, checks source hashes, expects exit zero on all originals and exit two on each of 35 reversed judgments. It demands exactly the targeted single failure. Whole.obl tests the full-action rival with a supplied decomposition flag. Third.obl checks the geometric example. Directed.obl, Silent.obl and Historical.obl compute restricted outputs and compare them against direct host predictions. FourCorners.obl uses the known charge table to construct the reader family and uses actual comparisons for its differences. It asserts the complementary defect results. Neither the evaluator nor host learns an unprovided reference.
* The replay regenerates four fixtures, the finite data, offline HTML and six SVG plates in a temporary directory. It checks all STEP centers, bounds and volumes. The screen tests exercise the controls, export, both signs of the quadratic restriction, outcomes under complement, raw and derived masks, historical costs and mobile layout. Both PDFs are compared by text and rendered bytes. Visual examples use grades as labels unless explicitly marked as signatures.
* Per fixed candidate a separating pair of raw probes can be found by scanning the retained endpoint comparisons. Worst case linear time in their count and two stored indices. A streaming online check per input needs access to the relevant stable comparisons. The full native control materializes explicit tables and is not a free physical sampler. Rule synthesis, construction cost, permission to run and paid input acquisition remain separate.
