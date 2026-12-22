# tracker #223, after review-223: per-file edits. FILES maps a path to its (old, new) pairs.
H = "theory/history/CARRIERS-superseded-20261114.md"
W101 = ('Will, W-101: "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are '
        'doing coordinate transformation which i want to make clear."')
C095 = ('the candidate record on V as a shadow, C-095 (`theory/conjectures/C-095-the-reading-v-as-a-shadow.md`, '
        'tracker #221; on the head branch at this writing)')
TC044_KINDS = ('They are different kinds of quantity: one compares two records; the other is read off one '
               'configuration (TC-044, "What stays open").')

FILES = {
"theory/formalization/SIGNATURE.md": [
("""**Status (2026-11-14, [TC-045](../changes/TC-045-carriers-restate-the-approved-text.md)):** Will approved the formal encoding in five items (S52, 2026-10-11), not ratified; the blanket PROPOSED label this file carried does not reverse that approval ([STATUS.md](STATUS.md)). Items marked **ADDED** stay added: no ruling supplies them. This file restates the approved text""",
"""**Status: every item in this file is PROPOSED.** Only Will's words change a status. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where a row here restates a RULES.md item, that item's status is RULES.md's. *Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); agent-written, tracker #223):* items marked **ADDED** stay added: no ruling supplies them. This file restates the approved text"""),
("""- **R**: the meaning is fixed by a ruling or by the approved text (cited). The encoding is approved in five items (S52), not ratified.""",
"""- **R**: the meaning is fixed by a ruling or by the approved text (cited). The encoding is PROPOSED here; RULES.md carries the approved encoding (S52)."""),
("""the same point at every moment at which it is present (W-018, W-090; "fixed" in the physics sense as a coordinate transformation, W-101).""",
"""the same point at every moment at which it is present (W-018, W-090; """ + W101 + """)."""),
("""There is no outer wall and no cylinder (W-092: "No cylinder. No need for it"). *History:* from 2026-11-10 to 2026-11-11 the cylinder was an invariant of the model (W-088); no symbol of this file encoded it. |""",
"""There is no outer wall and no cylinder (W-092: "No cylinder. No need for it"). *History:* from 2026-11-10 to 2026-11-11 the cylinder was an invariant of the model (W-088); no symbol of this file encoded it. The two dated notes that stood here (agent-written by the Claude Code session `62d1a55c`) are kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md). |"""),
("""*History:* Will's fixed cylinder was recorded on 2026-10-11 as the first candidate normalization (GAPS G11); `cylinderNorm` stays in Lean as mathematics. |""",
"""*History:* Will's fixed cylinder was recorded on 2026-10-11 as the first candidate normalization (GAPS G11); `cylinderNorm` stays in Lean as mathematics. The TC-037 note that stood here (agent-written by the Claude Code session `62d1a55c`) is kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md). |"""),
("""Arrivals add (W-097); the records' encoding carries the four trunk choices (W-098).""",
"""Asked whether the surface adds what arrives by the two arms, Will answered "Yes, it adds them" (the label of a reply button; typed or clicked not shown; W-097). The records' encoding carries the surface counted all the way round the centre line, stores that respond to arrivals per unit of surface and an even split between the two arms: choices from a plan another assistant wrote, kept by a session in its words, which Will accepted ("Ok I accept your objections", W-098)."""),
],
"theory/formalization/SYNTAX.md": [
("""**Status (2026-11-14, [TC-045](../changes/TC-045-carriers-restate-the-approved-text.md)):** Will approved the formal encoding in five items (S52, 2026-10-11), not ratified; the blanket PROPOSED label this page carried does not reverse that approval ([STATUS.md](STATUS.md)). This page types that encoding and adds no theory.""",
"""**Status: every item on this page is PROPOSED.** Only Will's words change a status. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where a rule here restates a RULES.md item, that item's status is RULES.md's. *Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); agent-written, tracker #223):* this page adds no theory."""),
],
"theory/formalization/ONTOLOGY.md": [
("""**Status (2026-11-14, [TC-045](../changes/TC-045-carriers-restate-the-approved-text.md)):** Will approved the formal encoding in five items (S52, 2026-10-11), not ratified; the blanket PROPOSED label this page carried does not reverse that approval ([STATUS.md](STATUS.md)). This page restates""",
"""**Status: every item on this page is PROPOSED.** Only Will's words change a status. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where an item here restates a RULES.md item, that item's status is RULES.md's. *Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); agent-written, tracker #223):* this page restates"""),
("""The machine-readable version is `ONTOLOGY.json`: 42 node types, 54 edge types and 34 invariants, each with its source and basis.""",
"""The machine-readable version is `ONTOLOGY.json`: 42 node types, 54 edge types and 34 invariants, each with its source and basis. *Note 2026-11-14 (TC-045; agent-written):* the diagram below has three nodes (IF, ES, QB: the interior field, the expressionspace, the quasi boundary of W-105) and four edges (sitsAt, insideOf, boundaryOf, "is the exterior") that `ONTOLOGY.json` does not hold."""),
("""the same point at every moment at which it is present (W-018, W-090; "fixed" in the physics sense as a coordinate transformation, W-101).""",
"""the same point at every moment at which it is present (W-018, W-090; """ + W101 + """)."""),
("""*Note 2026-11-14 (TC-045; agent-written):* the diagram's edge "placedAt" read until today""",
"""*Note 2026-11-14 (TC-045; agent-written):* this replaces a note of 2026-11-13 (agent-written; tracker #137, #212), kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md). The diagram's edge "placedAt" read until today"""),
("""*History (TC-020, W-008, W-024, W-026; ended by W-090, W-054, W-105):*""",
"""*History (TC-020, W-008, W-024, W-026; ended by W-090, W-054, W-105; the paragraph and its note of 2026-11-13, agent-written, tracker #137, #212, are kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md)):*"""),
],
"theory/formalization/RULES.md": [
("""(W-018, W-090, W-093; "fixed" in the physics sense is a coordinate transformation, W-101).""",
"""(W-018, W-090, W-093; """ + W101 + """)."""),
("""*History (ended by W-090):* **For cells (TC-020, W-024, W-026):**""",
"""*History (ended by W-090; the paragraph as it stood, with its note of 2026-11-13, agent-written, tracker #137, #212, is kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md)):* **For cells (TC-020, W-024, W-026):**"""),
],
"theory/formalization/LEAN.md": [
("""(3) the six proved results
of W-103 are theorems under stated encodings (`Trunk`, `ConeMirror`, `FoldCondition`, `ConeStateSpace`,
`ArrowRate`), candidate records that adopt nothing, and items 1 to 3 are about one instrument;""",
"""(3) the six proved results are in the
approved text (W-103) as theorems under the encodings stated with them, none a law, items 1 to 3 about one
instrument; the Lean modules that carry them (`Trunk`, `ConeMirror`, `FoldCondition`, `ConeStateSpace`,
`ArrowRate`) are candidate encodings that adopt nothing;"""),
],
"theory/formalization/GAPS.md": [
("""A standing configuration read at one moment, the change between two records, and the net exchange across the boundary over a window are three different quantities, linked by calculus and a balance law, and not interchangeable. Whether A is operative""",
TC044_KINDS + """ Whether A is operative"""),
("""See the candidate record on V as a projection (tracker #221). |""",
"""See """ + C095 + """. |"""),
("""| O7 | **Containment of every cell; two cells at one point; cell size; a cell with activation 0.** | In Will's words: "Idk yet" (W-029); "unclear"; "i don't know these things." (approved §12). |""",
"""| O7 | **Containment of every cell; two cells at one point; coverage beside L2; cell size; a cell with activation 0.** | In Will's words: "Idk yet" (W-029); "unclear"; "i'm not sure on 2"; "i don't know these things." (approved §12). |"""),
("""**RULED, not ratified:** the raw change is the residual volume at t′ minus the residual volume at t, and L3(W) = n(gap at t′ − gap at t). This is the approved text's form (S45).""",
"""**RULED, not ratified:** the raw change is the residual volume at t′ minus the residual volume at t, and L3(W) = n(gap at t′ − gap at t). This is the approved text's form (S45). *Record note 2026-11-14 (TC-045; agent-written):* the session's wording of 2026-10-11 wrote the formula through rawChange; it is restated here for the formula guard and kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md)."""),
("""*History: there is no cylinder (W-092).*""",
"""*History: there is no cylinder (W-092).* *Record note 2026-11-14 (TC-045; agent-written):* this is the reading as put to Will in Q5a, before his "your recommendation is correct"; its formula is restated in words for the formula guard, and the line as put is kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md)."""),
("""L3(W) = n(gap at t′ − gap at t), each gap read from the record at that end. Records in between""",
"""L3(W) = n(gap at t′ − gap at t), each gap read from the record at that end (the session's wording of 2026-10-11, restated for the formula guard, is kept in [the carriers' history file](../history/CARRIERS-superseded-20261114.md)). Records in between"""),
("""L3(W) = n(gap at t′ − gap at t), each gap as the record at that end shows it. Record accuracy""",
"""L3(W) = n(gap at t′ − gap at t), each gap as the record at that end shows it (the session's wording of 2026-10-11, restated for the formula guard, is kept in [the carriers' history file](../history/CARRIERS-superseded-20261114.md)). Record accuracy"""),
],
"theory/THEORY.md": [
("""A standing configuration read at one moment, the change between two records, and the net exchange across the boundary over a window are three different quantities, linked by calculus and a balance law; they are not interchangeable. See also the candidate record on $V$ as a projection (tracker #221).""",
TC044_KINDS + """ See also """ + C095 + """."""),
("""Will, 2026-11-10: "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone." (W-100). Whether this cast is a law or part of the conjecture is not decided. The surface adds up what arrives by the two arms (W-097: "Yes, it adds them"). The records' encoding also carries the surface counted all the way round the centre line, stores that respond to arrivals per unit of surface and an even split between the two arms (W-098).""",
"""Will, 2026-11-10: "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone." (W-100). Asked whether the surface adds what arrives by the two arms, Will answered "Yes, it adds them" (the label of a reply button; typed or clicked not shown; W-097). The records' encoding also carries the surface counted all the way round the centre line, stores that respond to arrivals per unit of surface and an even split between the two arms: choices from a plan another assistant wrote, kept by a session in its words, which Will accepted ("Ok I accept your objections", W-098)."""),
("""The approved text leaves open, in Will's words, two cells at one point ("unclear"), cell size and the presence of a cell with zero activation in the configuration ("i don't know these things."; TC-020, D8, D13, D14).""",
"""The approved text leaves open, in Will's words, two cells at one point ("unclear"), coverage beside $L2$ ("i'm not sure on 2"), cell size and the presence of a cell with zero activation in the configuration ("i don't know these things."; TC-020, D8, D11, D13, D14)."""),
("""Since W-093 expression is again the word for what sits at a cell: not a unit, and not the cell. The word is used in that sense throughout""",
"""TC-023's dated qualification of 2026-10-27, which listed the three kinds of place where the noun then stood, is kept word for word in [the carriers' history file](history/CARRIERS-superseded-20261114.md). Since W-093 expression is again the word for what sits at a cell: not a unit, and not the cell. The word is used in that sense throughout"""),
("""Will answered "3" on 2026-10-29, choosing this reading (W-054); the words "drives what is expressed across cells" are TC-044's under W-105, where the reading put to him said "moves cells".""",
"""Will answered "3" on 2026-10-29, choosing this reading (W-054); the words "drives what is expressed across cells" are TC-044's under W-105, where the reading put to him was that an agent "is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell"."""),
("""W-092 replaced it; W-088's sentence of the theory text is archived in [`history/CURRENT-POSITION-superseded.md`](history/CURRENT-POSITION-superseded.md).""",
"""W-092 replaced it; W-088's sentence of the theory text is archived in [`history/CURRENT-POSITION-superseded.md`](history/CURRENT-POSITION-superseded.md). The two dated notes that stood here (the second agent-written by the Claude Code session `62d1a55c`) are kept word for word in [the carriers' history file](history/CARRIERS-superseded-20261114.md)."""),
("""W-090 withdrew W-024 to W-026; that picture of cells travelling is history.""",
"""W-090 withdrew W-024 to W-026; that picture of cells travelling is history. The paragraph as it stood, with its note of 2026-11-13 (agent-written; tracker #137, #212), is kept word for word in [the carriers' history file](history/CARRIERS-superseded-20261114.md)."""),
("""*History:* from TC-020 (2026-10-22) until W-090, item 2 was read "what counts as a cell, and how cell identity is tracked across records", with identity by label (W-026).""",
"""*History:* from TC-020 (2026-10-22) until W-090, item 2 was read "what counts as a cell, and how cell identity is tracked across records", with identity by label (W-026). The note that stood here, with its dated note of 2026-11-10 (agent-written, session `62d1a55c`), is kept word for word in [the carriers' history file](history/CARRIERS-superseded-20261114.md)."""),
],
}
