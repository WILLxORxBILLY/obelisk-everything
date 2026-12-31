# Replaying Bundle 13

[Results](README.md) · [Driver](verify.sh) · [Expected output](verification.log) · [Atlas log](atlas/render.log) · [Figure hashes](atlas/images.sha256) · [Previous bundle](../consistency/Replay.md)

Use Python 3.12 with assertions enabled, SymPy, NumPy, python-flint, zstandard and Lean 4.36.0 with matching Mathlib on LEAN_PATH. Exact versions are in the output. Export B as the absolute path of the native evaluator following the [native notes](../../REPLAY.md). This replay used the documented stand-in for the unavailable v8 dependency. The native controls concern the finite relation and its restoration. No spectral inequality depends on this executable.

From a writable copy of finster/realization run

~~~sh
set -eu
sh verify.sh
(cd atlas && sha256sum -c images.sha256)
~~~

The driver regenerates and checks rational and directed ledgers, compares expected stdout, and checks seven Lean files with 42 axiom reports. These are formal algebraic controls. The measure arguments and lifting proofs are written mathematics. For both polynomial certificates run check.py first and replay.py second in their directory. The second reader reconstructs all leaf coefficients from the addresses and the small rational matrices. To audit a delivered ledger without regenerating it, run replay.py alone in that directory. For the finite contact check, the [native file](probes/Contact.obl) is also tested against individual reversed expectations. No solver fit or upper-endpoint replay is needed.

For rendering install Playwright for Python and Chromium on PATH. The generator requires the previous self-contained snapshot in the archive.

~~~sh
cd atlas
python3 -B build.py
python3 -B render.py
~~~

The HTML runs offline. Regression covers 79 views, 76 mobile layouts, both bias endpoints across all 101 slider settings, all 168 graph rows, and older certificate controls. The distributed image hashes apply before rendering. Fonts and browser versions can affect screenshot bytes.
