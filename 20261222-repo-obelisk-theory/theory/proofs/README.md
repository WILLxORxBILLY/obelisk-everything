# Proofs

Original explanatory prose in this file is licensed under [CC BY 4.0](../../LICENSES/CC-BY-4.0.txt). Preserved Lean bytes are not relicensed by this page. See [provenance](PROVENANCE.md).

## Purpose

The theory states the model and its claims. This folder holds the evidence
that mathematical conclusions follow from their stated assumptions.

## Content responsibilities

1. **Proof sources:** actual derivations, including machine-checked proofs where available.
2. **Claim-to-proof map:** each result's proof, assumptions, and limits.
3. **Reproduction instructions:** the specified tools, dependencies, and commands.
4. **Verification procedure:** executable checks that report success, failure, and unfinished proofs.

Proof verification is separate from application execution. Checking proofs
may require a development toolchain. Normal application runs do not require
those tools. Runtime input validation remains necessary: a proof does not
establish that supplied data satisfies its assumptions.

## The four roots (tracker #222, 2026-11-14)

The Lean project has four root files, one per group, and every module under `lean/Obelisk/` is listed in exactly one of them. Which module is in which group is written once, in [lean/ROOTS.json](lean/ROOTS.json), with the ruling, change record or review that puts it there; [records/runs/20261114-lean-roots/classification.md](../../records/runs/20261114-lean-roots/classification.md) is the same table for reading. The four root files and `reproduce.sh` are generated from `ROOTS.json` by `.github/scripts/lean_roots.py`, and `python3 .github/scripts/check_proofs.py` regenerates them and fails if any byte differs, or if a module is in no group or in two. `lean/lakefile.toml` is a preserved, hash-pinned upstream file and stays as it was: it declares the one library `Obelisk`, the default target, so the other three roots are not Lake targets; `reproduce.sh` builds their modules with `lake build Obelisk.<M> ...` and checks each root file with `lake env lean`.

| Root file | Group | Modules | Why a module is listed there |
|---|---|---|---|
| `lean/Obelisk.lean` (the default build, `lake build`) | core | 10 | An approved claim of the claim map, or one of the six proved results of the approved text (W-103), cites a result stated in it: Core, StateLaw, Geometry, Residual, Model, Coverage (approved claims), and ConeMirror, FoldCondition, ConeStateSpace, ArrowRate (the own modules of records C-083, C-085, C-082, C-084, which proved results 4 to 6 cite). |
| `lean/ObeliskInstrument.lean` (checked with `lake env lean ObeliskInstrument.lean`) | instrument | 9 | The whole lean list of record C-080, the trunk chain: in the approved text's words, "Items 1 to 3 are results about one instrument". |
| `lean/ObeliskCandidates.lean` (checked with `lake env lean ObeliskCandidates.lean`) | candidate | 54 | Encodings of candidate records, and the seven modules the record does not settle (CandidateLawFacts, ConeField, DepartureMeasures, FixedCells, HiddenInformation, PersuasionCoupling, SignalNoise). |
| `lean/ObeliskHistory.lean` (checked with `lake env lean ObeliskHistory.lean`) | history | 34 | The module carries a picture a ruling has ended, wholly or in part (the angle test from A and the interior built on it, W-091; cells that move, W-090; the cylinder as a rule, W-092; drawn regions and the tent, W-085 to W-087; the cone-dynamics law moved out on 2026-11-13). Kept compiling as mathematics. |

**Listing means compiled and axiom-checked, and nothing more.** No root adopts, ratifies, approves or retires anything, and a module's group is the record's, not a reading of the mathematics. In particular, what the core group does not mean:

- It is not everything the approved text's results use. Results 4 to 6 use declarations of eight candidate modules (CastGeometry, ConeFolds, ConeSwitch, DriftDiffusion, LandingKernel, RectangleSplit, RightAngleLaw, TheWall). Results 1 to 3 are in the instrument root, whose modules use eleven candidate modules besides (AnyMedium, ArrivalProfile, ConeLitState, ConeSwitch, ConeWithStores, DriftDiffusion, InteriorStore, RecordSharpenings, StoresRoundTheAxis, SurfaceBook, SurfaceLoop). The approved text's "hidden information" is record C-081's (HiddenInformation, a candidate).
- Some of what is listed is history as mathematics. In Geometry: `cylinder`, `volume_cylinder` and `volume_room` (no cylinder, W-092); `Placement`, by content and expression, and `Placement.OlderEncodingFixedRay` (content and expression are no longer units, W-018; there is no content, W-105; the fixed ray was withdrawn, W-017, W-024, W-025, W-090). In Residual: `residualVolume_le_room`, `cylinderNorm`, `cylinderNorm_props` and `change_within_room` (the cylinder of W-088, replaced by W-092).
- ConeMirror, FoldCondition, ConeStateSpace and ArrowRate are candidate encodings that adopt nothing, by their own headers, and stay so; the approved text reports their results under the encodings stated with them, which are agents' (W-103).

