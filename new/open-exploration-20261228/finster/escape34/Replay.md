# 34 · Deterministic replay

[Reports 228–234](README.md) · [Transcript](verification.log) · [Input hashes](data.sha256) · [Git source pins](sources.tsv)

The ZIP includes this release and the verified 33 archive's readings, previous proof sources and native Rust sources. The older large cell replays remain in their original releases. This increment reuses the cited earlier results. It does not rebuild the earlier higher-interval audit.

Use Bash on Linux, Python 3.12.14 with assertions, SymPy 1.14.0, Lean 4.36.0 and the matching Mathlib on LEAN_PATH. The atlas uses Playwright and system Chromium 156.0.8078.79 with the local fonts. A platform change may change raster bytes. Images do not decide any mathematical inequality.

~~~bash
set -eu
sha256sum --quiet -c MANIFEST.sha256
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/escape34
bash verify.sh > my-run.log
cmp my-run.log verification.log
~~~

From a Git checkout set B to the matching evaluator and run the final two commands inside this folder. Preserve the relative path to matrix30/graph/Encoder.obl. The driver launches ten groups, requires every success marker, compares every transcript, and checks hashes before and after. For lower peak memory run each subdirectory's verify.sh sequentially with Bash and compare to the adjacent verification.log. From the release commit the deterministic builder takes the previous archive and an output path, e.g. python3 bundle.py /path/to/33-Audit.zip /path/to/34-Audit.zip. It checks the parent digest, compares committed bytes to the checkout and reopens every new compressed member.

## Audit boundaries

Use python-flint 0.9.0 for rational and Arb arithmetic. Discovery code used floating optimizers to propose coefficients. The verifier takes only the published rational data. It neither calls an optimizer nor accepts ordinary floating error estimates.

* [228](reserve/README.md) checks the common payment over an exact radical field and independently by rational interpolation. Both readers check the coefficient ledger. The lift to matrix moments uses Report 35.
* [229](hinge/README.md) checks 54 leaves with 190,512 distinct tests, rejects a changed dual and independently checks 497,664 interpolation coefficients.
* [230](spectrum/README.md) checks the contraction, compression costs, resonant quartic and sharp replacement controls. The native evaluator checks ten judgments and their individual reversals with the original 32 words and 112 productions. The Haar, block elimination and deletion arguments are written proofs.
* [231](insert/README.md) checks 552 rational leaves plus 33 analytic closures and 452,736 polar inequalities. Independent Arb checks include all the 17-site prices in 23 controls. [233](unbounded/README.md) uses symbolic differentiation, rational costs and exact sign bracketing for the correlated counterexample to universal insertion.
* [232](tail/README.md) verifies all 922 leaves and 99,576 inequalities with two readers, analytic tails and positive slack. The higher-dimensional reduction is a written argument. These are scalar spectral boxes. The finite core and response optimization remain unresolved.
* [234](sharp/README.md) uses rational polynomials and independently directed intervals, checks both thresholds, all proper exchanges in the three controls and the twenty-site failure. Its compactness, Haar and saturation arguments are written.
* Six Lean files print dependencies for 33 selected lemmas. They rely only on the standard Lean axioms. No claim of complete formalization is made.
* All eight static plates were inspected. The offline tests regenerate the data and image bytes and exercise the controls on two viewport widths. Plots are never used as sign tests.

The source list gives repository, pinned commit, blob and path separated by tabs. In a Git checkout the following verifies the historical pins from the repository root.

~~~bash
set -eu
while IFS=$'\t' read -r repo rev blob path; do
    test "$(git rev-parse "$rev:$path")" = "$blob"
    test "$(git hash-object "$path")" = "$blob"
done < new/open-exploration-20261228/finster/escape34/sources.tsv
~~~
Historical references outside the inherited readings can be resolved at that revision.
