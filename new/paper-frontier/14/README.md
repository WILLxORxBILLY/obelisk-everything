# 14 · Can the encounter certify itself?

[Illustrated report · 10 pages](Notes.pdf) · [Print source](print.py) · [Live panel captures](preview.py)

[Interactive 3D atlas](Atlas.html) · [STEP assembly](PairFold.step) · [GLB model](PairFold.glb) · [Prior checkpoint](../13/README.md) · [Replay](verify.sh) · [Peer pins](heads.txt)

**Ground in Obelisk research** continues 468dae888. The reversed two-pool experiment supplies an internal calibration and even a detector of its own missing direction. It cannot certify its own physical origin or verify that two coherent arms share that calibration. The distinction survives arbitrary finite adaptive reuse.

![The 15 order squares of the reversed eight-dimensional chart](Orders.png)

## Evidence and proof ledger

| Claim | Where to inspect | Status |
|---|---|---|
| P14.1 · Completion after the reversed pass | [A](Reference.md) · [implementation](solve.py) · [exact operands](results.json) | Direct span witnesses and a universal fixed-hyperplane obstruction. U8 needs a transverse operand, detected by its own 142 |
| P14.2 · Exact original schedules | [A, Theorem 2](Reference.md) · [C++](cover.cpp) · [output](cover.log) · [checks](audit14.py) · [receipts](audit.json) | Last lags 24, 20, 13 and 8 for 4 to 7 calls. No physical frequency assumed |
| P14.3 · Fifteen simultaneous comparisons | [B](Orders.md) · [actor graph](Petersen.svg) · [order plate](Orders.svg) | Written proofs, 1,440 formal signed products across the chart and sign choices, exact orientation checks |
| P14.4 · Physical closure | [C and shared ledger links](Boundary.md) | Two independent countermodels and an exact criterion for additional linear observations. No axiom of occurrence or phase measurement |
| Lean kernels | [formal statements](Atlas.lean) · [generator](formal.py) · [axioms](formal.log) | Integral incidence count, parity impossibility, sign interchange, one-step closure and arbitrary deterministic finite protocols. The hypotheses connecting models to these lemmas are written proofs |
| Native grade and control circuits | [generator](native.py) · [six](6/Atlas6.obl) · [eight](8/Atlas8.obl) | Four prove and four refute judgments each. The exponent, phase correction, actor masks, hidden orientation and original/copy labels are explicit fixture inputs. They are never measured by an ordinary grade read |
| Certificates | [6 response](6/native.json) · [source](6/Atlas6.cert.lean) · [log](6/cert.log) · [8 response](8/native.json) · [source](8/Atlas8.cert.lean) · [log](8/cert.log) | 83 and 154 checked statements. Each of 16 individual reversals failed exactly its own judgment |

The native fixtures compute the grade paths and reconstruct actual coordinates from held inputs and returns, separately for the two possible frames. U8 uses the offered secondary 3. Reconstructed axes are checked against harness axes. The scalar and extra-bit rules run on indexed faces with their side choices fixed by the generator. Hidden defects and moved-source alternatives are paired equal-record fixtures. The general impossibility does not depend on enumerating those labels.

## Reading the atlas

Download the HTML and open locally. Everything needed for interaction is embedded, including checkpoint 13. Drag and zoom the assembly. Select **Find exception**, flip a side, then reset. The exceptional face moves. Switch transport to the two-index rule, four-index actor rule or fourth roots. Step the return, inspect the dual pentagon and change the parent support. The physical controls demonstrate two observationally identical ordinary records. The lower panels switch banks, reuse the historical tap list and inspect every phase.

The [assembly generator](cad.py) makes 10 grade hubs and 30 collared struts with spherical end cuts. The STEP and GLB show the secondary rank-eight chart. The live atlas relabels the same graph across three charts, and exaggerates the active path. Coordinates and dimensions serve drawing and inspection only. The [audit](model.json) checks 40 solids, all 60 intended seat contacts, 720 remaining pair clearances, and STEP reimport count and volume. [Parts list](parts.csv). This is a geometric incidence model without manufacturing tolerances or physical actuator claims.

[Order plate PDF](Orders.pdf) · [Deadline plate PDF](Schedules.pdf) · [Deadline SVG](Schedules.svg) · [Plate code](plates.py) · [HTML template](studio.html) · [Viewer](view.js) · [Browser checks](test.py) · [Three.js license](THREE-LICENSE.txt)

![Schedules on all original starts](Schedules.png)

## Exact replay

Fetch the source commits listed here and in the [parent](../README.md). Use its native toolchain and set LEAN36 to the absolute Lean 4.36.0 executable. From this directory run

~~~sh
npm ci --ignore-scripts
bash verify.sh
~~~

Tested with Python 3.12.14, CadQuery 2.7.0, NumPy 2.3.5, Matplotlib 3.10.8, Playwright 1.62.0, Chromium 156, Node 24.22.3, GCC 14.2 and Rust 1.88.0. The locked npm dependencies are Three.js and esbuild. The local run used a separate dependency directory via NODE_PATH and BUNDLE. The script compares data and source bytes, checks the Lean log, recompiles both native fixtures, regenerates and tests the atlas with WebGL and Canvas including narrow widths, and rebuilds the geometric assembly in temporary storage. CAD metadata may vary. The [parent replay](../replay.py) builds the pinned Rust interpreter with its published stand-in core, then rebuilds 20 imported Lean modules per fixture. As in 13 the raw tool cannot resolve StandardComplexity. Replay removes that single unused import and checks the resulting certificates with warnings as errors. No sorryAx occurs. The archive needs the referenced Git history and tools. It contains no substitute for the original bank.

The reading edition uses the first verified proof commit 1a2a84bec for internal links. Regenerate the panels with python3 -I preview.py and then the PDF with python3 -I print.py Notes.pdf using Pandoc, XeLaTeX, Inkscape, DejaVu and Liberation fonts. Browser rasterization and PDF metadata may vary.
