# Review of the formal encoding (RULES.md), with Will's words verbatim

Started 2026-10-11. RULES.md is grouped into five items for approval. An approval means the encoding of that item stops being PROPOSED and becomes **APPROVED (Will), not ratified**.

| # | Item | RULES.md parts | Will's words | Status |
|---|---|---|---|---|
| 1 | A, its space, and windows | A1–A4; D4; G04–G06 | "approve" | **APPROVED** |
| 2 | The State Law as a calculation | D4–D8; §C; A11 | "approve" | **APPROVED** |
| 3 | The geometry | A10, A12, A13; D1, D2, D10 | Asked "what are the consequences of the alternative?", then "yeah A itself is exactly the apex, no?", then "right" | **APPROVED**, with expressions allowed exactly on the surface except at the apex, which is reserved for A |
| 4 | States and the gap | A5–A9; D3 | "approve" | **APPROVED**, including the finite-volume condition |
| 5 | What is left out, and the encoding choices | §A "not axioms"; LEAN.md §3 | Asked "why does S40 even need to be stated?" (answered: it is a deliberate omission plus a check theorem, not a rule), then "approved" | **APPROVED**, including H1 encoded as "the gap is never exactly zero" with "approached" left to the dynamics |

## Item 3 notes

- **Alternative weighed (strictly beyond the surface):** it would make every material-end expression fall outside Will's cylinder, and it would not deliver H1. It was rejected.
- **Apex:** the apex is A (S39), so no expression may sit there. Reasons: A is not an expression (S41); direction is undefined at the apex; content at height 1 approaches A without occupying it.
- **Lean:** `Place.Outside` now excludes the apex point; the new theorem `Place.not_apex` says no expression sits at A.

## Review complete (2026-10-11)

All five items are APPROVED (Will), not ratified. The encoding in RULES.md, and its Lean form, now stand as Will's approved formalization of the theory. Nothing was written outside this folder.
