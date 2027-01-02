# theory/formalization/SIGNATURE.md: statements changed or marked (tracker #223, TC-045)

Agent-written (alpha-trion, for the head session `b7231f99`), 2026-11-14. Applied by `tools/apply.py` with `tools/edits_signature.py`. IDs (Σ-…) and section numbers are kept; one section (§7) is added at the end. SIGNATURE.md is not a register carrier; no row changes.

| # | Where | Old words | New words, or "marked history" | Now follows |
|---|---|---|---|---|
| S1 | status line | "**Status: every item in this file is PROPOSED.**" | encoding approved in five items (S52), not ratified; the blanket label does not reverse it (STATUS.md); ADDED stays added; cells, expression, no content as now approved | S52; STATUS.md line 10; W-090, W-093, W-105 |
| S2 | Basis column, R | "The *encoding* is still proposed." | "The encoding is approved in five items (S52), not ratified." | S52 |
| S3 | Σ-S8 `Content` | "What fills the space. Superseded as a unit" | marked history; no content (W-105 quoted); nothing fills a cell | W-018, W-105, W-090 |
| S4 | Σ-S8a `Agent` | W-008 definition, referent note, TC-026 "moves cells" | approved agent definition; W-008 marked history | W-054, W-105 (TC-044), S48, S54 |
| S5 | Σ-S9 `Expression` | "the fundamental unit ... superseded ... height and direction may differ between moments ... reads "cell"" | expression = what sits at a cell (W-093 quoted); `Cell` one fixed spot, same point every moment (W-018, W-090, W-101); `place e` = the point of the cell; Lean `Cells` gap pointed to LEAN.md §8; October reading marked history | W-093, W-018, W-090, W-101, W-020 |
| S6 | Σ-S15 basis | "Candidate: Will's fixed cylinder ... Whether the candidate ... stays a candidate is not decided" | no cylinder, so no cylinder normalization is a candidate; "No formula is selected"; G11 candidate marked history | W-092, S45 |
| S7 | Σ-C1 | W-088 and W-092 notes | one unit; 45° meaning open; no outer wall, no cylinder; W-088 marked history | approved §2; W-092 |
| S8 | Σ-F28 and its TC-030 line | "a cell's height and direction may differ between moments ... left as written until the carrier refresh" | marked history; the October reason itself history since W-090; this refresh named | W-105, W-090 |
| S9 | Σ-F26/F27/P14 and its TC-030 line | "whether it has one definite set of cells it moves ... waits on Will's answer" | marked history; agent drives what is expressed across cells; this refresh named | W-054, W-105 |
| S10 | Σ-F7 `config` | "(for cells, TC-020: the cells present, one point each ...)" | the expressions present, each at its position, each at a cell that is the same point every moment; TC-020 reading marked history | approved §2 (S47); W-090, W-093 |
| S11 | Σ-F8 | "No referent after TC-020 ... `Cells.present`" | `expresses` marked history (no content); `exprMoment` kept | W-105 |
| S12 | Σ-F9 `place` | "Where an expression sits: a point on or beyond" | "the point of its cell ... below A's level" | W-093, W-020 |
| S13 | Σ-F10 `stateSpace` | "The region the aggregate expression ... encloses. It contains ... every expression point ... reopened" | approved §2 wording (enclosing region determined from the configuration ...); containment not settled, "Idk yet"; drawing rule open | S50, S54, W-029 |
| S14 | Σ-F18 basis | "whether it may be computed from cells is open (D5) ... TC-027 ... D5 answered" | given from outside (W-055); no method, unit, aggregation or formula approved; D5 marked history | W-055 |
| S15 | Σ-P10 `HasState` | "Content has a state at s only if ..." | marked history (no content) | W-105 |
| S16 | Σ-P11 | "Content is compatible with A iff Applicable ... Candidate cutoff: Will's cylinder" | approved compatibility sentence ("A cell is compatible with A when it can be placed in A's space at all"); content and cylinder clauses marked history | S51, W-092, W-105 |
| S17 | §5 "No interior quantity" | "No modeled interior is required (§2)." | no symbol for the inside; the approved text's W-105 words; old sentence marked history | W-105 |
| S18 | §6 heading note | (ended "Σ-F34 was archived by TC-032.") | dated note: W-103's one self-duality condition; moving-cell rows history since W-090 | W-103, W-091, W-090 |
| S19 | Σ-P16 | "Bookkeeping for content events" | marked history | W-105, W-090 |
| S20 | new §7 | (none) | pointers, in the approved text's words, to what has no symbol here: two fields and boundary, surface conjecture, cast, arrivals add, trunk choices, top point, W-104, proved results | W-105, W-095, W-100, W-097, W-098, W-099, W-104, W-103 |

Left as they were: §0; Σ-S1 to Σ-S7, Σ-S10 to Σ-S14, Σ-S16 to Σ-S18; Σ-C2 to Σ-C6 (Σ-C5 quotes S13's "being filled", a source quotation); Σ-F1 to Σ-F6, Σ-F11 to Σ-F17, Σ-F19 to Σ-F25 (their formulas pass the guard: `V = L2 × L3`; `L3 := n ∘ rawChange` is a Lean definition the guard does not compare); Σ-P1 to Σ-P9, Σ-P12, Σ-P13; the archived rows of §6 (already marked).

Counts: restated 12 (S1, S2, S4, S5, S6, S7, S10, S12, S13, S14, S16, S17), marked history 7 (S3, S8, S9, S11, S15, S19, plus history clauses inside S4 to S7, S10, S14, S16, S17), notes or sections added 2 (S18, S20).

Checks after this document: guard clean on SIGNATURE.md; `check_docs.py` PASS; register unaffected.

**After review-223 (2026-11-14).** The old words above are abridged; every replaced passage, exactly as it stood at `main` `5cbe6e17`, is in [`theory/history/CARRIERS-superseded-20261114.md`](../../../theory/history/CARRIERS-superseded-20261114.md), under this table's numbers. The review's fixes to this document are listed in [ROUND2.md](ROUND2.md).
