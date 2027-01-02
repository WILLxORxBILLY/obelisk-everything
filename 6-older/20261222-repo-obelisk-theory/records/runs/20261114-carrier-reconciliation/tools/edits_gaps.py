# tracker #223: GAPS.md edits under TC-045 (W-105). Each pair is (old, new).
EDITS = [
# G1: header status
("""**Status: G01–G03, G05, G06, G11, G12, G14, G04, G13, G16 and G27 RULED; G28 closed without a choice (Will, 2026-10-11). All others OPEN.**""",
"""**Status (2026-11-14, [TC-045](../changes/TC-045-carriers-restate-the-approved-text.md)): every gap in the table below is RULED, not ratified (G26 by its install, G29 by Will's placement), or closed without a choice (G28), as its Answer column says.** Later rulings that change an answer are noted in the gap's section, with the ruling cited; questions the approved text leaves open today are listed in the last section, "Open in the approved text". *History:* this line read "G01–G03, G05, G06, G11, G12, G14, G04, G13, G16 and G27 RULED; G28 closed without a choice (Will, 2026-10-11). All others OPEN.", written before the other answers were in."""),

# G2: G27 table row
("""Revised by Q10b ("yes"): agents are clusters of content. **RULED.** |""",
"""Revised by Q10b ("yes"): agents are clusters of content. **RULED.** *History since W-054 and W-105:* an agent is whatever drives what is expressed across cells toward a target pattern, not a cluster (see the G27 section). |"""),

# G3: G12 ruling formula
("""**RULED, not ratified:** rawChange(W) = residual volume at t′ − residual volume at t, and L3(W) = n(rawChange(W)). A shrinking gap is positive, a growing gap negative.""",
"""**RULED, not ratified:** the raw change is the residual volume at t′ minus the residual volume at t, and L3(W) = n(gap at t′ − gap at t). This is the approved text's form (S45). A shrinking gap is positive, a growing gap negative."""),

# G4: G11 candidate formula, history
("""- The candidate normalization is L3(W) = (gap at t′ − gap at t) / (cylinder volume − cone volume).""",
"""- The candidate normalization divided the change in gap, the gap at t′ minus the gap at t, by the cylinder's volume minus the cone's volume. *History: there is no cylinder (W-092).*"""),

# G5: G11 note on the candidate
("""Whether the candidate normalization built on the cylinder (`cylinderNorm`, G11) stays a candidate is not decided by W-092's words; it was never adopted ("No formula is selected."). (note by the Claude Code session `62d1a55c`, agent-written.)""",
"""(note by the Claude Code session `62d1a55c`, agent-written.) *Note 2026-11-14 (TC-045; agent-written):* the candidate above is history: with no cylinder in the model, no normalization built on it is a candidate. No formula is selected (S45). `cylinderNorm` stays in Lean as mathematics. *History:* the earlier note said whether it stays a candidate was not decided by W-092's words."""),

# G6: G16 ruling formula
("""**RULED, not ratified:** a window runs from one record to a later one. L3(W) = n(gap in the record at t′ − gap in the record at t). Records in between""",
"""**RULED, not ratified:** a window runs from one record to a later one. L3(W) = n(gap at t′ − gap at t), each gap read from the record at that end. Records in between"""),

# G7: G13 ruling formula
("""**RULED, not ratified:** L3(W) = n(gap shown in the record at t′ − gap shown in the record at t). Record accuracy""",
"""**RULED, not ratified:** L3(W) = n(gap at t′ − gap at t), each gap as the record at that end shows it. Record accuracy"""),

# G8: G07 recommendation gains a history note
("""**Recommendation:** an expression is a unit that has a place in the space outside the cone and expresses some content. Whether that place is a point or a small region is left open, because the aggregate's construction is open (§12).
""",
"""**Recommendation:** an expression is a unit that has a place in the space outside the cone and expresses some content. Whether that place is a point or a small region is left open, because the aggregate's construction is open (§12).

*Note 2026-11-14 (TC-045; W-018, W-093, W-105; agent-written):* the ruling above is history. The unit is the cell, one fixed spot, the same point at every moment (W-018, W-090, W-093); expression is what sits at a cell, not a unit (W-093: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space."); there is no content (W-105: "there is no more "content""), so "how content manifests" has no object.
"""),

# G9: G21 follow-up gains a history note
("""**Recommendation:** the expressions present and where they are. Nothing else is assumed.
""",
"""**Recommendation:** the expressions present and where they are. Nothing else is assumed.

*Note 2026-11-14 (TC-045; W-054, W-105; agent-written):* the follow-up's "an agent is a cluster of content recognized by a goal-directed pattern of expression" is history: an agent is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed, and is not a cluster of cells (W-054; TC-044's words under W-105). The ruling's first lines stand in the approved text's words: configuration is the expressions present at the moment, each at its position.
"""),

# G10: G27 2026-10-22 note ending "Open."
("""Asked whether an agent is what works on cells, a cluster of cells, a graded predicate with faction as the noun, or retired: "i don't know these things." (D15). Open.""",
"""Asked whether an agent is what works on cells, a cluster of cells, a graded predicate with faction as the noun, or retired: "i don't know these things." (D15). Open then. *Answered 2026-10-29 (TC-026, W-054; note 2026-11-14, TC-045, agent-written):* Will answered "3", choosing the reading that an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell; TC-044 rewords it under W-105: an agent drives what is expressed across cells. Not open."""),

# G11: G24 2026-10-22 note
("""Will's answers above are unchanged as history. *Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090)""",
"""Will's answers above are unchanged as history. *Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090) *Note 2026-11-14 (TC-045; agent-written):* the sentence of this note "A cell's height and direction may differ between moments" is history since W-090; a cell is the same point at every moment, and departure is measured from the surface at the cell's height."""),

# G12: G24 cylinder explanation
("""- The cylinder is itself a chosen cutoff. This is consistent with its candidate status under G11, and it is also a candidate cutoff for compatibility.""",
"""- The cylinder is itself a chosen cutoff. This is consistent with its candidate status under G11, and it is also a candidate cutoff for compatibility. *History: there is no cylinder (W-092: "No cylinder. No need for it"), so it is neither a candidate normalization nor a candidate cutoff.*"""),

# G13: G33 note
("""The interior adoption's rows are archived in place in RULES.md §E (TC-036), and its prose moved to `history/CURRENT-POSITION-superseded.md`. The Lean results stand as mathematics. The note above is kept as written, as history.
""",
"""The interior adoption's rows are archived in place in RULES.md §E (TC-036), and its prose moved to `history/CURRENT-POSITION-superseded.md`. The Lean results stand as mathematics. The note above is kept as written, as history.

*Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); W-090, W-103; agent-written):* the 2026-10-22 note's "once height and azimuth are free" is history since W-090. One condition built on the pairing is back in the approved text among the proved results: the cone, continued without end below A, is its own dual under it exactly at 45° (W-103: "yes with the fourth 45° equivalence added too"); for that one point W-103 sets aside W-091, and no meaning is given to the pairing.

## Open in the approved text (2026-11-14)

Agent-written ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); tracker #223). These are open in the approved text, or recorded beside it and not decided. Each is listed in the approved text's or the change record's words; no recommendation is made and no pick is stated.

| ID | Open question | Where it stands |
|---|---|---|
| O1 | **What L3 reads.** | The approved definition is unchanged: L3 compares the record at t′ with the record at t, and "Zero net change is a valid reading." Beside it ([TC-044](../changes/TC-044-the-model-as-he-holds-it.md), "What stays open") stands Will's sentence of 13 November, recorded, not approved: "L3 is the measure of the state's departure from the cone surface boundary. if that departure is zero there is no state". A standing configuration read at one moment, the change between two records, and the net exchange across the boundary over a window are three different quantities, linked by calculus and a balance law, and not interchangeable. Whether A is operative (L1), a measured zero, and no reading at all stay distinct: "Absence has no number. Missing evidence, inoperation, and measured zero remain distinct." See the candidate record on V as a projection (tracker #221). |
| O2 | **His question on A.** | Whether A "measures whether the system has state or not", beside the approved L1 (whether A is operative for the mapped space) and his remark that a State Law line about it "seems redundant" (TC-044, "What stays open"). Recorded; nothing changed. |
| O3 | **What the inside holds; how the two fields and the boundary behave.** | The approved text says what they are, in his words: the interior field of notional factspace, the expressionspace, a boundary that forms naturally. How they behave "is to be derived from how such things work in the natural world and then tested"; no law is chosen (W-105). |
| O4 | **The energy balance at the boundary.** | His sentence is his intended meaning of absorption, not a stipulated law; what is reflected, transmitted, dissipated and stored is to be derived from governing equations (W-095, W-105). |
| O5 | **The top point.** | The boundary extends to A without an imposed cutoff; "Whether the incident flux or any field vanishes at A remains to be derived." (W-099, W-105) |
| O6 | **The meaning of the 45° angles.** | "The meaning of the 45° angles remains open." The proved results give four equivalent 45° conditions and say none of what they mean (W-103). |
| O7 | **Containment of every cell; two cells at one point; cell size; a cell with activation 0.** | In Will's words: "Idk yet" (W-029); "unclear"; "i don't know these things." (approved §12). |
| O8 | **The drawing rule of the state space.** | "Its drawing rule stays open" (approved §2); the candidates once named are archived (W-086). |
"""),
]
