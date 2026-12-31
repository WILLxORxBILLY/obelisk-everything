# Reproducing Reports 113–118

[Results](README.md) · [Verifier](verify.sh) · [Expected output](verification.log) · [Atlas checks](atlas/render.log) · [Image digests](atlas/images.sha256) · [Previous replay](../oneside/Replay.md)

Use a writable extraction retaining the relative paths. The complete archive contains the research tree and native build inputs under Native. For a repository checkout use the [native build notes](../../REPLAY.md). Both routes use the documented obelisk-core stand-in for the unavailable original v8 dependency. The native control checks finite comparison statements only.

Use Python 3.12 with assertions enabled, SymPy 1.14, Lean 4.36 and matching Mathlib, Rust and Cargo 1.90.0. Set LEAN_PATH to the absolute Mathlib and dependency build paths. One route is to run lake env printenv LEAN_PATH from the matching Mathlib checkout and make relative components absolute there. See the log for recorded versions.

From the extracted archive root run

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/partners
sh verify.sh > replay-local.log
cmp verification.log replay-local.log
(cd atlas && sha256sum -c images.sha256)
~~~

In a checkout with B already built run the final three lines from this directory. The driver runs the second reader before the generator and compares the outputs. Some generators rewrite committed CSV files deterministically. The eight Lean statements are checked from source, printing dependency reports. The driver fails on warnings, errors and admitted proofs. Each of the 15 native judgments must pass, with a separate rejection for every individual reversal.

| Report | What is replayed |
|---|---|
| [113](relative/README.md) | Elimination versus analytic determinant ratios and two integer budget calculations. |
| [114](cavity/README.md) | Full inverses versus explicit scalar formulas for 224 conditional columns and 6,000 telescoping factors. |
| [115](exchange/README.md) | Four exact deformation polynomials and real signatures, with a negative control for the sign of the weights. |
| [116](physical/README.md) | Exact positive charts by expansion and interpolation. Separate sharp examples and obstruction tests. |
| [117](reduce/README.md) | Sign-plane constants, cap normalization, physical pairs, pivot budgets and integer thresholds. |
| [118](transport/README.md) | Pinned 512-phase active rows, 651 public planes, independent Walsh reader, minimum replication factor, [native driver](transport/native.py). |

These readers check the finite calculations. The general proofs are in the linked reports. They use earlier results with source links, including the corrected transverse density in 14, compact reduction in 72, insertion bound in 34 and the contact estimates in 51. The real quantifier elimination search in 113–115 is an existence construction. No global search transcript is claimed.

For the self-contained atlas install Python Playwright and Chromium on PATH. Keep the preceding atlas in the extracted tree. Run from this directory

~~~sh
cd atlas
python3 -B build.py
sha256sum -c images.sha256
python3 -Bu render.py
~~~

This rebuilds the offline HTML, exercises 117 views, checks 114 mobile layouts, new slider values and previous controls, and rewrites plates 124–129. Browser and font versions can affect image bytes. Display coordinates and decimal labels are rounded. The CSVs and proof readers use exact arithmetic.
