# Register statement check: results (tracker #57)

Owner: ratchet (third instance). Date: 2026-10-27. Brief: `brief.md` in this folder. Source of the problem: #52 item 12, `records/runs/20261027-assumption-audit/AUDIT.md`.

**History.**
- **Round 1** was committed by the lead at `3213efc`.
- **Starscream's review** was committed at `8b854d3`, in `review.md`. Verdict: pass with changes, 6 findings.
- **Round 2** applies F1 to F6, committed by the head at 4815cbb; recheck pass with changes (2 wording findings, applied by the head). It edits `.github/scripts/claims_register.py`, `.github/scripts/test_claims_register.py`, this file and `brief.md` (new).

`theory/CLAIMS.jsonl` was never written by this work, and `build` was never run against the repository.

During round 2, the worktree's register carried **another agent's edit, since committed at ebfede1** (tracker #60, TC-024): `tc_applied` notes added to CL-029, CL-044, CL-045, CL-104, CL-179 and CL-203, nothing else.
- The worktree register's sha256 was `dfbdfe41…e437`, unchanged by every round-2 run.
- The register at 8b854d3 was `a43a353b…aa05`; after #60's TC-024 notes (ebfede1) it is `dfbdfe41…e437`; both unchanged by every run.
- That edit touches only a hand-added field, so all compared content is identical in both. I ran the mode on the worktree and on a clean `git archive` export of HEAD `8b854d3`, and both gave the same fingerprint, map hashes and 55 differences.
- #60 then committed that register at `ebfede1`, together with the TC-024 record.
- I reran at HEAD `860a645` (`review-fix-rerun-at-head.txt`): the 24 tests pass, and the mode gives the same three hashes and 55 differences, with the register `dfbdfe41…e437` unchanged.

## What the mode does now

`python3 -I .github/scripts/claims_register.py check --statements [--rebuild-out NEW_FILE]`

1. It rebuilds the register with the existing `build()` and writes the rebuild to `CLAIMS.rebuild.jsonl` in a fresh temporary directory outside the repository. It reads that file back and deletes the directory.
2. It compares the committed register and the rebuild **by claim id**. The compared content of a row is its **statement, status, approval key and approval quote** (round 1 compared the statement only). The categories are:
   - **statement differs, same id**;
   - **status differs, same id**;
   - **approval key or quote differs, same id**;
   - **gone**: live in the register, retired by a rebuild;
   - **returned**: retired in the register, live again;
   - **added**: an id in the rebuild that the register lacks;
   - **duplicate**: an id occurring more than once in the register;
   - **pointer_missing**: one of H-001 to H-017 absent from the register or no longer pointer-shaped.
3. It prints a **fingerprint**: one line per difference, giving category, label, the sha256 of the committed side's compared content, and the sha256 of the rebuild side's (`-` means there is no such row). The label is the id, except for an added carrier row, which is labelled by its first carrier `path:line` because new CL ids are numbered in order of appearance.
4. It also prints three hashes:
   - **committed map sha256**: every row's id, key and compared content, in file order;
   - **rebuild map sha256**: the same for the rebuild;
   - **differences sha256**: a hash of the fingerprint.
5. It prints the register's sha256 before and after the run.

**Exit codes (F4, F6):**

| code | meaning |
|---|---|
| 0 | no difference |
| 1 | differences |
| 2 | incomplete: the rebuild reported errors. A moved carrier line prints **LAYOUT CHANGED** here. |
| 3 | the register changed during the run (never expected) |
| 4 | crash (any exception, with traceback) |
| 5 | `--rebuild-out` refused: the path is inside the repository or already exists |

Plain `check` is unchanged. It still prints "stale" and exits 1.

**Ignored fields.** Every field other than the four compared ones is ignored. The fields the builder never emits are `tc_applied` (34 rows at HEAD, 40 in the worktree with #60's edit) and `tc_note` (19 rows). Other builder fields, such as `revised_from` and `carrier_note`, are not compared either. The reviewer notes that some of their values were written by hand (TC-021), so hand edits to those fields remain invisible.

**Pointer rows (F3).** The exemption is now the explicit list H-001 to H-017 (`POINTER_ROWS`, per #48). A row is exempt only if its id is on that list, its `kind` is `hypothesis` and its `key` is `record:<id>`. Any other row is compared whatever its id. A listed row that disappears or changes shape is counted as `pointer_missing`.

**Moved carrier line (F6): my call is to keep it loud.** Claim-map bindings in `theory/claims-bindings.json` name carrier lines (for example "CP L102"). When a line moves, the builder cannot resolve the binding; that is `build()`'s semantics, which this mode does not change. The mode therefore exits 2 and prints "LAYOUT CHANGED: a claim-map binding … names a carrier line that no longer starts its block (a line moved). Same-id differences on line-bound claim-map rows above are not trustworthy until the binding refs are updated." Making a pure move silent would mean re-resolving bindings by text, which is a change to shared builder semantics and outside this brief.

**What no rebuild comparison can see (F2).** The builder assigns ids by match key, so a rebuild reproduces any id rename or swap made in the register. The mode's differences do not change (a test proves this for a swap of CL-001 and CL-002, and for a rename of CL-001 to CL-999). The coordinator's message expected a swap to show already in the statement-by-id map. It does not, because the rebuild inherits the swapped ids. What catches it is the **committed map sha256**, pinned in the snapshot test.

## Finding at HEAD `8b854d3`: 55 differences

Round 1 found 53 at `3213efc`. Two have been added since:
- `cell-admissibility`: a claim-map id from #59 (`f42b7f8`) with no register row.
- One approval difference, now that the approval is compared.

Differences sha256: `fca93714a2ab8048d639e23d2612e524ab390d25594bf217a8aeb6a6af4479ba`. Committed map: `9697453c…b546`. Rebuild map: `9252b00e…3bde1` (318 rows).

- **Statement differs, same id (1): `exterior-links`.** This is unchanged from round 1. Under TC-021 (#38) the register's text was edited by hand: `hull, ` was deleted, and the adopted wording was kept in `revised_from`. RULES.md line 139 keeps the adopted sentence and then a dated TC-020 note, so a rebuild would put "hull," back. The reviewer's reading, in `review.md` item 5, is that the register's edited text is the current recorded statement and the carrier keeps the old sentence as history. The authority cited is W-028. Will has not approved the edited sentence word for word.
- **Approval differs, same id (1): CL-206 (new in round 2).** CL-206 is "The interior share is never a reading. …" at CP line 102. The register governs it by INTERIOR ("this was a valid pass and it belongs in the theory formally"). **A rebuild would re-govern it by W-026, quote "same cell"** (basis "cited ruling"). The reason: CP line 102 now cites W-020 and W-026, for content identity and the cell domain in the neighbouring span. The builder gives those line-level keys to every span on the line, and picks the latest. This is the same mechanism by which CL-210 is minted under W-018. The other claim on the same line, CL-207, keeps W-015 because it has an explicit approval binding of its own; a part of a line with its own binding keeps it.
- **Gone (20).** These are CL-007, CL-012, CL-016, CL-021, CL-029, CL-034, CL-035, CL-039, CL-104, CL-166, CL-168, CL-169, CL-178, CL-179, CL-193, CL-194, CL-195, CL-198, CL-203 and CL-208. Each is an approved row whose carrier line was amended after the last build, mostly by an appended TC-020 note about cells.
  - At HEAD, 16 of them carry a hand note. Four carry none: CL-029, CL-104, CL-179 and CL-203.
  - The #60 edit (ebfede1) adds `tc_applied` to those four, so at 4815cbb all 20 gone rows carry a hand note.
- **Added (33).**
  - **27 carrier rows:** the same 27 as in round 1, labelled by line in the fingerprint.
    - 20 are the amended text of the gone rows.
    - CL-223 and CL-224 are the amended copies of CL-044 and CL-045. Those two rows stay live through their other carrier lines.
    - CL-236 is a new unapproved locus note.
    - Four sit at lines whose register rows were **retired by hand** under TC-020. **A rebuild would mint them as approved rows:**

      | rebuild row | carrier line | approval | hand-retired register row |
      |---|---|---|---|
      | CL-210 | CP 25 | **W-018**, the ruling that superseded it, not its old S47 | CL-006 |
      | CL-227 | RULES 26 | S52 ("WITHDRAWN … Formerly …") | CL-101 |
      | CL-229 | RULES 51 | S52 | CL-119 |
      | CL-230 | RULES 52 | S52 | CL-120 |

      (Round 1 said CL-210 would be minted "under its old approval". That was wrong; the reviewer's F5 corrects it.)
  - **6 claim-map ids:** `cells`, `cell-rules`, `week-facts`, `heredity`, `never-raises-instances`, and now `cell-admissibility` (#59).

The software decides none of the reconciliations: whether the register takes the amended carrier text, which approval governs CL-206, and whether to add rows for the six claim-map ids. Those are for the register and carrier owners, with Will where an approval is involved.

## The snapshot test (F1)

`test_current_repository_matches_the_pinned_snapshot` pins three things:
- all 55 fingerprint entries (`KNOWN_ENTRIES`), each with the sha256 of both sides' compared content;
- `KNOWN_COMMITTED_MAP`;
- `KNOWN_REBUILD_MAP`.

So it pins **text, status and approval**, not only ids and lines. It fails when any of the following happens:
- a further edit to a row or carrier line already in the known set;
- any change to a compared field, id or key anywhere in the register, including retired rows, pointer rows and id swaps or renames;
- any change to the carrier, binding or record inputs that alters the rebuild.

It does **not** fail on hand-added fields (`tc_applied`, `tc_note`). When the register or a carrier is changed on purpose, regenerate the constants from `check --statements` (its "Fingerprint" section and map hashes) and explain the change. Round 1's claim that the snapshot "is the alarm the manual comparison used to be" overstated it at the time (reviewer F1). Within the limits above, it now holds.

## Tests

The register test file now has **49 tests**: the 25 pre-existing plus **24 for `--statements`**, which replace round 1's 11.
- All 24 pass, in the worktree and in the HEAD export.
- The file overall still shows 2 failures and 17 errors, identical to the baseline and round 1. They are pre-existing and do not involve this mode:
  - the 17 `FixtureTests` errors: `setUp` copies `../experiments/register`, which is absent since #41;
  - `test_committed_register_is_current`: plain check says stale;
  - `test_every_claim_map_id_has_a_row_or_a_reason`.

The review's adversarial cases, each now a test:

| review case | round 1 | round 2 test | result |
|---|---|---|---|
| Forged statement on a gone row (CL-007) | 53, unseen | `test_forged_statement_on_a_gone_row_changes_the_fingerprint` | the gone CL-007 entry's hash changes |
| Forged `exterior-links` | 53, unseen | `test_forged_statement_already_differing_changes_the_fingerprint` | its entry changes |
| Forged carrier line 27 | 53, unseen | `test_forged_carrier_line_already_added_changes_the_fingerprint` | the added CP:27 entry changes |
| Register statement edit (CL-001) | caught | `test_planted_statement_edit_in_register_is_caught` | counted (+1), `[-Planted edit.-]` |
| Carrier edit ("The apex is A.") | caught | `test_planted_carrier_edit_is_caught` | gone + added |
| Removed rows (CL-001, exterior-links) | caught | `test_planted_removed_row_is_caught` | both reappear as added |
| Status flipped to approved | unseen | `test_status_flipped_to_approved_is_counted` | counted as status |
| Forged approval quote | unseen | `test_forged_approval_quote_is_counted` | counted as approval |
| Duplicate id, forged copy first / last | first unseen, last caught | `test_duplicate_id_is_counted_whichever_copy_comes_first` | counted as duplicate both ways |
| Id swap CL-001 and CL-002 | unseen | `test_id_swap_is_invisible_to_the_rebuild_but_changes_the_committed_map` | mode unchanged (proved); committed map hash changes |
| Id rename to CL-999 | unseen | `test_id_rename_is_invisible_to_the_rebuild_but_changes_the_committed_map` | same |
| Malformed id (CL-002x) | traceback, exit 1 | `test_crash_has_its_own_exit_code` | exit 4, CRASH |
| Row relabelled H-099 with forged text | pointer list grew | `test_row_relabelled_as_a_pointer_is_still_compared` | compared, counted as statement |
| Forged H-018 | pointer list grew | `test_forged_pointer_style_row_is_compared` | counted as gone |
| H-005 removed; H-006 kind changed | not counted by the mode | `test_listed_pointer_row_removed_or_reshaped_is_counted` | counted as pointer_missing |
| Line moved (blank line prepended to CP) | exit 2 | `test_moved_carrier_line_is_loud_layout_changed` | exit 2, LAYOUT CHANGED |
| `--rebuild-out` inside the repository | allowed | `test_rebuild_out_refuses_the_repository_and_existing_files` | exit 5 for the register, `theory/new.jsonl` and any repository path; an existing file is refused too |

The remaining tests are:
- the hand fields are ignored;
- a pointer statement edit is not counted;
- a register equal to its rebuild plus a `tc_applied` note passes with exit 0, while plain `check` still says stale;
- the repository register is byte-identical after every run, including in every fixture test's `tearDown`;
- plain `check` is unchanged.

Package suite: unchanged since round 1, and not rerun in round 2. `package/` was not touched; round 1's run gave 7 failed (the known baseline), 181 passed and 2 skipped, using a borrowed venv (see `package-pytest.txt`). The reviewer did not verify it.

## What remains unverified or not done

- **`check --statements` is not wired into `check_all.py`**, which is outside this brief's write scope.
- **The mode exits 1 on the repository until the register and carriers are reconciled.** Until then the guard is the pinned snapshot test, not the exit code.
- **A pure carrier line move is loud (exit 2), not silent.** This is a deliberate choice; see above.
- **Hand edits to non-compared builder fields stay invisible** (`revised_from`, `carrier_note`, `supersedes`, `carriers`, …).
- **Removing a pointer row is now counted**, but editing a pointer row's statement is not compared; only the pinned committed map catches it.
- **The fixture tests copy the inputs from the worktree.** With another agent's register edit present (committed at ebfede1), they compare against that file. The compared content is the same as HEAD's here (checked).

## Logs in this folder

Round 1, kept:
- `baseline-tests.txt`
- `after-tests.txt`
- `check-plain-output.txt`
- `check-statements-output.txt` (53 differences at the round-1 state)
- `package-pytest.txt`

Round 2:
- `review-fix-tests.txt`: the full test file in the worktree, with register hashes before and after (unchanged, `dfbdfe41…e437`).
- `review-fix-check-statements-worktree.txt`: the mode in the worktree: 55 differences, exit 1, register unchanged.
- `review-fix-rerun-at-head.txt`: the 24 tests and the mode rerun at HEAD `860a645`, after #60's commit.
- `review-fix-check-statements-head-export.txt`: the mode and the test file in a clean export of HEAD `8b854d3`: 55 differences, exit 1, register `a43a353b…aa05` unchanged, and the same fingerprint and map hashes as the worktree. One logged "exit=0" was `tail`'s status, not unittest's; a correction with the real exit (1, the same two pre-existing failures) is appended in the log.

## Reproduce

From the worktree root:

```bash
shasum -a 256 theory/CLAIMS.jsonl
python3 -I .github/scripts/claims_register.py check --statements    # exit 1: 55 differences; see 'Fingerprint'
python3 -I -m unittest discover -s .github/scripts -p test_claims_register.py -v
shasum -a 256 theory/CLAIMS.jsonl                                   # unchanged
```
