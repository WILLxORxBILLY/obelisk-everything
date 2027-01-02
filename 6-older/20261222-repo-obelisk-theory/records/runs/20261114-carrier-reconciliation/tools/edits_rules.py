# tracker #223: RULES.md edits under TC-045 (W-105). Each pair is (old, new).
# Only the header, plain-words and source cells, and unregistered note paragraphs are touched: every statement cell
# the register binds (A-, D-, C-, T-rows, the "Deliberately not axioms" bullets and the section E lines) keeps its words.
EDITS = [
# R1: header, the PROPOSED sentence
("""**ADDED** means no ruling supplies it. The encoding itself stays PROPOSED until Will approves it.""",
"""**ADDED** means no ruling supplies it. Will approved the encoding in five items (S52, 2026-10-11), not ratified; the earlier blanket PROPOSED wording does not reverse that approval ([STATUS.md](STATUS.md))."""),

# R2: header, the open carrying of W-090 and W-093
("""W-093 (a cell is one fixed spot, the same as a pixel or voxel) is not carried into this file's rows; carrying W-090 and W-093 into the carriers is open (tracker #137).""",
"""W-093 (a cell is one fixed spot, the same as a pixel or voxel) is carried by the 2026-11-14 note below.

**2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); W-090, W-093, W-105; tracker #223).** Note agent-written by an alpha-trion subagent of the head session `b7231f99`. How to read this file now: a cell is the unit of space, one fixed spot, the same point at every moment at which it is present (W-018, W-090, W-093; "fixed" in the physics sense is a coordinate transformation, W-101). Expression is what sits at a cell (W-093); it is not a unit and not the cell. There is no content (W-105: "there is no more "content""). So "expression" in a row reads as what sits at a cell, and `place e` is the point of the cell at which expression e sits; the instruction of 2026-10-22 above to read "expression" as "cell" is history. Every sentence of this file that lets a cell's height or direction differ between moments (A9's and A10's plain words, §E's bookkeeping for cells, E4's identity "by label ... after a turn") is history since W-090, marked where it stands. The approved text's two fields and boundary, the surface conjecture, the cast, the top point and the proved results have no row here (see [SIGNATURE.md](SIGNATURE.md) §7). The register binds each statement cell by its exact words, so those words are unchanged; only plain-words and source cells and notes were edited."""),

# R3: A9 plain
("""| The configuration projection holds the expressions present at its moment. For cells (TC-020): the cells present at the moment, one position per cell per moment (`Cells.placesAt`, Obelisk/Cells.lean). |""",
"""| The configuration projection holds the expressions present at its moment, each at its position; each sits at a cell, the same point at every moment (W-090, W-093). *History:* TC-020's reading, "the cells present at the moment, one position per cell per moment" (`Cells.placesAt`, Obelisk/Cells.lean), let a cell's position change; it ended with W-090. |"""),

# R4: A10 plain
("""| Formerly: content fixes the ray, the same ray at every moment; expressions differ only in departure. Will: "we're ditching the fixity of the height when measuring the departure ray."; "Different heights at different moments"; azimuth "Can change". A cell's height and direction may differ between moments; departure stays d = r − (1 − h) at the current height. `Placement.on_ray` (Geometry.lean) no longer encodes a current ruling and is kept as the encoding of the old unit; `Cells` has no such field. |""",
"""| History. Formerly: content fixes the ray, the same ray at every moment; expressions differ only in departure. Will: "we're ditching the fixity of the height when measuring the departure ray."; "Different heights at different moments"; azimuth "Can change". The reading that a cell's height and direction may differ between moments is itself history since W-090: a cell is the same point at every moment. Departure is measured from the surface at the cell's height, d = r − (1 − h). `Placement.on_ray` (Geometry.lean) no longer encodes a current ruling and is kept as the encoding of the old unit; `Cells` has no such field. |"""),

# R5: A13 plain
("""| Cells lie on or outside the cone, the place expressions had (S13; G07; carried to cells by W-018); the apex is reserved for A;""",
"""| Cells lie on or outside the cone (S13; G07; W-018), and expression sits at cells (W-093); the apex is reserved for A; tilt from A is kept as a quantity only, with no meaning (W-091);"""),

# R6: after the "Deliberately not axioms" list, an unregistered note
("""- any law linking L2 with L3, departure or work (§4, S29, S30).
""",
"""- any law linking L2 with L3, departure or work (§4, S29, S30).

*Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); agent-written):* the list stands. With the approved text now: the drawing rule of the state space stays open ("Its drawing rule stays open", approved §2), while the drawing rules once named are archived (W-086); there is no cylinder (W-092); no law of the interior field, of the expressionspace or of the boundary is chosen (W-105); activation is given from outside with no formula (W-055). These are not axioms either.
"""),

# R7: T10 plain
("""| Will's cylinder candidate works. *Note 2026-11-11 ([TC-037](../changes/TC-037-no-cylinder.md), W-092; tracker #135):* Will: "No cylinder. No need for it" (W-092), replacing W-088 (TC-033). The cylinder is not part of the model; the volumes stand as mathematics. Whether the candidate normalization built on the cylinder (`cylinderNorm`, G11) stays a candidate is not decided by W-092's words; it was never adopted ("No formula is selected."). (note by the Claude Code session `62d1a55c`, agent-written.) |""",
"""| History. This row read "Will's cylinder candidate works." There is no cylinder: Will, "No cylinder. No need for it" ([TC-037](../changes/TC-037-no-cylinder.md), W-092), replacing W-088 (TC-033). So the cylinder is not a rule or normalization of the model, and no normalization built on it is a candidate; no formula is selected (S45). The volumes and the Lean theorem stand as mathematics. |"""),

# R8: section E head note gains W-103 and W-090
("""`CURRENT-POSITION.md` line 81 keeps "Measure height and horizontal distance in one unit." (TC-036 settlement). The section as it stood:""",
"""`CURRENT-POSITION.md` keeps "Measure height and horizontal distance in one unit." (TC-036 settlement). *Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md), W-103, W-090; agent-written):* one condition built on the pairing is back in the approved text among the proved results: the cone, continued without end below A, is its own dual under the pairing that weights depth by one, exactly at 45° (W-103); for that one point W-103 sets aside W-091, and no meaning is given to the pairing. No row below is restored by it. The rows below that move expressions or cells along rays, in and out, or round the axis are history since W-090 as well. The section as it stood:"""),

# R9: section E, the cells bookkeeping paragraph
("""**For cells (TC-020, W-024, W-026):** with azimuth free and identity by label ("same cell"), "moved in / moved out" is not a complete route list; a turn is a live case. The bookkeeping on `Cells` (ceased, appeared, drew in, tilt rose, turned) is likewise ADDED. *Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090)""",
"""*History (ended by W-090):* **For cells (TC-020, W-024, W-026):** with azimuth free and identity by label ("same cell"), "moved in / moved out" is not a complete route list; a turn is a live case. The bookkeeping on `Cells` (ceased, appeared, drew in, tilt rose, turned) is likewise ADDED. Will: "cell is "a fixed place"." (W-090): a cell does not turn, draw in or tilt; W-024 and W-026 are withdrawn."""),

# R10: E4 head note, content identity
("""The content-identity item stays. In the "Unchanged" item,""",
"""The content-identity item stays as written; *note 2026-11-14 (TC-045, W-090, W-105; agent-written):* its "content" is history (no content, W-105) and its cell reading, "identity is by label ... ("same cell" after a turn)", is history since W-090; the approved text now says "Each application declares cell identity across records." In the "Unchanged" item,"""),
]
