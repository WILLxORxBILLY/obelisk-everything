# 30 · Replay ledger

[Reports 198–208](README.md) · [Source pins](sources.tsv) · [Test inputs and hashes](data.sha256) · [Deterministic transcript](verification.log) · [Atlas sources](graph/atlas/README.md)

The release archive contains this increment and the earlier readings, native Rust sources and prior Beal work from the pinned 29 archive. The large historical cell replays remain in their original releases. Earlier theorems are dependencies. The new verifier does not rerun the older global interval audit.

## From an extracted ZIP

Use Linux x86-64, Python 3.12 with assertions, SymPy 1.14, NumPy 2.3.5, g++ with C++20, GMP development headers, Lean 4.36.0 with matching Mathlib on LEAN_PATH and the compatible Rust evaluator. The atlas uses Playwright and installed system Chromium with local fonts. Browser, font or numerical library changes can alter screenshot bytes. Screenshots never decide any inequality.

~~~bash
set -eu
sha256sum --quiet -c MANIFEST.sha256
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/matrix30
bash verify.sh > my-run.log
cmp my-run.log verification.log
~~~

In the source checkout, start inside this folder with B set to the matching executable. The driver compares hashes before and after and runs all groups in parallel. It checks every child status by a success file, and every transcript by byte comparison. For a smaller-memory sequential run, invoke each group's verify.sh via Bash from its directory and compare to that group's verification.log. The graph and graph/atlas groups are separate. Keep the two historical relative references in graph/native.py. The generator command at the release commit is `python3 bundle.py /path/to/29-Audit.zip /path/to/30-Audit.zip`. It checks the full parent digest, reads the committed bytes, compares the checkout and decompresses the entire new archive for comparison.

## Scope

* 198 and 202 use exact quadratic-field and rational certificate checks. The 13 rational leaves for the determinant correction are proved twice by expansion and independent interpolation. Sharpness uses two families and continuity arguments in the text.
* 199 replays 1,328,218 closed leaves, validates the full preorder digest and separately proves every leaf by GMP rationals. Both C++ executables use nonrecovering undefined-behavior checks. Generate the raw approximately four-megabyte tree with `g++ -std=c++20 -O3 verify.cpp -o proof && ./proof ledger >tree` in counter. The deterministic tree can be regenerated instead of storing duplicate bytes. The second checker is independent in arithmetic and shares the mathematical reduction and subdivision.
* 200 checks all 400 actual symbolic matrix products, compression identities and constants. The perturbation and uniform convergence arguments are written proofs. 201 tests all 32 dictionary tokens, the nine native judgments and every individual reversal on the supplied comparison program.
* 203–207 use rational matrices, exact polynomials, finite checks and algebraic sign comparisons. They include the impossible eleven-label table and exact 400-entry lower tables. The actual twenty-site table in 200 and the lowered tables in 206 are distinct.
* 208 enumerates all actor sequences of the specified lengths, checks five seed budgets and the exact stopping costs. It uses the actual comparison outputs in 201 as a declared input interface.
* Seven Lean files print dependencies of 31 selected core results. Only standard Lean dependencies appear. No claim of an end-to-end formalization is made. The geometric, probabilistic, spectral, asymptotic and compactness arguments remain written mathematics.
* The eight static plates 229–236 are regenerated in an offline browser. The replay checks slider ranges at desktop and narrow widths, rotations on both interactive geometries, page errors, the self-contained HTML, data and image digests. The floating roots in plate 232 are explicitly illustrative.

The release distinguishes proof verification from discovery. The discovery methods use convex duality, Schur complements, block variance, a covering LP, a constrained vertex cover and a contact graph. Counting sites, possible contexts or selected prices is not a gate-complexity claim. In particular constructing a good cover may require exponential search, and preparing or authenticating samples has no cost model beyond the declared inputs.
