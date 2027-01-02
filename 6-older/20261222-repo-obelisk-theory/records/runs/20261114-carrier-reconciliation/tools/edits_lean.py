# tracker #223: LEAN.md edits under TC-045 (W-105). Each pair is (old, new). No Lean file is touched.
EDITS = [
# L1: a reading note at the top
("""This is a navigation/delivery-status correction, not a fresh build or new theory approval;
the original build and installation statements below remain historical receipts.
""",
"""This is a navigation/delivery-status correction, not a fresh build or new theory approval;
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
(2) no Lean encodes the interior field, the expressionspace or the boundary of W-105; (3) the six proved results
of W-103 are theorems under stated encodings (`Trunk`, `ConeMirror`, `FoldCondition`, `ConeStateSpace`,
`ArrowRate`), candidate records that adopt nothing, and items 1 to 3 are about one instrument; (4) the State Law
(`StateLaw.lean`) encodes the approved L1, L2, L3 and V; what L3 reads beside that definition is open (GAPS.md,
"Open in the approved text").
"""),

# L2: Geometry.lean row
("""| `Obelisk/Geometry.lean` | Places; departure; poles; content rays; compatibility; cone, cylinder, apex; the volumes |""",
"""| `Obelisk/Geometry.lean` | Places; departure; poles; content rays (history: no content, W-105; the fixed-ray hypothesis `OlderEncodingFixedRay`, TC-030); compatibility; cone, cylinder (mathematics only: no cylinder in the model, W-092), apex; the volumes |"""),

# L3: Residual.lean row
("""| State space; residual space and volume; Will's cylinder candidate. *Note 2026-11-10 (TC-033, W-088):*""",
"""| State space; residual space and volume; Will's cylinder candidate (history: no cylinder, W-092, so no candidate normalization is built on it; the Lean stands as mathematics). *Note 2026-11-10 (TC-033, W-088):*"""),

# L4: G11 theorem row
("""| Will's cylinder candidate meets the normalization rules on every change inside the cylinder, and only there. *Note 2026-11-11 (TC-037, W-092):* the cylinder is not part of the model; the theorems stand as mathematics (note by the Claude Code session `62d1a55c`, agent-written). |""",
"""| History: Will's cylinder candidate meets the normalization rules on every change inside the cylinder, and only there. *Note 2026-11-11 (TC-037, W-092):* the cylinder is not part of the model; the theorems stand as mathematics (note by the Claude Code session `62d1a55c`, agent-written). With no cylinder, `cylinderNorm` is not a candidate normalization; no formula is selected (TC-045). |"""),

# L5: encoding choices, the TC-030 line after item 2
("""2. The rules are carried as **fields of structures**, e.g. `WindowData.cut`, `StateSpace.cone_subset`, `Placement.on_ray`, rather than as global axioms. Any use of the theory must supply them. (`Placement.on_ray` encodes A10, withdrawn by TC-020 on 2026-10-22; the cell structure `Cells` carries `outside` and `height_lt_one` instead, and no ray field.)
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` now encodes W-054 (an agent moves cells toward a target; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`; this line is left as written until the carrier refresh.*""",
"""2. The rules are carried as **fields of structures**, e.g. `WindowData.cut`, `StateSpace.cone_subset`, `Placement.on_ray`, rather than as global axioms. Any use of the theory must supply them. (`Placement.on_ray` encodes A10, withdrawn by TC-020 on 2026-10-22; the cell structure `Cells` carries `outside` and `height_lt_one` instead, and no ray field.)
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` encodes W-054 as it was put to him ("moves cells"; the `cluster` field is gone; TC-044 rewords the approved sentence under W-105 to "drives what is expressed across cells"). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`. The carrier refresh is TC-045.*"""),

# L6: encoding choice 5
("""5. Expressions sit on or beyond the reference surface, never at the apex (`Place.Outside`). Will approved this in review item 3.""",
"""5. Expressions sit on or beyond the reference surface, never at the apex (`Place.Outside`). Will approved this in review item 3. An expression sits at a cell (W-093), so this is where cells are; "A cell is located at a point outside the cone" (approved §2)."""),

# L7: section 8, the W-090 note
("""the interior routes fail once azimuth is free (D1). *Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090)""",
"""the interior routes fail once azimuth is free (D1). *Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090) *Note 2026-11-14 (TC-045; agent-written):* the witnesses of this bullet move a cell from one point to another or turn it; since W-090 a cell is the same point at every moment, so they are mathematics about the older picture, not about cells as the approved text has them. That `Cells` still gives a `Place` per label and moment is gap (1) of the reading note at the top."""),

# L8: section 8, the TC-030 line inside "Not in this module"
("""*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` now encodes W-054 (an agent moves cells toward a target; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`; this line is left as written until the carrier refresh.*
  activation (D5 open)""",
"""*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` encodes W-054 as it was put to him ("moves cells"; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`. The carrier refresh is TC-045; `azimuth_const` and the turning of cells named in this bullet belong to the picture W-090 ended.*
  activation (D5 open)"""),
]
