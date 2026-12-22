# TC-024 Register notes for six approved rows whose carrier lines TC-020 amended; no carrier wording changed

```text
id: TC-024
status: applied
from: [TC-020, TC-021, TC-022, TC-023]
touches: [CLAIMS.jsonl rows CL-029, CL-044, CL-045, CL-104, CL-179, CL-203 (one tc_applied field each)]
level: core
ruling: none new; applies TC-020's W-016, W-018 and W-020, and cites W-014, W-019 and W-031 where a row's note names them (head session obelisk-head-handover-a8d468, 2026-10-27, tracker #60)
```

tracker #60. Owner alpha-trion (second instance). Reviewer starscream (`records/runs/20261027-register-reconciliation/review.md`, pass with changes, 8 findings; F2 to F6 and F8 applied, listed under Errata below; F1, the research contract re-pin, is ratchet's; F7 is a tooling note for the head). Run folder `records/runs/20261027-register-reconciliation/` (RECONCILIATION.md has one row per difference; RESULTS.md has the checks). First committed by the head at `ebfede1`; the errata below are applied after it.

## Context

`claims_register.py check --statements` (tracker #57) compares the committed register with an in-memory rebuild from the carriers. At `3213efc` it reported 53 differences; at `f42b7f8`, after #59 registered `cell-admissibility` in the claim map, it reports 54. Twenty are approved rows whose carrier line was amended after the last build, almost all by TC-020's dated notes. Sixteen of those twenty already carry a hand note (`tc_applied` or `tc_note`) saying how the amendment bears on the row. Four do not: CL-029, CL-104, CL-179 and CL-203. Two more approved rows, CL-044 and CL-045, are in the same position but were not counted among the twenty: each has a second, unamended carrier copy, so a rebuild keeps them live and shows only an added row (CL-223, CL-224) at the amended line.

This record adds one note to each of those six rows, in the form #40 (TC-022) and #47 (TC-023) used. It adopts nothing, changes no statement, status or approval, and changes no carrier.

### The picture, before and after

Nothing about the shape changes. Take a cell beside the cone, just below the level of the top point, and imagine sliding it straight out until it is level with the top point.

- **Before.** The register's row for the axiom that places cells (CL-104, "on or beyond the reference surface and is not the apex") would still admit the slid point: it is outside the cone and it is not the apex. The carrier line beside it already said that, for cells, a point level with A is not an occupant at all (Will, W-020: "In theory, sliding straight out would constitute another A altogether"). A reader of the register alone did not see that.
- **After.** The row's note says it. The set of places a cell may occupy is the same as before this record (outside the cone and below A's level, as TC-020 already ruled); every drawn region and every volume is unchanged. Only the register now tells its reader what the carrier already told.

The other five notes are of the same kind: each says what the amended carrier line now adds, and why the row's approved wording still stands beside it.

## Will's rulings relied on (verbatim, from TC-020 and APPROVALS.jsonl)

