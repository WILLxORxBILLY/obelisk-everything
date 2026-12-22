# Lean 4 project: preserved encoding and current extensions

**Status note — 2026-10-21:** [../proofs/lean/](../proofs/lean/) is the only live Lean
proof home. The adjacent [lean/](lean/README.md) is a retained historical duplicate,
not a second development tree. The older “still not supplied” finite-sandwich entry
below is superseded: [FiniteSandwich.lean](../proofs/lean/Obelisk/FiniteSandwich.lean)
is supplied and registered in the [claim map](../proofs/CLAIM-MAP.md#finite-sandwich).
This is a navigation/delivery-status correction, not a fresh build or new theory approval;
the original build and installation statements below remain historical receipts.

**Reading this file against the approved text, 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); agent-written, tracker #223).**
This file points at Lean; it changes no Lean file and no Lean file is theory by being named here. The approved
text now says: a cell is one fixed spot, the same point at every moment at which it is present (W-018, W-090,
W-093); expression is what sits at a cell; there is no content (W-105); there is no cylinder (W-092); the angle
test from A is out (W-091) except for the one self-duality condition among the proved results (W-103); the inside,
the outside and the boundary are what Will says they are, with no law chosen (W-105). Read the rows below with
these. Where a row names content, content rays, `Placement`, the cylinder, turning cells or cells that move, it
describes Lean kept as mathematics or as the encoding of an older picture, and that picture is history. Four
gaps between the Lean and the approved text, none closed here: (1) `Cells` (Obelisk/Cells.lean) gives a `Place`
per label and moment, which admits a cell whose place changes; only `FixedCells` (a candidate encoding that adopts
nothing) reads "a fixed place" literally, and nothing encodes "fixed" as a coordinate transformation (W-101);
(2) no Lean encodes the interior field, the expressionspace or the boundary of W-105; (3) the six proved results are in the
approved text (W-103) as theorems under the encodings stated with them, none a law, items 1 to 3 about one
instrument; the Lean modules that carry them (`Trunk`, `ConeMirror`, `FoldCondition`, `ConeStateSpace`,
`ArrowRate`) are candidate encodings that adopt nothing; (4) the State Law
(`StateLaw.lean`) encodes the approved L1, L2, L3 and V; what L3 reads beside that definition is open (GAPS.md,
"Open in the approved text").

