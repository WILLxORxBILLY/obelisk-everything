# TC-034 The ruling that nothing can be placed inside the cone is withdrawn

```text
id: TC-034
status: applied
from: [TC-020]
touches: [CURRENT-POSITION.md line 25 (clause and tag); THEORY.md lines 20, 106; formalization/RULES.md A13; formalization/SYNTAX.md T-Pl; formalization/ONTOLOGY.md; formalization/ONTOLOGY.json (Cell, placedAt, I07, I33); CONNECTED-RESEARCH.md line 268; proofs/CLAIM-MAP.md; proofs/claim-map.json; claims-bindings.json; STATUS.md line 37; package/src/obelisk/cells.py, geometry.py]
level: core
ruling: W-089 (Will, 2026-11-10, Claude Code session cee128fc), verbatim below
```

Agent-written, 2026-11-10, by the Claude Code session `cee128fc` (the cylinder discussion session started by session `62d1a55c`), on Will's direct instruction in that session. No tracker issue. Nothing committed.

> **Note, 2026-11-11 (agent-written; Claude Code session `e13cf057`, tracker #148; a note only, the record's status is unchanged).** Both statements in the line above have been overtaken: the issue is tracker #119, filed retroactively on 2026-11-11 by the session `62d1a55c` on Will's word "Do the issues stuff retroactively please" (ledger `dec-20261111-tracker-retroactive`), and the change was committed in `6dc5ee2`, which is on `main`.

## Will's ruling (verbatim)

- W-089 (2026-11-10, typed): "first of all the low hanging fruit is to completely and utterly skull fuck everything across the entire repo that says anything along the lines of "nothing can be placed inside the cone". that was only ever supposed to be a placeholder because i hadn't thought it through yet. the notion is that we could still map the surface even if we didn't yet have a theory of the interior. it was never supposed to be a binding constraint."

It withdraws, as a constraint, W-016 (2026-10-22): "no, nothing can be placed inside the cone." The W-016 row in `APPROVALS.jsonl` stays: it records that he said it.

## The picture, before and after

- **Before**, the text said the inside of the cone was never a place: "nothing can be placed inside the cone", "the interior is an accounted region, not a place cells are".
- **After**, the text says nothing about what is or can be inside the cone. The surface can still be mapped, and cells are still located on or outside it.

## What changed

Each removed passage is quoted as it stood. In `CURRENT-POSITION.md` the old line is also kept word for word in `history/CURRENT-POSITION-superseded.md`.

| file | before | after |
|---|---|---|
| `CURRENT-POSITION.md` line 25 | `... one point per moment at which it is present. "no, nothing can be placed inside the cone." (W-016): the interior is an accounted region (§2a), not a place cells are. [W-016; W-018]` | `... one point per moment at which it is present. [W-018]` |
| `THEORY.md` line 106 | `Nothing can be placed inside the cone (Will, 2026-10-22: "no, nothing can be placed inside the cone."; TC-020, W-016); the cone's interior is an accounted region (section 8), not a place cells are.` | removed |
| `THEORY.md` line 20 | `that nothing can be placed inside the cone,` in the list of the 2026-10-22 rulings | removed; a dated note quoting W-089 is appended to the paragraph |
| `STATUS.md` line 37 | `; nothing is placed inside the cone ("no, nothing can be placed inside the cone", W-016),` | `,` |
| `CONNECTED-RESEARCH.md` line 268 | `nothing can be placed inside the cone (TC-020, W-016).` | `cells sit on or outside the cone (TC-020, W-018).` |
| `formalization/RULES.md` A13 | `for cells (TC-020, W-016, W-020)`; `Cells lie outside the cone ("no, nothing can be placed inside the cone.");` | `for cells (TC-020, W-018, W-020)`; `Cells lie on or outside the cone, the place expressions had (S13; G07; carried to cells by W-018);` (CL-104's statement, the first clause, is unchanged) |
| `formalization/SYNTAX.md` T-Pl | `(W-016, W-020)` | `(W-020)` |
| `formalization/ONTOLOGY.md` line 154 | `since TC-020 the interior is an accounted region, not a place cells are, and the outside is filled by cells.` | `since TC-020 the outside is filled by cells.` |
| `formalization/ONTOLOGY.json` | `Cell.source` listed `W-016`; `placedAt.source` `TC-020 W-016`; I07 `status_note` `TC-020 (W-016, W-020): ... "no, nothing can be placed inside the cone." See I33.`; I33 source `TC-020 W-016 ("no, nothing can be placed inside the cone.")` | `W-016` dropped; `TC-020 W-018`; `TC-020 (W-020): for cells, additionally height < 1. See I33.`; `I07 (S13, S39), carried to cells by TC-020 W-018` |
| `proofs/CLAIM-MAP.md` (Cell admissibility) | `neither of them a cell (W-016, W-020)`; `The cell domain follows Will's rulings W-016 ("no, nothing can be placed inside the cone.") and W-020` | `neither of them a cell (cells sit on or outside the cone, W-018; W-020)`; `The cell domain follows the place expressions had, on or outside the cone (S13, carried to cells by W-018), and Will's ruling W-020` |
| `proofs/claim-map.json` (`cell-admissibility` origin) | the same sentence as above | the same replacement |
| `claims-bindings.json` (`cell-admissibility` note) | `following W-016 and W-020` | `following W-018 and W-020` |
| `package/src/obelisk/cells.py` | docstring `nothing is inside the cone (departure >= 0)`; error `nothing is inside the cone (TC-020).` | `a cell sits on or outside the cone (departure >= 0)`; `a cell sits on or outside the cone (TC-020).` |
| `package/src/obelisk/geometry.py` | `TC-020, W-016 and W-020` | `TC-020, W-018 and W-020` |

Bookkeeping that follows from the above: `APPROVALS.jsonl` row W-089 (his words verbatim; binding marked as the session's); `history/CURRENT-POSITION-superseded.md` (old line 25 word for word); index row in `changes/README.md`; ledger row `dec-20261110-inside-cone-placeholder-withdrawn` in `research/history/decisions.jsonl` with the count in its README; a `tc034Refresh` block in `.github/scripts/research_contract.current-edition.json` re-pinning THEORY.md sections 1 and 4 and the whole-file sha256 (`cc4c21eb…` → `bad3949b…`; theory math unchanged, 164 tokens).

## Checks (2026-11-10, working tree, uncommitted)

- `make check`: pass (101 tests; 241 tests, 2 skipped; repository 0 errors, 1783 local links; operating-state passed).
- `claims_register.py check --statements`: FAIL, 56 differences, the same set before and after this change (compared by restoring the pre-change carriers in place and rerunning); the only line it reports differently is `RULES.md:29`, refused before and after, whose text now reads W-018 for W-016.
- `claims_register.py check --citations`: PASS.
- `check_research.mjs`: FAIL with 3 errors (THEORY.md sections 1 and 4 and the whole-file hash) before the re-pin; PASS, 0 errors, after it.

## Why cells still sit on or outside the cone

This record removes the statement about the inside, not the place of cells. A cell is located at a point outside the cone because an expression was (S13, S47: "located at a point outside the cone"), and W-018 made the cell the one unit in its place. Will also answered the same day that expressionspace, outside the cone, is the region where cells sit (ledger `dec-20261110-expressionspace-is-region-name`, "yeah that's right."). The Lean cell domain (`Place.Outside`, the `outside` field of `Cells`) therefore keeps its meaning; only its comments cite W-016.

## Not changed, and why

- **Dated records** (run folders under `records/`, test logs, tracker exports, `research/history/`, `research/handoffs/`, `research/run-reports/`, `research/experiments/`, `origin/`, `sources/`, `theory/sources/`, `theory/changes/TC-020`, `TC-024`, `TC-029`, `TC-030`, the dated standing notes under `research/proposals/`, arkenOS's `.arkenos/`): about 255 files. They record that the statement was made, which stays true. Asked whether to change only the live text and keep the dated records as history, Will clicked the button "Live text only" (2026-11-10, in the same session); they stay as records.
- **Lean docstrings** citing W-016 (`Geometry.lean` lines 26–27 and 77, `Cells.lean` line 11, `CellAdmissibility.lean` lines 8, 59 and 62, `MoveKinds.lean` line 104, `Expressionspace.lean` line 23, `StaleFactspace.lean` lines 22, 35–36 and 80): held. Editing any of them changes a file every in-progress Lean build depends on, while the provers of session `62d1a55c` are building three new modules. To be done once that session says they are finished. No definition or theorem changes; only the comments.
- **The three modules session `62d1a55c` is writing** (`PersuasionCoupling`, `InsideInfluence`, `SignalNoise`) and their run folder: that session will bring them into line itself.
- **The adopted interior result** (§2a) and line 65: "The interior is not modelled independently; its accounted part is fixed by the expressions through the self-duality of the reference cone" and "This construction does not give the interior independent contents". These are statements about the October construction, approved separately (C05, the 2026-10-12 adoption), not W-016's words. They are close relatives of the withdrawn statement and are listed here for Will; not changed.
- **`CURRENT-POSITION.md` line 5 and line 273** cite "W-016 to W-029" as the batch of 2026-10-22 rulings; neither states the withdrawn rule.
- **`APPROVALS.jsonl` W-016** and the register's dated `tc_applied` notes naming W-016: records.

## What this record does not decide

What is inside the cone; whether anything (cells, facts, memory, content) can be placed there; what a theory of the interior is; whether the cone's surface belongs to expressionspace or to the project.
