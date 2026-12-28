# theory/formalization/ONTOLOGY.md and ONTOLOGY.json: statements changed or marked (tracker #223, TC-045)

Agent-written (alpha-trion, for the head session `b7231f99`), 2026-11-14. ONTOLOGY.md by `tools/apply.py` with `tools/edits_ontology_md.py`, then two node labels rewritten by hand (O8). ONTOLOGY.json is not generated from the page or the page from it; both are edited, the JSON by `tools/edit_ontology_json.py` (round trip checked byte-identical first; every changed field with its old and new value is in [ONTOLOGY-json-changes.txt](ONTOLOGY-json-changes.txt)) and `tools/fix_ontology_escapes.py` (a doubled escape in two strings undone). Node, edge and invariant ids are kept; the node, edge and invariant counts on the page's line 3 refer to the JSON and are unchanged. Not register carriers.

## ONTOLOGY.md

| # | Where | Old words | New words, or "marked history" | Now follows |
|---|---|---|---|---|
| O1 | title | "(draft 1, PROPOSED)" | "(draft 1)" with a status paragraph (S52; the two fields and boundary; no content) | S52; STATUS.md; W-090, W-093, W-105 |
| O2 | cell rulings note | "`Content` and `Expression` stay as superseded units" | marked as history where W-090, W-093, W-105 ended it | W-093, W-105 |
| O3 | diagram nodes CL, CT, E | "one point per moment"; "superseded as a unit" | CL one fixed spot, same point every moment; CT history, no content; E what sits at a cell | W-093, W-090, W-105 |
| O4 | diagram, new nodes IF, ES, QB | (none) | interior field of notional factspace, expressionspace, quasi boundary, each "no law chosen" | W-105 |
| O5 | diagram node AGT | "works on content" | "drives what is expressed across cells" | W-054, W-105 |
| O6 | edge placedAt and new edges | "one point outside the cone per moment present; height and direction may change between moments" | "one fixed point on or outside the cone, the same at every moment present"; new edges sitsAt, insideOf, boundaryOf, "is the exterior" naming only what W-093 and W-105 say | W-090, W-093, W-105 |
| O7 | edges fills, associated content, locatedIn, expresses | "superseded"; agent's "associated content (1..*)" | fills, associated content, locatedIn, expresses marked history; agent "drives what is expressed across" cells | W-090, W-105, W-054 |
| O8 | quantity nodes L1, L3 | `L1((L1 ∈ 0,1))`, `L3((L3 ∈ −1,1))` | `L1(("L1, 0 or 1"))`, `L3(("L3, with values from −1 to 1"))` (the guard read "L3 ∈ −1" as a wrong range; a bracketed interval inside a Mermaid circle node would carry the label's closing quote into the formula) | guard; approved §4 |
| O9 | interior layer comment | archived note | adds W-103's one condition and the inside as the interior field | W-103, W-105 |
| O10 | note under the diagram | bare W-090 quote on the old placedAt wording | the old wording marked history; IF, ES, QB explained as restating W-105, no law drawn | W-090, W-105 |
| O11 | walk-through, filling layer | label, point per moment, may differ, turned cell; agent W-008 with D4, then "moves cells" | cell, expression, no content, the two fields and boundary in his words, agent as approved; the October picture moved to a *History* sentence at the paragraph's end | W-093, W-018, W-090, W-101, W-105, W-054 |
| O12 | walk-through, quantity layer | "L3 is built from two residual volumes and the unselected normalization." | adds the approved formula and range, and the three things kept apart ("Absence has no number ...") | S45, approved §4; coordinator's guidance item 2 |
| O13 | walk-through, verdict layer | "it waits on G01 and G02" | "G01 and G02 ... were ruled on 2026-10-11" | GAPS G01, G02 |
| O14 | interior layer, last bullet | "since TC-020 the outside is filled by cells" | marked history; W-105 now says what inside, outside and boundary are | W-090, W-105 |

## ONTOLOGY.json (17 fields)

| # | Field | Change | Now follows |
|---|---|---|---|
| J1 | `status` | "PROPOSED" to "APPROVED in five items (S52, 2026-10-11), not ratified" | S52 |
| J2 | `status_rule` | blanket PROPOSED removed; how to read cell, expression, content now | S52; W-090, W-093, W-105 |
| J3 | ReferenceCone `status_note` | W-088/W-092 notes to "no outer wall and no cylinder", W-088 history | W-092 |
| J4 | Exterior `plain` | "being filled" to the expressionspace (W-105), "filled" history | W-105, W-090 |
| J5 | Content `plain` | "What fills the space." marked history; no content | W-105 |
| J6 | Cell `plain` | label, point per moment, may differ, turned cell to one fixed spot, same point every moment; old picture history | W-093, W-018, W-090, W-101 |
| J7 | L2 `plain`, `status_note` | S24 gloss "content filling the space" marked history; given from outside; W-082/W-083 pointer | W-019, W-027, W-055, W-082, W-083 |
| J8 | Agent `plain`, `referent_note` | W-008 definition to the approved definition; W-008 and "moves cells" history | W-054, W-105 |
| J9 | Normalization candidate fixedCylinder `status_note` | "Whether this normalization stays a candidate is not decided" to history, not a candidate | W-092, S45 |
| J10 | edge fills `status_note` | "cells fill the exterior" marked history | W-090, W-105 |
| J11 | edge placedAt `out`, `plain` | "1 per moment present", "may differ between moments" to the same point at every moment; old words history | W-090, W-093 |
| J12 | edge presentAt `plain` | identity by label to "Each application declares cell identity across records."; label history | approved §2; W-090 |
| J13 | invariant I34 `plain` | "A cell's height and direction may differ between moments" marked history; departure at the cell's height | W-090 |
| J14 | `cell_rulings_2026_10_22.scope` | appended: W-090, W-093, W-105 history; D12 answered by W-082 as CLAUDE.md records it; D2, D8, D13, D14 open per approved §12 | W-090, W-093, W-105, W-082; approved §12 |

Left as they were in the JSON: the edge 39 and invariant 23 status notes (their D4 and D5 openings are followed in the same note by the answers, W-054 and W-055), the fixedCylinder `definition` (kept as the history of the candidate, marked by J9), node and edge structure.

Counts: ONTOLOGY.md restated 9, marked history 5 (O2, O7, O10, O14 and the history part of O11), added 1 (O4). ONTOLOGY.json 17 fields: restated 11, marked history 6.

Checks after this document: guard clean on ONTOLOGY.md (ONTOLOGY.json is not a guard carrier); `check_docs.py` run below.

**After review-223 (2026-11-14).** The old words above are abridged; every replaced passage, exactly as it stood at `main` `5cbe6e17`, is in [`theory/history/CARRIERS-superseded-20261114.md`](../../../theory/history/CARRIERS-superseded-20261114.md), under this table's numbers. The review's fixes to this document are listed in [ROUND2.md](ROUND2.md).
