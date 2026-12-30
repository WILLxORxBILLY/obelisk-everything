# Hidden return 02 · Memory in motion

[Report 02 with proofs](Report-02.pdf) · [Report source](REPORT-02.md) · [Sharp stability appendix](STABILITY.md) · [Research ledger](LEDGER.md) · [Earlier work](../README.md)

## Visual index

[Open the interactive atlas](atlas/index.html) locally in a browser. It is a single offline file. [Print all five plates](atlas/Atlas-02.pdf).

* Start with **Miss Z** at time 0, then advance once. Compare the two signs of the initial contrast. The same initial separate readings lead to opposite biases.
* At retention 3/4 select **One moving cut** and tick 2. Change the calibration receipt from none to all success flags, then to move parity. Only the last selection improves the ratio from 37/18 to 3/2. At zero retention the same change restores identifiability.
* Play forward and backward. Each graph node names UV and K and shows the displayed product. The reverse uses the forecast law given the initial reading. The gold path is a witness, not an extra observation. At boundary ticks the nearest edge stays visible.
* Select the pulse and inspect the path, probability tracks and the rotating chart. Pulse applies at time zero on the main experiment. Section 04 explicitly uses passive calibration copies. The receipt selector there leaves the underlying process unchanged.
* The uncertainty heatmap shows binary entropy of the held sign in bits. Exact sources are linked below. Very long fractions in the HTML are intentional.

| Plate | Export | Source |
|---|---|---|
| 01 · Forward graph, hidden state and actuator | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Edges and adjoints](data/edges.csv) · [Service](native/Loop.obl) |
| 02 · Forecast versus smoothed history | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [States and messages](data/states.csv) |
| 03 · Sharp installation frontier and signal recovery | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [All menus with witnesses](data/menus.csv) · [Static](data/static.csv) |
| 04 · Visible intervention, entropy and undo | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [Exact curves](data/laws.csv) · [Receipts](data/receipts.csv) |
| 05 · Assigned cell and folded trajectory | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [All signed questions](data/geometry.csv) |

[Atlas source](atlas.template.html) · [Offline assembly](build.py) · [Plot source](plates.py) · [Observer memory](data/memory.csv) · [Predictive partitions](data/classes.csv) · [Service trade-off](data/service.csv) · [Eight-label covers](data/eight.csv)

State index x is 4U + 2V + K. The letter Z denotes binary parity of U and V. Lowercase a through d select 00 through 11 in numeric order. A menu is a string of distinct cuts. H is the last authorized lag. A witness gives four signed entries in the K = 1 column, negated in the other column. Scale it about an interior table. Infinity indicates a null direction. A zero-mass reverse conditioning event is marked NA. The entropy column uses h2 at an exact rational argument. Geometry columns give squared radii. U in the geometry CSV is a variance, separate from the first past bit.

## Replay

In the portable bundle, first verify BUNDLE.sha256 from its root. The bundle includes the pinned compiler source, stand-in core and Lean dependencies under inputs. In a Git checkout those sources are taken from the original pins. Use the [same toolchain as Report 01](../README.md#local-verification), including [Python requirements](../requirements.txt), Chromium on PATH, Lean 4.36.0, Cargo, Rust, Poppler, Pandoc and XeLaTeX. No credentials, compiler binaries or registry cache are bundled. With crates cached, set CARGO_NET_OFFLINE=true.

~~~sh
# From the extracted Obelisk-02 directory
sha256sum -c BUNDLE.sha256
cd 02
sha256sum -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-02-build"
~~~

The [replay](replay.sh) requires a fresh absolute scratch path and regenerates receipts, tables, graphics and the report in the study directory. Use a copy to keep the original download unchanged. See [computational results](checks/run.log), [Lean axiom output](proof/Feedback.log) and [browser receipt](checks/browser.log). For the exact Python checks alone run from here.

~~~sh
export PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
python3 gates.py
python3 checks/sharp.py
python3 design.py
python3 process.py
python3 checks/receipts.py
python3 checks/closure.py
python3 checks/memory.py
~~~

The native compiler reports a missing StandardComplexity import. Raw emitted Lean files remain unchanged. The only adaptation in the separately checked copies is deletion of that import. The diagnostic path for the scratch Lean directory is normalized. The PDF trailer identifier is derived from its contents for reproducible builds. See [native checks](checks/native.sh) and [native artifacts](native/).
