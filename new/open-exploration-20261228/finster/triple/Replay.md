# Replay · Bundle 07

[Results](README.md) · [Proof log](verification.log) · [Atlas](atlas/Third-draw.html) · [Offline regression](atlas/render.log) · [Static checksums](atlas/images.sha256)

Use the environment in the [preceding replay](../boundary/Replay.md). Python 3.12.14, SymPy 1.14, NumPy 2.3.5, python-flint 0.9, GCC 14.2 and Lean 4.36.0 were used. Set LEAN_PATH to matching compiled Mathlib and B to the absolute path of the evaluator built following [the repository recipe](../../REPLAY.md). That evaluator uses the documented stand-in for the unavailable original v8 dependency. Native proofs below exercise the binary comparison rows. Run from finster/triple.

~~~sh
set -eu
sh verify.sh > /tmp/finster07.log
cmp verification.log /tmp/finster07.log
cd atlas
python3 -B build.py > /tmp/finster07-build.log
cmp build.log /tmp/finster07-build.log
sha256sum -c images.sha256
python3 -B render.py
~~~

The [driver](verify.sh) rejects a failed check, log mismatch, Lean warning, placeholder or additional axiom declaration. Its log includes the local version header. The 52 Lean declarations prove scalar reductions, identities and bounds. The spectral and measure arguments are written proofs. The cell and polynomial comparisons are checked by separate programs with exact or outward arithmetic.

| Report | Primary | Second route |
|---|---|---|
| [38](radial/README.md) | [Symbolic contacts](radial/check.py), [integer Taylor boxes](radial/cert.cpp), [15,832 cells](radial/mesh.csv) | [Arb with independent subdivision](radial/replay.py), [exact obstruction](radial/sign.py) |
| [39](split/README.md) | [Outward arithmetic](split/check.py), [3,562 boxes](split/mesh.csv) | [Fixed point](split/replay.py), [scalar controls](split/constants.py) |
| [40](hunt/README.md) | [1,464 boxes](hunt/boxes.csv) from [integer polynomials](hunt/check.py) | [351,360 signs](hunt/replay.py), [Pauli controls](hunt/controls.py) |
| [41](rooted/README.md) | [Expanded numerator](rooted/check.py), [84 blocks](rooted/radius.csv), [74 charge cells](rooted/charges.csv) | [729-node interpolation, exact bounds](rooted/replay.py) |
| [42](caps/README.md) | [Native controls and symbolic arithmetic](caps/check.py), [201 rows](caps/rows.csv) | [Clifford matrices and degree checks](caps/replay.py) |
| [43](upper/README.md) | [Integer homogenization](upper/check.py), [144 polynomials](upper/upper.csv) | [Independent rational interpolation](upper/replay.py) |

No optimizer is required to replay the certificates. Run each Python script in its own directory. The atlas is self-contained, with the existing 30 views retained and six additional views. Its [builder](atlas/build.py) uses the preceding Boundary.html, retained in the audit archive, and the checked ledgers. The browser regression uses Playwright and Chromium offline. It regenerates nine static plates and checks every tab, the weakest nonlinear case, all 64 displayed high-side rectangles, all marks in the proposed table, both contact laws, the 33 non-embedded mobile layouts and the three legacy audit pages. A different font set or browser version can change screenshot bytes. The atlas visualizes results, and all acceptance decisions come from the proof sources.