| key | Will's words | used for |
|---|---|---|
| W-016 (R1) | "no, nothing can be placed inside the cone." | CL-104: restates A13's first part for cells, adds no restriction |
| W-018 (R3) | "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units." | CL-029 (the section 2a reading sentence), CL-045 (the agent's referent) |
| W-020 (R5) | "In theory, sliding straight out would constitute another A altogether" (clarified "Wait I thought you meant level with A") | CL-104, CL-179: the cell domain is height below 1 |
| W-019 (R4) | "activation is what L2 is measuring." | CL-044: cited as not deciding whether L2 may be computed from cells |
| W-014 | "1" (trace power, TC-018) | CL-203: the row's own ruling, untouched by the appended summary |
| W-031 | "Keep the tent as the working default; let a test on real motion decide the drawing." | CL-203: the drawing stays unselected; no carrier changed |
| W-016 to W-029 | as recorded in TC-020 | CL-203: the summary TC-020 appended to its carrier line carries these tags |

The two open questions the notes point to are TC-020's, not rulings: D4 (what an agent is now; Will: "Unsure") and D5 (whether L2 may be computed from cells; Will: "Unsure"). Both are Will's decision under tracker #9.

## Edits applied

`theory/CLAIMS.jsonl`, six lines. Each edited line is the old line with `, "tc_applied": {...}` inserted before the final brace. No key is removed or reordered and no value changes; the script (`records/runs/20261027-register-reconciliation/add_notes.py`) asserts, for each row, that deleting the new field gives back the parsed row unchanged. Every note has `tc: TC-024`, `tracker: #60`, `authority.tc: TC-020`, and says "Status and statement unchanged". The full note texts are in the rows.

| row | register line | carrier line amended | what the amendment adds | why the row's statement stands |
|---|---|---|---|---|
| CL-029 | 29 | CURRENT-POSITION 77 | TC-020's sentence: the occupant is the cell; "expression" in section 2a is the adoption's wording and reads "cell" except where a bullet is marked inapplicable | the statement names no unit; RULES section E still holds the adopted formal statements, with dated notes beside the rows they qualify |
| CL-044 | 44 | CURRENT-POSITION 120 (154 unchanged) | D5 put to Will: "Unsure"; "Until ruled, this line stands" | the note opens a question and reverses nothing |
| CL-045 | 45 | CURRENT-POSITION 122 (247 unchanged) | "(The agent's referent is open after TC-020, D4.)" | S48's words; no ruling reverses the clause on L2; the referent waits on D4 |
| CL-104 | 104 | RULES 29 (A13) | for cells, height below 1 (W-016, W-020) | true as written; narrower for cells |
| CL-179 | 179 | RULES 159 (E4) | A13 "narrowed for cells to height < 1 by TC-020, W-020" | a true record of what the October 12 adoption left unchanged |
| CL-203 | 203 | CURRENT-POSITION 271 | TC-020's summary of the cell rulings and the drawing field | the trace ruling (W-014) is untouched; the drawing stays open (W-031 changed no carrier) |

## Not changed, and why

- **No carrier wording.** The reconciliation found no carrier line whose present wording a recorded ruling makes false without a note beside it. In particular, **RULES.md line 139** keeps "The hull, shadow and reach rules are **candidates**." followed by the TC-020 note that the hull is no longer a candidate (W-028). RULES.md line 3 states that file's convention ("Will's approved wording is kept in place with a dated note where it is superseded"), and TC-021 left line 139 under it on purpose, editing the register rows CL-166 and `exterior-links` instead. The line is accurate about the hull. It is not settled about the reach: its approved words still name the reach as a candidate, while its dated note's list (shadow, sector, Minkowski, fin) omits it, and no ruling removes it. That is the disagreement put to Will (RECONCILIATION.md, Q1), so it is a question for him, not a wording fix. Deleting "hull," from it would depart from the stated convention and would not remove the check's difference: a rebuild would still copy the appended note into `exterior-links`.
- **Rows that already carry a note covering their amendment** (sixteen of the twenty, and the four hand-retired rows CL-006, CL-101, CL-119, CL-120, whose TC-020 `tc_note`s record the retirement). CL-039's TC-023 note concerns the word "expression" only; the amendment on its carrier line (CURRENT-POSITION 110) supersedes the bold S24 sentence on line 108, which is CL-038's carrier, not any sentence of CL-039. No second note is added: the field holds one object, and a second field name would be a new hand field the register test does not allow.
- **No rows added.** The rebuild would add CL-236 (RULES 162, TC-020's locus note, already carried as CL-180's `tc_note`) and six claim-map ids with no register row (`cells`, `cell-rules`, `week-facts`, `heredity`, `never-raises-instances`, `cell-admissibility`). Adding rows is outside a notes-only record; RECONCILIATION.md lists them for the head.
- **No statement, status, approval, Lean source, claim-map entry or approval carrier.**

## Consequences

| ruling | consequence | carriers | Lean |
|---|---|---|---|
| W-016, W-020 | CL-104 and CL-179 say beside the approved encoding that cells sit below A's level | CLAIMS.jsonl CL-104, CL-179 | none: `Cells.height_lt_one` already encodes it |
| W-018 | CL-029 says how section 2a reads "expression"; CL-045 says the agent's referent is open | CLAIMS.jsonl CL-029, CL-045 | none |
| W-014, W-031 (with TC-020's summary) | CL-203 says the appended summary leaves the trace ruling untouched | CLAIMS.jsonl CL-203 | none |
| D5 (open) | CL-044 says its statement stands until Will rules | CLAIMS.jsonl CL-044 | none |

## Verification boundary

- `python3 -I .github/scripts/claims_register.py check --statements`: 54 differences before and 54 after. The mode ignores hand fields by design, so notes cannot lower the count; what they change is what a reader of the register sees. Outputs and the register's sha256 before and after each of the six edits are in the run folder.
- `python3 -I .github/scripts/claims_register.py check` (plain): "theory/CLAIMS.jsonl is stale" before and after, as since TC-020.
- `python3 -I .github/scripts/check_proofs.py`: PASS before and after.
- `claims_register.py build` was not run. Each further hand note raises the cost of an eventual rebuild (TC-023's verification boundary says the same).

## Errata (review of `ebfede1`, applied 2026-10-27)

Two notes changed wording; no statement, status, approval or carrier changed. Register sha256 `dfbdfe41…` → `d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d` (`records/runs/20261027-register-reconciliation/register-errata-edits.txt`).

- **CL-203** (F3). The note now adds that the summary's list (shadow, sector, Minkowski, fin) is the carriers', that the register's own list differs (CL-166 and `exterior-links`: the shadow and reach rules are the candidates; CL-035: the shadow rule remains a candidate), and that no ruling says which is right, so Will has to settle it (RECONCILIATION.md Q1; tracker #8).
- **CL-044** (F4). `authority.approvals` changed from `["W-019"]` to `[]`. The text now says no ruling decides D5, the authority is TC-020's note recording it as open, and W-019 is not the authority (its recorded scope says it does not decide D5). In the table of rulings above, W-019's row ("cited as not deciding") already said this.
- **"Not changed"** (F2): the sentence on RULES.md line 139 narrowed as above.

