# Replaying bundle 02

[Main results](README.md) · [Verification](verification.log) · [Browser controls](atlas/render.log) · [Full original replay procedure](../residual/Replay.md)

Run from this directory. Set B to the native evaluator per [the repository recipe](../../REPLAY.md). The evaluator used here has the documented stand-in for the unavailable v8 dependency. It is not a build against the original v8 artifact. The native run reads [Stars.obl](../frames/Stars.obl) and checks all fifteen separate judgment reversals in addition to the positive run.

Use Python 3.12, SymPy 1.14, zstandard 0.25 and Lean 4.36.0 with the matching Mathlib import path. Put lean on PATH. In a Mathlib checkout, lake env printenv LEAN_PATH provides the environment when run with absolute paths. The independent 26-ray replay uses only the Python standard library.

~~~sh
export B
sh verify.sh
(cd atlas && python3 -B render.py)
~~~

The first command sequence independently reads and verifies both original ledger streams by their uncompressed SHA-256 digests, tests every listed pair and the improved transfer, verifies the new certificates, regenerates the atlas data and reruns the six new Lean files. It fails on discrepancies with their saved outputs. The [old computational comparison](../residual/proof/check.log) is a dependency retained from 801e1d9, including its strict compilation and machine assumptions. The new replay reuses that proof. To repeat all its interval arithmetic independently see [the previous replay instructions](../residual/Replay.md). This bundle does not rely on the archived approximate root.

To rebuild the exact 26-direction certificates and selection extrema before replay, use the following. The optimizer needs python-flint 0.9.0. These commands write local tables. The independent verifiers read the deposited certificates without running the optimizers.

~~~sh
set -e
(cd probes && python3 -B certify.py && python3 -B certify.py --neighbor)
(cd transport && python3 -B optimize.py)
sh verify.sh
~~~

## What was checked

* [Native and exact Gram audit](planes/check.log) reconstructs the six frames and the 12 extremal moments. [Higher-spin tests](higher/check.log) include the dimension-six counterexample and the large-rank obstruction.
* [Primal and dual checks](transport/check.log) cover 60 exact unique optima and the retained clock experiments. [Switch](probes/replay.log) and [neighbor](probes/check-neighbor.log) use closed rational rectangles with prefix-free addresses. [Harmonic controls](shell/check.log) give 249 rational Bernstein entries for the scalar comparisons, including uniform tail tests.
* [Transfer](bridge/check.log) checks every dyadic margin on the original disjoint ledger partitions, with shared faces counted as closed on both sides. The scalar Lean proofs use the standard axioms recorded in each lean.log. Forty printed dependencies were checked across six files. No end-to-end formalization of spectral analysis, group averaging, compactness or the external verifiers is claimed.
* Each folder gives its own sources and theorems. All comparisons use independent draws unless a coupling or a clock is explicitly given. Claims on the 26 rays, common shells and single probes cannot be extrapolated to the full feasible set.

## Visual inspection

[Offline HTML](atlas/Structure.html) works without a server. The first five views are new. The final three embed the [spectral domains](../residual/domain/README.md), [pair ledger](../residual/results/coverage.html) and [contact analysis](../residual/atlas/slack/README.md) from the previous proof. The independent interface test uses Python Playwright with Chromium on PATH. It supplies the document directly in offline mode. The eight new screenshots were visually checked.

[Star](atlas/01-words.png) · [Complement and demicube](atlas/02-complement.png) · [Global bounds](atlas/03-global.png) · [Crossing](atlas/04-crossing.png) · [Transport](atlas/05-transport.png) · [Held sign](atlas/06-held.png) · [Higher spin](atlas/07-higher.png) · [Stability](atlas/08-stability.png)

[Exact budget paths](atlas/budget.csv) · [Physical costs at nine multipliers](atlas/phase.csv) · [Projected atoms and pair rows](atlas/geometry.csv) · [Gram mode values](atlas/gram.csv) · [Selector extrema](transport/selectors.csv) · [Couplings](transport/correlations.csv) · [Lags](transport/clock.csv) · [Data](atlas/data.json) · [Template](atlas/source.html.in)

The budget table uses mass fractions in steps of 1/200. It checks the analytic mixture formulas and realized upper bounds. The lower envelope of established supporting inequalities leaves genuine gaps. The point at 1/8 in the multiplier chart represents the tiny certified interval. The 26-ray demicube segment is also narrow. The exact endpoint selector shows fractions. Sliders, rotated screen projections and decimals are for display. The orange stability curve gives a proof obstruction for a test distribution that cannot be realized by independent samples.
