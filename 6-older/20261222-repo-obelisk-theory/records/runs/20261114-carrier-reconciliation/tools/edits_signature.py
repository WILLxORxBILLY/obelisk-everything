# tracker #223: SIGNATURE.md edits under TC-045 (W-105). Each pair is (old, new).
EDITS = [
# S1: the blanket status line
("""**Status: every item in this file is PROPOSED.** Only Will's words change a status. This draft adds precision, not theory.""",
"""**Status (2026-11-14, [TC-045](../changes/TC-045-carriers-restate-the-approved-text.md)):** Will approved the formal encoding in five items (S52, 2026-10-11), not ratified; the blanket PROPOSED label this file carried does not reverse that approval ([STATUS.md](STATUS.md)). Items marked **ADDED** stay added: no ruling supplies them. This file restates the approved text ([CURRENT-POSITION.md](../CURRENT-POSITION.md)) and adds precision, not theory. Since W-090, W-093 and W-105: a cell is one fixed spot of space, the same point at every moment at which it is present; expression is what sits at a cell; there is no content. Rows that say otherwise are marked as history where they stand."""),

# S2: Basis column reading
("""- **R**: the content is fixed by a ruling or by the approved text (cited). The *encoding* is still proposed.""",
"""- **R**: the meaning is fixed by a ruling or by the approved text (cited). The encoding is approved in five items (S52), not ratified."""),

# S3: Content
("""| Σ-S8 | `Content` | What fills the space. **Superseded as a unit, 2026-10-22 (TC-020, W-018): "content goes too"; kept as history.** | S24; S36 (its reason: "Content" already has a theory meaning) | R for the term, superseded |""",
"""| Σ-S8 | `Content` | **History.** Formerly: what fills the space. Superseded as a unit on 2026-10-22 (TC-020, W-018: "content goes too"); since W-105 there is no content: "there is no more "content". Content is newtonian physics thinking. the space exists or does not. the space may have expression." Nothing fills a cell (W-090). | S24; S36 (its reason: "Content" already has a theory meaning); W-105 | history (W-018, W-105) |"""),

# S4: Agent
("""| Σ-S8a | `Agent` | What works on content such that, to some varying degree, that content is expressed. Its reference configuration is an attractor, distinct from the present configuration and A. History-dependent response does not establish target change; target dynamics require an explicit application model. Agents may contain smaller agents. **Referent note 2026-10-22 (TC-020): content and expression are no longer units; what an agent is now is open (D4, "Unsure").** **TC-026 (2026-10-29, W-054, "3"):** an agent is whatever moves cells toward a target pattern and back to it when disturbed; it is not itself a cell, not one cell and not a cluster of cells. The referent note is answered. | W-008; S48; S54 | R; no universal dynamics or agent detector is selected; referent open. (Answered 2026-10-29, TC-026, W-054.) |""",
"""| Σ-S8a | `Agent` | Whatever drives what is expressed across cells toward a target pattern and back to it when disturbed; not itself a cell, not one cell and not a cluster of cells. Its reference configuration is an attractor: the target pattern toward which what it drives tends and returns when disturbed, distinct from the present configuration and A. History-dependent response does not establish target change; target dynamics require an explicit application model. Agents may contain smaller agents; what that means for agents that are not sets of cells is not yet said. *History:* W-008's "What works on content such that, to some varying degree, that content is expressed" (no referent after TC-020; D4 answered by W-054, whose reading said "moves cells"; reworded by TC-044 under W-105). | W-054; W-105 (TC-044); S48; S54; W-008 (history) | R; no universal dynamics or agent detector is selected. |"""),

# S5: Expression and Cell
("""| Σ-S9 | `Expression` | How content manifests relative to A at a moment: the fundamental unit the model maps, located at a point outside the cone. **Superseded as a unit, 2026-10-22 (TC-020, W-018). The unit is `Cell`: a label with, at each moment present, one point on or outside the cone's surface below A's level (height < 1, W-020); its height and direction may differ between moments (W-017, W-024, W-025); a turned cell is the same cell (W-026). Lean: `Cells` (Obelisk/Cells.lean). "Expression" below is the approved wording and reads "cell" for the unit unless a row is marked.** | S13, S14, S24; §2; G07 (Will, 2026-10-11); TC-020 | R (cell); expression superseded |""",
"""| Σ-S9 | `Expression` | What sits at a cell: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space." (W-093). Not a unit. **The unit is `Cell`:** one fixed spot of space, the same as a pixel or voxel (W-093), located at a point on or outside the cone's surface below A's level (height < 1, W-020), the same point at every moment at which it is present (W-018, W-090; "fixed" in the physics sense as a coordinate transformation, W-101). "Expression" in the rows below is what sits at a cell, and `place e` is the point of the cell at which it sits. Lean: `Cells` (Obelisk/Cells.lean) gives a `Place` per label and moment, which admits a place that changes; that encoding is older than W-090 and is listed as a gap in [LEAN.md](LEAN.md) §8. *History:* from 2026-10-22 to W-090, a cell was a label whose height and direction might differ between moments (W-017, W-024, W-025), a turned cell the same cell (W-026); expression was then read as "cell" (TC-020). | S13, S14; §2; G07 (Will, 2026-10-11); W-018, W-090, W-093, W-101 | R (cell, expression as what sits at it) |"""),

# S6: normalization candidate
("""| R. No formula is selected. Candidate: Will's fixed cylinder (GAPS G11), not theory. *Note 2026-11-11 (TC-037, W-092; tracker #135):* Will: "No cylinder. No need for it" (W-092); the cylinder is not part of the model. Whether the candidate normalization built on the cylinder (`cylinderNorm`, G11) stays a candidate is not decided by W-092's words; it was never adopted ("No formula is selected."). (note by the Claude Code session `62d1a55c`, agent-written.) |""",
"""| R. No formula is selected (S45). There is no cylinder: Will, "No cylinder. No need for it" (W-092), so no normalization built on a cylinder is a candidate. *History:* Will's fixed cylinder was recorded on 2026-10-11 as the first candidate normalization (GAPS G11); `cylinderNorm` stays in Lean as mathematics. |"""),

# S7: cone constant notes
("""the same for every A. **Note 2026-11-10 (TC-033, W-088):** Will: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." No symbol in this file encodes the cylinder yet (agent-written, session `62d1a55c`). **Note 2026-11-11 (TC-037, W-092; tracker #135):** Will: "No cylinder. No need for it" (W-092), replacing W-088; the cylinder is not part of the model (W-092: "No cylinder. No need for it"); kept as a definition only (note by the Claude Code session `62d1a55c`, agent-written; reworded in a Note 2026-11-11 (agent-written, review of TC-037 #135) from a prohibition to a description). |""",
"""the same for every A. Height and horizontal distance are measured in one unit; the meaning of the 45° angles remains open. There is no outer wall and no cylinder (W-092: "No cylinder. No need for it"). *History:* from 2026-11-10 to 2026-11-11 the cylinder was an invariant of the model (W-088); no symbol of this file encoded it. |"""),

# S8: F28 and its TC-030 note
("""**WITHDRAWN 2026-10-22 (TC-020, W-017, W-024, W-025): a cell's height and direction may differ between moments; there is no content and no fixed ray. Kept as history; `Placement.ray` stays in Lean as the old encoding.**)
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` now encodes W-054 (an agent moves cells toward a target; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`; this line is left as written until the carrier refresh.*""",
"""**WITHDRAWN 2026-10-22 (TC-020, W-017, W-024, W-025). History: there is no content (W-105) and no fixed ray; the 2026-10-22 reason, that a cell's height and direction may differ between moments, is itself history since W-090 (a cell is the same point at every moment).**)
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` encodes W-054 as it was put to him ("moves cells"; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`. The carrier refresh is TC-045: this line is history.*"""),

# S9: F26, F27, P14 and its TC-030 note
("""L2 is never computed from agents: G14.) (TC-026, W-054: these encode the old unit and do not carry over to cells. An agent is not a cluster of cells; whether it has one definite set of cells it moves, and whether it must move at least one, waits on Will's answer. No cell-form field is encoded.)
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` now encodes W-054 (an agent moves cells toward a target; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`; this line is left as written until the carrier refresh.*""",
"""L2 is never computed from agents: G14.) (History: these encode the old unit and do not carry over to cells. An agent drives what is expressed across cells (W-054, W-105); it is not a cluster of cells. No cell-form field is encoded.)
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed: `Agents` encodes W-054 as it was put to him ("moves cells"; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`. The carrier refresh is TC-045: this line is history.*"""),

# S10: config
("""| The configuration projection: expressions present at that moment, each at its point (for cells, TC-020: the cells present, one point each; `Cells.present`, `Cells.placesAt`).""",
"""| The configuration projection: the expressions present at that moment, each at its position; each sits at a cell, the same point at every moment (W-090, W-093). *History:* TC-020's "the cells present, one point each" (`Cells.present`, `Cells.placesAt`) read cells as the things present."""),

# S11: expresses
("""| The content an expression manifests, and the moment at which it does so. **No referent after TC-020 (W-018); for cells the moment function is `Cells.present : Moment → Set Label`.** | S24; G07 (Will, 2026-10-11) | R; superseded |""",
"""| *History* for `expresses`: the content an expression manifests; there is no content (W-018, W-105). `exprMoment`: the moment at which an expression is present. | S24; G07 (Will, 2026-10-11); W-105 | `expresses` history; `exprMoment` R |"""),

# S12: place
("""| Where an expression sits: a point on or beyond the reference surface, never at the apex (reserved for A), with coordinates on the three axes. |""",
"""| Where an expression sits: the point of its cell, on or beyond the reference surface, never at the apex (reserved for A), below A's level, with coordinates on the three axes (W-020, W-093). |"""),

# S13: stateSpace
("""| The region the aggregate expression of a state encloses. It contains the cone and every expression point of the state, lies between base level and apex level, and has finite volume. **Containment of every cell reopened 2026-10-22 (TC-020, W-029: "Idk yet").** | S24, S26; S40; G08 (Will, 2026-10-11) | R. The drawing rule is OPEN (§12); containment reopened. |""",
"""| The enclosing region determined from the configuration. It surrounds the cone and the configuration's expressions, stays between base and apex levels, and has finite volume. Containment of every cell is not settled: asked "must the envelope contain every cell?", Will: "Idk yet" (W-029). | S24, S26; S40; G08 (Will, 2026-10-11); S50; S54 | R. Its drawing rule stays open (approved §2, §12); containment not settled. |"""),

# S14: L2 basis
("""whether it may be computed from cells is open (D5, "Unsure"). **TC-027 (2026-10-29, W-055, "Keep it given from outside"):** D5 answered; received, never computed by the theory, from cells, agents or anything else. |""",
"""given from outside: Will, "Keep it given from outside" (W-055); never computed by the theory, from cells, agents or anything else; no measurement method, actor unit, aggregation or formula is approved. *History:* from 2026-10-22 to 2026-10-29 whether it might be computed from cells was open (D5, "Unsure"). |"""),

# S15: HasState
("""| `∃ e ∈ config (stateAt _ s), expresses e = c`. *Content has a state at s only if some expression of it is present.* | S24 ("The content, if not expressed, is stateless") | R for the meaning. **ADDED:** the definition form. |""",
"""| `∃ e ∈ config (stateAt _ s), expresses e = c`. *History: content has a state at s only if some expression of it is present.* There is no content (W-018, W-105), so this predicate has no referent; kept as the encoding of the old unit. | S24 ("The content, if not expressed, is stateless") | history (W-105). **ADDED:** the definition form. |"""),

# S16: Applicable and compat
("""| Compatibility. An expression's compatibility strictly decreases with its departure, and is full (1) at zero departure. No formula is selected. Content is compatible with A iff Applicable. The geometry supplies no entailment. | S31; G24 (Will, 2026-10-11: Q20b, Q20c "yes") | R. Candidate cutoff: Will's cylinder (explanation, not theory). |""",
"""| Compatibility. Departure measures compatibility: zero departure is full, and greater departure is lower; no formula is selected. A cell is compatible with A when it can be placed in A's space at all. The geometry supplies no entailment. *History:* "Content is compatible with A iff Applicable" (no content, W-105). | S31; S51; G24 (Will, 2026-10-11: Q20b, Q20c "yes") | R. *History:* "Candidate cutoff: Will's cylinder (explanation, not theory)"; there is no cylinder (W-092). |"""),

# S17: no interior quantity
("""- **No interior quantity.** No modeled interior is required (§2).""",
"""- **No interior quantity.** No symbol here stands for the inside of the cone. The approved text says what it is in Will's words, the interior field of notional factspace with its own dynamics and a quasi boundary, and chooses no law of it (W-105); nothing of it is encoded here. *History:* "No modeled interior is required (§2)"."""),

# S18: §6 heading note gains W-103
("""Σ-F34 was archived by TC-032.
| ID | Symbol : type | Plain reading | Source | Basis |""",
"""Σ-F34 was archived by TC-032. *Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md), W-103; agent-written):* one condition built on the pairing is back in the approved text among the proved results: the cone, continued without end below A, is its own dual under the pairing that weights depth by one, exactly at 45°; for that one point W-103 sets aside W-091, and no meaning is given to the pairing. The rows below that picture expressions or cells moving in, out or along rays are history since W-090.
| ID | Symbol : type | Plain reading | Source | Basis |"""),

# S19: bookkeeping
("""| Bookkeeping for content events between two records. | deep pass | **ADDED** (names only) |""",
"""| *History:* bookkeeping for content events between two records (no content, W-105; cells do not move, W-090). | deep pass | **ADDED** (names only); history |"""),

# S20: a new section 7 at the end on what the approved text has that this signature does not encode
("""- **Codomain of `iota`:** it does not feed any argument of `L3`, `V` or `outcome`. This is enforced in the Lean module, which never refers to them. *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)): `iota` is archived with §6; the Lean fact stated here stays true of the module as mathematics.*
""",
"""- **Codomain of `iota`:** it does not feed any argument of `L3`, `V` or `outcome`. This is enforced in the Lean module, which never refers to them. *Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)): `iota` is archived with §6; the Lean fact stated here stays true of the module as mathematics.*

## 7. In the approved text, not encoded here (2026-11-14, TC-045)

These stand in the approved text and have no symbol in this signature. Nothing here adds one.

- **The two fields and the boundary** (W-105): the interior field of notional factspace and the expressionspace, each with its own dynamics, and a boundary that forms naturally. No law of either field or of the boundary is chosen.
- **The surface conjecture** (W-095, W-105): Will's energy sentence is his intended meaning of absorption, not a stipulated law; the balance at the boundary is to be derived.
- **The cast** (W-100): "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone." Arrivals add (W-097); the records' encoding carries the four trunk choices (W-098). Lean encodings of the cast (`CastGeometry`, `Trunk`) are candidate records that adopt nothing ([LEAN.md](LEAN.md)).
- **The top point** (W-099, W-105): the boundary extends to A without an imposed cutoff; whether the incident flux or any field vanishes at A remains to be derived; the State Law's L1 is not used there.
- **Material/constitutive as modal reachability** (W-104), in his pasted words beside the lines on height.
- **Proved results under stated encodings** (W-103): six Lean theorems, none a law; items 1 to 3 are about one instrument, not two fields meeting at a boundary.
"""),
]
