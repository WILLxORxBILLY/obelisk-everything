# Replay · Bundle 09

[Results](README.md) · [Driver](verify.sh) · [Actual output](verification.log) · [Offline atlas](atlas/Hinge.html) · [Browser tests](atlas/render.log) · [Plate hashes](atlas/images.sha256)

Use the environment of [08](../cross/Replay.md) and the [repository build recipe](../../REPLAY.md). This run used Python 3.12.14 with python-flint 0.9.0, SymPy 1.14.0 and NumPy 2.3.5, with Lean 4.36.0 and matching Mathlib on LEAN_PATH. Set B to the absolute evaluator path. The previously built native evaluator uses the documented stand-in for the absent v8 dependency. Only the finite comparisons use it.

Run from finster/hinge with assertions enabled.

~~~sh
set -eu
sh verify.sh > /tmp/finster09.log
cmp verification.log /tmp/finster09.log
cd atlas
python3 -B build.py > /tmp/finster09-build.log
cmp build.log /tmp/finster09-build.log
sha256sum -c images.sha256
python3 -B render.py
~~~

The driver fails on any assertion, nonzero program exit, changed log, Lean warning, sorry, admit or new axiom declaration. It executes six Lean files with 48 printed dependency checks and both native controls with all 21 judgments individually negated. The continuous arguments, including cap rigidity and the measure reductions, are proved in the texts. No claim of a complete Lean formalization is made.

| Report | Certificate or proof calculation | Independent control |
|---|---|---|
| [50](record/README.md) | [Profile walk and selector duals](record/check.py), [native turns](record/Record.obl) | [Permutations, cycle types, active trees](record/replay.py) |
| [51](width/README.md) | [Realified contact Gram](width/check.py), [factors](width/spectrum.csv) | [Exterior Gram and root isolation](width/replay.py), [cap theorem](width/Caps.md) |
| [52](split/README.md) | [Walsh blocks](split/check.py), [96 minors](split/walsh.csv) | [Exterior interpolation](split/replay.py) |
| [53](wide/README.md) | [Exact expansion](wide/check.py), [89 arrays](wide/ledger.csv), [native sign counts](wide/fixture.py) | [Physical interpolation](wide/replay.py) |
| [54](orbit/README.md) | [Incidence ranks and 256 actual pairs](orbit/check.py) | [Exceptional graph enumeration and two masses](orbit/replay.py) |
| [55](capacity/README.md) | [Rational verifier, completed square](capacity/check.py) | [Analytic reserves and 1,215 active faces](capacity/replay.py) |

The [atlas builder](atlas/build.py) uses the preceding edition, native sign data and the new ledger. The [render test](atlas/render.py) uses Playwright and Chromium on PATH with network access disabled. It checks 50 views, 47 narrow layouts and the new controls. The six PNGs are browser renderings at 1.5× density with navigation removed. Browser and font changes may affect pixels. Continuous plotted values use rounded arithmetic and do not certify any threshold. The exact verifier uses no floating-point product roots.
