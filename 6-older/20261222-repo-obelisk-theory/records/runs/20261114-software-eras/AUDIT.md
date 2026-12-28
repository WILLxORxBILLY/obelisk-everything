# Audit: which picture each part of `package/` belongs to (tracker #231)

Agent-written by ratchet, 2026-11-14, for the head session `b7231f99`. Bookkeeping: it adopts nothing, retires nothing, deletes nothing. The classes follow what `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl` and `theory/changes/TC-032`, `TC-036`, `TC-044`, `TC-045` say at `main` `5b0c7141`; they are not a judgment of the theory. The machine-readable form, with the quoted rulings, is `package/ERAS.json`.

The rulings used, with his words (from `theory/APPROVALS.jsonl`):

- **W-090** (2026-11-10): "yes, cell is "a fixed place"." Withdraws W-024 "Can change", W-025 "Different heights at different moments", W-026 "same cell". Not decided by it: "what a fixed place carries; what, if anything, changes between moments; how cells are identified across records".
- **W-091** (2026-11-10, TC-036): "the angle test from A has no meaning. it does not belong in the theory." The pairing from A, "opposes", the interior share and the sector drawing's fan rest on it. Measures along lines from A "stay in the repository as quantities only, with no meaning and no constraint".
- **W-085, W-086, W-087** (2026-11-10, TC-032): "the tent is dead. kill the tent."; "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact"; "L3 is L3 nothing has changed."
- **W-028** (2026-10-22, TC-020, D16): the hull's bridge between cells on opposite sides is not gap.
- **W-092** (2026-11-11, TC-037): "No cylinder. No need for it".
- **W-030** (2026-10-24): the shrink-fastest law adopted "ONLY as a declared synthetic law for driving test worlds and experiments".
- **W-105 / TC-044** (2026-11-14): each cell is "the same point at every moment"; an agent "drives what is expressed across cells"; no law of the two fields or the boundary is chosen.
- **W-082, W-083, W-055, W-077**: what L2 means; supplied from outside; measuring it is a research priority that "approves no particular measurement method".

## Python modules, worlds, example

| Item | Group | What it computes | Cites | Ended by a later ruling? |
|---|---|---|---|---|
| `obelisk/__init__.py` | current | Names the package; "applies the State Law in theory/THEORY.md" | THEORY.md (a carrier, restated by TC-045) | No. State Law is CURRENT-POSITION section 4. |
| `obelisk/__main__.py` | current | `python -m obelisk` runs the CLI | none | No. |
| `obelisk/cli.py` | current | Reads a window as JSON, runs `assess`, writes JSON | none | No. |
| `obelisk/window.py` | current | Validates one invocation and two records; Absent, Inoperative, Unsigned, contradictory, or V = L2 x L3; gap = volume - pi/3 | THEORY.md sections 2, 4 to 7 (also in its output `sources` strings, which tests pin and which were not touched) | No. Matches State Law lines 166 to 191 and line 77. |
| `obelisk/normalize.py` | current | `signed_unit_fraction`, `signed_tanh`, caller-named | THEORY.md section 6 | No. Line 138: "No formula is selected." |
| `obelisk/geometry.py` | current, with 3 history parts | cone volume, departure, cone membership, cell domain, gap from a supplied volume; also `pairing_b`, `opposes`, `is_expression_position` | THEORY.md sections 4 and 8, TC-020, W-018, W-020 | Parts: `pairing_b`, `opposes` ended by W-091; `is_expression_position` is the pre-W-020 domain (height 1 off the axis admitted). |
| `obelisk/examples/synthetic-window.json` | current | One made-up window for the CLI | none | No. |
| `obelisk/cells.py` | history; `Cell`/`Configuration` not-settled | Labelled cells, polar form at A, per-cell routes (drew in/out, tilt, turned, A-ray), fan test, A-dominance | TC-020, FINDINGS 1, 2, 11 | Yes: "a cell's height may differ between moments" and "identity across moments is by label" were withdrawn by W-090; tilt, fan, A-dominance are the angle test (W-091). The container's meaning is not settled (W-090's own "not decided" list). |
| `obelisk/polar.py` | history; `RuleVolume`, `in_cone` current | Sector rule gap, interior share, one-cell closed forms, tent/fan/sector membership, Monte Carlo | FINDINGS 2, 4, 5, 11; THEORY.md section 8 | Yes: sector and tent drawings (W-085, W-086), interior share and fan (W-091), hull as L3 candidate (W-028). |
| `obelisk/regions.py` | history | Tent, sector, sweep drawings: membership, volumes, reach from A, window split; `DEFAULT_DRAWING = "tent"` | shadow-vs-minkowski PACKET, TC-020, "Will 2026-10-23: Run the tests with tent as default" (a preference) | Yes: W-085, W-086 archived the tent and the drawing rules; reach from A is a measure from A (W-091). |
| `obelisk/drawing.py` | history | Hull (reference), shadow, sector gap rules with numpy/scipy | THEORY.md sections 4 and 8, TC-020, RULES section E | Yes: W-085, W-086; hull dropped W-028. |
| `obelisk/flow.py` | history | A made-up law where each cell moves to shrink its drawn region fastest; landing maps | W-030, where-cells-go PACKET | Yes for its picture: cells travel (W-090) and the drawn region is the archived tent/sector/sweep (W-085, W-086). W-030's scope ("ours, not a claim about real systems") is unchanged. |
| `obelisk/meg.py` | not-settled | MEG goal-directedness of a finite MDP, signed, normalised | MacDermott et al., THEORY.md section 5, W-055, W-077, W-082, W-083 | Not ended. Unsettled: whether it measures activation as W-082 defines it. |
| `obelisk/worlds/__init__.py` | history | Names the worlds | TC-020 | Yes (its worlds, below). |
| `obelisk/worlds/planted.py` | history | Planted cell worlds (`generate_cells`) and the pre-TC-020 fixed-ray world (`generate`); planted truth for shadow, sector, hull gaps and the interior share | TC-020, FINDINGS | Yes: moves of cells (W-090), the three drawings (W-085, W-086, W-028), the interior share (W-091). |
| `obelisk/worlds/reading.py` | history | cells -> drawing rule -> gap -> State Law, side by side for tent, sector, sweep, hull; routes; interior share | TC-020, W-085, W-086 notes | Yes: W-085, W-086, W-091, W-090. |
| `obelisk/worlds/flow_world.py` | history | A planted world driven by the flow, read end to end | W-030 | Yes: W-090, W-085, W-086. |
| `obelisk/worlds/rivals.py` | history | Rival made-up dynamics (shrink-fastest, reverse, bounded confidence, null, shuffled time) | rival-dynamics PROTOCOL v3, W-030 | Yes: W-090, W-085, W-086. |
| `obelisk/worlds/rival_scoring.py` | history | Scores the rivals under the protocol's constants | rival-dynamics PROTOCOL v3 | Yes: W-090, W-085, W-086. |
| `obelisk/worlds/sorting.py` | history; sorting dynamics not-settled | Self-sorting arrays as labelled cells, read through shadow and sector | THEORY.md section 9, TC-020 | Yes for its reading chain and moving cells (W-090, W-085, W-086). How an application whose items change place maps onto fixed places is not decided (W-090). |
| `obelisk/worlds/planted_agents.py` | not-settled | Planted myopic softmax agents on the sorting MDP, for recovering the pull toward A with MEG | W-082 | Not ended. Unsettled: MEG as activation (as meg.py) and what an agent is on a fixed grid. |

