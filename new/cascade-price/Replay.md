# Reproduction

See [the exact run](evidence/replay.txt). Use a fresh directory and a case-sensitive filesystem. Versions in that file plus Pandoc, XeLaTeX with fancyhdr and titlesec, a POSIX shell, Rust and Cargo are required. The verified run used Python 3.12, Lean 4.36 with Std, g++ 14, Chromium 156, CadQuery 2.7, Playwright 1.62 and PyMuPDF 1.26.6. Rendering equivalence requires matching fonts and tool versions. The ZIP includes the two pinned Rust source trees and the local stand-in. External tools and Cargo dependencies are required. This is a compiler replay, without a hardware run.

## From the archive

~~~bash
cd Obelisk-cascade-price
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/cascade-price
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

From a repository with parent history and the d92abba4 objects, use an absolute fresh output path with bash native-build.sh, set B to the emitted executable, and run the last two commands. Set CHROMIUM to the browser binary if needed. To repackage committed work run python3 bundle.py with a new ZIP destination.

## Scope

The interpreter uses the Rust frontend with the repository core stand-in. All 16 new judgments are individually negated and rerun. A successful native run exits zero and an expected rejection exits two. Direct runs of the combined peer source fail as described in the [ledger](LEDGER.md). The supplied peer artifacts are never modified. The reconstructed single-scope forms pass. Grade turn checks in .obl use explicitly supplied models and data. The signed generator lift is checked independently.

Lean checks 7 declarations including both control orientations, inactive defect and finite gate tables with standard axioms only. The full orbit theorem, abstract program classification, communication bounds, analytic arguments and shortest-word exhaustion are not claimed as Lean theorems. The C++ solver uses the signed permutation state plus projected distances to perform a meet-in-the-middle search. Its output records length, distinct retained reverse states, number of eligible forward leaves inspected, and whether the search joined. Python independently evaluates the returned word. The program counts are theoretical issued work. A separate replay costs much more than one execution.

Browser tests run locally without remote resources. Seven SVG exports, interactions, a narrow screen, omitted letters, corrected and defective signs and the full diagram are tested. The replay reads STEP coordinates and dimensions back. The main PDF and plate comparisons use text and rendered pixels because metadata can vary. The exact archived bytes are in the manifests.
