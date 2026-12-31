# Replay for Reports 89–94

[Status](README.md) · [Driver](verify.sh) · [Recorded log](verification.log) · [Atlas checks](atlas/render.log) · [Snapshot digests](atlas/images.sha256) · [Previous replay](../survivors/Replay.md)

Use a writable archive copy retaining relative paths. Install Python 3.12, NumPy, SymPy, python-flint and Lean 4.36 with matching Mathlib on LEAN_PATH. See the version log. Export B as the absolute path to the native evaluator following the [native build notes](../../REPLAY.md). This run uses the documented stand-in for the unavailable v8 dependency. Only the finite comparison judgments use it. Run Python with assertions enabled.

From finster/population run

~~~sh
set -eu
for t in lift compression correspondence adversary door scalar
do
  (cd "$t" && python3 -B replay.py >/tmp/second15.log && cmp replay.log /tmp/second15.log)
done
sh verify.sh >/tmp/replay15.log
cmp verification.log /tmp/replay15.log
(cd atlas && sha256sum -c images.sha256)
~~~

The first loop checks the stored ledgers before running any generators. The driver checks both readers in all six directories, compares logs, runs Lean and rejects warnings, errors and admitted proofs. There are 33 selected Lean algebra and finite checks. Their dependency reports are beside their sources. The full analytical arguments are in the numbered reports.

* In lift the second reader uses different determinant arithmetic, the other modular root of minus one and an independent rank method.
* In compression it reconstructs closed-cube coverage and solves the Bernstein interpolation problem at interior nodes over the rationals.
* In correspondence the native fixture is tested as written and after reversing each judgment separately. The second reader reconstructs suffix packets and assignment costs. To regenerate these five tables specifically run python3 -B check.py --write in that directory.
* In adversary the second reader forms exterior powers, squares matrices in directed intervals and enumerates hull knot sets. The source values in survivors/fourier are needed.
* In door it checks residual budgets from diagonal products and the packet variance identity. In scalar it builds 121 products from Pauli matrices, checks anchored principal determinants and the contamination price. No lower program has been globally solved by these controls.

For the offline atlas use Python Playwright and Chromium on PATH. Keep survivors/atlas/Survivors.html in its supplied location. Running the following from finster/population rebuilds the snapshot and tests 92 views. Image bytes may change with browser and fonts.

~~~sh
cd atlas
python3 -B build.py
python3 -Bu render.py
~~~

The spectral projection in plate 99 uses $a=\lambda_2,b=-\lambda_4$ on the compact norm sphere. For fixed a,b, choosing $\lambda_3=0$ maximizes both the available first eigenvalue and the trace. Thus the exact projection is $a,b\ge0,\ 2a^2+b^2\le4,\ \sqrt{4-a^2-b^2}+a\ge b$. The boundary is drawn by sampling its explicit formula. Plate 101 slices the exact leaf tree. At shared faces the upper child is displayed, with the outer face included. The other plates display ledger entries and algebraic consequences. The axis for plate 104 is logarithmic throughout, so the tiny excess is never evaluated as a floating-point power.