## Tests (`package/tests/`)

A test belongs to the picture of what it runs. None is changed.

| Test file | Group | Note |
|---|---|---|
| `test_window.py`, `test_cli.py`, `test_installed.py` | current | State Law, CLI, installed package |
| `test_geometry.py` | current, except `test_pairing_and_opposition`, `test_opposition_requires_a_cone_point_and_an_expression`, `test_expression_positions_exclude_the_apex_and_the_interior` (history) | |
| `test_worlds.py` | `NormalizationFamilyTests` current; `MegTests`, `PlantedAgentTests` not-settled; `PlantedWorldTests`, `SortingWorldTests`, `CellReadingTests` history | |
| `test_cells.py`, `test_polar.py`, `test_regions.py`, `test_drawing.py`, `test_flow.py`, `test_flow_world.py`, `test_planted_cells.py`, `test_rivals.py`, `test_rival_scoring.py` | history | |
| `test_eras.py` | new (tracker #231) | checks `ERAS.json` and the labels |
| `repository/` | outside | pytest checks of the retained 2026-10-18 record; need the external Canonicle tools; not run by `unittest` |

## Viewer (`package/viewer/`)

| Item | Group | What it does | Ended? |
|---|---|---|---|
| the viewer as a whole | history | Scenarios of points per moment, layers (expressions, references, opposition, envelope, cylinder candidate), the Cells tab (TC-020 branches, tent/sector/sweep selector, presence gate), `flow.html` (shrink-fastest flow) | Yes: W-090, W-091 (opposition layer), W-085/W-086 (tent, envelope), W-092 (cylinder), W-030 scope kept for the flow. |
| `src/app.js`, `src/cells.js`, `src/flow.js`, `src/flow-view.js`, `flow.html` | history | scenario engine, ports of `obelisk.polar`, `obelisk.regions`, `obelisk.flow` | as above |
| `src/reading.js` | current | signed-tanh adapter of the State Law, tested against `obelisk.window` | No. |
| `src/stage.js`, `src/workbench.js`, `src/view-state.ts`, `src/style.css`, `index.html` | not-settled | stage shell, inspection, saved views, page | No ruling speaks of the shell; it draws what the scenario code supplies. Upstream provenance of `stage.js` is not established (`PROVENANCE.md`). |
| `baseline/` | history | byte-preserved original import; not served | its scenarios are the October picture |
| `tests/cells.test.mjs`, `tests/flow.test.mjs` | history | parity with `obelisk.polar`, `obelisk.regions`, `obelisk.flow` | |
| `tests/reading.test.mjs` | current | parity with `obelisk.window` | |
| `tests/entry.test.mjs`, `tests/test_export_disposition.py`, `scripts/*` | follows the app | export and browser checks of what `app.js` draws | |

## Documents that state the October picture as current (READMEs)

| File | What it said | Done |
|---|---|---|
| `package/src/README.md` | "Current state: ... `drawing.py` computes the two candidate drawing rules, hull and shadow ..." (October) | label on top; new "Current state (2026-11-14)" section; the October section kept unchanged under a dated "History" heading |
| `package/viewer/README.md` | "Use" and the Cells and Flow paragraphs state the TC-020 picture ("a labelled point whose height and azimuth may change between moments") as what the viewer shows | label on top; the "Use" heading now says it is the October picture; text unchanged |
| `package/tests/README.md` | describes which tests exist; accurate | label on top, with the test groups |
