# three.js 3D replays (prototype)

This is a real-3D companion to the Canvas 2D replays (`[R-028]`). It reads an experiment's existing replay data and writes one self-contained HTML file. three.js and the app code are bundled and inlined, so the page opens offline, with no server. The 2D `replay.html` stays the reference; both views show the same numbers.

**Build.** Pinned: three 0.170.0 and esbuild 0.24.0. `node_modules/` is gitignored.

```sh
cd engine/hilbert_viewer/three && npm install
node build-replay3d.mjs ../../../lab/native_cell_rival_geometry/replay.html ../../../lab/native_cell_rival_geometry/replay-3d.html
```

**Files.**
- `replay3d.mjs`: the app.
- `replay3d.template.html`: the page, with the same colour tokens and dark mode as the 2D replays.
- `build-replay3d.mjs`: the bundler and inliner.

**What it adds over the 2D view.**
- A shaded host surface with correct depth, and orbit, zoom and pan with mouse or touch.
- Every cell's setpoints, coloured by `θ` with a cyclic map of constant OKLCH lightness and chroma. A cyclic map has no false seam at 0/2π, and no angle looks brighter than another.
- The selected cell's density cloud, with its axle `P → Φ(P)` and its arms, seen face-on in its meridional plane.
- The held-out Hilbert trajectory in true 3D. The whole run is drawn faint, and the last 40 events bold with each model's forecast.

**Scope.** It currently expects the data shape of `lab/native_cell_rival_geometry` (`cells`, `hosts`, `clouds`, `truth`, `paths`, the summaries and `checks`). Other experiments need their own data export or a generalised app. Output is about 685 KB: 533 KB of app and three.js, plus the data. That is under the 2 MB file limit. Without WebGL, the page points to the 2D replay instead.
