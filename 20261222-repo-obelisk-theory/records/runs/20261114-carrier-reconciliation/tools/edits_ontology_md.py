# tracker #223: ONTOLOGY.md edits under TC-045 (W-105). Each pair is (old, new).
EDITS = [
("""# Obelisk — formal ontology (draft 1, PROPOSED)
""",
"""# Obelisk — formal ontology (draft 1)

**Status (2026-11-14, [TC-045](../changes/TC-045-carriers-restate-the-approved-text.md)):** Will approved the formal encoding in five items (S52, 2026-10-11), not ratified; the blanket PROPOSED label this page carried does not reverse that approval ([STATUS.md](STATUS.md)). This page restates the approved text and adds no theory. Since W-090, W-093 and W-105: a cell is one fixed spot, the same point at every moment at which it is present; expression is what sits at a cell; there is no content; the inside, the outside and the boundary are what Will says they are, with no law of either field or of the boundary chosen.
"""),

("""**Cell rulings applied, 2026-10-22 ([TC-020](../changes/TC-020-cells-are-the-fundamental-units.md)):** the unit is the cell (node `Cell`); `Content` and `Expression` stay as superseded units;""",
"""**Cell rulings applied, 2026-10-22 ([TC-020](../changes/TC-020-cells-are-the-fundamental-units.md); history where W-090, W-093 and W-105 ended it):** the unit is the cell (node `Cell`); `Content` and `Expression` stay as superseded units (since W-093 expression is again what sits at a cell, and since W-105 there is no content);"""),

("""  CL[Cell<br/>the fundamental unit, TC-020<br/>one point per moment, h < 1]
  CT[Content<br/>superseded as a unit, TC-020]
  E[Expression<br/>superseded as a unit, TC-020]""",
"""  CL[Cell<br/>the unit of space, one fixed spot, W-093<br/>the same point at every moment, W-090<br/>h < 1]
  CT[Content<br/>history: there is no content, W-105]
  E[Expression<br/>what sits at a cell, W-093<br/>not a unit]
  IF[Interior field of notional factspace<br/>own dynamics, W-105<br/>no law chosen]
  ES[Expressionspace, the exterior<br/>own dynamics, W-105<br/>no law chosen]
  QB[Quasi boundary<br/>forms naturally, W-105<br/>what had been called the surface]"""),

("""  AGT[Agent<br/>works on content;<br/>reference configuration<br/>as attractor]""",
"""  AGT[Agent<br/>drives what is expressed across cells, W-054, W-105;<br/>reference configuration<br/>as attractor]"""),

("""  CL -- "placedAt: one point outside the cone per moment present; height and direction may change between moments" --> X""",
"""  CL -- "placedAt: one fixed point on or outside the cone, the same at every moment present" --> X
  E -- "sitsAt (W-093)" --> CL
  IF -- "insideOf" --> C
  QB -- "boundaryOf" --> IF
  ES -- "is the exterior" --> X"""),

("""  CT -. "fills (superseded)" .-> X
  AGT -- "associated content (1..*); referent open, D4; answered TC-026, W-054" --> CT""",
"""  CT -. "fills (history: no content, W-105; nothing fills a cell, W-090)" .-> X
  AGT -- "drives what is expressed across" --> CL
  AGT -. "associated content (history: W-008; answered by W-054)" .-> CT"""),

("""  E -. "locatedIn (superseded: the content ray is withdrawn)" .-> X
  E -. "expresses (G07; superseded)" .-> CT""",
"""  E -. "locatedIn (history: the content ray is withdrawn)" .-> X
  E -. "expresses (G07; history: no content)" .-> CT"""),

("""  L1((L1 ∈ 0,1))
  L2((L2))
  L3((L3 ∈ −1,1))""",
"""  L1(("L1 ∈ {0, 1}"))
  L2((L2))
  L3(("L3 ∈ [−1, 1]"))"""),

("""  %% interior layer (G32, G33); archived 2026-11-10 (TC-036, W-091): the nodes and edges of this layer are history, not theory (agent-written note, session 62d1a55c)""",
"""  %% interior layer (G32, G33); archived 2026-11-10 (TC-036, W-091): the nodes and edges of this layer are history, not theory (agent-written note, session 62d1a55c); 2026-11-14 (TC-045, W-103): the cone's self-duality under the pairing is back among the proved results for that one point only; the inside is now the interior field above (W-105)"""),

("""*Note 2026-11-13 (agent-written; tracker #137, #212), on the diagram's edge "placedAt: one point outside the cone per moment present; height and direction may change between moments":* Will: "cell is "a fixed place"." (W-090)""",
"""*Note 2026-11-14 (TC-045; agent-written):* the diagram's edge "placedAt" read until today "one point outside the cone per moment present; height and direction may change between moments"; that wording is history since W-090 (Will: "cell is "a fixed place"."). The nodes IF, ES and QB restate W-105's sentences in the approved text; the edges between them name only what those sentences say (the interior field and its quasi boundary, "what you had been referring to as surface"; "the exterior is the expressionspace"). No law is drawn."""),

("""**Filling layer.** The unit is the cell (Will, 2026-10-22: "it's "cells" and those are the fundamental units."; TC-020). A cell has a label and, at each moment at which it is present, one point on or outside the lateral surface below A's level; its height and direction may differ between moments, and a turned cell is the same cell. Content and expression are no longer units; their nodes stay as history. An agent works on content such that, to some varying degree, it is expressed (W-008); that definition now has no referent and what an agent is is open (D4, "Unsure"). Answered 2026-10-29 (TC-026, W-054, "3"): an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell. Its reference configuration is a target pattern distinct from the present configuration and A;""",
"""**Filling layer.** (The name is kept for the layer; nothing fills a cell.) The cell is the unit of space: one fixed spot, the same as a pixel or voxel (W-093), at a point on or outside the lateral surface below A's level, the same point at every moment at which it is present (W-018, W-090; "fixed" in the physics sense as a coordinate transformation, W-101). Expression is what sits at a cell (W-093); it is not a unit. There is no content: "there is no more "content". Content is newtonian physics thinking. the space exists or does not. the space may have expression." (W-105). What is spread over the system is, in Will's words, "an interior field of notional factspace with its own dynamics and quasi boundary (what you had been referring to as surface)."; "the exterior is the expressionspace with its own dynamics."; and of the boundary, "in systems wherever you look there are boundaries that form naturally". How they behave is to be derived from the natural world and tested; no law of either field or of the boundary is chosen (W-105). An agent is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed, and is not itself a cell (W-054; TC-044's words under W-105). Its reference configuration is a target pattern distinct from the present configuration and A;"""),

("""Geometric aggregate, residual and interior constructions use configuration only; no trace-sensitive geometry or universal response law is adopted (TC-016; S54). *Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090)""",
"""Geometric aggregate, residual and interior constructions use configuration only; no trace-sensitive geometry or universal response law is adopted (TC-016; S54). *History (TC-020, W-008, W-024, W-026; ended by W-090, W-054, W-105):* from 2026-10-22 a cell had a label and one point per moment whose height and direction might differ between moments, a turned cell being the same cell; content and expression were no longer units; the agent was W-008's "works on content such that, to some varying degree, it is expressed", with no referent until W-054."""),

("""- L3 is built from two residual volumes and the unselected normalization.""",
"""- L3 is built from two residual volumes, the gap at t′ and the gap at t, and the unselected normalization; L3(W) = n(gap at t′ − gap at t), with L3 ∈ [−1, 1]. Whether A is operative (L1), a measured zero (a reading with positive L2 and no net change) and no reading at all stay distinct: "Absence has no number. Missing evidence, inoperation, and measured zero remain distinct." (approved §4)."""),

("""A reading uses two records, at t′ and at t. "Exactly one verdict per window" is the target theorem, and it waits on G01 and G02.""",
"""A reading uses two records, at t′ and at t. "Exactly one verdict per window" is the target theorem T1; G01 and G02, on which it waited, were ruled on 2026-10-11."""),

("""- Will's working ontology, "reality (interior) / representation (surface) / expression (outside)", is recorded as his explanation. Its wording is open (WILL-REMARKS.md); since TC-020 the outside is filled by cells.""",
"""- Will's working ontology, "reality (interior) / representation (surface) / expression (outside)", is recorded as his explanation. Its wording is open (WILL-REMARKS.md). *Note 2026-11-14 (TC-045; agent-written):* the clause that stood here, "since TC-020 the outside is filled by cells", is history: nothing fills a cell (W-090, W-105). His sentences of 13 and 14 November in the approved text (W-105, the filling layer above) now say what the inside, the outside and the boundary are."""),
]
