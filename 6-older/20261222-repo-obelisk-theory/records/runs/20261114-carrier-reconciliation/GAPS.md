# theory/formalization/GAPS.md: statements changed or marked (tracker #223, TC-045)

Agent-written (alpha-trion, for the head session `b7231f99`), 2026-11-14. Applied by `tools/apply.py` with `tools/edits_gaps.py`. Gap ids, the table and every section heading are kept; one section is added at the end. GAPS.md is a record of questions put to Will and his answers: his quoted words are untouched; the agent-written "RULED, not ratified" summaries that carried a formula in another form are restated in the approved form. Not a register carrier.

| # | Where | Old words | New words, or "marked history" | Now follows |
|---|---|---|---|---|
| G1 | header status | "... G27 RULED; G28 closed without a choice (Will, 2026-10-11). All others OPEN." | every row RULED or closed, as its Answer column says; later changes noted per gap; today's opens in the last section; old line kept as *History* | the table's own Answer column; TC-044 |
| G2 | table, G27 answer | "agents are clusters of content. **RULED.**" | adds *History since W-054 and W-105*: agent drives what is expressed across cells | W-054, W-105 |
| G3 | G12, ruling (old line 95; guard) | "rawChange(W) = residual volume at t′ − residual volume at t, and L3(W) = n(rawChange(W))" | "the raw change is the residual volume at t′ minus the residual volume at t, and L3(W) = n(gap at t′ − gap at t). This is the approved text's form (S45)." | S45; guard |
| G4 | G11, reading Q5a (old line 111; guard) | "The candidate normalization is L3(W) = (gap at t′ − gap at t) / (cylinder volume − cone volume)." | the same construction in words, marked history: no cylinder | W-092; guard |
| G5 | G11, the TC-037 note | "Whether the candidate normalization ... stays a candidate is not decided by W-092's words" | the candidate is history; no formula selected; old note's sentence marked history | W-092, S45 |
| G6 | G16, ruling (old line 127; guard) | "L3(W) = n(gap in the record at t′ − gap in the record at t)." | "L3(W) = n(gap at t′ − gap at t), each gap read from the record at that end." | S45; guard |
| G7 | G13, ruling (old line 158; guard) | "L3(W) = n(gap shown in the record at t′ − gap shown in the record at t)." | "L3(W) = n(gap at t′ − gap at t), each gap as the record at that end shows it." | S45; guard |
| G8 | G07, after the recommendation | (none) | note: the G07 ruling is history (cell the unit, expression what sits at a cell, no content) | W-018, W-090, W-093, W-105 |
| G9 | G21, after the recommendation | (none) | note: "an agent is a cluster of content" history; the configuration sentence in the approved words | W-054, W-105 |
| G10 | G27, the 2026-10-22 note | "... (D15). Open." | "Open then." plus the W-054 answer and TC-044's rewording; "Not open." | W-054, W-105 |
| G11 | G24, the 2026-10-22 note | (bare W-090 quote) | note: "A cell's height and direction may differ between moments" history since W-090 | W-090 |
| G12 | G24, Will's explanation | "it is also a candidate cutoff for compatibility" | marked history: no cylinder, neither candidate normalization nor cutoff | W-092 |
| G13 | G33, end; new section "Open in the approved text (2026-11-14)" | (none) | note: "once height and azimuth are free" history; W-103's one condition. New table O1 to O8: what L3 reads (approved definition unchanged; his 13 November sentence recorded, not approved; three quantities not interchangeable; L1, measured zero and no reading distinct; pointer to the candidate record on V as a projection, tracker #221); his question on A; what the inside holds and how the fields and boundary behave; the energy balance; the top point; the 45° meaning; containment, two cells at one point, cell size, activation-0 cell; the drawing rule | TC-044 "What stays open"; W-105, W-095, W-099, W-103, W-029, W-086; approved §2, §12; coordinator's guidance items 2 and 3 |

Left as they were: every quotation of Will; the G01 to G06, G08 to G10, G14, G18, G25, G26, G28, G29 sections; the G11 reading lines other than the formula (they are the record of what was put to him, and the cylinder lines sit under the history note G5 and the line G4); the history of G27 (Q9 to Q10b and the formal wording), which the G10 note now closes.

Counts: restated 5 (G1, G3, G6, G7, G10), marked history 6 (G2, G4, G5, G8, G9, G11, G12, counting G4 and G5 together), added 1 section (G13, eight open items).

Checks after this document: `check_state_law.py` exit 0, "carriers: 8; formulas compared: 27; differing: 0" (all six formula lines of the brief now agree; LEAN.md and current.md stated none that differed).

**After review-223 (2026-11-14).** The old words above are abridged; every replaced passage, exactly as it stood at `main` `5cbe6e17`, is in [`theory/history/CARRIERS-superseded-20261114.md`](../../../theory/history/CARRIERS-superseded-20261114.md), under this table's numbers. The review's fixes to this document are listed in [ROUND2.md](ROUND2.md).
