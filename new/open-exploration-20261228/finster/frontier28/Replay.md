# Replay and proof status

Use [the driver](verify.sh) and compare against [the recorded transcript](verification.log). The standalone 28 audit ZIP contains the 27 archive contents except its two wrapping manifests. That provides the original compatible native implementation, prior readings and parent mathematical reports. Earlier large historical certificate archives are separate as in [27](../coherence27/Replay.md). All new checks and both reflected bit trees are included.

## Run

Linux x86-64, GNU C++17 with 128-bit integers, gzip, Rust/Cargo for the compatible evaluator, Lean 4.36 with matching Mathlib on LEAN_PATH, Python 3.12 (assertions on), NumPy 2.3.5, SymPy 1.14, python-flint 0.9.0. For exact screenshot reproduction the run used Playwright 1.62.0 with Debian Chromium 156.0.8078.79 and the same installed fonts. Substituting another renderer can change image bytes. The atlas is offline. No optimization solver is used for acceptance.

~~~sh
set -eu
sha256sum --quiet -c MANIFEST.sha256
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/frontier28
sh verify.sh >my-replay.log
cmp my-replay.log verification.log
sha256sum --quiet -c data.sha256
~~~

In the checkout, supply the built evaluator in B and start in this directory. Use an executable temporary directory for verifier binaries. The independent groups run in parallel. Each writes a success marker only after successful exit. The driver checks the full proof data before and after replay. The atlas script checks the compiled single HTML, rebuilds the boost table, rerenders twelve plates, tests numerical displays and compares every image hash. Inspection was also performed visually. Use bundle.py with the archive of 27 as first argument and a new output path as second from the release commit to regenerate the ZIP.

## What was checked

* Matrix and measure arguments, local inverse theorem, Lorentz classification, graph and weight reductions are written proofs. They are not end-to-end Lean developments.
* Five Lean files prove scalar implications and identities. No extra axioms were introduced. The native code tests the finite comparison implementation with 35 individually reversed judgments. It does not enact a physical matrix preparation.
* 183 and 185 use separate exact coefficient readers. 184 covers 30,699 leaves including 225 strictly outside its admitted domain. 186 has 5,233 directed cells on the full mark square, independently replayed with integer intervals. 188 verifies the two real rank lower bounds by modular minors, a sharp scalar dual on 199 boxes and two complete compactified reflected parameter searches. The second reflected reader uses a new partition, sign-generated rows and different precision. See each proof directory for methods, numbers and negative controls. 189 checks both symbolic block polynomials exactly. 190 verifies all 6,400 signed pairs and all count vertices through five.
* Exact arithmetic, explicit inequality tests and disjoint subdivision carry the proof. The discovery process also used numerical optimization to suggest coefficients and test stronger guesses. Neither solver residuals nor rendered colors are certificates.

## Cost

The full driver on this container took 42.261 seconds elapsed, 91.277 user CPU seconds and 8.722 system CPU seconds in the combined run, excluding compiler and library installation. These are observations, not upper bounds. Discovery totals across exploratory runs were not instrumented. The two reflected proof trees visit 33,394,242 nodes. They occupy 4,174,282 bytes before compression including byte padding. Each node needs a fixed list of at most 16 site calculations and 12 weight intervals per reflected group. The independent binary reader uses a recursion stack at most 37 splits deep and no stored cover. The full search size is specific to this family and precision. No polynomial bound for arbitrary matrix optimization follows. In fixed dimension ordinary pair evaluation over n supplied sites uses quadratic pair arithmetic independent of these once-only proof costs. Exact symbolic input lengths and binomial expansions have separate bit costs. The tilted spectral test alone uses a sum of n univariate terms. Acquiring the spectral labels, conditional means and oriented contact data is an additional input problem. No finite sampling guarantee for exact equality of unknown real data is assumed.
