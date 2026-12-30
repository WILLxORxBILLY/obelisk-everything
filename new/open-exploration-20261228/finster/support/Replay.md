# Replaying bundle 03

[Reports 14–19](README.md) · [Proof checks](verification.log) · [Atlas build](atlas/build.log) · [Interface tests](atlas/render.log) · [Image hashes](atlas/images.sha256)

Use Python 3.12, SymPy 1.14, NumPy 2.3, zstandard 0.25, Lean 4.36.0 and the matching built Mathlib. Put lean on PATH and export the absolute Mathlib and package search paths in LEAN_PATH. Set B to the native evaluator as in the [repository recipe](../../REPLAY.md). This replay uses the documented v8 stand-in. The missing original v8 dependency was not recovered. Native checks use [Stars.obl](../frames/Stars.obl), its fifteen separately inverted judgments and the 240 actor outputs. The 47 Lean declarations prove scalar steps. No full Lean proof of the variational or selection theorems is claimed.

From this directory run

~~~sh
sh verify.sh
cd atlas
python3 -B build.py
sha256sum -c images.sha256
python3 -B render.py
~~~

The interface test uses Python Playwright and Chromium on PATH. Open [Support.html](atlas/Support.html) offline with JavaScript enabled. It needs no server. The atlas builds on the preserved [source](../structure/atlas/source.html.in), [data](../structure/atlas/data.json) and offline archives in [Structure.html](../structure/atlas/Structure.html). The script updates the single-radius conclusion, corrects the earlier small-interval mass display, and adds the four new panels from [panels.js](atlas/panels.js). Browser and font versions can affect regenerated pixels. The deposited thirteen plates were visually inspected. The numerical widgets illustrate formulas, while the proof checks run independently.

| Plate | Source data |
|---|---|
| [Triple test](atlas/01-triples.png) | [201 rational thresholds](atlas/gap.csv), [full sign table](triples/coefficients.csv), [corrected all-degree bounds](triples/harmonic.csv) |
| [Mixed radii](atlas/02-radii.png) | [Inverse-radius examples](atlas/radial.csv), [complete triangles](mixed/edges.csv), [diagonal signs](rank/diagonal.csv) |
| [Word contacts](atlas/03-words.png), [demicube contacts](atlas/04-demicube.png) | [165 unordered pairs](atlas/graph.csv), [contact ranks and costs](split/contacts.csv) |
| [Selectors](atlas/05-selector.png) | [Rational contrasts](atlas/returns.csv), [joint laws](mark/clock.csv), [full ranks](mark/ranks.csv) |
| [Word frame](atlas/06-frame.png), [complement](atlas/07-complement.png) | [Incidence](../structure/planes/axes.csv), [geometry](../structure/atlas/geometry.csv) |
| [Global guarantee](atlas/08-global.png), [crossing](atlas/09-crossing.png) | [Exact price comparisons](../structure/atlas/phase.csv), [budget curves](../structure/atlas/budget.csv) |
| [Transport](atlas/10-transport.png), [held signs](atlas/11-held.png) | [Couplings](../structure/transport/correlations.csv), [lags](../structure/transport/clock.csv) |
| [Higher dimensions](atlas/12-higher.png), [stability](atlas/13-stability.png) | [Gram modes](../structure/atlas/gram.csv), [support transfer](../structure/bridge/README.md) |

[The global proof](../residual/Replay.md) is preserved. Its compressed ledger streams were verified by uncompressed digest and every one of the 269,745 summary entries was rechecked here. No fresh C++ traversal was run. The global spectral domains, ledger and slack viewers remain embedded in the last three tabs. The 862 radial boxes, 101 cones and the three new radial triangles concern narrower statements with separate ledgers. The global comparison at the new endpoint remains open.

[Report 11](../structure/shell/README.md) flags its superseded harmonic tail. Run the corrected [Report 14](triples/README.md) checks in this bundle for that conclusion. The archived output remains available for comparison. No old certificate files were replaced.