**The four roots, 2026-11-14 (agent-written; alpha-trion for the head session `b7231f99`, tracker #222; revised after
review-222).** The Lean build has four root files, and every module under `Obelisk/` is listed in exactly one; the
list is [../proofs/lean/ROOTS.json](../proofs/lean/ROOTS.json), with the record that places each module, and
[../proofs/README.md](../proofs/README.md#the-four-roots-tracker-222-2026-11-14) says what each root means.
`Obelisk.lean`, the default build, lists the 10 modules of the group "core": a module is there because an approved
claim, or one of the approved text's six proved results (W-103), cites a result stated in it (Core, StateLaw, Geometry,
Residual, Model, Coverage; and ConeMirror, FoldCondition, ConeStateSpace and ArrowRate, the own modules of the records
proved results 4 to 6 cite). Listing adopts nothing. Gap (3) above holds unchanged: those four are candidate encodings
that adopt nothing, by their own headers; results 4 to 6 also use eight candidate modules, and results 1 to 3 are in
`ObeliskInstrument.lean` (the 9 modules of record C-080's whole lean list); Geometry's and Residual's cylinder
declarations and Geometry's `Placement` stand as mathematics only (W-092, W-018, W-105). `ObeliskCandidates.lean` lists
54 candidate encodings; `ObeliskHistory.lean` lists the 34 modules that carry an ended picture, 19 of them only in part
(what stands is named in ROOTS.json). Ten direct imports cross into the history group, all from candidate modules (the
mathematics is reused, not the picture). What a module header says about "the build root" is of its date; ROOTS.json
governs which root lists a module. Where a row below says a module is in or outside "the build root", it describes the
layout of its date. This note changes no Lean statement and no status.

**Location:** [../proofs/lean/](../proofs/lean/). Lean 4 v4.34.0 with Mathlib v4.34.0, installed under `~/.elan` on Will's approval (G26, 2026-10-11). The original run below is historical; the current extensions and draft limits are described separately. See [the reconciliation](../RECONCILIATION-20261020.md).

**Build:**

```bash
cd ~/Developer/canonicle/oversight/obelisk/theory
PATH="$HOME/.elan/bin:$PATH" sh proofs/reproduce.sh
```

**Status (2026-10-11):**
- **Build completed successfully.** No errors, no warnings.
- **No `sorry`.**
- **No `axiom` declarations.** Every checked theorem depends only on Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`). Two depend on none at all. See `check/Axioms.lean`.
- **The encoding is APPROVED by Will** in five items (REVIEW.md, 2026-10-11), not ratified.

## 1. Files

| File | Contents |
|---|---|
| `Obelisk/Core.lean` | A and its space; invocations; content, agents, expressions, configurations; dynamics; the section 5 types; H1 |
| `Obelisk/StateLaw.lean` | Normalization; windows; the State Law as a definition; T1–T7, T11 |
| `Obelisk/Geometry.lean` | Places; departure; poles; content rays (history: no content, W-105; the fixed-ray hypothesis `OlderEncodingFixedRay`, TC-030); compatibility; cone, cylinder (mathematics only: no cylinder in the model, W-092), apex; the volumes |
| `Obelisk/Residual.lean` | State space; residual space and volume; Will's cylinder candidate (history: no cylinder, W-092, so no candidate normalization is built on it; the Lean stands as mathematics). *Note 2026-11-10 (TC-033, W-088):* Will: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." The module's docstrings still call the cylinder a candidate; `cylinderNorm` stays a candidate normalization (note by the Claude Code session `62d1a55c`, agent-written). *Note 2026-11-11 (TC-037, W-092; tracker #135):* Will: "No cylinder. No need for it" (W-092), replacing W-088: the cylinder is not part of the model. Whether the candidate normalization built on the cylinder (`cylinderNorm`, G11) stays a candidate is not decided by W-092's words; it was never adopted ("No formula is selected."). (note by the Claude Code session `62d1a55c`, agent-written.) |
| `Obelisk/Model.lean` | A worked model with every verdict, an incompatible window, and the 45° facts |
| `Obelisk/Coverage.lean` | T16: cut windows cover every moment that has an earlier moment |
| `Obelisk/Interior.lean` | **G32, G33 (2026-10-12):** the interior accounted from outside. 2,030 lines, 179 theorems and lemmas, 56 definitions. Ported verbatim from the research file `Deep/Breakthrough.lean`, with the support lemmas it needs copied from research E7d (support only; E4 and E7 stay unruled). *Archived 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)):* the interior accounted from outside (the pairing measured from A, `Opp`, the dual interior, `irv`, `iota`, `Cdir` and the core results T18–T26) is no longer part of the theory; the module stays in place as mathematics. Its placements, events, gap results and drawings are not the angle test (the drawings were archived by TC-032). |
| `Obelisk/Cells.lean` | **TC-020 (2026-10-22):** tilt dominance (`TiltDom`, `pair_tiltDom`, `exprInterior_tiltDom`, `exprInterior_tiltDominated`); the cell placement `Cells` (label, point per moment, height < 1, no ray); restatements of the positional results on it; the witnesses that T24, T27 and T28 fail as claims for cells. Added beside `Placement`; nothing deleted. See §8. *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)):* tilt dominance as an ordering of dual interiors, and the restatements on the interior share, rest on the archived pairing and are mathematics, not theory; the `Cells` structure stays. Tilt from A (`tanTilt`) stays as a quantity only, with no meaning or constraint attached. |

**Note, 2026-11-11 (agent-written; ratchet for the Claude Code session `62d1a55c`, tracker #132).** The build root `Obelisk.lean` does not import every module. It imports 27 modules, among them `Obelisk/ConeDynamics.lean` (the candidate cone-dynamics law, W-050 keeps it a hypothesis; in the root since `ce12dcf`). 25 modules are kept outside the root by policy, each an ADDED candidate encoding that adopts nothing: CandidateLawFacts, ConeField, ContentLink, CylinderModel, DepartureMeasures, Expressionspace, FactSaturation, FixedCells, GatedSlide, InsideInfluence, InsideToOutside, InteriorDynamics, LevelMotionFacts, MoveKinds, OutsideComplexity, PersuasionCoupling, PixelNodes, RightAngleLaw, SignalNoise, SlideLaw, StaleFactspace, TwoPartState, VersionCandidates, VersionReadings2, WedgeLorentz. `lake build` alone does not compile them; `theory/proofs/reproduce.sh` builds each with `lake build Obelisk.<M>` and runs its `check/<M>Axioms.lean`. The list is `OUT_OF_ROOT_MODULES` in `.github/scripts/check_proofs.py`, which checks that each exists, is not imported by the root, is registered in `claim-map.json` (file list, inventory, added files), and has an axiom report that prints every theorem and lemma of the module. This note records the build layout only; it adopts nothing.

**Note, 2026-11-11 (agent-written; Claude Code session `e13cf057`, tracker #148).** In this working tree 30 modules are outside the root, not 25: the 25 named in the note above, and five added on 2026-11-11 by the session `e13cf057` and not yet committed (DriftDiffusion, DriftDiffusionConvergence, PlaceLattice, LatticeDynamics, FieldReadings; tracker #144 to #146). Each of the five is an ADDED candidate encoding that adopts nothing. `OUT_OF_ROOT_MODULES` in `.github/scripts/check_proofs.py` lists all 30, and `theory/proofs/reproduce.sh` builds and axiom-checks each of them (53 axiom reports in all). This note changes no status.

**Note, 2026-11-11 (agent-written; Claude Code session `e13cf057`, tracker #158).** One more module is outside the root in this working tree, 31 in all: `SurfaceBook` (uncommitted), an ADDED candidate encoding that adopts nothing, for the accounting behind Will's statement of a rule for the cone's surface. That sentence is his statement, not a ruling, and is not in the approved text. `reproduce.sh` now runs 54 axiom reports.

**Note, 2026-11-11 (agent-written; Claude Code session `e13cf057`, tracker #160).** The note above is overtaken on two points. His surface sentence is now in the approved text as an open conjecture (W-095, TC-039). And five more modules are outside the root, 36 in all: `CastGeometry`, `MediumWalk`, `SurfaceLoop`, `InteriorStore`, `WaveOnLattice`, each an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 59 axiom reports. The formal statements they prove are in `theory/conjectures/` C-040 to C-047.

**Note, 2026-11-12 (agent-written; Claude Code session `e13cf057`, tracker #160).** Two more modules are outside the root, 38 in all: `FieldWave` and `CoupledMemory`, each an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 61 axiom reports. The formal statements they prove are in `theory/conjectures/` C-048 and C-049.

**Note, 2026-11-12, later (agent-written; Claude Code session `e13cf057`, tracker #164).** One more module is outside the root, 39 in all: `BalancedOrDriven`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 62 axiom reports. Its statements are in `theory/conjectures/` C-050.

**Note, 2026-11-12, later still (agent-written; Claude Code session `e13cf057`, tracker #165).** One more module is outside the root, 40 in all: `RecordSharpenings`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 63 axiom reports. Its statements are in `theory/conjectures/` C-051.

**Note, 2026-11-12, fourth (agent-written; Claude Code session `e13cf057`, tracker #166).** One more module is outside the root, 41 in all: `WholeSystem`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 64 axiom reports. Its statements are in `theory/conjectures/` C-052.

**Note, 2026-11-12, fifth (agent-written; Claude Code session `e13cf057`, tracker #168).** One more module is outside the root, 42 in all: `WaveToFlow`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 65 axiom reports. Its statements are in `theory/conjectures/` C-053.

**Note, 2026-11-12, sixth (agent-written; Claude Code session `e13cf057`, tracker #167).** One more module is outside the root, 43 in all: `ArrivalProfile`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 66 axiom reports. Its statements are in `theory/conjectures/` C-054.

**Note, 2026-11-12, seventh (agent-written; Claude Code session `e13cf057`, tracker #171).** Five more modules are outside the root, 48 in all: `CheckLoopSwitch`, `CheckRoundTrip`, `CheckStoreMemoryMedium`, `CheckBalancedLoops`, `CheckWavesInsideCone`, the nested research session's theorist check (tracker #163) taken into the proof tree unchanged, each an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 71 axiom reports. Their statements are in `theory/conjectures/` C-055.

**Note, 2026-11-12, eighth (agent-written; Claude Code session `e13cf057`, tracker #170).** One more module is outside the root, 49 in all: `WholeSystemRuns`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 72 axiom reports. Its statements are in `theory/conjectures/` C-056.

**Note, 2026-11-12, ninth (agent-written; Claude Code session `e13cf057`, tracker #169).** One more module is outside the root, 50 in all: `ConeSwitch`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 73 axiom reports. Its statements are in `theory/conjectures/` C-057.

**Note, 2026-11-12, tenth (agent-written; Claude Code session `e13cf057`, tracker #172).** One more module is outside the root, 51 in all: `ConeWithStores`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 74 axiom reports. Its statements are in `theory/conjectures/` C-058.

**Note, 2026-11-12, eleventh (agent-written; Claude Code session `e13cf057`, tracker #173).** One more module is outside the root, 52 in all: `RoundTheAxis`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 75 axiom reports. Its statements are in `theory/conjectures/` C-059.

**Note, 2026-11-12, twelfth (agent-written; Claude Code session `e13cf057`, tracker #176).** One more module is outside the root, 53 in all: `WholeSystemFlow`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 76 axiom reports. Its statements are in `theory/conjectures/` C-060.

**Note, 2026-11-12, thirteenth (agent-written; Claude Code session `e13cf057`, tracker #175).** One more module is outside the root, 54 in all: `StoresRoundTheAxis`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 77 axiom reports. Its statements are in `theory/conjectures/` C-061.

**Note, 2026-11-12, fourteenth (agent-written; Claude Code session `e13cf057`, tracker #174).** One more module is outside the root, 55 in all: `ConeLitState`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 78 axiom reports. Its statements are in `theory/conjectures/` C-062.

**Note, 2026-11-12, fifteenth (agent-written; Claude Code session `e13cf057`, tracker #178).** One more module is outside the root, 56 in all: `WholeSystemExistence`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 79 axiom reports. Its statements are in `theory/conjectures/` C-063.

**Note, 2026-11-12, sixteenth (agent-written; Claude Code session `e13cf057`, tracker #177).** One more module is outside the root, 57 in all: `ShapeNearSwitch`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 80 axiom reports. Its statements are in `theory/conjectures/` C-064.

**Note, 2026-11-12, seventeenth (agent-written; Claude Code session `e13cf057`, tracker #179).** One more module is outside the root, 58 in all: `MemoryDivide`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 81 axiom reports. Its statements are in `theory/conjectures/` C-065.

**Note, 2026-11-12, eighteenth (agent-written; Claude Code session `e13cf057`, tracker #180).** One more module is outside the root, 59 in all: `ConeFlow`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 82 axiom reports. Its statements are in `theory/conjectures/` C-066.

**Note, 2026-11-12, nineteenth (agent-written; Claude Code session `e13cf057`, tracker #181).** One more module is outside the root, 60 in all: `AnyMedium`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 83 axiom reports. Its statements are in `theory/conjectures/` C-067.

**Note, 2026-11-12, twentieth (agent-written; Claude Code session `e13cf057`, tracker #183).** One more module is outside the root, 61 in all: `ConeFolds`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 84 axiom reports. Its statements are in `theory/conjectures/` C-068.

**Note, 2026-11-12, twenty-first (agent-written; Claude Code session `e13cf057`, tracker #185).** One more module is outside the root, 62 in all: `ReplyCount`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 85 axiom reports. Its statements are in `theory/conjectures/` C-070. (C-069 is reserved for the record under tracker #184, whose module is not yet registered.)

**Note, 2026-11-12, twenty-second (agent-written; Claude Code session `e13cf057`, tracker #184).** One more module is outside the root, 63 in all: `LandingKernel`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 86 axiom reports. Its statements are in `theory/conjectures/` C-069.

**Note, 2026-11-12, twenty-third (agent-written; Claude Code session `e13cf057`, tracker #187).** One more module is outside the root, 64 in all: `ProductReply`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 87 axiom reports. Its statements are in `theory/conjectures/` C-073. (C-071 and C-072 are reserved for records whose modules are not yet registered.)

**Note, 2026-11-12, twenty-fourth (agent-written; Claude Code session `e13cf057`, tracker #186).** One more module is outside the root, 65 in all: `RectangleSplit`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 88 axiom reports. Its statements are in `theory/conjectures/` C-071.

**Note, 2026-11-12, twenty-fifth (agent-written; Claude Code session `e13cf057`, tracker #189).** One more module is outside the root, 66 in all: `KeepsTime`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 89 axiom reports. Its statements are in `theory/conjectures/` C-075. (C-072 and C-074 are reserved.)

**Note, 2026-11-12, twenty-sixth (agent-written; Claude Code session `e13cf057`, tracker #190).** One more module is outside the root, 67 in all: `OutAndBack`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 90 axiom reports. Its statements are in `theory/conjectures/` C-074. (C-072 is reserved.)

**Note, 2026-11-12, twenty-seventh (agent-written; Claude Code session `e13cf057`, tracker #188).** One more module is outside the root, 68 in all: `TheWall`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 91 axiom reports. Its statements are in `theory/conjectures/` C-072. With it the sequence C-068 to C-075 proposed under tracker #182 is complete.

**Note, 2026-11-13, twenty-eighth (agent-written; Claude Code session `e13cf057`, tracker #200).** One more module is outside the root, 69 in all: `StoreRestRise`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` now runs 92 axiom reports. Its statements are in `theory/conjectures/` C-076.

**Note, 2026-11-12, twenty-ninth (agent-written; alpha-trion for the Claude Code session `58aa4fb9`, tracker #196).** One more module is outside the root, 70 in all: `MarginFacts`, an ADDED candidate encoding that adopts nothing, moved from the run folder `records/runs/20261112-margin-bridge/lean/` with no statement or proof changed; the opposing cast as an added loss rate is an agent construction. `reproduce.sh` gains one build step and one axiom report (94 lines beginning `lake env lean check/`, counted that way). It has no conjecture record; its statements are in `records/runs/20261112-margin-bridge/lean/lean-RESULTS.md`.

**Note, 2026-11-13, thirtieth (agent-written; Claude Code session `e13cf057`, tracker #202).** One more module is outside the root, 71 in all: `ArrivalShare`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` gains one build step and one axiom report (95 lines beginning `lake env lean check/`, counted as in the note before). Its statements are in `theory/conjectures/` C-077.

**Note, 2026-11-13, thirty-first (agent-written; head session `b7231f99`, alpha-trion for the Lean, tracker #208).** One more module is outside the root, 72 in all: `LitPatchRests`, an ADDED candidate encoding that adopts nothing; `reproduce.sh` gains one build step and one axiom report (96 lines beginning `lake env lean check/`, counted as in the note before). Its statements are in `theory/conjectures/` C-078 (opened on Will's word, tracker #209); they are item N2 of the second exploration's hand-off (on branch `claude/thought-experiments-2-93752d` at `da7178eb`, not on `main`), as assessed for tracker #206 (without N2's claim of two levels), and its results are in `records/runs/20261113-lit-patch-rests/RESULTS.md`.

**Note, 2026-11-13, thirty-second (agent-written; head session `b7231f99`, tracker #203, #210).** Five more modules are outside the root, 77 in all: `HiddenInformation`, `ConeStateSpace`, `ConeMirror`, `ArrowRate` and `FoldCondition`, ADDED candidate encodings that adopt nothing, from the worker session of tracker #203 (commit `c9de341e`, merged at `e4803873`); `reproduce.sh` gains five build steps and five axiom reports (101 lines beginning `lake env lean check/`, counted as in the note before). They have no candidate records; their statements are in `records/runs/20261113-cone-state-space/RESULTS.md` and `HANDOFF.md`, and the encoding constraint drawn from two of them is a dated note in `theory/conjectures/` C-072. *Note 2026-11-13 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #213, review finding 6):* candidate records since TC-043 (tracker #213): C-081 HiddenInformation, C-082 ConeStateSpace, C-083 ConeMirror, C-084 ArrowRate, C-085 FoldCondition; "They have no candidate records" above was true when written.

*History:* **Note, 2026-11-13, thirty-third (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P4).** Two new modules, both in the build root: `Trunk` (the cone with Will's four choices, W-097 and W-098, and the shared-out reply; candidate record C-080) and `ReplyConservation` (which reply conserves what the cone reflects; workstream R; candidate record C-079), ADDED candidate encodings that adopt nothing. `Obelisk.lean` imports `Trunk` and every module it uses, so 26 modules that were outside the root are now in it and off `OUT_OF_ROOT_MODULES` in `.github/scripts/check_proofs.py`: `AnyMedium`, `ArrivalProfile`, `BalancedOrDriven`, `CastGeometry`, `CheckLoopSwitch`, `ConeLitState`, `ConeSwitch`, `ConeWithStores`, `CoupledMemory`, `DriftDiffusion`, `DriftDiffusionConvergence`, `Expressionspace`, `InteriorStore`, `MediumWalk`, `MoveKinds`, `RecordSharpenings`, `ReplyCount`, `RightAngleLaw`, `RoundTheAxis`, `SurfaceBook`, `SurfaceLoop`, `WedgeLorentz`, `WholeSystem`, `WholeSystemExistence`, `WholeSystemFlow`, `WholeSystemRuns`. The root now imports 55 modules and 51 stay outside it. Every axiom report is kept: the moved modules keep their reports, their per-module steps and full coverage (through `AXIOM_REPORT_MODULES`); `reproduce.sh` gains two build steps and two axiom reports (103 lines beginning `lake env lean check/`, counted as in the note before). Being in the root means a module is compiled by `lake build`; it adopts nothing. The move is the head's reading, not Will's recorded word: his condoned plan (another assistant's text, ledger `dec-20261113-trunk-choices-gemini-text-condoned`) asked for one core module in the core build, but the session's objections listed only four theory choices as his word, and that list is what he accepted (`dec-20261113-accept-objections`); the move is put to him with the merge question (tracker #211); it is not a theory choice. The module headers that said a moved module is outside the build root were updated on 2026-11-13 (workstream P5); the claim-map notes carry the current state. (Corrected 2026-11-13 by P5 after review R1, `records/runs/20261113-trunk/review.md`, findings 259 and 264.)

**Note, 2026-11-13, thirty-fourth (agent-written; alpha-trion for the head session `b7231f99`, tracker #212, #140).** One module leaves the build root: `ConeDynamics` (the candidate cone-dynamics law, in the root since `ce12dcf`). Will's pasted answer of 2026-11-13 (ledger `dec-20261113-answers-to-the-list-pasted`, a paste) accepts the head's pick on whether to leave it, move it out, or keep it in with a note: "move it out and mark it". It rests on ideas he has ruled out (`records/runs/20261111-seal/CONEDYNAMICS-REVIEW.md`: 17 of its 70 theorems and lemmas, 15 on moving cells against W-090, one on the angle test, W-091, one on the tent, W-085 and W-086); its header carries a dated note saying so. Nothing in the root imports it. It is on `OUT_OF_ROOT_MODULES` in `.github/scripts/check_proofs.py`; its axiom report (`check/ConeDynamicsAxioms.lean`, in `AXIOM_REPORT_MODULES`, full coverage) and its `reproduce.sh` step are kept, so the count of axiom reports is unchanged. The root now imports 54 modules and 52 stay outside it. `LevelMotionFacts`, outside the root, still imports it. This changes no statement, definition or proof ([TC-042](../changes/TC-042-answers-of-13-november.md)).

**Note, 2026-11-14, thirty-fifth (agent-written; alpha-trion for the head session `b7231f99`, tracker #221).** One more module is outside the root, 53 in all: `ShadowKernel`, an ADDED candidate encoding that adopts nothing. Its two theorems are the scratch file of the Claude Code session `22fdf85b` of 2026-11-14, filed under tracker #217 at `records/runs/20261114-foundations-onslaught/ShadowKernel.lean`, moved with only the namespace and the docstring new (no statement or proof changed). `reproduce.sh` gains one build step and one axiom report (104 lines beginning `lake env lean check/`, counted as in the note before). Its statements are in `theory/conjectures/` C-086; the build is recorded in `records/runs/20261114-baseline-records/RESULTS.md`.

## 2. Theorems proved

| ID | Lean name | Plain |
|---|---|---|
| T1 | `WindowData.exactly_one` | Every well-formed window satisfies exactly one of S42's four clauses. |
| — | `outcome_absent_iff`, `outcome_inoperative_iff`, `outcome_unsigned_iff`, `outcome_reading_iff` | The State Law's output matches S42's wording clause by clause. |
| T2 | `number_isSome_iff` | Only a reading has a number. |
| T3, T4 | `reading_props_wf` | V = L2·L3 ∈ [−1,1]; L2 > 0; V = 0 ⇔ L3 = 0; V has L3's sign. |
| T5 | `L3_eq_zero_iff` | L3 = 0 exactly at zero net change. |
| T6 | `L3_pos_iff` | L3 > 0 exactly when the gap shrank. |
| T7 | `wellFormed_iff_agree` | With A fixed and L2 known: consistent ⇔ (L1 = 1 ⇔ L2 > 0). |
| — | `off_iff_all_off` | With windows cut at L1 changes, "L1 = 0 somewhere" = "L1 = 0 throughout". |
| T11 | `L3_of_accurate` | Accurate records give the normalized true change. |
| A1 | `Spaces.space_injective` | If A changes, the space changes. Proved, not assumed. |
| S24 | `Configurations.stateless_of_unexpressed` | Unexpressed content has no state. (Inapplicable to cells after TC-020, W-019; D13 open.) |
| G24 | `Placement.same_content_place_eq_iff` | Expressions of the same content differ only in departure. (A10 withdrawn by TC-020; inapplicable to cells.) |
| T12 | `CompatFn.more_compatible` | Less departure means more compatibility. |
| G24 | `applicable_of_height` | Every ray in A's space is placeable, so compatibility inside it is a matter of degree. (No referent for cells after TC-020; the cell domain is height < 1.) |
| T13 | `input_at_every_height` | The input direction occurs at every height (S40). |
| item 3 | `Place.not_apex` | No expression sits at A, the apex. |
| T10 | `volume_cone`, `volume_cylinder`, `volume_room` | The cone is π/3, the cylinder π, and the room for gap 2π/3. History: the cylinder is no longer part of the model (W-092, "No cylinder. No need for it"); T10 stays an approved row of RULES.md with its cylinder clauses marked history, and these two volumes stand as mathematics. |
| T9 | `StateSpace.residualVolume_eq` | Residual volume = vol(state space) − vol(cone) = vol(residual space) ≥ 0. |
| G11 | `residualVolume_le_room`, `cylinderNorm_props`, `change_within_room` | History: Will's cylinder candidate meets the normalization rules on every change inside the cylinder, and only there. *Note 2026-11-11 (TC-037, W-092):* the cylinder is not part of the model; the theorems stand as mathematics (note by the Claude Code session `62d1a55c`, agent-written). With no cylinder, `cylinderNorm` is not a candidate normalization; no formula is selected (TC-045). |
| T14 | `model_reading`, `model_absent`, `model_inoperative`, `model_unsigned`, `model_incompatible` | The theory has a model, with every verdict and a flagged incompatible window. |
| T15 | `apex_right_angle`, `slant_sqrt_two` | The apex angle is 90°; the slant is √2. |
| T16 | `window_cover` | Every moment with an earlier moment ends a window on which L1 is constant, given finitely many differing moments in between (G28's stated condition). |

## 3. Encoding choices (ADDED; they add no theory)

1. "Missing" is `Option.none`, never 0. This encodes §3 and S28.
2. The rules are carried as **fields of structures**, e.g. `WindowData.cut`, `StateSpace.cone_subset`, `Placement.on_ray`, rather than as global axioms. Any use of the theory must supply them. (`Placement.on_ray` encodes A10, withdrawn by TC-020 on 2026-10-22; the cell structure `Cells` carries `outside` and `height_lt_one` instead, and no ray field.)
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` encodes W-054 as it was put to him ("moves cells"; the `cluster` field is gone; TC-044 rewords the approved sentence under W-105 to "drives what is expressed across cells"). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`. The carrier refresh is TC-045.*
3. The ambient space is `EuclideanSpace ℝ (Fin 2) × ℝ`: the horizontal plane times height.
4. Places are in cylindrical coordinates: height, direction (an angle) and distance from the axis.
5. Expressions sit on or beyond the reference surface, never at the apex (`Place.Outside`). Will approved this in review item 3. An expression sits at a cell (W-093), so this is where cells are; "A cell is located at a point outside the cone" (approved §2).
6. `H1` is encoded as "the gap is never zero". This reads "asymptotic limit" as never reached; the approach itself is not a constraint.
7. `Applicable` is read as "placeable at some point on the ray in A's space".
8. Lean's standard classical logic.

## 4. Not yet in Lean

| Item | Why | Next step |
|---|---|---|
| "The apex is A" as a proposition | The geometry has no value of the axiom type in it. The identification is documented, with the ontology edge `denotes`. | Optional: a map from each space's apex to its A. |
| Stigmergy; internal motion | They cannot be stated until work and motion have a form (S34, S41). | Wait for Will. |
| Section 5 laws | None are given (S30). | — |

### Draft modules outside the preserved project: `formalization/draft/`

Five drafts sit outside `theory/proofs/lean/`, whose preserved sources have their own
file inventory. StateKernel and StateProbability address TC-016/TC-018; Controller, L2
and Nested are separate candidate constructions. None imports another draft: a shared
namespace or successful individual elaboration is not a composed bridge. No draft
changes the approved encoding or historical manifest. Compile from `theory/proofs/lean/`:

```bash
PATH="$HOME/.elan/bin:$PATH" lake env lean ../../formalization/draft/StateKernel.lean
PATH="$HOME/.elan/bin:$PATH" lake env lean ../../formalization/draft/StateProbability.lean
PATH="$HOME/.elan/bin:$PATH" lake env lean ../../formalization/draft/Controller.lean
PATH="$HOME/.elan/bin:$PATH" lake env lean ../../formalization/draft/L2.lean
PATH="$HOME/.elan/bin:$PATH" lake env lean ../../formalization/draft/Nested.lean
```

**`StateKernel.lean` — relational scaffold (nine theorems).** `StateView` projects `config` and
`trace` from an **abstract** state type, so the pair is named rather than exhaustive. It proves
non-determination of the state by configuration; `gap` as a function of configuration; the
window's raw change with the project's start-minus-end convention and L3 through the project's
existing `Normalization`, with the range check (`[−1, 1]`) and the sign check that a shrinking gap
reads positive; endpoint invariance of a reading; that the trace can reach a different successor
**configuration** (non-vacuity and both non-empty successor sets are part of the statement); and
that equal endpoint gaps with different records give the **same L3 and different State Law
verdicts**, so endpoint invariance is not equality of the whole reading.

Axiom footprint: two theorems depend on no axioms, seven on `propext`, `Classical.choice` and
`Quot.sound`.

**`StateProbability.lean` — probability bridge, sixty-one declarations (thirty-five theorems).** A measurable
`MeasurableView` over an abstract state type; a genuine `Kernel St St` with `[IsMarkovKernel κ]`;
`MarkovProperty κ P`, the process-level condition quantified over every history length;
`process_law_kernel_mismatch`, an explicit counterexample showing that a Markov kernel plus an
arbitrary law does **not** give the property (the constant-`true` path against the flipping
kernel); `SufficientProcess`, in which the property is a **field**, with the initial law derived as
the time-`0` marginal rather than carried as a second field; `state_law_L3_eq`, which reads L3
through `WindowData.L3` and `WindowData.rawChange` instead of a second function; and process
examples with specified initial laws:

- `markovProperty_dirac_of_deterministic` — the Dirac law of an iterated path is Markov with the
  deterministic kernel, for any finite state space.
- `full_state_markov` and `projected_markov` — on a three-state chain, the full-state process is
  Markov and, under the lumpable projection merging `{0,1}`, so is the observed configuration
  process with the induced kernel. Preservation is a theorem about the two process laws.
- `loss_same_present` — both histories end at the same present configuration.
- `loss_observed_histories` — on a four-state cycle with uniform initial law and projection
  merging `{0,1}` and `{2,3}`, two observed histories `(0,0)` and `(1,0)` of the same length both
  end at configuration `0`, both have probability `1/4`, and their conditional next laws differ:
  probability `1` versus `0` of configuration `1`. Equal present configuration, different next
  law, so the observed process is not Markov under that initial law.
- `Tables.loss_table` and `Tables.lumpable` record the one-step tables. Non-lumpability is
  **not** by itself a proof of loss: whether loss occurs is decided at the path-law level by the
  initial law.

**The four-state connections now proved.** The example is closed by four results, each stated as
a theorem rather than described:

- `hiddenPathLaw_marginal`, with the instances `IsProbabilityMeasure uniformInitial`,
  `IsProbabilityMeasure hiddenPathLaw` and `IsProbabilityMeasure observedPathLaw`: the hidden law
  and the observed law are probability measures, and the time-`0` marginal of the hidden law is the
  stated uniform initial law.
- `hiddenPathLaw_markov`: the hidden path law satisfies `MarkovProperty` with the deterministic
  four-cycle kernel. Proved by distributing the mixture (the measure-algebra lemmas `map_finset_sum`,
  `bind_finset_sum`, `join_add`, `bind_add`) and using the single-path result componentwise.
- `observedPathLaw_eq_map`: the observed law equals the pushforward of the hidden law under the
  configuration projection.
- `no_configuration_kernel_is_markov`: no configuration kernel at all is Markov for the observed
  law. The proof evaluates the Markov identity at time `1` on two (history, next) events, uses the
  existing probabilities `1/4` and `0`, and derives `1/4 = 0`, so the negative quantifies over every
  configuration kernel rather than over an assumed conditional law.

**Proved versus explanatory.** The theorems above are the proved content. Statements of the form
"the observed process is not Markov" are explained by `no_configuration_kernel_is_markov`; they are
not separate claims, and the result is about this initial law and this four-cycle, not about
configurations in general. The one-step tables `Tables.loss_table` and `Tables.lumpable` remain
computations about tables, not about process laws.

Axiom footprint: of thirty-two theorems checked with `#print axioms`, one depends on no axioms, four
on `propext` only (the computation checks), twenty-seven on `propext`, `Classical.choice` and
`Quot.sound`. No `sorry`, no `axiom`.

Scope: discrete time `ℕ`, one time-homogeneous kernel at every step, finite state spaces in the
examples. That is the draft's specialization, not a consequence of predictive sufficiency in the
general theory; no continuous-time or time-inhomogeneous claim is made.

**`Controller.lean` — the control vocabulary as a factorization (five theorems).** A controller is
not a new primitive: `Controller` bundles a measurable sensor `sense : Plant → Obs`, a measurable
`act : Obs → Param`, an effector family `effector : Param → Kernel Plant Plant`, a configuration
projection, a set point, a deviation, the closed loop, and the factorization
`controlled s = effector (act (sense s)) s`. `Regulating` is a one-step Lyapunov condition on the
chosen loop. Proved: the control parameter depends on the observation alone; with the explicit
state-independent-effector hypothesis, indistinguishable observations give equal next-state measures,
and unequal next-state measures therefore require different observations. A two-state toy loop
regulates. This is not a general integral/adaptive-control separation or multi-step regulation theorem.
The Controller structure does not supply `IsMarkovKernel`, a probability path law or the bridge to
`SufficientProcess`. Its `distance` is not identified with exterior gap. Elaborates with
`lake env lean ../../formalization/draft/Controller.lean`; its earlier audit reports standard axioms only.

**`L2.lean` — candidate finite-unit/region architecture, not the scalar L2.**
The filename and `L2Draft` namespace are historical identifiers. This draft supplies finite units,
dependent local state types, boundaries, couplings, a laminar region family, reference discrepancies,
tolerances and a product with an arbitrary world coordinate. Those are application choices, not ruled
L2 primitives or an exhaustive full-state ontology. Totality and admissible iteration rely on a
supplied invariant. The range proofs concern normalized unit/region diagnostics, not `WindowData.L3`
or a State Law verdict. Target discrepancy is not proved equal to radial departure from A's cone;
no `Place` bridge or below-top height domain is supplied by reusing `d / (1 - h)`.

**`Nested.lean` — a conditional aggregation schema and finite weighted-sum inequalities.**
The schema assumes an order/modulus-compatible aggregate and a tolerance condition. The concrete
`wsum_small_gain` theorem assumes nonnegative weights with total at most 1, a nonnegative common
tolerance T, and every child departure at most T. It concludes the weighted sum is at most T.
The gain-two and expansive-aggregate examples refute dropping the corresponding bound. They do not
prove a general necessity theorem for arbitrary dynamics. This module imports Mathlib alone; it is
not connected to L2, Controller, the cone or the probability draft. It proves neither network ISS,
nested recovery over time, nor agency. The literature map's ISS and viability results are possible
antecedents for future bridges, not theorems already implemented or originality established here.

**Limits across the drafts.** StateKernel is relational, not probabilistic. StateProbability supplies
process-level examples and a sufficiency condition, not empirical sufficiency. Controller supplies
no general control law or target generator. L2/Nested introduce candidate state/aggregation data,
not the supplied scalar L2 or its measurement. None selects trace contents, charge, a universal
drawing/normalization rule or a target-adaptation law. Generator.lean and Axes.lean were proposed in
dialogue but are not delivered modules. The unbuilt bridges remain explicit in the
[reconciliation](../RECONCILIATION-20261020.md); this correction adds no new mathematics.

## 5. Older Lean files

Nothing was imported, and the older files were not modified. The cone geometry was rebuilt rather than copied. It uses `volume_closedBall_fin_two` from Mathlib, where the older proofs used homothety. The audit is in INVENTORY.md §4.

## 6. A note on the first moment

In any history with a first moment, that moment lies in no window, because W = (t′, t] excludes its start. This is consistent with "a reading requires time" (S28 item 2).

## 7. The interior module

`Obelisk/Interior.lean` (G32, G33; 2026-10-12) and the later modules built on its interior share are in the history group of [../proofs/lean/ROOTS.json](../proofs/lean/ROOTS.json), in part: the approved text says "the angle test from A has no meaning. it does not belong in the theory." (W-091), except for the one self-duality condition among its proved results (W-103, proved result 5). What stands in each module, and by what record, is named there (`stands`); Interior's `Plane`, `dirVec` and `toPoint` are untouched by the rulings. Quantities taken along lines from A stay as quantities only (ledger `dec-20261110-measures-from-a-kept-no-meaning`). The section as it stood, with its build and axiom counts of 2026-10-12, is kept word for word in [../history/LEAN-sections-7-8-20261114.md](../history/LEAN-sections-7-8-20261114.md). RULES.md's section E (T18 to T32) is being moved to theory/history/RULES-section-E-archived-20261114.md by tracker #224, which is not yet on main.

## 8. The cell module

`Obelisk/Cells.lean` (TC-020; 2026-10-22) is in the history group, in part. The approved text has a cell as one fixed spot: "A cell is located at a point outside the cone with coordinates on the three axes, the same point at every moment at which it is present." The `Cells` structure gives a `Place` per label and moment; that admits, and does not require, a place that changes (gap (1) of the reading note at the top). Its departure facts stand (`departure_nonneg`; ROOTS.json `stands`), and tilt from A is a quantity only. Its witnesses, its interior-share restatements and its drawing results belong to pictures W-090, W-091 and W-085 to W-087 ended. The section as it stood is kept word for word in [../history/LEAN-sections-7-8-20261114.md](../history/LEAN-sections-7-8-20261114.md).
