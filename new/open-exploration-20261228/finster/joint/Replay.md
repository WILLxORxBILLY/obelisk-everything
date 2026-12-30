# Replay · Bundle 04

[Results](README.md) · [New checks](verification.log) · [Previous checks repeated](../support/verification.log) · [Atlas build](atlas/build.log) · [Browser tests](atlas/render.log) · [Image hashes](atlas/images.sha256)

Run in finster/joint using Python 3.12, SymPy 1.14, NumPy 2.3, python-flint 0.9, zstandard 0.25, Lean 4.36.0 and matching built Mathlib with its packages. Put lean on PATH and export the absolute package search paths in LEAN_PATH. Set B to the absolute path of the native executable as in the [repository recipe](../../REPLAY.md). This uses the documented stand-in for the unavailable v8 dependency. The original dependency was not recovered.

~~~sh
sh verify.sh
(cd ../support && sh verify.sh)
cd atlas
python3 -B build.py
sha256sum -c images.sha256
python3 -B render.py
~~~

The two proof scripts exit nonzero on a failed check or a mismatched log. Some generators rewrite their own CSV files. For bitwise comparison use a fresh extraction, save the tables before running and compare them after. In the repository check for unexpected changes with Git. Build does not require a numerical optimizer. The optional discovery script in split is outside the replay. The 44 additional Lean declarations cover identified algebraic controls with the standard Mathlib dependencies in each log. They do not constitute end-to-end Lean proofs. Native verification calls the [frame source](../frames/Stars.obl), runs all 240 turns and checks the induced transition laws. No new foundational rule or execution assumption is used.

| Result | Primary evidence | Independent control |
|---|---|---|
| [20 · conditional triples](conditional/README.md) | [Cube ledger](conditional/radius.csv) | [343-node interpolation](conditional/replay.py) |
| [21 · unequal signs](even/README.md) | [135 cells](even/cells.csv) | [Exact interpolation and subdivisions](even/replay.py) |
| [22 · W insertion](split/README.md) | [Rational dual](split/joint.json), [ledger](split/ledger.csv) | [Pauli calculation, coverage and quadratic minima](split/crosscheck.py), [growth log](split/growth.log) |
| [22B · D constraints](dplus/README.md) | [Symbolic checks](dplus/check.py) | [Two exact adversarial examples](dplus/check.log) |
| [23 · action and index](rank/README.md) | [Sextic signs](rank/sextic.csv), [thresholds](rank/density.csv), [brackets](rank/indices.csv) | [Rational reader](rank/replay.py) |
| [24 · marked selectors](mark/README.md) | [Six columns](mark/inverse6.csv), [twelve columns](mark/inverse12.csv), [clocks](mark/witness.csv) | [Reconstruction from turns, matrix powers and pair prices](mark/check.py) |
| [25 · split band](tube/README.md) | [Twelve scalar tests](tube/coefficients.csv) | [Rational interpolation](tube/replay.py) |
| [26 · size cutoff](cutoff/README.md) | [Cap bounds](cutoff/sizes.csv) | [Exact square-root brackets](cutoff/replay.py) |

[Joint.html](atlas/Joint.html) is self-contained. Open it offline with JavaScript enabled. The [build](atlas/build.py) embeds tables, [new views](atlas/panels.js) and the earlier [support atlas](../support/atlas/Support.html) with its full spectral-domain, ledger and contact viewers. The [regression](atlas/render.py) uses Python Playwright and Chromium on PATH. It exercises all 17 tabs including 14 responsive main layouts and exports 18 plates. Pixel equality after regeneration can depend on fonts and browser. Plots round values and interpolate display coordinates. The independent mathematical verifiers use exact arithmetic.

| New static plate | Data |
|---|---|
| [14 · iid test](atlas/14-law.png) | [four-plane laws](atlas/four.csv), [W and D mixtures](atlas/mixtures.csv) |
| [15 · splitting](atlas/15-split.png) | [insertion margins](split/ledger.csv), [band examples](tube/strip.csv) |
| [16 · rank](atlas/16-index.png) | [index table](rank/indices.csv), [spectral constraints](rank/density.csv) |
| [17 · shared count](atlas/17-marks.png) | [phase](mark/phase.csv), [clock differences](atlas/tails.csv) |
| [18 · upper cutoffs](atlas/18-cutoffs.png) | [cap counts](cutoff/sizes.csv) |

For plates 01–13 see the [prior source table](../support/Replay.md). The prior proof script was rerun and its log compared byte for byte. This includes the corrected harmonic calculation, all 269,745 prior spectral summary entries and archived uncompressed proof stream digests. No fresh traversal of the historical global C++ search was performed. Its [separate reproduction recipe](../residual/Replay.md) remains in the bundle. The old certified region is for the supporting line around $1/8$. It does not certify the unrestricted crossing at $7/172$.
