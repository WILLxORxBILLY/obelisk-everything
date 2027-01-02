# Trace: two-way coverage (draft 1)

This page maps each settled statement to the formal item that encodes it, and each formal item to its source. It adds no theory. The current model is stated in plain words in [theory/current.md](../current.md) and, as approved, in [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md). Rows state the current statement; where the Lean is older than it, the row says so. The coverage rows of pictures that W-090, W-091 and W-105 ended, and the reading notes that stood here, are kept word for word in [the history file](../history/FORMAL-PAGES-history-20261114.md), section "TRACE.md" ([TC-047](../changes/TC-047-formal-pages-state-the-current-model.md), tracker #233). No Lean check is retracted. The existing Lean checks do not prove predictive sufficiency, target adaptation or a trace mechanism (TC-016, S54); the trace enters the governing transition law only (TC-018, W-014).

Two directions:
- **Part 1:** every settled statement maps to a formal item.
- **Part 2:** every formal item maps to a source.

Nothing is dropped silently. Where coverage is partial, the row says so.

Key: **Lean ✓** means a proved theorem or a checked definition in `lean/`. **Doc** means it is encoded in SIGNATURE, RULES or ONTOLOGY, with no Lean object yet.

## Part 1: settled content → formal items

### A. The brief's list of settled content (S1–S43 and the approved text)

| # | Settled statement | Source | Formal item | Coverage |
|---|---|---|---|---|
| 1 | A is a local axiom; it defines a local space | S10, S11, S41; Will 10-10 | `Spaces.space`, `axiomOf`, `axiomOf_space`; A2 | Lean ✓ |
| 2 | If A changes, the space changes | S10, S11, S23 | `Spaces.space_injective` (A1, proved from A2) | Lean ✓ |
| 3 | The model does not select or set A | S41; Will 10-10 | No function into the axiom type except the inverse map and the invocation's field (T-Ax; I02). `WindowData.axiomA` is a single value, so A cannot change inside a window (T8, by construction). | Lean ✓ (by construction) |
| 4 | L1 ∈ {0,1}; L1 is about A's operativity for its space | §1 | `WindowData.L1 : Ax → M → Bool`; no L1 without an A (T-L1) | Lean ✓ |
| 5 | "The cone and its interior are theoretical reference geometry." | §2 (C05) | `Geometry.cone`; nothing of the theory is encoded on the inside | Lean ✓. The constructions of `Interior.lean` are mathematics kept from the archived interior construction, which W-091 ended. What the inside holds is open: the approved text says what it is, in Will's words, the interior field of notional factspace with its own dynamics, and chooses no law of it (W-105) |
| 6 | The apex is A | S39 | `apexPt`; `cone_top` (the apex is the cone's only top point); `Place.not_apex` (no expression sits at A); ontology edge `denotes` | **Partial:** Lean proves the apex's geometry. "Is A" is a documented identification, not a Lean proposition (see LEAN.md §5). |
| 7 | Height is the continuum from material (base) to constitutive (apex); A is the constitutive end | S15, S39, S40 | `Place.height ∈ [0,1]`; `cone`; true scale (G18) | Lean ✓ |
| 8 | Falsifiability is an application, not height's definition | S39 | Nothing in the core uses falsifiability | ✓ (excluded) |
| 9 | Three primitive axis pairs | S13, S15–S17 | `Place` (height, direction, axisDist); `globalDir`, `outputDir`, `localDir`, `inputDir` | Lean ✓ |
| 10 | The input pole does not necessarily lean toward constitutive | S40 | `input_at_every_height` (T13) | Lean ✓ |
| 11 | The cell is the one unit; expression and content are no longer units; expression is what sits at a cell | W-018, W-093 | `Cells` (Obelisk/Cells.lean), height < 1 (W-020) | Lean ✓ for the domain. `Cells` gives a place per label and moment, an encoding older than W-090 (LEAN.md §8) |
| 12 | A state at a moment is what the next moment depends on; configuration (the expressions present at the moment, each at its position) and trace are named, readable parts | S47, S54 | `Configurations.config` (the configuration) | Lean ✓ for the configuration; predictive sufficiency is not proved |
| 13 | An instance (record, snapshot) is a point-in-time observation; a single record is not a reading | S26, S28 | `gapStart`, `gapStop` (records); `Window.lt` (two distinct moments by type) | Lean ✓ |
| 14 | Residual space and residual volume | S26 | `StateSpace.residual`, `residualVolume`, `residualVolume_eq` (T9) | Lean ✓ |
| 15 | L2: system-level scalar; activation is its magnitude; > 0 while A operative; given from outside; each application declares the measurement; no population named | S19, S24, S28 item 3, S34; W-019, W-027; W-055 | `WindowData.L2 : Option L2Val` (received); `Incompatible`; no agent computation | Lean ✓ |
| 16 | L3: normalized signed change in residual volume, in [−1,1]; normalization unselected | S20, S26, S27 | `Normalization`; `WindowData.L3`; T5 and T6 | Lean ✓ |
| 17 | The governing dynamics are a separate object | S27 | `Dynamics` (a property of histories, no law selected); separate from `L3` | Lean ✓ (declared) |
| 18 | V = L2 × L3 | §4 | `outcome`: `reading x y (x*y)` | Lean ✓ |
| 19 | State Law: window, four conditions, the bound, the zero rule, three reports, incompatible pairing, window cuts | S28, S41, S42 | `WindowData`, `outcome`, `exactly_one` (T1), `number_isSome_iff` (T2), `reading_props_wf` (T3, T4), `cut`, `off_iff_all_off` | Lean ✓ |
| 20 | A reading is a representation of state | THEORY-4a; S28 | `outcome` computes from records (G13); `L3_of_accurate` (T11) | Lean ✓ |
| 21 | Compatibility is not entailment | S31 | `CompatFn` (graded by departure); no entailment relation exists | Lean ✓ |
| 22 | Proved, hypothesized and added material stay distinct | S31; §6 | No `axiom` declarations; hypotheses are `def`s used only as premises; LEAN.md lists the encoding choices | Lean ✓ |
| 23 | Work, energy, residual: distinct quantities; density | S30 | `Capacity`, `SuppliedWork`, `RequiredWork`, `Density` as separate types | Lean ✓ (declared; no laws) |
| 24 | Open: receptor scope, measurement, normalization, dynamics, work/energy laws | §12 | Not encoded, deliberately. Measurement is received; normalization is a class; dynamics and work have no laws. | ✓ (kept open) |
| 25 | Retained conjectures: stigmergy, internal motion | S34, S37, S41 | ONTOLOGY `Conjecture` node | **Doc only:** they cannot be stated until work and motion have a form |
| 26 | An experiment's locked axiom is not the model's axiom | retained statements; S34 | `Invocation.axiomA` per invocation; the general A is in `Spaces` | Doc / structural |
| 27 | Theory language extends to any system | S28 item 5 | Language scan of all formal files: clean | ✓ |

### B. Will's rulings in this session (2026-10-11, GAPS.md)

| Gap | Ruling, in brief | Formal item | Coverage |
|---|---|---|---|
| G01 | A known positive L2 means the window's A is operative | `Incompatible`, second disjunct; `wellFormed_iff_agree` (T7) | Lean ✓ |
| G02 | An incompatible pairing is contradictory data and gets no verdict | `WellFormed`; `verdict` takes a well-formedness proof; `model_incompatible` | Lean ✓ |
| G03 | L2 ∈ [0,1]; operative ⇒ (0,1] | `L2Val`; T3 | Lean ✓ |
| G04 | Moments: a linear order only | the `[LinearOrder M]` parameter throughout | Lean ✓ |
| G05 | W = (t′, t] | `Window.Mem` | Lean ✓ |
| G06 | Invocation: one use, one A or none, over a stretch | `Invocation`; `WindowData.axiomA` | Lean ✓ |
| G07 | Expression is what sits at a cell; a cell is located at a point outside the cone, the same point at every moment at which it is present (W-018, W-090, W-093) | `Placement`, `Configurations.moment`; `Cells` | Lean ✓ for the point outside the cone; `Cells` is older than W-090 (LEAN.md §8) |
| G08 | Residual = state space minus the cone; drawing rule open | `StateSpace`; T9 | Lean ✓ |
| G09 | Direction gives the mix; distance gives departure | `Place.direction`, `Place.departure` | Lean ✓ |
| G10 | Unit height, 45° sides, the same for every A | `cone`, `coneRadius`; `volume_cone` = π/3; T15 | Lean ✓ |
| G11 | Normalization: n(0)=0, strictly increasing, bounded in [−1, 1]; no formula is selected (S45); Will: "No cylinder. No need for it" (W-092) | `Normalization`; the cylinder lemmas `cylinderNorm_props`, `change_within_room`, `volume_room` stay as mathematics | Lean ✓ |
| G12 | A shrinking gap is positive | `rawChange` = earlier gap − later gap; `L3_pos_iff` (T6) | Lean ✓ |
| G13 | Records taken as shown; accuracy is the application's | `gapStart`, `gapStop`; `L3_of_accurate` (T11) | Lean ✓ |
| G14 | L2 received | `WindowData.L2` is input data | Lean ✓ |
| G16 | The two end records | `rawChange` uses only `gapStart` and `gapStop` | Lean ✓ |
| G18 | Height is a true scale | `Place.height : ℝ`, used metrically in the volumes | Lean ✓ |
| G21 | Configuration is the expressions present at the moment, each at its position; agents, L1 and L2 are not part of a configuration | `Configurations.config`, `config_moment` | Lean ✓ |
| G24 | Compatibility is not entailment; departure measures compatibility: zero departure is full, and greater departure is lower; a cell is compatible with A when it can be placed in A's space at all (S31, S51) | `CompatFn`, `more_compatible` (T12), `applicable_of_height` | Lean ✓. Whether departure is read along the ray from A through the cell (reading (c)) is not ruled |
| G25 | No rule on whether the gap reaches zero; H1 is a hypothesis | `residualVolume_eq` (≥ 0 only); `H1_SurfaceAsymptoticLimit` as a def | Lean ✓ |
| G27 | An agent is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed, and is not itself a cell; agents may contain smaller agents; L2 is never computed from agents (S48, W-054) | `Agents` (Obelisk/Core.lean); no function from agents to L2 | Lean ✓ for "never computed from agents"; `Agents` encodes the reading put to Will on 2026-10-29, older than the approved wording of TC-044 |
| G28 | Closed without a choice; coverage theorem conditional | `window_cover` (T16) | Lean ✓ |
| G29 | Direction and departure are true scales; poles a quarter-turn apart | `globalDir`, `outputDir`, `localDir`, `inputDir` | Lean ✓ |

### C. The interior construction (G32, G33)

Will ended it on 2026-11-10: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Its coverage table is kept word for word in the history file; the Lean items it traced stay as mathematics. "The meaning of the 45° angles remains open."


## Part 2: formal items → sources

Every row of SIGNATURE.md, RULES.md and ONTOLOGY.json carries its own source and basis column. Each Lean file's header names its sources, and each declaration's comment cites the ruling it encodes. The Lean declarations map to sources as follows:

| Lean file | Declarations | Sources |
|---|---|---|
| Core.lean | `Spaces`, `space_injective`, `Invocation`, `Agents`, `Configurations`, `HasState`, `stateless_of_unexpressed`, `Dynamics`, `Capacity`/`SuppliedWork`/`RequiredWork`/`Density`, `H1_SurfaceAsymptoticLimit` | S10, S11, S23, S24, S27, S28, S30, S41; G04, G06, G07, G21, G25, G27 |
| StateLaw.lean | `L2Val`, `Normalization`, `Window`, `WindowData`, `Outcome`, the predicates, `outcome`, `verdict`, T1–T7, T11 | S20, S28, S41, S42; G01–G03, G05, G06, G11–G14, G16 |
| Geometry.lean | `Place`, `coneRadius`, `departure`, the poles, `Placement`, `CompatFn`, `Applicable`, `cone`, `cylinder`, `apexPt`, the volumes | §2; S13, S15, S26, S39, S40; G07–G11, G18, G24, G29 |
| Residual.lean | `StateSpace`, `residual`, `residualVolume`; `cylinderNorm` (kept as mathematics: Will, "No cylinder. No need for it", W-092) | S26; G08, G11, G25 |
| Model.lean | `stdNorm` (exhibit only), `mk`, the model theorems, T15 | consistency (T14); G10 remark |
| Interior.lean | `fromA`, `pair`, `Opp`, `exprInterior`, `irv`, `iota`, `Cdir`, the candidate drawing rules as conditions (archived 2026-11-10, TC-032: history, not theory; note agent-written, session `62d1a55c`), T18–T32, five models; support lemmas copied from research E7d | G32, G33; research BREAKTHROUGH.md §1. *Archived 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)):* the angle-test declarations of this file (`pair`, `Opp`, `exprInterior`, `irv`, `iota`, `Cdir` and T18–T26) are mathematics, not theory; `fromA` stays as a quantity only, with no meaning or constraint attached |

**Encoding choices that no ruling makes** (all ADDED, none adds theory) are listed in LEAN.md §3.
