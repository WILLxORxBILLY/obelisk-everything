# theory/formalization/SYNTAX.md: statements changed or marked (tracker #223, TC-045)

Agent-written (alpha-trion, for the head session `b7231f99`), 2026-11-14. Applied by `tools/apply.py` with `tools/edits_syntax.py`. Rule names and section numbers kept; §5 added. Not a register carrier.

| # | Where | Old words | New words, or "marked history" | Now follows |
|---|---|---|---|---|
| X1 | title | "(draft 1, PROPOSED)" | "(draft 1)" with a status paragraph: encoding approved (S52), not ratified; the blanket label does not reverse it | S52; STATUS.md |
| X2 | §1 sorts | "`Content`, ... (TC-020: ... superseded ...; the agent's referent is open, D4) [... it moves cells toward a target pattern]" | the sorts as now approved (cell one fixed spot, expression what sits at a cell, agent drives what is expressed); `Content` and D4 marked history | W-093, W-054, W-105 |
| X3 | T-Pl | "`place c s` ... (with a moment argument)" | `place c`, the same point at every moment; the moment-indexed form marked history, Lean gap pointed to LEAN.md §8 | W-090, W-020, W-093 |
| X4 | T-Ray | "height and direction may differ between moments. Kept as history." | marked history, the October reason itself history since W-090 | W-105, W-090 |
| X5 | interior terms note | (as was) | dated note: W-103's one self-duality condition; no rule restored | W-103, W-091 |
| X6 | `GoalDirected` gloss | "the expressions of agent g's content ... (Cell reading ... moves cells ...)" | agent drives what is expressed across cells; G27 and TC-026 readings marked history | W-054, W-105 |
| X7 | new §5 | (none) | what this page does not type, with pointers; T-L3 types the approved L3, the open question recorded in GAPS.md | W-105, W-095, W-100, W-097, W-098, W-099, W-104, W-103; TC-044 "What stays open" |

Left as they were: §2 terms and the typing rules T-L1, T-L2, T-L3, T-V, T-Out, T-Win, T-Rec, T-Sec5, T-Ax; §3 formulas; §4 abbreviations (`rawChange` as earlier gap minus later gap agrees with the approved L3).

Counts: restated 3 (X1, X2, X6), restated with history 2 (X3, X4), notes or sections added 2 (X5, X7).

Checks: guard clean on SYNTAX.md; docs check run with the next document.

**After review-223 (2026-11-14).** The old words above are abridged; every replaced passage, exactly as it stood at `main` `5cbe6e17`, is in [`theory/history/CARRIERS-superseded-20261114.md`](../../../theory/history/CARRIERS-superseded-20261114.md), under this table's numbers. The review's fixes to this document are listed in [ROUND2.md](ROUND2.md).
