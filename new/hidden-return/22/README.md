# 22 · Can a service prove its own order?

[Report · 22 pages](Report-22.pdf) · [Offline 3D atlas](atlas/index.html) · [Six plates](atlas/Atlas-22.pdf) · [STEP](cad/Transit.step) · [GLB](cad/Transit.glb) · [Ledger](LEDGER.md) · [Report 21](../21/README.md)

![The actual four possible target grades and the two initial witness rows](atlas/01.png)

Factor the common signed action on its target. The intermediate value itself writes to a child. Under the specified permissions and eight effective writes, the terminal bank proves the order up to two commuting taps. A passive finite reversible extension cannot supply that work guarantee over arbitrary words.

[Old service and collision](REPORT-22.md) · [New installation and theorem](ROUTE.md) · [General sharp prices](BOUND.md) · [Arbitrary work and clocks](UNBOUNDED.md) · [Return and audit](AUDIT.md)

## Experiments

Save [the single HTML file](atlas/index.html) and open locally. Three.js 0.160.0 and its [license](../21/vendor/three.LICENSE), data, mesh, downloadable CAD and previous viewers are embedded. Drag or use arrow keys on the graph. Orbit, zoom and hide the diagonals. Without WebGL the viewer projects the same six center lines and hubs. Play and reverse times are illustrative.

1. **Live route**. Toggle the first bank, then change a single left polarity. Grade order survives a wrong sign. Scrub to the last forward cut. The comparison panel uses only that cut. Choose either installation and any of the thirty incident pairs. [Routes](data/routes.json) · [Reader](data/reader.json) · [Generation](relay.py).
2. **Try a bypass**. Choose 63 first, start with V, then finish by a shortest suffix. The shortest path calculation uses reverse edges. Actual completion uses positive hits. The display can branch at an earlier cut. Greyed-out offers are misses.
3. **Equal records**. Select the opposite outer segments with equal counts. Follow where the first child tap occurs. In the second history the intermediate version has already changed. [Words](data/bypass.json) · [Search](bypass.py).
4. **Order theorem**. Remove one adjacent test and insert that successor on the left. See two surviving orders among the displayed family. [Prices](data/prices.csv) · [Proof](proof/Bound.lean).
5. **Unbounded walks**. Compare the exact length census on the two graphs and change the horizon on the optional blind clock. [Clock costs](data/clocks.csv) · [Finite obstruction](proof/Return.lean).
6. **Report 21**. Revisit the original order sign on the full inventory, its service, fault and numerical controls. Its actor permissions differ.

## Plates and dimensional model

| View | Exports | Interpretation |
|---|---|---|
| Geometry | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | Incidence, initial comparisons and XOR displacements |
| Paths | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | Signed state after each effective write |
| Terminal reader | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | Adaptive tree and fixed costs |
| Collision | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | Two complete address-matched histories |
| Closure | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | Distances in writes and signed word counts |
| Price | [PNG](atlas/06.png) · [SVG](atlas/06.svg) | Insertion family and sharp tap cost |

[Assembly](atlas/assembly.png) · [Second projection](atlas/orthographic.png) · [Parts](cad/parts.csv) · [Frame](cad/frame.json) · [CAD source](model.py) · [Lighting](render.py) · [Plates](plates.py). The four points are sign triples of positive product scaled by 60 mm. Each edge has center distance $120\sqrt2$ mm. The 15 mm hubs have 2.6 mm bore radii, the shafts have radius 2.4 mm and stop 12 mm from each center. The 45 pair tests concern nominal CAD clearances. This regular simplex embeds the action graph. It provides no material mechanism, physical field metric or motion law.

## Independent replay

Extract `Obelisk-22.zip` into a new directory. From its `Obelisk-22` folder use a fresh absolute scratch directory outside the archive.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 22
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-22"
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Replay](replay.sh) · [Core log](checks/core.log) · [Rust](checks/audit.rs) · [Native audit](native.py) · [Lean](proof) · [Browser checks](checks/browser.py) · [Geometry checks](checks/geometry.py) · [Packaging](../checks/package22.py).

The replay builds the pinned compiler and Lean inputs in scratch. It rechecks the core of 20 and 21 on copies, regenerates the 22 data and native controls, audits 22 separate judgment reversals, regenerates CAD in scratch, verifies all ten solids and exported GLB triangle positions, rebuilds the offline atlas, runs desktop, mobile and fallback checks, typesets both PDFs, rasterizes their pages and verifies manifests. Raw certification fails on `StandardComplexity`. The adapted small example has 169 declarations. See the [ledger](LEDGER.md) for its exact scope. In the repository with peer objects available also run `python3 checks/pins.py`.

Use [Report 21's environment](../21/README.md), including Lean 4.36.0, Rust 1.91.1 with the locked Cargo cache, [Python requirements](../requirements.txt), [SymPy](../16/requirements.txt), Chromium, Node, Pandoc, XeLaTeX, Latin Modern, Poppler, Pillow 13.0.0, CadQuery 2.7.0 and cadquery-ocp 7.8.1.1.post1. System binaries, fonts and language package caches are external. The original historical engine inputs are bundled. Reports 01–21 and their replays are included. Byte-level reproduction of typesetting and rendering uses matching versions. Open CASCADE STEP style IDs can vary. The geometry checks compare regenerated volumes and positions and exact mesh data. To rerender the two supplied studio images use Blender 4.3.2 with `blender -b -t 3 -P render.py -- "$PWD/../../fresh-22/studio"`.
