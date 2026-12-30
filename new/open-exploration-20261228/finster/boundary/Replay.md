# Replay · Bundle 06

[Results](README.md) · [Proof run](verification.log) · [Atlas](atlas/Boundary.html) · [Build](atlas/build.log) · [Offline controls](atlas/render.log) · [Plate hashes](atlas/images.sha256)

Run in finster/boundary with Python 3.12, SymPy 1.14, NumPy 2.3 and python-flint 0.9. Use Lean 4.36.0 with matching compiled Mathlib available on LEAN_PATH. Export B as the absolute path of the Rust evaluator built following [the repository recipe](../../REPLAY.md). It uses the documented stand-in for the missing original v8 dependency. The native checks concern the binary profile operations.

~~~sh
set -eu
sh verify.sh > /tmp/finster06.log
cmp verification.log /tmp/finster06.log
cd atlas
python3 -B build.py | cmp - build.log
sha256sum -c images.sha256
python3 -B render.py
~~~

The [script](verify.sh) checks the stored outputs byte for byte. It rejects warnings, placeholders and failed Lean controls. The environment header in the final comparison includes versions. The 57 Lean declarations verify specified arithmetic, finite tests and reductions. The matrix, geometric and measure arguments are written proofs. The domain checks are computer-assisted with separate readers. No axioms were added.

| Report | Primary proof artifacts | Independent check |
|---|---|---|
| [32](ports/README.md) | [Native judgments](ports/Ports.obl), [graph enumeration and character transform](ports/check.py) | [Pauli words, proper flips, parity recurrence, exponential tails](ports/replay.py) |
| [33](radial/README.md) | [Weighted rooted tests](radial/check.py), [4,399 cells](radial/mesh.csv) | [Directed integer intervals](radial/replay.py) |
| [34](probe/README.md) and [34B](probe/plus/README.md) | [364 cones](probe/check.py) and [549 stronger cones](probe/plus/check.py) | [Realified Pauli traces and characteristic polynomials](probe/replay.py), [refined threshold replay](probe/plus/replay.py) |
| [35](coupling/README.md) | [Common dual coefficients](coupling/supports.csv), [direct rational polars](coupling/check.py), [1,774 leaves](coupling/ledger.csv) | [Prefix cover and midpoint polars](coupling/replay.py) |
| [36](lift/README.md) | [Projection proof](lift/Bootstrap.md), [spinor and Bernstein tests](lift/check.py), [5,203 leaves](lift/mesh.csv) | [Independent polynomial interpolation and outward intervals](lift/replay.py) |
| [36b](lift/Barrier.md) and [36c](lift/Seventh.md) | [Harmonic tails and contact slopes](lift/barrier.py), [final harmonic](lift/seventh.py) | [Finite differences and moments](lift/barrier_replay.py), [independent seventh degree](lift/seventh_replay.py) |
| [37](margin/README.md) | [Perturbed comparison](margin/check.py), [5,239 leaves](margin/mesh.csv), [exact examples](margin/data.py) | [Alternate target and outward intervals](margin/replay.py) |

Run each checker from its own directory with assertions enabled. For optional regeneration, use --write with each check.py and also with coupling/replay.py and margin/data.py. The probe JSON files are the rational witnesses. No solver or discovery stage is needed. The primary coupling generator uses floating-point proposals in regeneration mode only. The primary and independent readers require all exact signs and tree coverage. A positive test margin may concern an inward derivative at an exact contact. It is distinct from a bound on the physical cost.

The [atlas builder](atlas/build.py) embeds the [previous atlas](../descent/atlas/Descent.html), the [seven new panels](atlas/panels.js) and the displayed data in one offline file. [Rendering](atlas/render.py) uses Python Playwright with Chromium on PATH, no server. All 30 panels were tested, including 27 responsive layouts and three prior global-proof viewers. All 13 new plates were inspected. Pixel hashes after regeneration depend on browser and fonts. Displayed decimals and projections are illustrative. Exact tables control endpoints and slacks.

| New plates | Data |
|---|---|
| [26 · port graph](atlas/26-ports.png) | [32,768 supports](ports/graphs.csv), [counts](ports/summary.csv) |
| [27 · lift](atlas/27-lift.png) and [28 · reflection](atlas/28-reflection.png) | [mirror arc](ports/tilt.csv), [phase reads](ports/phase.csv) |
| [29 · labeled spokes](atlas/29-spokes.png) and [30 · collision](atlas/30-collision.png) | [duals](ports/duals.csv), [slack](ports/slack.csv), [ranges](ports/support.csv), [collision data](../descent/mark/regimes.csv) |
| [31 · shared spinor](atlas/31-spinor.png) and [32 · meeting plane](atlas/32-two-stars.png) | The three radius ledgers above, with the quantitative refinement selectable in the atlas |
| [33 · unrestricted probes](atlas/33-probes.png) and [34 · small caps](atlas/34-small-caps.png) | [D](probe/ledger.csv), [W](probe/word.csv), [stronger D](probe/plus/dmix.csv), [stronger W](probe/plus/wmix.csv), [sharp slope](probe/plus/radial.csv) |
| [35 · residual](atlas/35-residual.png) and [36 · removal](atlas/36-removed.png) | [global slab minima](coupling/coverage.csv), [analytic removal test](coupling/README.md#7-stronger-cross-terms) |
| [37 · gap](atlas/37-split-gap.png) and [38 · open region](atlas/38-split-open.png) | [two realized prices and analytic exclusion](margin/examples.csv) |

The previous [Bundle 05](../descent/Replay.md), [Bundle 04](../joint/Replay.md) and [Bundle 03](../support/Replay.md) verification scripts were run again and matched the committed logs, including the corrected harmonics and archived global proof digests. The original C++ traversal was not rerun. Its [separate instructions](../residual/Replay.md) and certificates remain intact.
