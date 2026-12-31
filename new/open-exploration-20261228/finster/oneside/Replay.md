# Reproducing Reports 107–112

[Results](README.md) · [Verifier](verify.sh) · [Expected output](verification.log) · [Atlas checks](atlas/render.log) · [Image digests](atlas/images.sha256) · [Previous replay](../matching/Replay.md)

Use a writable extraction retaining the relative paths. The complete archive contains the research tree and native build inputs under Native. For a repository checkout use the [native build notes](../../REPLAY.md). Both routes use the documented obelisk-core stand-in for the unavailable original v8 dependency. The native control checks finite comparison statements only.

Use Python 3.12 with assertions enabled, SymPy 1.14, Lean 4.36 and matching Mathlib, Rust and Cargo 1.90.0. Set LEAN_PATH to the absolute Mathlib and dependency build paths. One route is to run lake env printenv LEAN_PATH from the matching Mathlib checkout and make relative components absolute there. See the log for recorded versions.

From the extracted archive root run

~~~sh
set -eu
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/oneside
sh verify.sh > replay-local.log
cmp verification.log replay-local.log
(cd atlas && sha256sum -c images.sha256)
~~~

In a checkout with B already built run the final three lines from this directory. The driver runs the second reader before the generator and compares the outputs. Some generators rewrite committed CSV files deterministically. The eight Lean statements are checked from source, printing dependency reports. The driver fails on warnings, errors and admitted proofs. Each of the 15 native judgments must pass, with a separate rejection for every individual reversal.

| Report | What is replayed |
|---|---|
| [107](jets/README.md) | Six contact nodes and 144 interpolation constraints, exact independent matrix products on all 356 ordered pairs, Taylor and scalar bounds. |
| [108](minorant/README.md) | Diagonal perturbation experiments with both full matrix inversion and independent scalar cut checks. The degree ledger is formal arithmetic for the mask, with a hypothetical coefficient approximant degree at most 24. No such global approximant is assumed to pass. |
| [109](replace/README.md) | Two approaches to the lift and its spectrum, 41 rational rotations, individual deletion gains and the [native table](replace/native.py). |
| [110](determinant/README.md) | 52 exact contractions and four radial demand checks. Every example in the contraction ledger uses an artificially increased target. |
| [111](caps/README.md) | Symbolic Taylor coefficients and an independent rational calculation modulo the cube of the increment. |
| [112](modes/README.md) | Direct sign permutations versus an overlap count, zonal recurrence versus the integral expansion, all finite mode tests and a tail bound. Dynkin triples and partitions independently enumerate the small representations. |

These readers check the finite calculations. The general proofs are in the linked reports. They use earlier results with source links, including the corrected transverse density in 14, compact reduction in 72, insertion bound in 34 and the contact estimates in 51. The real quantifier elimination search of 108 is an existence construction. No global search transcript is claimed.

For the self-contained atlas install Python Playwright and Chromium on PATH. Keep the preceding atlas in the extracted tree. Run from this directory

~~~sh
cd atlas
python3 -B build.py
sha256sum -c images.sha256
python3 -Bu render.py
~~~

This rebuilds the offline HTML, exercises 111 views, checks 108 mobile layouts, new slider values and previous controls, and rewrites plates 118–123. Browser and font versions can affect image bytes. Display coordinates and decimal labels are rounded. The CSVs and proof readers use exact arithmetic.
