# TC-048 LEAN.md says what the four Lean roots mean, and its October sections move to history

```text
id: TC-048
status: applied
from: [TC-045]
touches: [formalization/LEAN.md; history/LEAN-sections-7-8-20261114.md (new); changes/README.md (index row)]
level: carrier
ruling: Will's typed direction of 2026-11-14 to the head session b7231f99 ("we need the whole repo to be on the same page and not regressive and entropic ... i just want you to focus on the fundamental stuff right now"; tracker #228, #229, #224, #222); each restated line follows the ruling cited beside it; tracker #222
```

**Applied 2026-11-14.** Agent-written by an alpha-trion subagent of the head session `b7231f99` (tracker #222, after review-222, `records/runs/20261114-lean-roots/review.md`). **The approved text is unchanged**: `theory/CURRENT-POSITION.md` and `theory/APPROVALS.jsonl` are as on `main` `6cc2c06c`. This record changes one companion page, `theory/formalization/LEAN.md`, so that it says what the Lean build's four roots mean (tracker #222) and no longer states, outside marked history, a picture a ruling has ended (the convention of tracker #229, `records/HISTORY-CONVENTION.md` on its branch). No claim is added, no law is chosen, no Lean file is changed, and LEAN.md's State Law formulas are kept exactly. Will was asked nothing. Every sentence here is agent wording except his words in quotation marks, which are copied from the approved text or the approvals file.

## The picture, before and after

Cut the cone through its centre line: A at the top, the side at 45° to the rim, the places outside it on a fixed grid.

- **Before.** LEAN.md's sections 7 and 8 told October's story as if it stood: the interior accounted from outside by the angle at A, its core "ruled"; the drawing rules as candidates; a cell moving from (3,0,0) to (0.05,0,0.99), and two cells turning to opposite azimuths. Its note on the roots said the default root listed what "the approved text rests on". Its T10 row stated the cylinder's volume and the room with no word that the cylinder is gone. Its 2026-11-13 note on the trunk read the surface's stores as the model.
- **After.** Sections 7 and 8 say in a few lines what is current. The interior module and the cell module are in the history group of `ROOTS.json`, in part, with what stands named there. The approved text's words are quoted for the angle test (W-091, except W-103's one self-duality condition) and for the cell ("the same point at every moment at which it is present"). The old sections are moved word for word to `theory/history/LEAN-sections-7-8-20261114.md`. The roots note says what the default root ("core") lists and why, and what listing does not mean. The T10 cell carries "History:" with W-092. The 2026-11-13 note is marked *History:*.
- **Does the surviving shape change?** No. The cone, A, the 45° side, the grid of cells, the State Law and every Lean result are as they were. What changes is which picture LEAN.md describes as current.

## The change, exactly

1. The note "The four roots, 2026-11-14" (after the TC-045 reading note) is rewritten for the group name "core" (review-222 finding 1). It says what is listed and why, that listing adopts nothing, which other modules the six results use, and that gap (3) holds unchanged. It also says that 19 of the 34 history modules carry an ended picture only in part, and that statements about "the build root" in module headers are of their date (findings 2, 5).
2. Section 2, row T10, plain cell: after "The cone is π/3, the cylinder π, and the room for gap 2π/3." it adds: "History: the cylinder is no longer part of the model (W-092, "No cylinder. No need for it"); T10 stays an approved row of RULES.md with its cylinder clauses marked history, and these two volumes stand as mathematics." This is the claims-cleanup review's pointer for this line.
3. Section 1, the note "2026-11-13, thirty-third": a leading *History:* marker. The note is otherwise unchanged.
4. Sections 7 ("The interior module (G32, G33; 2026-10-12)") and 8 ("The cell module (TC-020; 2026-10-22)") are moved word for word to `theory/history/LEAN-sections-7-8-20261114.md` and replaced by two short sections, "7. The interior module" and "8. The cell module", which restate what is current. They point to that file and name, in plain text with no link, the move of RULES.md's section E to `theory/history/RULES-section-E-archived-20261114.md` by tracker #224 (not yet on main). That is the claims-cleanup review's pointer for the T27 to T32 line, which was in the moved section 7.

## What this does not change

- `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl`, `theory/claims-bindings.json`, RULES.md and every Lean file.
- LEAN.md's State Law rows (T1 to T7, T11) and every formula in the file.
- Any approved line, binding, approval row or claim.

## Verification

`python3 <tracker #229 worktree>/.github/scripts/check_baseline.py --root . --config .../baseline_zones.json --pictures .../theory/superseded-pictures.json --only theory/formalization/LEAN.md`: 11 failures on `main` `6cc2c06c`, 0 after this change. `python3 .github/scripts/check_state_law.py`: no formula differs. Commands and exit codes are in `records/runs/20261114-lean-roots/RESULTS.md`.
