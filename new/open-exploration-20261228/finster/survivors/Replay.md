# Replaying Bundle 14

[Results](README.md) · [Driver](verify.sh) · [Output](verification.log) · [Atlas log](atlas/render.log) · [Image hashes](atlas/images.sha256) · [Previous replay](../realization/Replay.md)

Use Python 3.12 with assertions, NumPy, SymPy, mpmath, python-flint and Lean 4.36 with matching Mathlib on LEAN_PATH. The logs include package versions. Export B as the absolute path of the native evaluator following the [native notes](../../REPLAY.md). This run used the documented stand-in for the unavailable v8 dependency. The native tests exercise the comparison relation. None of the spectral bounds require this executable.

From a writable copy of finster/survivors run

~~~sh
set -eu
sh verify.sh > /tmp/finster14-replay.log
cmp verification.log /tmp/finster14-replay.log
(cd atlas && sha256sum -c images.sha256)
~~~

The driver regenerates the ledgers, checks the independent readers and compares stdout. To check the delivered ledgers directly, run python3 -B replay.py in each of the seven report directories before regeneration. In union, check.py generates the leaf table, local.py validates the eight contact neighborhoods and replay.py independently checks coverage and the margins. In fourier, check.py uses complex Pauli matrices and exact characteristic polynomials. The second reader uses real Clifford words and a rational block PSD test. The split price experiment is checked by [independent original-quartic disks](fourier/disks.py) against the published CSV and log. The shape reductions, harmonic estimates, Taylor remainder arguments and measure proofs are in the reports. The 39 Lean axiom reports cover selected algebraic and allocation steps. The [native file](observer/Static.obl) is tested as delivered and with each expectation individually reversed.

To rebuild the atlas install Playwright for Python and Chromium on PATH. In the archive keep the previous snapshot beside the current directory as delivered.

~~~sh
cd atlas
python3 -B build.py
python3 -B render.py
~~~

The output runs without network access. The renderer exercises 86 tabs, 83 narrow layouts, the new controls, all 168 component choices and earlier certificate regressions. Image hashes apply to the distributed files. Rendering with other fonts or browser versions may change the image bytes.
