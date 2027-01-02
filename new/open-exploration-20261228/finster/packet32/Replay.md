# 32 · Deterministic replay

[Reports 216–222](README.md) · [Transcript](verification.log) · [Input hashes](data.sha256) · [Git source pins](sources.tsv)

The ZIP includes this release and the verified 31 archive's readings, previous proof sources and native Rust sources. The older large cell replays remain in their original releases. This increment reuses the cited earlier results. It does not rebuild the earlier higher-interval audit.

Use Bash on Linux, Python 3.12.14 with assertions, SymPy 1.14.0, Lean 4.36.0 and the matching Mathlib on LEAN_PATH. The atlas uses Playwright and system Chromium 156.0.8078.79 with the local fonts. A platform change may change raster bytes. Images do not decide any mathematical inequality.

~~~bash
set -eu
sha256sum --quiet -c MANIFEST.sha256
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/packet32
bash verify.sh > my-run.log
cmp my-run.log verification.log
~~~

From a Git checkout set B to the matching evaluator and run the final two commands inside this folder. Preserve the relative path to matrix30/graph/Encoder.obl. The driver launches eight groups, requires every success marker, compares every transcript, and checks hashes before and after. For lower peak memory run each subdirectory's verify.sh sequentially with Bash and compare to the adjacent verification.log. From the release commit the deterministic builder takes the previous archive and an output path, e.g. python3 bundle.py /path/to/31-Audit.zip /path/to/32-Audit.zip. It checks the parent digest, compares committed bytes to the checkout and reopens every new compressed member.

## Audit boundaries

* 216 checks both completions on rational probes and disjoint W. 217 checks five positive definite Gram tables, all 516 closed Bernstein leaves, the tree, interpolation, altered-cell controls and exact constants.
* 218 checks the complementary projections and scalar estimates with rational and Clifford identities. 219 checks 2,891 directed rational leaves, including the exterior and corner branches, with a second reader.
* 220 and 222 check scalar estimates, a signed-response trap, a mixed-term trap and the 100 translated products exactly. Compactness, optimality variations, the rank and cap reductions, and the analytic implications are written proofs.
* 221 enumerates the vertex systems in rationals and checks the complete output files. The recursive support envelope matches the independent direct enumeration in the atlas. Native checks reuse the actual 32-word dictionary and 112 productions. All 12 judgments are individually reversed. No physical sampler or measurement is implemented by this test.
* Seven Lean files print the dependencies of 30 selected lemmas. Only standard Lean axioms appear. The whole proof is not formalized. Ten plates were inspected. The renderers exercise the sliders offline at desktop and narrow widths. The nine older-style plates regenerate in the atlas group, the precision plate in response.

The source list uses repository, pinned commit, Git blob and path separated by tabs. The top-level ZIP manifest also covers these release notes. The mathematical plots use rounded labels. Exact decisions are in the scripts and proofs.
