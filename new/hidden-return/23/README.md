# 23 · What the frame forgets

[Report · 30 pages](Report-23.pdf) · [Single-file interactive atlas](atlas/index.html) · [Six plates](atlas/Atlas-23.pdf) · [Source ledger](LEDGER.md) · [Report 22](../22/README.md)

![Hidden permissions, displayed frame, filtering and smoothing](atlas/01.png)

The same live bank admits 400 predictive points and 932 observer states on the square. A finite survey can recover what arbitrarily long passive history misses. A sealed-output repair has an exact exponential memory law. For one silent wait with reset and a strictly interior binary read, arbitrary finite-rank laws have finite quantum realizations. Finite stochastic realization adds a peripheral phase condition.

## Reading path

[The formulation in algorithm order](REPORT-23.md) · [Kernel, dimension and sharp lag](KERNEL.md) · [All-size permission masks](STOCK.md) · [Repair and return](REPAIR.md) · [Conditional laws and nonsharp realization](WAIT.md) · [Raw signed return and infinite rank](SCALE.md) · [Controls](AUDIT.md)

The kernel is built on attained histories. The grade experiment adds a public frame read. It never infers an occurrence law from comparison. The probabilistic and quantum experiments state their own shared permissions. The [December reconstruction](source/Fork.md) leaves the original coordinates unavailable. The [new rational bank](data/shift.json) is an independently verified instance of its two-shift support.

## Try these experiments offline

Save [index.html](atlas/index.html) and open it locally. No server is needed. The step controls inspect one recorded cut at a time. An earlier cut can be used to branch. For the original STEP model, use the Report 22 tab. New plots are SVG and the displayed precision is rounded. The exact data button saves the tables and camera coordinates.

| Atlas view | Experiment | Plate |
|---|---|---|
| Live permissions | Switch between writing and passive checking. Try repeated Z, then a covering walk. Compare private potential taps, current hot bits, filtering and hindsight. | [PNG](atlas/01.png) · [SVG](atlas/01.svg) |
| Live permissions | Change graph and entrance. The number of possible points at a cut and the number of distinct observer states are separate counts. | [PNG](atlas/02.png) · [SVG](atlas/02.svg) |
| Reversible repair | Choose the sealed output alphabet and compare both graphs at six commands. Exact capacities are decimal strings. | [PNG](atlas/03.png) · [SVG](atlas/03.svg) |
| Fixed or fresh | Remove the diagnostic to recover the original two-move table. Restore it to see smoothing at net three. | [PNG](atlas/04.png) · [SVG](atlas/04.svg) |
| Nonsharp read | Read the exact first shift probability after any of 0–80 waits. The purple reference uses no earlier observation. | [PNG](atlas/05.png) · [SVG](atlas/05.svg) |
| Raw return | Choose each of 208 triples. Rotate the unit cylinder, vary depth and inspect the exact rational gain. | [PNG](atlas/06.png) · [SVG](atlas/06.svg) |

The tetrahedron is an orthographic view of the Report 22 incidence model in drawing coordinates. The raw return uses $(x,z,d)$ from the signed coefficient chart with a camera reflection for orientation. The unit phase circle is a separate quantum model. [Viewer source](viewer.html) · [Assembly](build.py) · [Static figures](plates.py) · [Exact stock tables](data/stock.json) · [Wait samples](data/wait.csv).

## Reproduction

Extract `Obelisk-23.zip`. From the extracted `Obelisk-23` folder use a fresh absolute scratch path outside the extraction.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 23
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-23"
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Full replay](replay.sh) · [Core steps](checks/core.sh) · [Core log](checks/core.log) · [Browser](checks/browser.py) · [Rust](checks/audit.rs) · [Lean](proof/History.lean) · [Native](native) · [Package generator](../checks/package23.py). The full replay rebuilds the pinned original engine and Lean modules in scratch, reruns Report 10's hull and sharp tests and Report 22's core on copies, regenerates the new evidence, independently checks native judgments in both directions, renders the PDFs, tests three offline views and rechecks all local bytes. In a full checkout with the indexed objects also run `python3 checks/pins.py`.

Use the [previous environment](../22/README.md) with Python 3.12, [Python packages](../requirements.txt), [SymPy](../16/requirements.txt), Lean 4.36.0, Rust 1.91.1 and the locked Cargo cache, Node 24, Chromium, Pandoc, XeLaTeX, Latin Modern and Poppler. Existing project sources and prior reports travel with the bundle. System packages, fonts and language dependency caches are external. The stock CAD is embedded via the previous viewer. This replay needs no Blender installation. Exact byte matching of rendered outputs and the Lean diagnostic path depends on environment versions and installation path.

The two raw certification failures are preserved. The adapted files omit the unused `StandardComplexity` import only. See [the scope of the checked declarations](LEDGER.md). No general theorem in this study is asserted as completely machine-verified.
