# Review of the formal encoding (RULES.md), with Will's words verbatim

This page records Will's review of the formal encoding (RULES.md) on 2026-10-11, item by item, with his words verbatim; S52 records the approval. It adds no theory. The current model is stated in plain words in [theory/current.md](../current.md) and, as approved, in [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md). Passages moved out of this page are kept word for word in [the history file](../history/FORMAL-PAGES-history-20261114.md), section "REVIEW.md" ([TC-047](../changes/TC-047-formal-pages-state-the-current-model.md), tracker #233).

Started 2026-10-11. RULES.md is grouped into five items for approval. An approval means the encoding of that item stops being PROPOSED and becomes **APPROVED (Will), not ratified**.

| # | Item | RULES.md parts | Will's words | Status |
|---|---|---|---|---|
| 1 | A, its space, and windows | A1–A4; D4; G04–G06 | "approve" | **APPROVED** |
| 2 | The State Law as a calculation | D4–D8; §C; A11 | "approve" | **APPROVED** |
| 3 | The geometry | A10, A12, A13; D1, D2, D10 | Asked "what are the consequences of the alternative?", then "yeah A itself is exactly the apex, no?", then "right" | **APPROVED** on 2026-10-11, with expressions allowed exactly on the surface except at the apex, which is reserved for A. Since 2026-10-22 (TC-020): A10 is **WITHDRAWN** and D10 has no referent (RULES.md); A13 is narrowed for cells to height < 1 (W-020); those approvals stand as history and are not re-approved |
| 4 | States and the gap | A5–A9; D3 | "approve" | **APPROVED** on 2026-10-11, including the finite-volume condition. Since 2026-10-22 (TC-020): A6's containment of every expression is not settled (W-029: "Idk yet") and D9 has no referent (RULES.md); those approvals stand as history and are not re-approved |
| 5 | What is left out, and the encoding choices | §A "not axioms"; LEAN.md §3 | Asked "why does S40 even need to be stated?" (answered: it is a deliberate omission plus a check theorem, not a rule), then "approved" | **APPROVED**, including H1 encoded as "the gap is never exactly zero" with "approached" left to the dynamics |

## Item 3: the Lean

- `Place.Outside` excludes the apex point; the theorem `Place.not_apex` says no expression sits at A.


## Review complete (2026-10-11)

All five items are APPROVED (Will), not ratified. The encoding in RULES.md, and its Lean form, now stand as Will's approved formalization of the theory. Nothing was written outside this folder.

## Items 3 and 4 now

The cell rulings of 2026-10-22 (TC-020) touched items 3 and 4 and left items 1, 2 and 5 untouched; no later ruling is checked here for those three. In items 3 and 4, these parts no longer stand as approved: A10 is withdrawn (RULES.md marks it **WITHDRAWN 2026-10-22**); D9 and D10 have no referent (RULES.md); A6's containment of every cell is not settled (W-029); A13 is narrowed for cells to height < 1 (W-020). The 2026-10-11 approvals of those parts stand as history and are not re-approved; the affected encodings are marked in RULES.md. As the approved text now has them: "A cell is never level with A"; "The cell domain is height < 1" (W-020). "A cell is located at a point outside the cone with coordinates on the three axes, the same point at every moment at which it is present." (W-018, W-090) "Containment of every cell is not settled: asked "must the envelope contain every cell?", Will: "Idk yet". His three earlier approvals of the condition (Q14, REVIEW item 4, W-010) stand as history" (W-029). The approvals in the table stand as the record of 2026-10-11; how RULES.md marks the affected items is RULES.md's.
