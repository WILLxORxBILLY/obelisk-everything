# Results: C-008's reading note and two claim-map descriptions (tracker #235)

Agent-written by alpha-trion for the head session `b7231f99`, 2026-11-14. Bookkeeping: nothing adopted, retired or
reworded; no approval carrier touched; no Lean changed or built. Brief: [brief.md](brief.md).

## Result

`theory/CLAIMS.jsonl` and `theory/CLAIMS-refused.jsonl` are byte for byte as on `main` after `make pins` (sha256 of
`CLAIMS.jsonl` `3a67106b244aa71e7c41e682d7235d992e37b42ff88b03b1e31caa5632e273bd` before and after; `git diff main --
theory/CLAIMS.jsonl theory/CLAIMS-refused.jsonl` is empty). Three files changed, by addition only:

- `theory/conjectures/C-008-theorems-rulings-already-imply.md`: a new section "Reading note, 2026-11-14 (agent-written)"
  between "Lean" and "Source". It says that the row stays approved and the record is ended only in part: E7a rests on
  no ended picture; E7d is stated through the angle test from A (W-091, quoted) and stands as the fourth condition of
  item 5 of the approved text's proved results, where W-103 (quoted) sets W-091 aside for that one point; E7c rests on
  the cylinder, which W-092 ended (quoted), and is history kept as mathematics. Every theorem of
  `Obelisk/Consequences.lean` stands as mathematics. Whether the record moves to history is left unsettled.
- `theory/proofs/claim-map.json`: a new field `note_2026_11_14` on rows `h1` and `cylinder-candidate`, placed after
  `summary` (the precedent is `note_2026_11_13` on `cells` and `cell-rules`). Each note begins "History", keeps the
  summary as written, says it is not the words the row binds and names those words, marks the hull and the shadow
  (W-085 to W-087, TC-032; W-086 quoted) and the interior built on the angle test (W-091 quoted) for `h1`, and the
  cylinder (W-092 quoted) for `cylinder-candidate`, as history, and leaves the declarations standing as mathematics.
  `summary`, `status` and `declarations` are unchanged, so the two limits `check_proofs.py` requires ("do not assert",
  "not a selected") are untouched.
- `theory/proofs/CLAIM-MAP.md`: the same two notes as dated paragraphs in the sections `h1` and `cylinder-candidate`,
  before each section's "Declarations" line. The file is written by hand, not generated; `check_proofs.py` requires
  only that each summary and declaration appear in it, which still holds.

## What binds what (read in `.github/scripts/claims_register.py`, shown by experiment)

**A record row (C-, H-).** `build()` reads the record file's section "Statement" (or "Statement (plain)") with
`section_text`, which returns only the section's first paragraph; that paragraph is the row's statement. The id comes
from the record's file name and the key is `record:<id>`. No other part of the file feeds the row: the header gives
`record_status`, `claim_map` and `locations`, and nothing else is read. For C-008 a second step applies:
`apply_rulings` finds W-012 (`rules_on` C-008, ruling `revise`) and sets the statement to W-012's ruled wording,
keeping the register's recorded `revised_from` ("Extension E7. See the source.") and `carrier_note`.

**A claim-map row.** `summary` always becomes the row's `proof_summary`. It becomes the row's `statement` only when
the row is unapproved (its binding says so, or its first bound carrier row is not approved). For an approved row, as
`h1` and `cylinder-candidate` both are, the statement is copied from the first carrier its binding names in
`theory/claims-bindings.json` (`h1`: the approved line "no rule on whether the gap reaches zero. H1 (hypothesis): ...";
`cylinder-candidate`: "any normalization formula, compatibility formula or drawing rule for the state space (§12);").
`status` becomes `claim_map_status`; `declarations` become the row's Lean location. No other field (`assumptions`,
`note_*`) is read. Live claim-map and record rows are not under history rule (ii), so a change to `proof_summary`
would be allowed, but the note field avoids even that.

**The experiment.** A copy of the worktree without git (`tools/mkcopy.py`) and a harness that calls `build()` directly
with the committed register as `previous` and diffs every row field by field (`tools/rowdiff.py`); the builder's own
command refuses to run without git. Results:

| Run | Change in the scratch copy | Rows changed |
|---|---|---|
| control | none | 0 |
| A | C-008: "EXPERIMENT-A" appended to the first paragraph of "Statement" | 0 (W-012's revise ruling supplies the statement) |
| A2 | C-040 (no revise ruling): the same in its first "Statement" paragraph | 1: `record:C-040`, field `statement` |
| C | C-008: a second paragraph added inside "Statement" | 0 |
| B | C-008: the reading note as its own section before "Source" (the text committed) | 0 |
| E | `note_2026_11_14` added to `h1` and `cylinder-candidate` | 0 |
| D | " EXPERIMENT-D" appended to the `summary` of `h1`, `cylinder-candidate` and (control) `circle-segment` | 3: `h1` and `cylinder-candidate` in `proof_summary` only; `circle-segment` (unapproved) in `proof_summary` and `statement` |

So the note in C-008 sits outside the bound words twice over: outside the section "Statement" (B), and the row's
statement is in any case W-012's wording (A). The claim-map note sits in a field the builder does not read (E); editing
`summary` instead would have changed `proof_summary` of the two rows (D), which the history rules allow but the brief
expected not to need.

## Checks (logs in `logs/`, written by `tools/run_checks.py`)

| Command | Exit |
|---|---|
| `git add` (the changed files and this folder) | 0 |
| `make pins` | 0; `CLAIMS.jsonl` and `CLAIMS-refused.jsonl` unchanged; `records/runs/INDEX.md` regenerated |
| `python3 .github/scripts/claims_register.py check` | 0 (PASS, 392 rows: 176 approved, 88 retired, 128 unapproved) |
| `python3 .github/scripts/claims_register.py check --statements` (not in the brief's list) | 1: the documented known state of the 6 refused entries (all known at the base, none new; `TESTING.md`, "exits ... 1 when they differ (the known state of refused entries ...)") |
| `python3 .github/scripts/check_proofs.py` | 0 |
| `python3 .github/scripts/check_baseline.py` | 0 (0 failures) |
| `python3 .github/scripts/check_docs.py` | 0 |
| `make check` | 0 |
| `python3 .github/scripts/check_all.py` | 0 (every lane PASS; register/statements reported as the accepted known state of the 6 refused entries, "No other difference") |

## What this does not establish

It does not move C-008 to history, retire or re-key any row, or decide whether the room of E7c or the self-duality of
E7d beyond W-103's one condition is anything but history; those are for the lead and Will. It does not re-check the
Lean module (no build was run here; the module's standing is as `ROOTS.json` and the last build receipt record it). The
records `C-008` and `CLAIM-MAP.md` are not scanned by `check_baseline.py` (they are not current zones); the notes follow
`records/HISTORY-CONVENTION.md` by their own wording (a heading or paragraph marked History, rulings quoted), not
because a check enforces it there.

## How to check

From the repository root: `git diff main -- theory/CLAIMS.jsonl` (empty); `make pins` then `git status` (no change to
`theory/CLAIMS.jsonl`); `python3 records/runs/20261114-c008-reading/tools/run_checks.py` reruns every check above. To
rerun the experiment: `python3 tools/mkcopy.py <dir>` (its source path is this worktree's; edit it for another
checkout), make one change from the table in `<dir>`, then `python3 tools/rowdiff.py <dir>`.
