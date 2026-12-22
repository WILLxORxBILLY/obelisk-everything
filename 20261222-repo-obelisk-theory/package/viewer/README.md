> **ERA label (agent-written 2026-11-14, tracker #231; bookkeeping, it adopts and retires nothing).** **ERA: history** for the viewer as a whole; not the current model. It draws the October picture (History: points that move from moment to moment, an opposition layer, an envelope, the tent, sector and sweep drawings and the shrink-fastest flow). Rulings that ended that picture: W-090 (2026-11-10, "a fixed place"), W-091 (2026-11-10, "the angle test from A has no meaning. it does not belong in the theory."), W-085 and W-086 (2026-11-10, "the tent is dead", "archive it. no longer part of the theory") and W-092 (2026-11-11, "No cylinder"). One file is current: `src/reading.js`, the State Law adapter (checked against `obelisk.window`). The shell (`src/stage.js`, `workbench.js`, `view-state.ts`, `style.css`) is not-settled: no ruling speaks of it. Per-file groups are in [package/ERAS.json](../ERAS.json). The current model is stated in [theory/CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md); [theory/current.md](../../theory/current.md) opens with it in plain words.

# Obelisk 3D viewer

An inspectable, browser-based Obelisk simulator imported from Will's Claude Design
project. **Illustrative software, not an empirically calibrated model.** The visible
positions are a configuration, not an exhaustive representation of state.

## Run

Node.js 22.12+ (or a compatible newer Node) and npm are required. From this folder:

```sh
npm ci
npm run dev
```

Open the loopback URL printed by Vite. Production build:

```sh
npm run build
npm run preview
```

The production `dist/` uses bundled Three.js modules: no CDN, private transcript,
Python service, account or API key is required. It is intended to be served over
HTTP, not opened as a `file://` URL. Do not serve the repository root publicly.
The existing Python package is not changed and does not acquire Node dependencies.

## History: how to use the viewer, as the October picture showed it (written 2026-10-22 to 2026-10-24, kept unchanged below)

Choose a category and scenario. Play or scrub the ordered windows; pause on an
integer window for inspection. Animation between windows is a visual interpolation,
not an additional observation. Readings refer to the indicated observation window.
Click an expression to inspect identity, group, coordinates and departure. Layer
checkboxes separate expressions, references, opposition, envelope and scaffolding.

Cells (2026-10-22, `theory/changes/TC-020`; tracker #7). The theory's unit is the cell: a labelled
point whose height and azimuth may change between moments and which stays the same cell when it
turns; motion along a ray from A is measured change. The **Cells (TC-020)** tab (Mechanics) shows
this with four branches: *Path (a)* one cell down a ray from A at tilt 70° (interior share flat, both
gaps rising, the sector gap as s³), *Path (b)* fixed distance 0.9 from A with tilt rising 50°→85°
(all three rising), *P → P′* (FINDINGS §5: tilt rises while the cell comes nearer to A; interior
share up, gaps lower at the end than at the start; the sector gap rises over the first steps, then
falls) and *Free* (edit cells with sliders; window 1 is the start, window 2 the
edited state). The readout gives the interior share, the shadow gap and the sector gap on the same
cells, the one-cell closed forms when there is one cell, and each cell's route since the previous
window (drew in/out, tilt rose/fell, turned, along its A-ray). Drew in/out = departure fell/rose (Lean
DrewIn/DrewOut); not FINDINGS §11.4's A-dominance sense. Computations are in
`src/cells.js` (a port of `obelisk.polar`, checked against it by `tests/cells.test.mjs`).

Flow (2026-10-23, tracker #21). `flow.html` (linked from the main page's footer) shows where
lone cells go under the steepest shrinking of the drawn region, *a declared synthetic law for test
worlds only* (archive/records/runs/20261023-where-cells-go; Will, W-030, 2026-10-24; not a claim about real systems): lone-cell
trajectories in a side view (click to add a start), two cells 60° apart in a top view, and the
landing map, under the tent (the default selection for testing, Will 2026-10-23), the sector and
the sweep, with the speed law (gradient, the default for testing and not a selection, or gradient ×
departure) as a declared choice. Activation does not move cells there: how it would enter a law of
motion is unspecified, and the flow ignores it by default. It needs
no Three.js: `src/flow.js` is a port of `obelisk.regions` and `obelisk.flow`, checked against them
by `tests/flow.test.mjs`; `src/flow-view.js` draws on 2D canvases. The Cells tab's rule selector
now offers the sweep as a third rule (its envelope from `flow.js` sections) and labels the tent
(the package's older name: shadow) as the default selection for testing.

Viewer choices, shown as such in the interface (none is theory):

- **Drawing rule** selector (Cells tab): tent (shadow), sector or sweep, which one is drawn and read
  into L3; the tent is the default selection for testing. All three gaps are always reported. The theory has not selected a rule (D6); tent (shadow), sector
  and sweep are the three candidates computed here, and TC-020 also lists Minkowski and fin as open. The convex hull is
  not an L3 candidate (D16) and is not drawn.
- **Presence gate** toggle (Cells tab and the Activation, H1 and Zero net tabs): on (the default, the
  earlier behaviour) leaves a cell with activation ≤ 0.04 out of the geometry; off keeps every cell,
  and activation only colours it. Whether a cell at activation 0 is present is undecided (D13).
- **Activation** slider per cell (Cells tab) colours the point, grey (0) to orange (1). It never
  moves a cell and is never aggregated: the Cells tab supplies L2 = 0.6 for every window (D5 open).
- The other scenarios still place most points at one height and direction; that encoding predates
  TC-020 and is a viewer choice. Their texts say "expression" for a cell's placement at a moment.
  Layer and export names (`expressions_N`) are unchanged because saved views and the export audit
  depend on them.

Save view / Load view preserves the built-in scenario, branch, integer window and
layers. It does **not** import arbitrary observations, persist a full dynamical state,
or claim that configuration and trace exhaust state. Invalid files are rejected.

CSV provides expression coordinates; JSON provides window readings. The ZIP export
contains OBJ+MTL+GLB for every window. These can be large, especially EM Field.
Shader colours in the live view are not carried to the plain-material 3D exports.
The numerical gap uses the imported unpadded quadrature, not the padded mesh volume.

The apex remains `A_[Will fixes]`. Scenario readings assume a fixed illustrative
reference; no empirical A has been selected. No removed scenario has been restored.

## Verify

The Python parity tests require the adjacent package installed in an isolated
Python 3.12+ environment. For example:

```sh
python3.13 -m venv .venv
.venv/bin/python -m pip install -e ..
PYTHON=.venv/bin/python npm test
npm run build
npm run test:browser
```

Browser checks use locally installed Google Chrome through Playwright by default.
`CHROME_CHANNEL` can select another installed supported Chrome channel. Tests launch
their own loopback server and close it. This import was exercised on macOS/Chrome;
Windows, Linux, Firefox and Safari execution are not claimed by that result.

Full exports (all visible scenarios, branches and windows):

```sh
EVIDENCE_DIR=/absolute/path/to/new-export-run npm run test:exports
python3 scripts/audit_exports.py /absolute/path/to/new-export-run
```

For a quick first/middle/last-window diagnostic, add `SAMPLE=1`. That is not the full
suite. Each generated ZIP is gzip-wrapped on disk to preserve its bytes without
wasting space. The independent audit extracts into temporary directories under the
run directory, compares OBJ/GLB positions to the generated configuration, and runs
the unmodified imported Python checker. Its raw verdicts remain in `audited.jsonl`.

`test-results/`, `.venv/`, `node_modules/` and `dist/` are local, ignored outputs.
The specification is `../../design/VIEWER-SPEC.md`; the repository verification
receipt and known limitations are under `oversight/records/obelisk/viewer/`.

## Source layout

- `index.html`, `src/style.css`: interface and appearance.
- `src/app.js`: imported scenario engine, geometry, window display and export bridge.
- `src/stage.js`: imported Three.js stage shell.
- `src/reading.js`: bounded signed-tanh compatibility adapter, differentially tested
  against the shared Python State Law implementation.
- `src/workbench.js`, `src/view-state.ts`: inspection, layers and validated saved views.
- `baseline/`: byte-preserved original HTML and stage; not served by Vite or built.
- `scripts/`, `tests/`: reproducible checks, not runtime dependencies.

See the specification for the next milestones: general run documents, Python-result
replay, comparison, geometry accuracy and the unresolved trace/state interface.
