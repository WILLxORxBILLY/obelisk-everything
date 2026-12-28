# SPDX-License-Identifier: MIT
"""Classification of the 107 Lean modules into the four groups of tracker #222, with evidence.

Agent-written 2026-11-14 (alpha-trion for the head session b7231f99). The group of each module is
given by hand below, one line of evidence per module, citing the ruling, change record, carrier or
review that settles it; this script only checks the table against the sources and writes the
classification files. It checks: every module under Obelisk/ is in exactly one group; for each
module cited for a phrase in its own header (the dated notes the rulings left in the Lean), the
phrase is there; and it computes every import that crosses groups.

Writes, next to itself: classification.md (the table with evidence), cross-imports.md, and
ROOTS.json, the machine-readable file that is copied to theory/proofs/lean/ROOTS.json.
Run from the repository root:  python3 records/runs/20261114-lean-roots/audit/classify.py
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
HERE = Path(__file__).resolve().parent
LEAN = ROOT / "theory" / "proofs" / "lean"
sys.path.insert(0, str(HERE))

# Phrases the rulings' dated notes left in module headers (searched with whitespace collapsed).
ANGLE = "The results in this file stand as mathematics and as history, not as theory"
MOVE = "So these results describe cells that move, a basis W-090 withdrew"
ADDED = "adopts nothing"

# Short names for the records cited below.
CP = "theory/CURRENT-POSITION.md (main 5b0c7141)"
PR = f"{CP}, 'Proved results under stated encodings' (W-103)"
DS = "records/runs/20261110-angle-test-out/DOWNSTREAM.md §2"
MG3 = "records/runs/20261110-inventory/MERGED.md §3 (proved and still standing)"
MG4 = "records/runs/20261110-inventory/MERGED.md §4 (proved only on a basis since thrown out)"
RBA = "check/RuledOutBasesAudit.lean allowedModules ('untouched by the rulings')"
T36 = "TC-036 (W-091, the angle test from A out)"
T32 = "TC-032 (W-085 to W-087, drawings and the tent archived)"
T37 = "TC-037 (W-092, no cylinder) 'Downstream'"
L45 = "theory/formalization/LEAN.md (TC-045 reading note)"

# group -> module -> (evidence, phrase the module's own header must contain or None)
GROUPS: dict[str, dict[str, tuple[str, str | None]]] = {
    "core": {
        "Core": (f"Approved claims rest on it: claim-map 'reference-geometry' (CL-092, CL-103, CL-104, CL-111 approved) and 'h1' (CL-028, CL-144 approved). {DS}: no angle test, does not import Interior; {MG4}: 'Untouched'; {RBA}.", None),
        "StateLaw": (f"The State Law of the approved text; claim-map 'state-law-domain' (CL-116, CL-122 approved), 'state-law-reading' (CL-128 to CL-131 approved), 'normalization' (CL-102, CL-132, CL-133 approved). {DS}: no angle test; {MG4}: 'Untouched'; {RBA}. What L3 reads beside the definition is open ({L45}, gap 4).", None),
        "Geometry": (f"Approved claims rest on it: 'reference-geometry', 'normalization', 'full-cone-versus-bounded-solid' (CL-149 approved). {DS}: no angle test; {MG4}: 'Untouched'; {RBA}. Its content rays and cylinder are mathematics only ({L45}; W-105, W-092).", None),
        "Residual": (f"Approved claims rest on it: 'reference-geometry', 'state-space-expressions' (CL-096, CL-097 approved). {DS}: no angle test; {MG4}: 'Untouched'; {RBA}. Its cylinder normalisation is history (W-092, {L45}).", None),
        "Model": (f"Approved claim 'model-nonvacuity' (CL-141 approved) and 'normalization' rest on it. {DS}: no angle test; {MG4}: 'Untouched'; {RBA}.", None),
        "Coverage": (f"Approved claim 'reference-geometry' (T16, cut windows) rests on it. {DS}: no angle test; {MG4}: 'Untouched'; {RBA}.", None),
        "ConeMirror": (f"{PR} item 4 'The mirror' cites record C-083, whose own module it is.", None),
        "FoldCondition": (f"{PR} item 5 'Four 45° conditions in one metric' cites record C-085, whose own module it is. The fourth condition uses the pairing from A; W-103 sets W-091 aside for that one point only.", None),
        "ConeStateSpace": (f"{PR} item 5 cites record C-082 (with C-085), whose own module it is.", None),
        "ArrowRate": (f"{PR} item 6 'In one flat slice, hidden information does not rise' cites record C-084, whose own module it is.", None),
    },
    "instrument": {
        "Trunk": (f"{PR}: 'Items 1 to 3 are results about one instrument' (record C-080); C-080's own module.", None),
        "ReplyConservation": (f"{PR}: the reply of items 1 to 3 is record C-079's; C-079's own module; on C-080's lean list (the trunk chain).", None),
        "WholeSystemExistence": ("On C-080's lean list (the trunk chain); C-063's own module.", None),
        "WholeSystemFlow": ("On C-080's lean list (the trunk chain); C-060's own module.", None),
        "WholeSystemRuns": ("On C-080's lean list (the trunk chain); C-056's own module.", None),
        "WholeSystem": ("On C-080's lean list (the trunk chain); C-052's own module.", None),
        "RoundTheAxis": ("On C-080's lean list (the trunk chain); C-059's own module.", None),
        "ReplyCount": ("On C-080's lean list (the trunk chain); C-070's own module.", None),
        "CoupledMemory": ("On C-080's lean list (the trunk chain); C-049's own module.", None),
    },
    "history": {
        "Interior": (f"{T36}: the interior accounted from outside is archived; {L45} row 'Archived 2026-11-10'; its CLAIMS rows (interior-core, CL-157 to CL-164) carry 'carrier archived in place by TC-036'. Header: TC-036 note.", ANGLE),
        "Consequences": (f"{T36}; {DS}: E7d states the angle test; {MG4} lists it; E7c's room is the cylinder's (W-092). In part: W-103 (proved result 5, fourth condition) sets W-091 aside for E7d's one point, and E7a rests on no ended picture. Header: TC-036 note.", ANGLE),
        "CircleSegment": (f"{T36}; {DS} 'mixed' (the interior share); {MG4} lists it. Header: TC-036 note.", ANGLE),
        "Lipschitz": (f"{T36}; {DS} 'mixed' (F is iotaE); {MG4} lists it. Header: TC-036 note.", ANGLE),
        "Aperture": (f"{T36}; {DS} 'states it'; {MG4} lists it ('its lemma is plain mathematics'). Header: TC-036 note.", ANGLE),
        "RelDeparture": (f"{T36}; {DS} 'states it'; {MG4} lists it. Header: TC-036 note.", ANGLE),
        "RelDepartureRecovery": (f"{T36}; {DS} 'all 4'; {MG4} lists it. Header: TC-036 note.", ANGLE),
        "FiniteSandwich": (f"{T36}; {DS} 'all 3'; {MG4} lists it. Header: TC-036 note.", ANGLE),
        "Arrangement": (f"{T36}; {DS} 20 of 28; {MG4} lists it. Header: TC-036 note.", ANGLE),
        "DiminishingReturns": (f"{T36}; {DS} 29 of 31; {MG4} lists it. Header: TC-036 note.", ANGLE),
        "Boundary": (f"{T36}; {DS} 'mixed'; {MG4} lists it. Header: TC-036 note.", ANGLE),
        "Cells": (f"{T36}; {DS} 32 of 93; {MG4} lists it; {L45} gap 1: `Cells` admits a cell whose place changes (against W-090). Header: TC-036 note.", ANGLE),
        "CellRules": (f"{T36} and {T32} (through the sector drawing `Sec`); {MG4} lists it. Header: TC-036 note.", ANGLE),
        "WeekFacts": (f"{T36} and {T32}; {MG4} lists it. Header: TC-036 note.", ANGLE),
        "NeverRaisesInstances": (f"{T32} (tent, sector and sweep drawings) and {T36}; {MG4} lists it. Header: TC-036 note.", ANGLE),
        "Heredity": (f"{T32} and {T36} (through `Sec`); {MG4} lists it. Header: TC-036 note.", ANGLE),
        "CellAdmissibility": (f"{T32} and {T36} (through `Sec`); {MG4} lists it. Header: TC-036 note.", ANGLE),
        "Wedges": (f"{T32}: wedges are built from drawn regions; {T36}; {MG4} ('The wedge results'). Header: TC-036 note.", ANGLE),
        "Attraction": (f"{T32} and {T36}; {MG4} lists it. Header: TC-036 note.", ANGLE),
        "ReachInSweep": (f"{T32} (the sweep drawing); {MG4} lists it. Header: TC-032 notes.", None),
        "ConeDynamics": ("Will's pasted answer of 2026-11-13, item 8 (ledger dec-20261113-answers-to-the-list-pasted), accepts 'move it out and mark it'; records/runs/20261111-seal/CONEDYNAMICS-REVIEW.md: it rests on ideas he has ruled out (15 results on moving cells, W-090). Header: TC-036 note.", ANGLE),
        "WedgeLorentz": (f"{T36}; {MG4}: Theorem C's 'downstream' is a drawing and what it excludes is cells on worldlines. Header: TC-036 note.", ANGLE),
        "LevelMotionFacts": (f"MERGED.md §1: 'The 2026-11-09 level motion (it takes a cell out of the space, `LevelMotionFacts`)' thrown out by W-090. Header: W-090 note.", MOVE),
        "MoveKinds": (f"W-090; {MG4} ('the five moves'). Header: W-090 note. Only its static predicate `IsCell` is allowed by check/RuledOutBasesAudit.lean.", MOVE),
        "SlideLaw": (f"W-090; {MG4} ('the slide law's per-cell results'). Header: W-090 note.", MOVE),
        "GatedSlide": (f"W-090; {MG4} ('the gated slide'). Header: W-090 note.", MOVE),
        "VersionCandidates": (f"W-090; {MG4} lists it. Header: W-090 note.", MOVE),
        "VersionReadings2": (f"W-090; {MG4} lists it; {MG3} (correction): its version-only result `split_never_merges` stands, its motion readings do not. Header: W-090 note.", MOVE),
        "Expressionspace": (f"W-090 (`WallCells` extends moving `Cells`; which moves keep a moving cell inside the wall) and {T37} (`Expressionspace.WallCells` imposes the cylinder as a requirement). Header: W-090 note.", MOVE),
        "CylinderModel": (f"{T37}: it imposes the cylinder as a requirement on cells (W-092 replaced W-088); and W-090. Header: W-090 note.", MOVE),
        "InsideInfluence": (f"W-090 (its law moves each cell's place down a potential) and {T37}. Header: W-090 note.", MOVE),
        "InsideToOutside": (f"{T36} ({DS}: 'yes, main results', 63 of 77); {MG4} ('the inside-to-outside link'); W-090. Header: TC-036 note.", ANGLE),
        "ContentLink": (f"{T36} ({DS}: 'yes, main results', 75 of 98); {MG4}. Header: TC-036 note.", ANGLE),
        "FactSaturation": (f"{T36} ({DS}: 'yes, main results', 40 of 54); {MG4}. Header: TC-036 note.", ANGLE),
    },
}

# Candidate modules: their candidate record(s) are read from the records by the audit; the evidence
# line is built below. NOT_SETTLED: candidate by default because the record does not settle them.
NOT_SETTLED = {
    "ConeField": f"Header carries the TC-036 note ('The results in this file stand as mathematics and as history'), and {DS} puts 27 of 110 on the angle test; but {MG3} keeps 'the general field, response and back-action structure (ConeField, without its pairing field)', {RBA} allows its non-pairing constants, and record C-047 lists it.",
    "FixedCells": f"Header carries the TC-036 note and {T37} lists it among modules imposing the cylinder; but {L45} gap 1 calls it 'a candidate encoding that adopts nothing', the only one reading 'a fixed place' literally (W-090), and {DS} puts only 16 of 88 on the angle test.",
    "DepartureMeasures": f"{T37} lists it among modules imposing the cylinder; but its header says the cylinder is an assumption of the results that use it, and {MG3} keeps 'the two relative measures' of departure.",
    "PersuasionCoupling": f"Header carries the W-090 note (its joint results with the gated slide run on moving cells); but the note says 'persuasion as encoded moves no place', and {MG3} keeps 'Persuasion needs persuadability'.",
    "SignalNoise": f"Header carries the W-090 note (its exhibit moves a cell); but the note says its information results move nothing, and {MG3} keeps 'The same signal is noise'.",
    "CandidateLawFacts": "Consequences of the agent-written cone-dynamics law of 2026-11-09 (its header), the law ConeDynamics encodes; no ruling or review names this module; MERGED.md §2 lists four of its results as Lean refutations.",
    "HiddenInformation": f"{PR} names record C-081 for the definition of 'hidden information', but none of the six proved results is in this module (items 3 and 6 are in Trunk and ArrowRate, each with its own definition).",
}

CANDIDATE_EXTRA = {
    "StaleFactspace": f"ADDED candidate encoding; header: W-090 note says 'no result here moves a cell'; {MG3} keeps its staleness result.",
    "OutsideComplexity": f"ADDED candidate encoding; {DS}: 'no' angle test; {MG3} keeps 'Order-dependence of outside complexity'.",
    "TwoPartState": f"ADDED candidate encoding; {RBA}; MERGED.md §5 item 3 (done 2026-11-11).",
    "PixelNodes": f"ADDED candidate encoding; {RBA}.",
    "InteriorDynamics": f"ADDED candidate encoding; {RBA}.",
    "RightAngleLaw": f"ADDED candidate encoding of his statement W-100 (TC-037: a statement, not a ruling); {RBA}; records C-041, C-083 list it.",
    "MarginFacts": "ADDED candidate encoding (header), tracker #196; records/runs/20261112-margin-bridge/RESULTS.md.",
}


MRB = "ledger dec-20261110-measures-from-a-kept-no-meaning: measures along lines from A stay as quantities only"
# history module -> (extent, what stands, declarations named, record). The test, the same for all 34: 'part' when a
# record names declarations of the module that rest on none of the rulings the module is filed under.
HISTORY_EXTENT: dict[str, tuple[str, str, list[str], str]] = {
    "Interior": ("part", "the map from a place to its point and the horizontal plane",
                 ["Plane", "dirVec", "norm_dirVec", "toPoint", "toPoint_axisDist"],
                 "check/RuledOutBasesAudit.lean allowedConstants ('untouched by the rulings'); DOWNSTREAM.md §2 counts 117 of 237 free of the angle test, the drawings among them archived by TC-032"),
    "Consequences": ("part", "E7a, the gap as a symmetric-difference distance (no ended picture, its own header); E7d, only the 45° round cone is its own dual under the pairing from A, which is the fourth condition of the approved text's proved result 5 (W-103 sets W-091 aside for that one point). E7c (the room slices) rests on the cylinder (W-092)",
                     ["symmDiff_cone_eq_residual", "residualVolume_eq_symmDiff", "gap_change_le", "cone_iff_roundCone_one", "dual_roundCone_slope", "roundCone_one_selfDual", "selfDual_only_slope_one"],
                     "W-103 (theory/CURRENT-POSITION.md, proved result 5); the module header; C-082 cites this precedent"),
    "CircleSegment": ("part", "segment area, the base cap, rotations and the cone over a set",
                      ["segA", "baseCap", "rotIsom", "segment_area_nonneg", "volume_baseCap", "coneOver", "volume_coneOver"],
                      "DOWNSTREAM.md §2 ('mixed': 30 free of the angle test)"),
    "Lipschitz": ("part", "relative departure of a place and the calculus of G (one of the two relative measures)",
                  ["relDepPlace", "relDepPlace_height", "relDepPlace_departure", "aOf", "G", "G_lipschitz", "deriv_G_le_L"],
                  "DOWNSTREAM.md §2 ('mixed': 30 free); MERGED.md §3 ('the two relative measures')"),
    "Aperture": ("part", "the aperture as a function", ["apertureA", "apertureA_eq_aOf"],
                 "DOWNSTREAM.md §2; MERGED.md §4 ('its lemma is plain mathematics')"),
    "RelDeparture": ("part", "relative departure facts that use no interior share",
                     ["segA_eq_aOf", "relDeparture_pos", "toPoint_in_cone_of_departure_zero"],
                     "DOWNSTREAM.md §2 (3 free of the angle test)"),
    "RelDepartureRecovery": ("whole", "", [], ""),
    "FiniteSandwich": ("whole", "", [], ""),
    "Arrangement": ("part", "direction lemmas and the two witness places",
                    ["dirVec_add_pi", "wSame", "wOpp", "wSame_outside", "wOpp_outside", "wSame_dep", "wOpp_dep", "localDir_eq_globalDir_add_pi"],
                    "DOWNSTREAM.md §2 (8 of 28 free of the angle test)"),
    "DiminishingReturns": ("part", "monotonicity of the places of a set", ["placesOf_mono", "placesOf_union_singleton"],
                           "DOWNSTREAM.md §2 (2 of 31 free)"),
    "Boundary": ("part", "the null plane, departure at the top and the limit of G",
                 ["plane_null", "departure_top", "Outside_of_top", "aOf_tendsto_zero", "continuous_g", "g_zero", "G_tendsto_half"],
                 "DOWNSTREAM.md §2 ('mixed': 7 free)"),
    "Cells": ("part", "the cell structure, the places at a moment and departure's sign (the structure admits, and does not require, a place that changes: LEAN.md gap 1); tilt from A as a quantity only",
              ["Cells", "placesAt", "departure_nonneg", "tanTilt"],
              f"DOWNSTREAM.md §2 (61 of 93 free of the angle test); {MRB}"),
    "CellRules": ("part", "distance from A as a quantity only, and the convexity of a ball about A",
                  ["distA", "distA_le_distA_iff", "convex_ballA"],
                  f"DOWNSTREAM.md §2 (79 free of the angle test, the drawing rules among them archived by TC-032); {MRB}"),
    "WeekFacts": ("part", "star-convexity of the cone, the rim, and the reflection through A",
                  ["starConvex_cone", "rim_mem_cone", "reflectPt_reflectPt", "reflectPt_mem_cone_iff"],
                  "DOWNSTREAM.md §2 (44 free of the angle test: 'star-convexity for cone', 'reflectA'); the sweep and tent among them archived by TC-032"),
    "NeverRaisesInstances": ("whole", "", [], ""),
    "Heredity": ("whole", "", [], ""),
    "CellAdmissibility": ("whole", "", [], ""),
    "Wedges": ("whole", "", [], ""),
    "Attraction": ("whole", "", [], ""),
    "ReachInSweep": ("whole", "", [], ""),
    "ConeDynamics": ("part", "the cell geometry the review marks 'stands' (departure, separation, gap, setpoint depth, half-width as a quantity, the trig identities)",
                     ["sqrt_two_pos", "Cell.departure_pos", "Cell.separation_sq", "Cell.separationSq_departure", "Cell.gap_mul_setpointDepth", "Cell.point_norm", "Cell.halfWidth_eq_arccos", "interiorShare_trig", "Cell.toPlace_outside"],
                     "records/runs/20261111-seal/CONEDYNAMICS-REVIEW.md, the status table ('stands')"),
    "WedgeLorentz": ("part", "a Lean refutation (G1's general claim fails above A's height)", ["wedgesApart_iff_fails_above_A"],
                     "MERGED.md §2 ('Refuted in Lean')"),
    "LevelMotionFacts": ("whole", "", [], ""),
    "MoveKinds": ("part", "the static cell predicate (no move map)", ["IsCell"],
                  "check/RuledOutBasesAudit.lean allowedConstants"),
    "SlideLaw": ("whole", "", [], ""),
    "GatedSlide": ("whole", "", [], ""),
    "VersionCandidates": ("whole", "", [], ""),
    "VersionReadings2": ("part", "the version-only result", ["split_never_merges"], "MERGED.md §3 (correction): it 'stands'"),
    "Expressionspace": ("whole", "", [], ""),
    "CylinderModel": ("whole", "", [], ""),
    "InsideInfluence": ("whole", "", [], ""),
    "InsideToOutside": ("part", "declarations free of the angle test that the W-090 note does not list as moving",
                        ["qOpp", "factsAcc", "oppSurface", "exists_tilt_bound"],
                        "DOWNSTREAM.md §2 (14 free); the module's W-090 note (only §4 and §7 move cells)"),
    "ContentLink": ("part", "declarations free of the angle test (whether a name carrying content rests on content, ended by W-105, is not examined here)",
                    ["dirCone", "gradForm", "qMir"], "DOWNSTREAM.md §2 (23 of 98 free)"),
    "FactSaturation": ("part", "tilt as a quantity only, and the families of tilts", ["tilt", "tiltFacts", "limitFacts"],
                       f"DOWNSTREAM.md §2 (14 of 54 free); {MRB}"),
}

CORE_USES = ["CastGeometry", "ConeFolds", "ConeSwitch", "DriftDiffusion", "LandingKernel", "RectangleSplit", "RightAngleLaw", "TheWall"]
INSTRUMENT_USES = ["AnyMedium", "ArrivalProfile", "ConeLitState", "ConeSwitch", "ConeWithStores", "DriftDiffusion", "InteriorStore",
                   "RecordSharpenings", "StoresRoundTheAxis", "SurfaceBook", "SurfaceLoop"]
DATED = "What a module header says about \"the build root\" is of its date; ROOTS.json governs which root lists a module."
GROUP_META = {
    "core": {"root": "Obelisk.lean", "build": "lake build (the default target, the library Obelisk of the preserved lakefile.toml)",
             "meaning": "The default build. Listed because an approved claim, or one of the approved text's six proved results, cites a result stated in the module. Listing adopts nothing.",
             "uses_besides": CORE_USES,
             "history_as_mathematics": {
                 "Geometry": ["cylinder", "volume_cylinder", "volume_room", "Placement", "Placement.OlderEncodingFixedRay"],
                 "Residual": ["residualVolume_le_room", "cylinderNorm", "cylinderNorm_props", "change_within_room"]},
             "candidate_encodings_by_own_header": ["ConeMirror", "FoldCondition", "ConeStateSpace", "ArrowRate"]},
    "instrument": {"root": "ObeliskInstrument.lean", "build": "lake build of its modules, then lake env lean ObeliskInstrument.lean",
                   "meaning": "The trunk chain of record C-080: results about one instrument, in the approved text's words (W-103, results 1 to 3).",
                   "uses_besides": INSTRUMENT_USES},
    "candidate": {"root": "ObeliskCandidates.lean", "build": "lake build of its modules, then lake env lean ObeliskCandidates.lean",
                  "meaning": "Encodings of candidate records; adopt nothing. Includes the modules the record does not settle."},
    "history": {"root": "ObeliskHistory.lean", "build": "lake build of its modules, then lake env lean ObeliskHistory.lean",
                "meaning": "Modules that carry a picture a ruling has ended, wholly or in part; kept compiling as mathematics."},
}


def _wrap(text: str, width: int = 104) -> list[str]:
    import textwrap
    return textwrap.wrap(text, width) or [""]


HEADERS = {
    "core": _wrap("tracker #222 (2026-11-14). The default build: `lake build` compiles this file.")
    + _wrap("Group core ({n} modules). A module is listed here because an approved claim of the claim map, or one of the six "
            "proved results of the approved text (theory/CURRENT-POSITION.md, W-103), cites a result stated in it: Core, "
            "StateLaw, Geometry, Residual, Model and Coverage carry approved claims (the State Law, the reference geometry, "
            "normalization, the worked model, cut windows); ConeMirror, FoldCondition, ConeStateSpace and ArrowRate are the own "
            "modules of records C-083, C-085, C-082 and C-084, which proved results 4 to 6 cite. Listing means compiled and "
            "axiom-checked. It adopts nothing and makes nothing a law of the theory.")
    + ["What it does not mean:"]
    + _wrap("- These are not all that the approved text's results use. Results 4 to 6 use declarations of eight candidate "
            f"modules ({', '.join(CORE_USES)}). Results 1 to 3 are in ObeliskInstrument.lean, and its modules use eleven "
            f"candidate modules besides ({', '.join(INSTRUMENT_USES)}). The approved text's \"hidden information\" is record "
            "C-081's (HiddenInformation, a candidate).")
    + _wrap("- Some of what is listed is history as mathematics. In Geometry: `cylinder`, `volume_cylinder`, `volume_room` "
            "(no cylinder, W-092); `Placement`, by content and expression, and `Placement.OlderEncodingFixedRay` (content and "
            "expression are no longer units, W-018, and there is no content, W-105; the fixed ray was withdrawn, W-017, W-024, "
            "W-025, W-090). In Residual: `residualVolume_le_room`, `cylinderNorm`, `cylinderNorm_props`, `change_within_room` "
            "(the cylinder of W-088, replaced by W-092).")
    + _wrap("- ConeMirror, FoldCondition, ConeStateSpace and ArrowRate are candidate encodings that adopt nothing, by their own "
            "headers, and stay so; the approved text reports their results under the encodings stated with them, which are "
            "agents' (W-103).")
    + _wrap("Lean compiles what these modules import: `lake build` compiles 76 of the 107 modules (10 core, 4 instrument, 36 "
            "candidate, 26 history, Interior among them). Compiling an import does not list it. check_proofs.py requires "
            "Interior to stay in that import closure, because the preserved report check/InteriorAxioms.lean imports Obelisk "
            "as a whole and prints Interior's declarations.")
    + _wrap(f"{DATED} The dated notes that stood here until 2026-11-14 are in history/ROOT-NOTES.md. Generated from "
            "ROOTS.json by .github/scripts/lean_roots.py."),
    "instrument": _wrap("tracker #222 (2026-11-14). Root of the instrument. reproduce.sh builds its modules "
                        "(`lake build Obelisk.<M> ...`) and then checks this file with `lake env lean ObeliskInstrument.lean`; "
                        "the preserved lakefile.toml declares only the library Obelisk, so this root is not a Lake target.")
    + _wrap("Listed here: the {n} modules of the trunk chain, the whole lean list of record C-080 "
            "(theory/conjectures/C-080-the-trunk.md), other records' own modules on it included; the core group, by contrast, "
            "takes only each cited record's own module. In the approved text's words (W-103), \"Items 1 to 3 are results "
            "about one instrument\": each place's sending landing wholly where its two arms reach, and a row of stores on the "
            "surface that fill and reply. They are not results about two fields meeting at a boundary.")
    + _wrap("Listing means compiled and axiom-checked. It adopts nothing: the reply, the store law, the answer law, the medium "
            f"and the laws of motion are not Will's choices (C-080). These modules also use eleven candidate modules "
            f"({', '.join(INSTRUMENT_USES)}) and no history module (term-level scan, records/runs/20261114-lean-roots/usage.md). "
            f"Not imported by the default root Obelisk.lean. {DATED}"),
    "candidate": _wrap("tracker #222 (2026-11-14). Root of the candidate encodings. reproduce.sh builds its modules "
                       "(`lake build Obelisk.<M> ...`) and then checks this file with `lake env lean ObeliskCandidates.lean`; "
                       "the preserved lakefile.toml declares only the library Obelisk, so this root is not a Lake target.")
    + _wrap("Listed here: {n} modules, each an encoding of a candidate record (theory/conjectures/C-*.md) or an added candidate "
            "encoding, and the seven modules the record does not settle (ROOTS.json \"not_settled\"). Listing means compiled "
            "and axiom-checked. It adopts nothing, approves nothing and makes nothing a law of the theory; a candidate record's "
            "status \"proved\" means only that its statements are Lean theorems under its stated assumptions. Not imported by "
            f"the default root Obelisk.lean. {DATED}"),
    "history": _wrap("tracker #222 (2026-11-14). Root of the history. reproduce.sh builds its modules "
                     "(`lake build Obelisk.<M> ...`) and then checks this file with `lake env lean ObeliskHistory.lean`; the "
                     "preserved lakefile.toml declares only the library Obelisk, so this root is not a Lake target.")
    + _wrap("Listed here: {n} modules that carry a picture a ruling has ended, wholly or in part. The rulings: the angle test "
            "from A and the interior built on it (W-091, TC-036); cells that move or turn (W-090, TC-035; W-093); the cylinder "
            "as a rule (W-092, TC-037); drawn regions, the tent and the envelope measure (W-085 to W-087, TC-032); and the "
            "candidate cone-dynamics law, moved out on Will's pasted answer of 2026-11-13 (ledger "
            "dec-20261113-answers-to-the-list-pasted; records/runs/20261111-seal/CONEDYNAMICS-REVIEW.md).")
    + _wrap("In part (a record names declarations that rest on none of the rulings the module is filed under; ROOTS.json "
            "\"stands\" says which): " + ", ".join(sorted(m for m, v in HISTORY_EXTENT.items() if v[0] == "part"))
            + ". Wholly: " + ", ".join(sorted(m for m, v in HISTORY_EXTENT.items() if v[0] == "whole")) + ".")
    + _wrap("Listing means compiled and axiom-checked; it retires no theorem and deletes nothing. Modules of the other groups "
            "that import one of these reuse its mathematics, not its picture. Not imported by the default root Obelisk.lean. "
            f"{DATED}"),
}


def collapse(text: str) -> str:
    return re.sub(r"\s+", " ", text)


def main() -> int:
    audit = json.loads((HERE / "audit.json").read_text(encoding="utf-8"))
    report = audit["report"]
    modules = sorted(report)
    placed: dict[str, str] = {}
    errors: list[str] = []
    for group, table in GROUPS.items():
        for m, (_, phrase) in table.items():
            if m in placed:
                errors.append(f"{m} in {placed[m]} and {group}")
            placed[m] = group
            if m not in report:
                errors.append(f"{m} is not a module")
                continue
            if phrase and phrase not in collapse((LEAN / "Obelisk" / f"{m}.lean").read_text(encoding="utf-8")):
                errors.append(f"{m}: header lacks the cited phrase: {phrase}")
    candidate: dict[str, str] = {}
    for m in modules:
        if m in placed:
            continue
        recs = report[m]["candidate_records"]
        own = [c for c, _s, f in recs if f == "first"]
        listed = [c for c, _s, f in recs if f != "first"]
        text = collapse((LEAN / "Obelisk" / f"{m}.lean").read_text(encoding="utf-8"))
        parts = []
        if own:
            parts.append(f"Encodes candidate record {', '.join(own)} (its own module; status proved, adopts nothing)")
        if listed:
            parts.append(f"listed by {', '.join(listed)}")
        if m in CANDIDATE_EXTRA:
            parts.append(CANDIDATE_EXTRA[m])
        if m in NOT_SETTLED:
            parts.append("NOT SETTLED BY THE RECORD: " + NOT_SETTLED[m])
        if ADDED in text and m not in CANDIDATE_EXTRA:
            parts.append("header: 'adopts nothing'")
        if not parts:
            errors.append(f"{m}: no evidence for candidate")
        candidate[m] = "; ".join(parts) + "."
        placed[m] = "candidate"
    for m in NOT_SETTLED:
        if placed.get(m) != "candidate":
            errors.append(f"not-settled module {m} is not a candidate")
    if set(placed) != set(modules):
        errors.append(f"unplaced: {sorted(set(modules) - set(placed))}")
    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1

    evidence = {g: {m: e for m, (e, _) in t.items()} for g, t in GROUPS.items()}
    evidence["candidate"] = candidate
    order = ["core", "instrument", "candidate", "history"]

    cross = []
    for m in modules:
        for d in report[m]["direct_imports"]:
            if placed[m] != placed[d]:
                cross.append((placed[m], m, placed[d], d))

    for m, (extent, stands, decls, record) in HISTORY_EXTENT.items():
        assert m in GROUPS["history"], m
    assert set(HISTORY_EXTENT) == set(GROUPS["history"]), sorted(set(GROUPS["history"]) - set(HISTORY_EXTENT))
    history_modules = {}
    for m in sorted(evidence["history"]):
        extent, stands, decls, record = HISTORY_EXTENT[m]
        entry = {"evidence": evidence["history"][m], "extent": extent}
        if extent == "part":
            entry.update({"stands": stands, "stands_declarations": decls, "stands_record": record})
        history_modules[m] = entry
    modules_json = {g: {m: evidence[g][m] for m in sorted(evidence[g])} for g in order}
    modules_json["history"] = history_modules
    roots_json = {
        "tracker": "#222",
        "note": ("Agent-written 2026-11-14 (alpha-trion for the head session b7231f99, tracker #222). Which root file "
                 "lists which Lean module. Every module under Obelisk/ is in exactly one group. Being listed in a root "
                 "means the module is compiled and axiom-checked; it adopts nothing and retires nothing. The groups "
                 "follow the record (rulings, change records, reviews), cited per module in "
                 "records/runs/20261114-lean-roots/classification.md. The four root files and theory/proofs/reproduce.sh "
                 "are generated from this file by .github/scripts/lean_roots.py, and .github/scripts/check_proofs.py "
                 "compares them byte for byte. What a module header says about 'the build root' is of its date; this "
                 "file governs which root lists a module."),
        "rules": {
            "core": ("A module is listed when an approved claim of the claim map, or one of the six proved results of the "
                     "approved text (W-103), cites a result stated in it; for results 4 to 6 that is the own module of each "
                     "cited record (C-082 to C-085), not the rest of its lean list."),
            "instrument": "The whole lean list of record C-080 (the trunk chain), including other records' own modules on it.",
            "candidate": "Every module that is in none of the other groups; the seven 'not_settled' are here by default.",
            "history": ("A module that carries a picture a ruling has ended, wholly or in part. 'whole': no record names a "
                        "declaration of it that rests on none of the rulings it is filed under. 'part': a record does; "
                        "'stands' says which and by what record. Only the rulings it is filed under are examined."),
        },
        "groups": {g: dict(GROUP_META[g], header=HEADERS[g]) for g in order},
        "modules": modules_json,
        "not_settled": sorted(NOT_SETTLED),
        "reports": {m: ["check/CellEraUpdateAxioms.lean", "check/Axioms.lean"]
                    for m in ("Core", "StateLaw", "Geometry", "Residual", "Model", "Coverage")},
    }
    (HERE / "ROOTS.json").write_text(json.dumps(roots_json, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")

    lines = ["# Classification of the Lean modules (tracker #222)", "",
             "Agent-written 2026-11-14 (alpha-trion for the head session b7231f99). Generated by `audit/classify.py` from the "
             "hand-written evidence table in it, checked against the module headers and `audit/audit.json`. The group is "
             "set by the record, cited per module; where the record does not settle a module it is a candidate and marked "
             "NOT SETTLED. Being in a group adopts nothing and retires nothing.", ""]
    for g in order:
        ms = sorted(m for m in modules if placed[m] == g)
        lines += [f"## {g} ({len(ms)})", "", "| module | evidence |", "|---|---|"]
        if g == "history":
            for m in ms:
                ex = HISTORY_EXTENT[m]
                extra = f" **{ex[0]}**" + (f": stands: {ex[1]} ({ex[3]})" if ex[0] == "part" else "")
                lines.append(f"| {m} | {evidence[g][m]}{extra} |")
        else:
            lines += [f"| {m} | {evidence[g][m]} |" for m in ms]
        lines.append("")
    (HERE.parent / "classification.md").write_text("\n".join(lines), encoding="utf-8")

    cl = ["# Imports that cross groups (tracker #222)", "",
          "Agent-written 2026-11-14. Direct imports only (`audit/audit.json`), one row each. An import into `history` means "
          "the mathematics is reused; the picture it was built for is not. Nothing here is refactored.", ""]
    for target in order:
        rows = [c for c in cross if c[2] == target]
        cl += [f"## Into {target} ({len(rows)})", "", "| importing module (group) | imports |", "|---|---|"]
        cl += [f"| {m} ({g}) | {d} |" for g, m, _t, d in rows]
        cl.append("")
    (HERE.parent / "cross-imports.md").write_text("\n".join(cl), encoding="utf-8")
    for g in order:
        print(g, sum(1 for m in modules if placed[m] == g))
    print("cross-group imports:", len(cross), "into history:", sum(1 for c in cross if c[2] == "history"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
