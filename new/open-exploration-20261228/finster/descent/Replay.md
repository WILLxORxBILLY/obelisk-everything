# Replay · Bundle 05

[Results](README.md) · [Proof run](verification.log) · [Offline HTML](atlas/Descent.html) · [Atlas build](atlas/build.log) · [Rendering and controls](atlas/render.log) · [Static image hashes](atlas/images.sha256)

Run inside finster/descent, using Python 3.12, SymPy 1.14, NumPy 2.3 and python-flint 0.9. Put Lean 4.36.0 on PATH with the matching built Mathlib dependencies in LEAN_PATH. Set B to the absolute path of the Rust evaluator built according to the [repository recipe](../../REPLAY.md). This uses the documented stand-in for the absent original v8 dependency. The native checks concern the binary address action.

~~~sh
set -eu
sh verify.sh > /tmp/descent-run.log
cmp verification.log /tmp/descent-run.log
cd atlas
python3 -B build.py
sha256sum -c images.sha256
python3 -B render.py
~~~

The proof script rejects failed checks, mismatched logs and warnings or missing proofs in the new Lean controls. If versions differ the environment heading of the final comparison can change. Generators and readers run with assertions enabled. The ledger files are committed. To regenerate, use the optional flag --write in observer/check.py, observer/native.py, observer/rays.py, mark/check.py, interleaved/check.py, interleaved/verify.py and flags/check.py from their respective directories. See [Report 28](exchange/README.md) for its generation step. Discovery in interleaved/discover.py is optional and outside the proof path.

| Result | Generation or primary check | Independent control |
|---|---|---|
| [27 · observer](observer/README.md) | [Integer sign tests](observer/check.py), [turns and reversed judgments](observer/native.py), [Bernstein ledger](observer/rays.py) | [Cyclotomic matrices, product traces, charpolys, labeled counts and projective substitution](observer/replay.py) |
| [28 · extension](exchange/README.md) | [Graph types, Gram polynomials and constructions](exchange/check.py) | [Labeled graphs, exact traces and isolation](exchange/replay.py) |
| [29 · Beal](mark/README.md) | [Native turns, duals and ranks](mark/check.py) | [Discrete transitions, moments and costs](mark/replay.py) |
| [30 · interleaved spectra](interleaved/README.md) | [Scalar charts](interleaved/check.py), [integer enclosures](interleaved/verify.py) | [Multiset interpolation, exact prefix cover, outward rational radicals](interleaved/replay.py) |
| [31 · flags](flags/README.md) | [Order and rotation thresholds](flags/check.py) | [Pencil root counts in six sign orders](flags/replay.py) |

The 35 Lean declarations cover scalar and finite subclaims. The analytic reductions, measure arguments and geometric proofs are written mathematics. The domain proofs in Reports 27 and 30 use exact finite certificates and independent programs, with no floating-point premise. They are not fully formalized in Lean. No new axiom was added.

The offline [atlas](atlas/Descent.html) embeds all data it displays, including the previous three spectral viewers. The [builder](atlas/build.py) reads the earlier [Joint atlas](../joint/atlas/Joint.html) and the local [panels](atlas/panels.js). Rendering uses Python Playwright and Chromium available on PATH. It tests 23 offline views including 20 responsive main layouts, and exports 25 PNGs. All were inspected. Pixel hashes after rendering depend on browser and font versions. Chart projection and plotted decimal coordinates are illustrative. The exact tables and proofs control all conclusions.

| New plate | Source data |
|---|---|
| [19 · cosine geometry](atlas/19-two-tens.png) and [25 · angular remainder](atlas/25-remainder.png) | [designs](observer/designs.json), [pair prices](observer/prices.csv) |
| [20 · reuse](atlas/20-reuse.png) | [volume classes](observer/volume.csv), [triples](observer/reuse.csv) |
| [21 · length and TV](atlas/21-extension.png) | [phase exceptions](exchange/phase.csv), [distances](exchange/batches.csv) |
| [22 · count histories](atlas/22-beal.png) | [moments](mark/moments.csv), [collision endpoints](mark/regimes.csv), [ranks](mark/hierarchy.csv) |
| [23 · interleaving](atlas/23-interleaved.png) | [box counts](atlas/coverage.csv), [dual rectangles](interleaved/dual.csv), [leaves](interleaved/ledger.csv), [gap examples](flags/gaps.csv) |
| [24 · varying radii](atlas/24-rays.png) | [91 closed cells](observer/rays.csv), [cross prices](observer/prices.csv) |

For plates 01–18 see [Bundle 04](../joint/Replay.md) and [Bundle 03](../support/Replay.md). The price plots now include the fair observer segment. Both earlier verification scripts were run again and compared with their saved logs. These include the corrected harmonic argument and the archived spectral ledger checks. No new full traversal of the original global C++ search was performed. That separate recipe remains in [the earlier audit](../residual/Replay.md).
