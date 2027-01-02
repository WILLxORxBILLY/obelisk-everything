# Replay and verification boundary

Download [the ZIP](release/Obelisk-Correspondences-21.zip) and compare its hash with [the external digest](release/SHA256SUMS). Extract into an empty directory. Inside Obelisk-21 run the following with Python 3.12 or a compatible interpreter.

~~~sh
python -IB replay.py
~~~

With no optional variables this standard-library pass checks the manifest, regenerates the paired laboratory, checks SVG structure and the PDF header, regenerates the two native inputs, and compares all deterministic software results. This includes 1,400 joint compilations, 5,184 exhaustive four-site graphs with preparations, 1,200 circuit reductions, exact paired derivations and independent negative controls. It prints explicit skips for unavailable tools. It is a mathematical model.

Full pass variables are absolute paths. Set REPO to a Git checkout containing the objects in [inputs.tsv](inputs.tsv) for the independent source hash audit, V6 to the v6 checkout containing THEORY.md and OPEN.md at 5ef91bb9, LEAN to the Lean 4.24.0 binary and OBELISK to the pinned Rust obelisk-lang executable. The inherited [native-build.sh](native-build.sh) accepts a fresh absolute build directory and the repository path for the d92abba4 Rust sources with their numerical core stand-in. It requires the locked dependencies. The controller is external to this interpreter. No native scheduler or capture token is implied.

~~~sh
python -IB native.py --run
"$LEAN" --trust=0 -DwarningAsError=true Bridge.lean
python -IB replay.py
~~~

Python 3.12.14, Lean 4.24.0 and Chromium 156.0.8078.79 were used here. The native subprocess returns 0 for each valid input and 2 for each deliberately inverted coverage claim, failing judgment index 32 alone. Each input checks 261 judgments. [Bridge.lean](Bridge.lean) proves the generic last-site product step given prefix mobility, suffix cancellation, a Boolean deletion identity, the actual XOR tables with inverses and the twin masks. No sorry or added axiom. Only propext appears in the printed dependencies. The complexity reductions, linear synthesis bound, general counting argument and minimality searches have written proofs and executable checks outside Lean.

Optional visual check with Playwright for Python and system Chromium runs with `python -IB browser.py`. Rebuild with `python -IB display.py` and `python -IB browser.py --write` using the displayed browser version. This also exports three SVGs and a three-page vector PDF. PDF metadata may change. Open atlas.html locally for the laboratory. To pack the existing source and figures byte-for-byte, run `python -IB pack.py` in a clean extraction. It stores only regular top-level payload files and their manifest. The release directory remains outside the payload. The paired table proof recomputes every compressed predecessor record, then expands selected extremes. It does not run 115,200 expanded physical experiments.
