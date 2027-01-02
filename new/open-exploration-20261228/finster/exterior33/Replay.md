# 33 · Deterministic replay

[Reports 223–227](README.md) · [Transcript](verification.log) · [Input hashes](data.sha256) · [Git source pins](sources.tsv)

The ZIP includes this release and the verified 32 archive's readings, previous proof sources and native Rust sources. The older large cell replays remain in their original releases. This increment reuses the cited earlier results. It does not rebuild the earlier higher-interval audit.

Use Bash on Linux, Python 3.12.14 with assertions, SymPy 1.14.0, Lean 4.36.0 and the matching Mathlib on LEAN_PATH. The atlas uses Playwright and system Chromium 156.0.8078.79 with the local fonts. A platform change may change raster bytes. Images do not decide any mathematical inequality.

~~~bash
set -eu
sha256sum --quiet -c MANIFEST.sha256
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/exterior33
bash verify.sh > my-run.log
cmp my-run.log verification.log
~~~

From a Git checkout set B to the matching evaluator and run the final two commands inside this folder. Preserve the relative path to matrix30/graph/Encoder.obl. The driver launches six groups, requires every success marker, compares every transcript, and checks hashes before and after. For lower peak memory run each subdirectory's verify.sh sequentially with Bash and compare to the adjacent verification.log. From the release commit the deterministic builder takes the previous archive and an output path, e.g. python3 bundle.py /path/to/32-Audit.zip /path/to/33-Audit.zip. It checks the parent digest, compares committed bytes to the checkout and reopens every new compressed member.

## Audit boundaries

Use python-flint 0.9.0 for Arb and exact integer matrices, and GNU C++17 with the undefined behavior sanitizer. The optional discovery code in 227 used CVXPY 1.10.0 and Clarabel 0.11.1. Neither is required by the replay. The proof checks do not depend on matching the optimizer transcript.

* 223 checks diagonal scaling, cap constants, the 17-site inertia failure, all 400 ordered six-sign prices and exact inverse tests. The support variation argument and compactness proof are written.
* 224 checks the imaginary moments, four actual phases and compression constants. Rellich continuation, the positive moment representation and disintegration are written arguments.
* 225 regenerates all 87,056 leaves under C++ integer checks, independently reads the tree with rational endpoints and rejects corrupt streams. The proof gives the analytic tails and error budget.
* 226 checks the quartic identities, 65,535 nonempty subsets, 456 ordered trial products and independent 5,500-bit outward enclosures. Native replay reuses the original 32 words and 112 productions and reverses all twelve membership judgments. This tests finite encodings only.
* 227 uses both integer polar and characteristic polynomial readers on the 127 exact cones, with a corrupted-leaf control. The scope and assembly argument are in the report. Rows.html tests all twenty settings on two viewport widths. The other eight offline plates exercise every slider and the rotatable projections. Nine static plates were inspected.
* Five Lean files print dependencies for 24 selected lemmas using only the standard Lean axioms. The spectral and measure arguments and the global implications are not fully formalized.

The source list gives repository, pinned commit, Git blob and path separated by tabs. The ZIP manifest covers the release notes and the inherited readings. Historical references outside the readings are available at the pinned repository revision.
