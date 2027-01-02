# 31 · Deterministic replay

[Reports 209–215](README.md) · [Transcript](verification.log) · [Input hashes](data.sha256) · [Git source pins](sources.tsv)

The ZIP includes this release and the verified 30 archive's readings, previous proof sources and native Rust sources. The older large cell replays remain in their original releases. This increment reuses the cited earlier results. It does not rebuild the earlier higher-interval audit.

Use Bash on Linux, Python 3.12.14 with assertions, SymPy 1.14.0, Lean 4.36.0 and the matching Mathlib on LEAN_PATH. The atlas uses Playwright and system Chromium 156.0.8078.79 with the local fonts. A platform change may change raster bytes. Images do not decide any mathematical inequality.

~~~bash
set -eu
sha256sum --quiet -c MANIFEST.sha256
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/demi31
bash verify.sh > my-run.log
cmp my-run.log verification.log
~~~

From a Git checkout set B to the matching evaluator and run the final two commands inside this folder. Preserve the relative path to matrix30/graph/Encoder.obl. The driver launches eight groups, requires every success marker, compares every transcript, and checks hashes before and after. For lower peak memory run each subdirectory's verify.sh sequentially with Bash and compare to the adjacent verification.log. From the release commit the deterministic builder takes the previous archive and an output path, e.g. python3 bundle.py /path/to/30-Audit.zip /path/to/31-Audit.zip. It checks the parent digest, compares committed bytes to the checkout and reopens every new compressed member.

## Audit boundaries

* 209 uses rational polynomials, exact stationary equations and root counts. An independent full-orbit and quadratic reader checks the trial ledger, covering 63,018 panels with the stationary exceptions named in the proof.
* 210 uses rational controls for the analytic inequalities, all 80 cover blocks and 140 fourth-power matrix controls. The argument for all perturbations is written.
* 211 has 1,768 bulk and 187 corner rectangles including two empty bulk leaves. Two rational passes check inequalities and coverage. During audit a provisional positive-u denominator used the wrong endpoint. Both implementations now use the upper delta endpoint for both signs, with the square root rounded in the direction required by the numerator. All leaves pass. The smallest certified margin floors in units of one billionth are 45,403 and 112,746. The two units measure different inequalities.
* 212 checks all 26,332 subsets of sizes one to seven, the exact 122-block solution and a separate reconstruction. Native replay checks 32 words, 112 production statements, 120 cases, 64 live outputs, 12 judgments and each individual reversal. A linear search suggested the weights. All conclusions about the certificate use exact verification.
* 213–215 check incidence, rational block allocation, mixed cost estimates, clipping, rotated W and D, and sharp scalar obstructions. The conic arguments, compact-measure decomposition, analytic enclosures and classification arguments are written proofs.
* Six Lean files print dependencies of 28 selected lemmas using only standard Lean axioms. No end-to-end formalization is claimed. The interactive atlas regenerates from the included sources and data and tests all controls at two widths.