**The two groups drawn from records follow different rules, on purpose.** The instrument group takes C-080's whole lean list, other records' own modules on it included (WholeSystem is C-052's, RoundTheAxis C-059's). The core group takes only each cited record's own module and leaves the rest of that record's lean list where it is (C-083's list also names CastGeometry, RightAngleLaw, ConeSwitch, ConeFolds and TheWall, all candidates).

**History in part.** Nineteen of the 34 history modules carry an ended picture only in part: a record names declarations of them that rest on none of the rulings they are filed under, and `ROOTS.json` gives, for each, what stands, the declarations and the record (`stands`, `stands_declarations`, `stands_record`). They are Aperture, Arrangement, Boundary, CellRules, Cells, CircleSegment, ConeDynamics, Consequences (E7a, and E7d, which is the fourth condition of the approved text's proved result 5, where W-103 sets W-091 aside), ContentLink, DiminishingReturns, FactSaturation, InsideToOutside, Interior, Lipschitz, MoveKinds, RelDeparture, VersionReadings2, WedgeLorentz and WeekFacts. The other fifteen are history wholly. A module stays in one root: the part that stands is named, not moved.

**What `lake build` compiles.** Lean compiles whatever a listed module imports, so `lake build` compiles 76 of the 107 modules: the 10 core modules import, through `TheWall` and `CastGeometry`, 4 instrument, 36 candidate and 26 history modules, `Interior` among them. Compiling an imported module does not list it. Importing is not using: a scan of the compiled declarations (`records/runs/20261114-lean-roots/usage.md`) finds that the core and instrument modules use no declaration of any history module. The scan sees term-level use only (types and proof terms of definitions, theorems and opaques); notation, macros, tactics and attributes declared in another module are not seen. `check_proofs.py` requires `Interior` to stay in the default build's import closure, because the preserved, hash-pinned report `check/InteriorAxioms.lean` imports `Obelisk` as a whole and prints Interior's declarations; a later change that frees the default build of every history module would have to deal with that report first.

**Ten direct imports cross into the history group**, each reusing mathematics and not the picture, all from candidate modules: CastGeometry imports WedgeLorentz; CheckWavesInsideCone imports MoveKinds; DepartureMeasures and RightAngleLaw import Expressionspace; FixedCells imports ContentLink, FactSaturation and InsideInfluence; PersuasionCoupling and SignalNoise import CylinderModel; StaleFactspace imports Cells. Every crossing import is listed in `records/runs/20261114-lean-roots/cross-imports.md`.

**Module headers of earlier dates.** What a module header says about "the build root" (for example "Outside the build root" in ConeMirror, ConeStateSpace, FoldCondition and ArrowRate, or "Brought into the build root" in Trunk) is of its date; `ROOTS.json` governs which root lists a module. The modules are not edited. The dated notes that stood at the top of `Obelisk.lean` until 2026-11-14 are kept word for word in [lean/history/ROOT-NOTES.md](lean/history/ROOT-NOTES.md).

## Current state

The Lean development preserved from canonicle revision `00505c3d3eaceb86e4525227fe8a02deb3d82b35` is in [lean](lean/). Its claim map is [CLAIM-MAP.md](CLAIM-MAP.md). Reproduction is [REPRODUCTION.md](REPRODUCTION.md). The user-facing note is [../PROOFS.md](../PROOFS.md).

The adopted interior core, the State Law's well-formed-window restriction, the conditional hull and shadow links, and the full-cone versus bounded-solid distinction are the statements named in the claim map. The consequences file `lean/Obelisk/Consequences.lean` holds E7a, E7c and E7d under Will's ruling W-012 on C-008; it is added after preservation and is listed in `claim-map.json` under `added_files`. E7b and E7e stay open. H1 stays a hypothesis. The single-expression circle-segment formula is proved in the added `lean/Obelisk/CircleSegment.lean`, with its assumptions and axiom report in the claim map. The cylinder normalization is a candidate, not a selected rule.

The later registered extensions add the sharp singleton Lipschitz bound, general-height
relative-departure reduction, arrangement and marginal bounds, singleton recovery, and
separate top-height/infinite-relative-departure boundary results. Aperture's rescaling
statements are only an image equality and a formula identity. Each has its own assumptions
and audit in [CLAIM-MAP.md](CLAIM-MAP.md); registration does not adopt the extensions into
the general theory. The separate [drafts](../formalization/LEAN.md) are not a composed
state/control theory. See the [connected reconciliation](../RECONCILIATION-20261020.md).

*Note, 2026-11-14 (agent-written, tracker #222):* the two paragraphs above are of October. The interior core, the circle-segment formula and the later extensions named there rest on the angle test from A, which left the theory (W-091, TC-036); their modules are in the history group (see "The four roots" above). The paragraphs are left as written.

A passing Lean build is not empirical validity and not whole-theory ratification. Application runs still do not need the proof toolchain. See [architecture](../../design/ARCHITECTURE.md).
