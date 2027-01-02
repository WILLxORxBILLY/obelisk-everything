# Stable references and no hand-kept pins: results (tracker #214)

*Agent-written by ratchet for the head session `b7231f99`, 2026-11-13.* Tracker #214. Branch
`worktree-agent-afb4abc02c05ad82c` (also `claude/pin-removal-214`), base `094265ff`. The brief was the head's
hand-over of item 2 of Will's list: after an approved edit, ordinary work must need no hand step beyond one command,
and nothing may refer to the theory text by line number. The resume note written before the machine restart is
[`../20261113-pin-removal/RESUME.md`](../20261113-pin-removal/RESUME.md); this file supersedes it.

## What changed

- **No line numbers.** `theory/claims-bindings.json` quotes the words it binds: a claim-map binding is an anchor
  `{path, section, text}` (or a stable RULES label), a succession names `to_text`, an editorial or approval location in
  THEORY.md is its `text`. `claims_register.py` refuses a binding that names a line and fails, naming the binding, when
  the quoted words are gone. The lines the register recorded are carried through the unchanged lines (`LineMap`), so
  text added above a claim moves only positions, and the stop for a stranded row still holds after such an addition.
  The data were converted by [`migrate.py`](migrate.py) (idempotent; on a fresh copy of `094265ff` it reproduces this
  branch's data byte for byte, checked again today through [`resolve_merge.py`](resolve_merge.py) on a scratch worktree
  at `094265ff`).
- **No hand-kept pins.** Gone: `check_all.py`'s `REGISTER_SNAPSHOT`; `test_claims_register.py`'s `KNOWN_*`; the
  research contract's `checkedDocuments` (count, sha256, `atCommit`) and, since today, the current bibliography's
  `referencesSha256`, `bibliographyCount`, `bibliographyUrlsSha256` and `citedCount`; THEORY.md's section digests,
  whole-file and formula hashes (the refresh blocks stay as history and are not read); `program_scope.json`'s seven
  `linkBases` sha256 pins. Each is replaced by an invariant the tree either meets or not (list below).
- **One command.** `make pins` runs [`record_indexes.py`](../../../.github/scripts/record_indexes.py) (missing rows of the
  record READMEs), `claims_register.py build` and `records_index.py`. Deterministic: a second run changes nothing. A
  check that fails because a derived file is out of date says `run \`make pins\``.
- **Tracked files only.** `check_docs.py`, the research checker's link targets, the claims register's record folders,
  `records_index.py`, `check_proofs.py`'s Lean files and `verify_repository.py` read what git tracks (staged files
  count), so an untracked draft cannot fail a check. Today this was extended to the scratch copies the register tests
  build (`copy_record_tree` in `test_claims_register.py`) and to `migrate.py`'s probe build; simulation run 1 showed the
  gap (below).
- **Today's other changes.** `migrate.py` also drops the four current-bibliography fields, corrects the
  `requiredTheoryPhrases` note (the two tests it names are in `.github/scripts/`, not `tests/`) and names the dropped
  fields in the `theoryEdits` note; `test_research.mjs` asserts the four keys are absent (it fails 1 of 18 on the WIP
  commit's contract and passes 18 of 18 now). `simulate.py` takes the next free keys; `resolve_merge.py` is the merge
  recipe as a script.
- Docs: `TESTING.md` ("After an approved edit: `make pins`"), `.github/scripts/LOCAL_CHECKS.md` (register lanes, no
  re-pin section), the `Makefile` comment.

## The one command

```sh
git add <new files>      # the checks read what git tracks; a commit does this anyway
make pins                # record-index rows, theory/CLAIMS.jsonl, records/runs/INDEX.md
make check
python3 .github/scripts/check_all.py
```

`git add` is not an extra step of this change: new files are staged for the commit in any case, and until they are,
the checks ignore them (that is what keeps an untracked draft from failing a check). A new file committed without
`make pins` fails the register check, the record-index check and the run-index check, each naming `make pins`.

## Every check removed or loosened, and why

The full list with the old values is [`evidence/removed-or-loosened.txt`](evidence/removed-or-loosened.txt). In short:

1. **Register file sha256, difference count and fingerprint, both map hashes** (`REGISTER_SNAPSHOT`, `KNOWN_*`):
   removed. They were re-pinned by hand by the same editor after every approved edit (#63 to #211), so they caught
   nothing the diff of `theory/CLAIMS.jsonl` does not show. Replaced by: plain `check` must pass (the register is its
   own rebuild; stricter than before, when "stale at the pinned sha" was an accepted state); `--citations` must pass.
2. **The exact set of refused lines**: loosened. Any number of refused lines is a counted, listed known state; a new
   refused line does not fail `check_all`. Still caught: a refused line that would retire a live row stops `build`.
3. **Amendments pin** (`KNOWN_AMENDMENTS`): removed; amended lines are listed every run and a test checks each binds to
   a live row whose compared content is unchanged.
4. **A forged retired row, an id swap or rename in CLAIMS.jsonl**: no longer fails a check (before, only the pins the
   same editor re-pinned). Visible in the git diff and in the committed-map sha256 the statement check prints.
5. **Checked-document count, sha256, by-folder counts, `atCommit`**: removed. Every checked document must still render
   and its links resolve.
6. **THEORY.md section digests, whole-file sha256, formula count and hash** (per-change refresh blocks): removed.
   Replaced by: every frozen section heading present (renames through `tc020CarrierRefresh.headings`), the four required
   sentences present (the ones the tests already named), all mathematics renders. Loosened: rewording any other
   sentence or formula of THEORY.md passes.
7. **Current bibliography count (101), URL hash, file hash, cited count (99)**: removed (the checker stopped reading
   them in the WIP commit; the data dropped them today). Kept: the frozen contract's bytes, the frozen prefix 1..83 and
   its URL hash, ids consecutive from 1 with none missing or repeated, citations equal to the ids minus `retrievalOnly`.
   Loosened: editing the title or URL of a source after 83 passes.
8. **`linkBases` sha256 pins** (7): removed; every link in a listed file must still resolve.
9. **`test_research.mjs` counts** (bibliography 101, math 164, link bases 7): removed.
10. **Untracked files**: no longer valid link targets (stricter) and no longer checked (looser for drafts, which is
    the point); `verify_repository.py` does not scan untracked files when git can say what it tracks.
11. **Line-numbered bindings**: refused (stricter).
12. **CP line matching in `design/THEORY-TEXT-COMPARISON.md`**: no longer computed (its output was always overridden by
    the carried-forward rows); dead helpers removed.

Still pinned on purpose: the frozen bibliography contract, the historical checkpoint, the preserved Lean sources.

## The simulation of ordinary approved work

[`simulate.py`](simulate.py) on a clean tree: three lines inserted near the top of `theory/CURRENT-POSITION.md` (a blank
line and two sentences tagged with a dummy ruling), a dummy row appended to `theory/APPROVALS.jsonl`, a dummy record
`theory/conjectures/C-NNN-dummy-for-tracker-214.md` and a dummy run folder `records/runs/20261113-sim-214-dummy/`, both
staged; one line near the top of THEORY.md with no refresh block (an extra); an untracked draft
`theory/conjectures/C-(NNN+1)-draft.md` with no header and a broken link. Then the checks before `make pins`,
`make pins`, `make check`, `check_all.py`, the statement check, and `make pins` again. [`revert.py`](revert.py) undid
each run; the tree was clean after each.

**Run 1** ([`simulation-run1/`](simulation-run1/), started 2026-11-13T16:09:41Z, ended 16:13:47Z; W-999, C-999 staged,
C-998 untracked). Exit codes, verbatim from `EXITS.tsv`:

```text
step	exit
02-register-check-before-pins	1
03-index-check-before-pins	1
04-record-indexes-before-pins	1
05-make-pins	0
06-make-check	0
07-check-all	1
08-statement-check	1
09-make-pins-again	0
10-idempotence (0 = unchanged)	0
```

`check_all` failed in one lane, `register-tests` ("89 run, 39 passed, ... 35 unexpected"), for two causes:

- *A real gap.* The untracked draft reached the scratch copies the register tests build with `shutil.copytree`;
  outside a repository the checker reads every file, so the draft's missing header failed most fixture tests. The
  checker's own rule (tracked files only) held in the repository but not in its tests. Fixed in `25a9ee28`: the copies
  take only what git tracks, staged included (`copy_record_tree`); `migrate.py`'s probe build likewise; a new test,
  required by name in `check_all.py`, plants a tracked, a staged and an untracked record in a scratch git repository
  and checks the copy.
- *A fault of the simulation.* It used `W-999`, the key the citation tests forge as one that does not exist, so those
  tests found it. `simulate.py` now takes the next free keys, as ordinary work does.

**Run 2** ([`simulation/`](simulation/), started 2026-11-13T16:16:35Z, ended 16:20:38Z, at `25a9ee28`; W-103,
C-081 staged, C-082 untracked, from [`simulation/created.json`](simulation/created.json)). Exit codes, verbatim:

```text
step	exit
02-register-check-before-pins	1
03-index-check-before-pins	1
04-record-indexes-before-pins	1
05-make-pins	0
06-make-check	0
07-check-all	0
08-statement-check	1
09-make-pins-again	0
10-idempotence (0 = unchanged)	0
```

What the three failing checks before `make pins` printed (logs `02` to `04`):

```text
theory/conjectures/README.md: C-081 missing from index: run `make pins`
theory/CLAIMS.jsonl is stale: run `make pins` (python3 .github/scripts/claims_register.py build)
records/runs/INDEX.md missing or out of date: run `make pins`
theory/conjectures/README.md: no index row for C-081: run `make pins`
```

`make pins` added C-081's index row, registered the two tagged sentences as approved rows under W-103 and C-081 as an
unapproved record, moved the other rows' recorded line numbers only, and rewrote the run index. `make check` exit 0
(the untracked draft's broken link was not scanned). `check_all` overall exit 0, every lane PASS, `register/statements`
the known state with the same 19 refused lines as before the edit (exit 1 of step 08 is that state: "19 differences
(0 statement, 0 status, 0 approval, 0 gone, 0 returned, 0 added, 0 duplicate, 0 pointer_missing, 19 refused)").
A second `make pins` changed nothing. The THEORY.md line needed no refresh block. So the only hand step after the
edit was `make pins` (with the new files staged), and every check that needed it named it.

## Merging into the head's branch: trial

Two trials, each in a scratch worktree under the scratchpad (removed afterwards), with `.arkenos/`, `package/.venv`,
both `node_modules` and `tools/context/.venv` cloned from the main checkout (`cp -cR`). Logs in
[`trial-merge/`](trial-merge/).

**Trial 1**: this branch at `dc56ea23` into `claude/head-b7231f99-20261113` at `6f81534a` (TC-043 applied; W-103,
W-104; C-081 to C-085; the six lines corrected in `06be791d` and recorded in `ebe28617`).

- `git merge --no-ff --no-commit`: four conflicts, `check_all.py`, `test_claims_register.py`,
  `research_contract.current-edition.json`, `claims-bindings.json`; in each script one hunk, the head's re-pin
  against this branch's removal.
- The recipe as first written said to take this branch's whole `test_claims_register.py` and re-add TC-043's
  assertions by hand, and did not name `check_all.py`. Fixed: [`resolve_merge.py`](resolve_merge.py) resolves only the
  conflicting hunks of those two files to this branch's side, keeps every hunk git merged itself (TC-043's ten new
  "approved words bind again" assertions came through), prints each dropped side (here only the re-pins and their
  history comments), takes the head's data files, runs `migrate.py` and `make pins`, and stages what they wrote.
- `migrate.py` on the head's data converted `CP L79` (h1) and three RULES line labels to anchors, three successions to
  `to_text` and seven THEORY.md locations to text; dropped `checkedDocuments`, the four bibliography fields and the
  `linkBases` pins; "anchors resolve". The merged data equal this branch's except the head's new section binding
  ("Proved results under stated encodings": W-103).
- `make pins`: 375 rows. Against the head's committed register it retires CL-230, CL-231, CL-232, CL-234, CL-237 and
  CL-238 and mints CL-239 to CL-244 for the six corrected lines, which is what `ebe28617`'s message expected ("six rows
  to retire, CL-239 to CL-244 to mint"); no other row changes but line numbers. The head's tip is stale by exactly
  this on its own (its own `check --statements`: 6 gone, 6 added, 19 refused).
- `make check` exit 0. `check_all.py`: first run overall exit 2, every lane PASS except `context-offline` UNAVAILABLE
  (no `tools/context/.venv` in the trial yet); after cloning it, overall exit 0, every lane PASS, `register/statements`
  the known state with the 19 refused lines.

**Trial 2**: the same, with the head's branch at `98c2b451` (finding R2-1 applied), plus review finding R2-2 (below).
Merge, resolution and `make pins` as in trial 1 (same four conflicts, same conversions, 375 rows). Then
`r2_2_successions.py --successions` and `--notes`, a second run of both (nothing added), `git add`. `make check` exit 0;
`check_all.py` (2026-11-13T16:35:31Z to 16:38:44Z) overall exit 0, every lane PASS, `register/statements` the known
state with the 19 refused lines, `register/check` and `register/citations` PASS. The scratch worktree was then
removed; `git worktree remove --force` stopped on read-only folders in the cloned `.arkenos/runs/research-*`, so the
rest of the scratch copy was deleted after `chmod u+w` on that copy (the main checkout's `.arkenos/` was not touched).

**What the head must do by hand**: nothing beyond the commands under "How to reproduce", reading the dropped hunks
`resolve_merge.py` prints, and deciding R2-2 (below). The rebuild retiring CL-230, -231, -232, -234, -237, -238 and
minting CL-239 to CL-244 is the builder's rule for changed approved words, not a choice made here.

## Review finding R2-2 in the quoted-words format

Finding R2-2 of tracker #213 (`records/runs/20261113-change-record-draft/review.md` on the head's branch) asks that the
six new rows not credit only the earlier W-103 quote. [`r2_2_successions.py`](r2_2_successions.py) writes it in two
parts, each behind its own flag, since which to apply is the head's call:

- `--successions` adds six `claim_successions`, each naming its successor by the line's first words (migrate.py's
  rule: as few words as name one line and one live row, at least eight) under W-103, with the review's reason
  verbatim. `make pins` keeps them, and on each retired row the register writes `successor_id` (CL-239 to CL-244 in
  the trial), `successor_approval` W-103 and `succession_reason`. **The new rows carry none of it**: the builder lists
  an earlier approval under `supersedes` only when it differs from the governing one, and both are W-103, so each new
  row has `supersedes: []`. The format carries the succession without a code change.
- `--notes` adds the same sentence as a `tc_note` on each successor (CL-239 to CL-244), found through the succession,
  not by id. A `tc_note` is a hand field the builder never derives and carries forward by id, so `make pins` keeps it
  and plain `check` passes. This is the part that makes the new rows themselves say it. A side effect worth knowing:
  a live row with a hand note is one the builder may bind to its line when a later dated amendment is inserted in it
  (tracker #211), as for every other noted row.

Both are idempotent (a second run adds nothing). In trial 2 both were applied; plain `check` exit 0, `--citations`
PASS, `--statements` the 19 refused lines only. The exact entries, as written to `theory/claims-bindings.json`
(`claim_successions`, appended after CL-176's):

```json
{
  "from": "CL-230",
  "to_carrier": "theory/CURRENT-POSITION.md",
  "to_text": "On 2026-11-13 Will asked, in a pasted block, for",
  "approval": "W-103",
  "reason": "Wording corrected after review (TC-043, 'Corrections after review'); his word for the corrected wording is 'Yes, push it' (ledger dec-20261113-yes-push-tc043-with-fixes, row 482), recorded in W-103's binding; he was not shown the lines word for word."
},
{
  "from": "CL-231",
  "to_carrier": "theory/CURRENT-POSITION.md",
  "to_text": "Items 1 to 3 are on the cone",
  "approval": "W-103",
  "reason": "Wording corrected after review (TC-043, 'Corrections after review'); his word for the corrected wording is 'Yes, push it' (ledger dec-20261113-yes-push-tc043-with-fixes, row 482), recorded in W-103's binding; he was not shown the lines word for word."
},
{
  "from": "CL-232",
  "to_carrier": "theory/CURRENT-POSITION.md",
  "to_text": "1. **The threshold is a range, not a",
  "approval": "W-103",
  "reason": "Wording corrected after review (TC-043, 'Corrections after review'); his word for the corrected wording is 'Yes, push it' (ledger dec-20261113-yes-push-tc043-with-fixes, row 482), recorded in W-103's binding; he was not shown the lines word for word."
},
{
  "from": "CL-234",
  "to_carrier": "theory/CURRENT-POSITION.md",
  "to_text": "3. **Round the axis, hidden information can rise.**",
  "approval": "W-103",
  "reason": "Wording corrected after review (TC-043, 'Corrections after review'); his word for the corrected wording is 'Yes, push it' (ledger dec-20261113-yes-push-tc043-with-fixes, row 482), recorded in W-103's binding; he was not shown the lines word for word."
},
{
  "from": "CL-237",
  "to_carrier": "theory/CURRENT-POSITION.md",
  "to_text": "5. **Four 45° conditions in one metric.** For",
  "approval": "W-103",
  "reason": "Wording corrected after review (TC-043, 'Corrections after review'); his word for the corrected wording is 'Yes, push it' (ledger dec-20261113-yes-push-tc043-with-fixes, row 482), recorded in W-103's binding; he was not shown the lines word for word."
},
{
  "from": "CL-238",
  "to_carrier": "theory/CURRENT-POSITION.md",
  "to_text": "6. **In one flat slice, hidden information does",
  "approval": "W-103",
  "reason": "Wording corrected after review (TC-043, 'Corrections after review'); his word for the corrected wording is 'Yes, push it' (ledger dec-20261113-yes-push-tc043-with-fixes, row 482), recorded in W-103's binding; he was not shown the lines word for word."
}
```

and on each of the six successor rows of `theory/CLAIMS.jsonl`:

```json
{
  "tc_note": {
    "approvals": [
      "W-103"
    ],
    "date": "2026-11-13",
    "effect": "note only; the row's statement, status and approval are unchanged",
    "tc": "TC-043",
    "text": "Wording corrected after review (TC-043, 'Corrections after review'); his word for the corrected wording is 'Yes, push it' (ledger dec-20261113-yes-push-tc043-with-fixes, row 482), recorded in W-103's binding; he was not shown the lines word for word."
  }
}
```

After the real merge: `python3 records/runs/20261113-stable-refs/r2_2_successions.py --successions` (and `--notes` if
the head wants the new rows to say it), then the checks.

## Final checks on this branch

On this branch with every file of this commit staged except `evidence/final/` (logs in
[`evidence/final/`](evidence/final/), 2026-11-13T16:39:36Z to 16:43:53Z): `make pins` exit 0 (354 rows, 19 refused
entries; the register unchanged); `make check` exit 0 (`tests/` and `package/tests` OK, verify "passed: 0 errors",
operating-state "check passed"); `check_all.py` overall exit 0, every lane PASS, `register/statements` the known state
with the 19 refused lines, `register/check`, `register/citations` and `register-tests` PASS. Earlier today:
`node --test test_research.mjs` 18 of 18; `python3 -m unittest test_claims_register test_check_all` 102 tests OK
(17 skipped: the fixture tree `../experiments/register` is absent, as before).

After those runs, `evidence/final/` itself and this paragraph were added, which changes `records/runs/INDEX.md`'s size
figures; `make pins` was run again and the cheap checks that read those files were rerun on the committed tree (their
output is in the commit message), not the whole of `check_all.py`.

## After review: starscream's findings applied (2026-11-13)

*Agent-written by ratchet for the head session `b7231f99`, 2026-11-13.* Tracker #214. The review is
[`review.md`](review.md) (pass with changes; findings 1 and 2 must-fix before `main`). Work done on the head's branch
`claude/head-b7231f99-20261113`, after the merge `78c6c978` and the commit that filed the review (`354d14ed`), following
the head's decision on each finding. Evidence in [`evidence/review-fixes/`](evidence/review-fixes/).

### What changed, by finding

1. **The register's history rules (must-fix).** The builder takes the committed register as input for which `CL-` id a
   statement holds and for the retired rows, so those parts are source data; the removed pins were what guarded them.
   Plain `claims_register.py check` and `build` now compare `theory/CLAIMS.jsonl` with the register at the merge-base
   of HEAD with `main` (with no `main` ref, HEAD's first parent, or HEAD when it has none; the output says which):
   - (i) every id there is still present;
   - (ii) every `CL-` id and every row retired there keeps its statement (whitespace collapsed), unless a `CL-` row now
     carries `revised_from` naming the statement it replaced (or the one the base row had itself replaced, for a second
     revise ruling); a row retired there stays retired, or is live again only under its own key;
   - (iii) no row is retired that no committed register (HEAD, MERGE_HEAD during a merge, the base) holds.

   A failure starts `REGISTER HISTORY:`, names the row, shows a word diff, and ends with the remedy: restore the file
   from git, then `make pins`. While it fails, plain `check` does not also say "stale: run `make pins`" (that line named
   a command that refuses). `build`, so `make pins`, writes nothing when the register already breaks the rules or the
   rebuild would. The three tests that only documented the gap now assert the failure
   (`test_forged_retired_row_fails_the_history_rules`, `test_id_swap_fails_the_history_rules`,
   `test_id_rename_fails_the_history_rules`), and the reviewer's other plants are tests (retired row deleted, forged
   retired row appended, retired and live ids swapped); `check_all` requires all of them by name.

   Run over the register's history ([`evidence/review-fixes/history_rules_over_history.txt`](evidence/review-fixes/history_rules_over_history.txt)):
   of 27 consecutive first-parent revision pairs, one breaks the rules, `63e50016` to `6dc5ee22`, the hand edits of
   CL-197 and CL-203 the review names; none between the merge-base `98cc235a` and the tip.

2. **Refused entries by their words (must-fix).** `build` writes `theory/CLAIMS-refused.jsonl`: one row per refused
   entry with its kind, carrier path (or claim-map id), section (RULES labels lose their line number), collapsed text,
   what it would be, its approval and its reasons (a reason's `path:line` loses the line). No line numbers, sorted by
   words, so text added above changes nothing in it. Plain `check` requires it to be the rebuild's, as for the register.
   An entry is the same entry when kind, carrier and words are the same. Plain `check` and `check --statements` fail on
   an entry not in that file as it is at the base, with `NEW REFUSED ENTRY:`, the sentence, its reasons and the
   remedies: tag the sentence with the W- key of the approval that governs it, or bind it in `cp_span_approvals`;
   "`make pins` does not settle it". `make pins` itself exits 0 and writes the entry (the commit's diff shows it), with
   a note that the checks fail until it is settled. `check --statements` prints `refused entries not known at the base: N`, and
   `check_all`'s `register/statements` lane is the known state only when N is 0 (a missing or non-numeric count fails).
   `main` has no such file yet, so until the merge the known set is the file as the first commit after the base added
   it, `55fe112b`: the 19 entries. After the merge, `main`'s file is the known set.

3. **Quotes bind only the block they start (should-fix).** `resolve_anchor` and the two succession matches use
   `startswith`. Every current anchor and `to_text` still resolves (the register rebuilds byte for byte), and the
   reviewer's rebind plant (h1's line reworded, its words added inside the paragraph above) now fails: "is not in
   theory/CURRENT-POSITION.md as the first words of a block" (`test_a_quote_found_inside_another_block_does_not_bind`).

4. **Untracked imports (should-fix).** `check_proofs.py` reports "Broken import in Obelisk.lean: Obelisk.DraftFoo imports
   an untracked module; `git add` it" for an import of a module on disk that git does not track
   (`test_import_of_an_untracked_module_fails`, the reviewer's plant with a `sorry`).

5. **The guards' timeout (should-fix).** `Runner.run` takes a per-command `timeout`, never below `--timeout`; the
   `proofs-structure` guards get 600 s (`GUARDS_TIMEOUT`), with a comment and a line in `LOCAL_CHECKS.md`.

**Note 7, the governance check.** New [`check_governance.py`](../../../.github/scripts/check_governance.py), a
`governance` lane in `check_all` (its tests, then the check) and a step of `make check`: when
`theory/CURRENT-POSITION.md`, `theory/THEORY.md`, `theory/formalization/RULES.md` or `theory/APPROVALS.jsonl` differ
between the merge-base with `main` and the tree being checked (tracked files, staged and unstaged), a
`theory/changes/TC-*` file or a new key of `APPROVALS.jsonl` must differ in the same range, or it fails with "approved
text changed without a change record or approval". The head's branch passes: all four changed, with TC-031, TC-038,
TC-040 to TC-043 and W-099 to W-104 in the range.

**Note 10, line-number labels in `theory/claims-bindings.json`.** Display labels only, left as they are. The `ref` of
the `approval_text` and `unapproved_editorial` entries ("TH L32 (comparison B7)" and six more) is copied into the
register row's `section` field and read by nothing; rows are matched by kind and text, and each THEORY.md location is
found by its quoted `text`. The `note` strings that cite lines ("THEORY.md line 369", "CURRENT-POSITION line 65") are
prose. Renaming them would change 7 register rows' `section` and nothing else.

**Note 13.** `make pins` ends with [`untracked_warning.py`](../../../.github/scripts/untracked_warning.py), which lists the
untracked files under `theory/` and `records/runs/` it ignored (tested). It never fails.

**Notes 6, 8, 9, 11 and 12: known and left**, as the head decided: `verify_repository.py` does not scan untracked files
for secrets (6); removing the last bibliography source with its citation passes (8); a link resolving only against a
`linkBases` folder passes silently (9); the preserved-source check reads the disk, not the index (11); `git rm` of a
record retires its row and leaves an orphan README row (12; the history rules allow it, since the row stays, retired).
Note 14 is answered by finding 1.

### Choices made here that the head should check

- **Which rows rule (ii) covers.** `CL-` ids and rows retired at the base, not live claim-map rows (ids from
  `theory/proofs/claim-map.json`) or record rows (`C-`, `H-`). Their statements are derived at every build from
  claim-map.json, the bound carrier line and the record file, so a hand change in the register is undone by
  `make pins`, while an approved rewording of a bound line or a record's Statement changes them legitimately; covering
  them would stop such an edit with no way through.
- **`revised_from` must name what was replaced**, not merely be present, so a swap of two revised rows still fails.
  Every revision in the history passes.
- **A retired row may come back live under its own key.** The builder gives an id back when its exact words return to
  a carrier (a reverted edit); refusing that would leave no way through. A hand flip of `status` alone still fails plain
  `check` as stale, and the rebuild retires the row again. This narrows "retired rows stay retired" by that one case.
- **Rows never committed are dropped, not retired.** Without this, (iii) failed ordinary work: `make pins`, a second
  edit of the same new sentence, `make pins` again retired the first mint. `assign_ids` now drops a row that no committed
  register holds when its words are gone, and new numbers start after the highest committed one, so the dropped number
  is used again and the result equals one build from the commit (`test_make_pins_twice_never_retires_an_uncommitted_row`).
  Without git the numbering is as before.
- **What (iii) does not catch.** It compares with HEAD, so a forged retired row that is committed passes once it is in
  HEAD; it shows in the commit's diff of `theory/CLAIMS.jsonl`. A stronger rule (every retired id absent from the base
  was live in some commit since) is possible but fails on squashed history; not done.
- **"HEAD's parent chain"** is read as HEAD's first parent, so with no `main` ref the rules cover the last commit and
  the uncommitted changes.
- **The remedy wording for refused RULES lines** follows the head's text (tag, or bind in `cp_span_approvals`), though
  `cp_span_approvals` binds CURRENT-POSITION spans only; for a RULES line the tag is the remedy.
- **The governance check on `main`**: there the base is HEAD, so it covers uncommitted edits only; work reaches `main`
  by merges the head makes, after the branch has been checked. Exit 2 (git cannot say) makes `make check` fail outside a
  git working tree.

### Checks

- Unit tests: `test_claims_register` 91 run, OK (17 skipped: `../experiments/register` absent, as before);
  `test_check_all` 21 OK; `test_check_governance` 9 OK; `test_check_proofs` 2 named tests OK (the whole module runs in
  the guards lane).
- `make pins` on the review's tip: no byte of `theory/CLAIMS.jsonl` changed (sha256 `d09fe19e...` before and after);
  it wrote `theory/CLAIMS-refused.jsonl` (19 entries) and brought `records/runs/INDEX.md` up to date (the commit that
  filed `review.md` had not regenerated it). A second run changed nothing.
- At `55fe112b`'s content, before commit ([`evidence/review-fixes/`](evidence/review-fixes/)): `make check` exit 0
  (2026-11-13T17:25:20Z to 17:26:17Z; `tests/` 108 OK, `package/tests` 241 OK with 2 skipped, verify "passed: 0
  errors", operating-state "check passed", governance PASS); `check_all.py` overall exit 0 (17:26:24Z to 17:30:11Z),
  every lane PASS, `register/statements` the known state with the 19 refused entries
  ([`evidence/review-fixes/check_all/`](evidence/review-fixes/check_all/)).
- Final, at the content of the commit that adds this section, with every file of it staged except [`evidence/review-fixes/final/`](evidence/review-fixes/final/) and this item: `make pins` exit 0 (375 rows, 19 refused entries, the register unchanged); `make check` exit 0 (2026-11-13T17:42:38Z to 17:43:25Z; `tests/` 108 OK, `package/tests` 241 OK with 2 skipped, verify "passed: 0 errors", operating-state "check passed", governance PASS); `check_all.py` overall exit 0 (17:43:30Z to 17:47:01Z), every lane PASS, `register/statements` the known state with the 19 refused entries. After those runs `evidence/review-fixes/final/` and this item were added, which changes `records/runs/INDEX.md`'s size figures; `make pins` was run again and the checks that read those files (`records_index.py --check`, `claims_register.py check`, `check_governance.py`) were rerun on the committed tree, not the whole of `check_all.py`.

### Simulation run 3

[`simulation-run3/`](simulation-run3/), 2026-11-13T17:31:02Z to 17:35:47Z, at `55fe112b`, with
`simulate.py SCRATCH simulation-run3` (W-105 and C-086 staged, C-087 the untracked draft); undone with
`revert.py simulation-run3`, tracked files clean afterwards. Exit codes, verbatim from `EXITS.tsv`:

```text
step	exit
02-register-check-before-pins	1
03-index-check-before-pins	1
04-record-indexes-before-pins	1
05-make-pins	0
06-make-check	0
07-check-all	0
08-statement-check	1
09-make-pins-again	0
10-idempotence (0 = unchanged)	0
```

The same as run 2: the three checks before `make pins` fail and name it; `make pins`, `make check` and `check_all`
(every lane PASS, `governance` included: W-105 is a new approval) pass; the statement check is the known state with the
same 19 refused entries; a second `make pins` changes nothing. New: `make pins`' last step listed
`theory/conjectures/C-087-draft.md` (and the simulation's own log files) as ignored.

### The three planted cases

[`negatives.py`](negatives.py) plants each case on a clean tree, runs plain `check`, `make pins`, `check` and
`check --statements`, then restores every touched file from git and checks the tracked files clean. Run at `55fe112b`
([`evidence/review-fixes/negatives/`](evidence/review-fixes/negatives/), 17:36:06Z to 17:39:49Z, with the whole of
`check_all` for case 3) and again at `974e0ff0` after the stale-line correction
([`evidence/review-fixes/negatives-2/`](evidence/review-fixes/negatives-2/), 17:41:05Z to 17:41:09Z). Verbatim from the
second run:

```text
case	step	exit
1-id-swap	01-check-before-pins	1
1-id-swap	02-make-pins	2
1-id-swap	03-check-after-pins	1
1-id-swap	04-statements-after-pins	1
2-retired-row-edited	01-check-before-pins	1
2-retired-row-edited	02-make-pins	2
2-retired-row-edited	03-check-after-pins	1
2-retired-row-edited	04-statements-after-pins	1
3-new-untagged-sentence	01-check-before-pins	1
3-new-untagged-sentence	02-make-pins	0
3-new-untagged-sentence	03-check-after-pins	1
3-new-untagged-sentence	04-statements-after-pins	1

# 1-id-swap
## 01-check-before-pins (exit 1)
REGISTER HISTORY: CL-001's statement differs from its statement at the base, the merge-base of HEAD with main (98cc235a) (a CL- id keeps its statement unless the row carries revised_from naming the words it replaced): [-Obelisk-] {+The axiom+} is [-a formal geometric representation. It represents a local space defined-] {+deterministic and invariant+} with respect to {+the space it defines. If the axiom under operative observation changes, so too does...
REGISTER HISTORY: CL-002's statement differs from its statement at the base, the merge-base of HEAD with main (98cc235a) (a CL- id keeps its statement unless the row carries revised_from naming the words it replaced): {+Obelisk is a formal geometric representation. It represents a local space defined with respect to an operative axiom.+} The axiom is [-deterministic and invariant with respect to the space it defines. If the axiom under operative obser...
These rows of theory/CLAIMS.jsonl are source data the builder carries forward, so `make pins` cannot repair them. Restore the file from git (`git checkout HEAD -- theory/CLAIMS.jsonl`, or from the base), then run `make pins`.
## 02-make-pins (exit 2)
REGISTER HISTORY: CL-001's statement differs from its statement at the base, the merge-base of HEAD with main (98cc235a) (a CL- id keeps its statement unless the row carries revised_from naming the words it replaced): [-Obelisk-] {+The axiom+} is [-a formal geometric representation. It represents a local space defined-] {+deterministic and invariant+} with respect to {+the space it defines. If the axiom under operative observation changes, so too does...
REGISTER HISTORY: CL-002's statement differs from its statement at the base, the merge-base of HEAD with main (98cc235a) (a CL- id keeps its statement unless the row carries revised_from naming the words it replaced): {+Obelisk is a formal geometric representation. It represents a local space defined with respect to an operative axiom.+} The axiom is [-deterministic and invariant with respect to the space it defines. If the axiom under operative obser...
BUILD STOPPED: theory/CLAIMS.jsonl already breaks its history rules (compared with the base, the merge-base of HEAD with main (98cc235a)); theory/CLAIMS.jsonl and theory/CLAIMS-refused.jsonl not written. These rows of theory/CLAIMS.jsonl are source data the builder carries forward, so `make pins` cannot repair them. Restore the file from git (`git checkout HEAD -- theory/CLAIMS.jsonl`, or from the base), then run `make pins`.
make: *** [pins] Error 1
## 03-check-after-pins (exit 1)
(the same lines as before make pins)

# 2-retired-row-edited
## 01-check-before-pins (exit 1)
REGISTER HISTORY: CL-006's statement differs from its statement at the base, the merge-base of HEAD with main (98cc235a) (a retired row keeps its words): ... the cone, with coordinates on the three axes. {+Planted edit of a retired row.+}
These rows of theory/CLAIMS.jsonl are source data the builder carries forward, so `make pins` cannot repair them. Restore the file from git (`git checkout HEAD -- theory/CLAIMS.jsonl`, or from the base), then run `make pins`.
## 02-make-pins (exit 2)
REGISTER HISTORY: CL-006's statement differs from its statement at the base, the merge-base of HEAD with main (98cc235a) (a retired row keeps its words): ... the cone, with coordinates on the three axes. {+Planted edit of a retired row.+}
BUILD STOPPED: theory/CLAIMS.jsonl already breaks its history rules (compared with the base, the merge-base of HEAD with main (98cc235a)); theory/CLAIMS.jsonl and theory/CLAIMS-refused.jsonl not written. These rows of theory/CLAIMS.jsonl are source data the builder carries forward, so `make pins` cannot repair them. Restore the file from git (`git checkout HEAD -- theory/CLAIMS.jsonl`, or from the base), then run `make pins`.
make: *** [pins] Error 1
## 03-check-after-pins (exit 1)
(the same lines as before make pins)

# 3-new-untagged-sentence
## 01-check-before-pins (exit 1)
theory/CLAIMS.jsonl is stale: run `make pins` (python3 .github/scripts/claims_register.py build)
theory/CLAIMS-refused.jsonl is stale: run `make pins` (python3 .github/scripts/claims_register.py build)
NEW REFUSED ENTRY: theory/CURRENT-POSITION.md (1. The reference that makes a mapping meaningful): "A second sentence, written after the tag, with no tag of its own." (untagged tail: text after its paragraph's last ruling tag, with no tag of its own). It is not among the refused entries known at theory/CLAIMS-refused.jsonl as commit 55fe112b added it (the base, the merge-base of HEAD with main (98cc235a), has no such file), so it has no register row and no approval bound to it. A person settles it: tag the sentence with the W- key of the approval that governs it, or bind it in cp_span_approvals in theory/claims-bindings.json. `make pins` does not settle it.
## 02-make-pins (exit 0)
wrote theory/CLAIMS.jsonl: 376 rows {'approved': 206, 'retired': 51, 'unapproved': 119}; 20 refused entries stay unregistered
wrote theory/CLAIMS-refused.jsonl: 20 refused entries, by their words
NEW REFUSED ENTRY: theory/CURRENT-POSITION.md (1. The reference that makes a mapping meaningful): "A second sentence, written after the tag, with no tag of its own." (untagged tail: text after its paragraph's last ruling tag, with no tag of its own). It is not among the refused entries known at theory/CLAIMS-refused.jsonl as commit 55fe112b added it (the base, the merge-base of HEAD with main (98cc235a), has no such file), so it has no register row and no approval bound to it. A person settles it: tag the sentence with the W- key of the approval that governs it, or bind it in cp_span_approvals in theory/claims-bindings.json. `make pins` does not settle it.
NOTE: 1 refused entries are new; `make check`'s register checks fail until each is settled
## 03-check-after-pins (exit 1)
NEW REFUSED ENTRY: theory/CURRENT-POSITION.md (1. The reference that makes a mapping meaningful): "A second sentence, written after the tag, with no tag of its own." (untagged tail: text after its paragraph's last ruling tag, with no tag of its own). It is not among the refused entries known at theory/CLAIMS-refused.jsonl as commit 55fe112b added it (the base, the merge-base of HEAD with main (98cc235a), has no such file), so it has no register row and no approval bound to it. A person settles it: tag the sentence with the W- key of the approval that governs it, or bind it in cp_span_approvals in theory/claims-bindings.json. `make pins` does not settle it.
```

Case 3's `check_all` (first run): overall exit 1; `register/statements` FAIL "a refused entry not in the known set at
the base (see log): tag the sentence with the W- key of its approval, or bind it in cp_span_approvals in
theory/claims-bindings.json; `make pins` does not settle it"; `register/check` FAIL with the same reason;
`register-tests` FAIL, its four repository-state tests seeing the planted sentence in the repository itself
(`test_committed_register_is_current`, `test_plain_check_passes_and_never_writes`,
`test_scratch_rebuild_refuses_the_noted_lines`, and `test_a_new_refused_entry_fails_until_a_person_settles_it`, whose
own plant was already there); every other lane PASS.

## After the recheck: R2-1 to R2-6 applied (2026-11-13)

*Agent-written by ratchet for the head session `b7231f99`, 2026-11-13.* Tracker #214. The recheck is the last section
of [`review.md`](review.md), "Recheck of 55fe112b..e315ce44" (pass with changes; R2-1 must-fix before `main`). Done on
the head's branch `claude/head-b7231f99-20261113` from `89f89a2a` (the head's STATUS line after `61e9ccbd`, the commit
that filed the recheck), following the head's decision on each finding. Code in `e3ba0113` and `f1b1f479`; evidence in
[`evidence/recheck-fixes/`](evidence/recheck-fixes/).

### What changed, by finding

The history rules of plain `claims_register.py check` and `build` now compare `theory/CLAIMS.jsonl` with the registers
committed at the base (the merge-base of HEAD with `main`), at HEAD and, during a merge, at MERGE_HEAD. They are, in
the module's comment: (i) no id goes; (ii) a `CL-` id and a retired row keep their statements, a revision naming what
it replaced excepted; (iii) a retired row stays retired; (iv) fields written by hand stay; (v) no row is retired that
was never live.

1. **R2-1 (must-fix): a retired row stays retired.** A row retired in any committed register the check compares with
   (the base, HEAD, MERGE_HEAD) must be retired now, whatever its other fields: plain `check` fails with
   `REGISTER HISTORY: <id> is retired at <register>, and is <status> now: a row retired in a committed register stays
   retired, whatever its other fields`, and `build` (so `make pins`) refuses, now before it builds anything. **My
   call on the "returns under its own key" path: dropped for every committed retirement**, not only those at the base
   (see choices below). The builder still gives a row back under its own key when its retirement was never committed
   (`make pins` after an edit, the edit undone before a commit), as `test_make_pins_twice_never_retires_an_uncommitted_row`
   requires. The provenance note: a retired row keeps every field (rule iv), so a changed note fails, and since `build`
   refuses before building, the builder never gets to write its generic note over a flipped row's. Tests: the
   allowance at the old `test_claims_register.py:997-998` is replaced
   (`test_history_rules_allow_revisions_and_keep_retired_rows_retired`); the CL-101 plant
   (`test_a_retired_row_flipped_to_approved_fails_the_history_rules`); every row retired at the base flipped alone
   (`test_every_row_retired_at_the_base_fails_when_flipped`, in process, 51 rows at the fixture's base); the note
   (`test_a_retired_rows_provenance_note_is_kept`). On the command line, for each of the 45 rows retired at the real
   base `98cc235a`, see "Every row retired at the base, flipped" below.

2. **R2-2: fields written by hand.** For every row a compared register holds: `tc_applied`, `tc_note` and `notes` may
   be added, or added to, never changed or removed; `revised_from` and `carrier_note` are never removed; a retired row
   keeps every other field too (a hand field may be added to it). "Added to" is my reading; see choices. The builder's
   side: `carry_forward` now keeps `revised_from` and `carrier_note` on a hand-revised row whenever its words are
   unchanged (before, only while its approval key and quote were unchanged too), so a later approval of the same words
   does not make `make pins` stop on "never removed" (`test_a_new_approval_keeps_what_a_hand_revision_replaced`: CL-012's
   tag S48 replaced by W-102 in a scratch copy; before the change the rebuild dropped both fields). The register is
   unchanged by it. The recheck's two plants are tests: `test_claim_map_ids_swapped_fail_the_history_rules`
   (aperture and arrangement) and `test_a_hand_edit_of_a_hand_revised_statement_fails` (CL-012).

3. **R2-3: rows minted or retired on the branch.** Rules (i) to (iv) also hold against HEAD's register, and against
   MERGE_HEAD's during a merge. HEAD (or MERGE_HEAD) is compared only where its row differs from the base's, and a
   line the base's comparison already gave is not repeated (`f1b1f479`). During a merge, a row has to keep to only one
   of HEAD and MERGE_HEAD under rules (ii) and (iv), since each side may have minted the same number; rules (i), (iii)
   and (v) hold against all of them. The remedy says to restore from HEAD only ("or from the base" is gone), and says
   what to do when HEAD itself holds the edit. **The walk: done.** `live_since_base` reads every version of the
   register committed in `base..HEAD` (and `base..MERGE_HEAD`), side branches included (`git log --full-history`), and
   rule (v) names a retired row that the base does not hold and no such version held live: the review's choice 5 (a
   forged retired row, once committed, passed). Restoring from HEAD would keep such a row, so the message says to
   remove it by hand, and rule (i) does not then hold it. On this branch the walk reads 3 versions; plain `check` runs
   in about 0.3 s. Tests: `test_history_rules_hold_rows_minted_or_retired_since_the_base` (HEAD, the merge's either
   side, the walk), `test_rows_minted_and_retired_on_a_branch_are_held` (a sentence added and committed, then
   reworded and committed, on a scratch work branch: its first id, retired at HEAD, edited, swapped and flipped, each
   fails, and restoring from HEAD passes), `test_a_committed_forged_retired_row_fails_until_removed_by_hand`.

4. **R2-4: governance.** `check_governance.py` counts only change records added or modified in the range
   (`--diff-filter=AM`; a deleted one does not count) and only approval keys new since the base (an edited row does
   not count; this was already so). Its docstring, its PASS line ("PASS (a reminder only): ... This does not show that
   it fits the edit or names it, and any record touched since the base satisfies it; that is for review") and
   `LOCAL_CHECKS.md`'s governance row now call it a reminder that a change record or approval accompanies an
   approved-text change, not a replacement for what the pins guarded, and say that a THEORY.md sentence or formula can
   still change with every check passing (note 7). Tests: a deleted record does not count, an edited approval row is
   not a new approval, and a touched unrelated record satisfies it (the limit, as a test).

5. **R2-5: the first message.** When the register keeps the rules but its rebuild would not, plain `check` no longer
   says "stale: run `make pins`". It prints `theory/CLAIMS.jsonl differs from its rebuild, and `make pins` will refuse
   to write the rebuild: it would break the register's history rules:`, the rows (each ending "in the rebuild") and a
   remedy (restore from HEAD if edited by hand; otherwise the change is in what the register is built from, and a
   person settles it). `build`'s "would break" stop gives the same remedy. Test:
   `test_ids_of_two_revised_rows_swapped_never_name_make_pins` (the recheck's CL-005/CL-012 plant) and the CL-012 test.

6. **R2-6: the refused-entry remedy by carrier.** For a CURRENT-POSITION line: tag it, or bind it in
   `cp_span_approvals`; for a line of any other carrier (RULES): tag it; for a claim-map entry: settle the carrier line
   it is bound to (`test_refused_entry_remedy_names_cp_span_approvals_only_for_current_position`). `check_all`'s summary
   reason says the same.

`check_all.py` requires all 13 new tests by name (`REGISTER_TESTS`), its register reason names the new rules, and
`LOCAL_CHECKS.md`'s register row and "After an approved edit" paragraph describe them.

### Choices made here that the head should check

- **Hand fields: "added to", not "unchanged".** Read literally ("the value never changes once committed"), the rule
  fires on 10 of the 31 committed revisions of the register, all before the base, and 4 of those 10 fire only because
  something was added: an `addendum` key added to an existing `tc_applied` or `tc_note` dict, the ordinary way a later
  change record is noted (`97854750`, TC-026 and TC-027; `b296db01`, W-082 and W-083; `7b4f9263`), or text appended
  (`04145e28`). Most of `6dc5ee22`'s 37 findings are such additions too. So the next change record noted on an already
  annotated row would fail `check`, with a remedy (restore from HEAD) that throws the work away.
  The review's "over first-parent history this fires only at `6dc5ee22`" does not hold for live rows' hand fields.
  I implemented "may be added or added to" (`claims_register.extends`: a dict keeps every key with a value that
  extends the old one, a list keeps its old items first, a string keeps its old text as its start). With it, 6 of the 31
  fire, all before the base: the reviewed errata of 2026-10-27 that reworded hand notes (`8bae6234`, `9dc19f71`,
  `52ee3be2`), `7bd9dfc3` (TC-025, which moved the old `tc_applied` under an `earlier` key), `01b4849b` (an `addendum`
  turned into an `addenda` list) and `6dc5ee22` (already flagged). Going forward, then, an erratum of a hand note, or
  turning `addendum` into `addenda`, fails: a second addendum has to be added beside the first, not by restructuring
  it. For the literal reading, replace `extends(old[name], new[name])` with `old[name] == new[name]` in `row_errors`.
  Evidence: [`history_rules_over_history.txt`](evidence/recheck-fixes/history_rules_over_history.txt) and
  [`history_rules_over_history-literal.txt`](evidence/recheck-fixes/history_rules_over_history-literal.txt), from
  [`history_rules_over_history.py`](evidence/recheck-fixes/history_rules_over_history.py) (`--literal`).
- **The return path is gone for every committed retirement, HEAD's and MERGE_HEAD's included.** Simpler, and it closes
  R2-1 for rows retired on a branch too (a flipped branch-retired row whose line carries a dated note would otherwise
  come back through the same gap). The cost: if the words of a row retired in a committed register come back to a
  carrier (a committed edit undone in the working tree, a withdrawn sentence restored), `make pins` stops with the
  "would break" remedy, and a person settles it. On a branch, `git revert` of the commit that retired the row restores
  the register with it and passes, because only the base, HEAD and MERGE_HEAD are compared. No row has ever gone from
  retired to live in the register's history (the review's count). Keeping the return path for rows retired since the
  base would need the builder's refusal guard to read the committed registers too; not done.
- **What the walk does not do.** It collects the rows live since the base, for rule (v) only; it does not apply rules
  (ii) to (iv) to consecutive committed versions. So a hand edit of a row minted on the branch, once committed, passes
  (it shows in the commit's diff), and so does a committed hand flip of a row retired on the branch. Applying the rules
  pair by pair would make one bad commit fail every later check on the branch until the history is rewritten.
- **CL-012's plant is caught as "would break", not directly.** Its `revised_from` names what the base's row itself
  replaced (the clause that lets a second revise ruling through), so the register keeps rule (ii), and the failure
  comes from the rebuild removing `revised_from` and `carrier_note`. Narrowing that clause to session rulings would
  make the message direct, but would also refuse a second hand revision that keeps the first `revised_from`, the
  convention `apply_rulings` follows. Left as is.
- **During a merge, (ii) and (iv) accept either side; (i), (iii) and (v) do not.** A row retired on one side and live
  in the merged register fails, and so does an id of either side that is gone. A merge where both sides minted the
  same number and one of them retired it fails under (iii) and needs a person (`resolve_merge.py` takes the receiving
  side's register). Not tried on a real merge here.
- **`build` checks the register before building.** So a flipped row's line is never registered again, even in memory,
  and `build`'s other stops (stranded rows) are not reached when the register already breaks the rules.

### Checks

See "Final checks" at the end of this section for the runs on the committed tree. Unit tests at `f1b1f479`:
`test_claims_register` 103 run, OK (17 skipped: `../experiments/register` absent, as before); `test_check_governance`
12 OK; `test_check_all` 21 OK. `make pins` changed no byte of `theory/CLAIMS.jsonl` or `theory/CLAIMS-refused.jsonl`;
it rewrote `records/runs/INDEX.md`'s size figures for the new files.

Against the old checker (`61e9ccbd`'s `claims_register.py` put back for one run, then restored): the R2-1, R2-2 (a),
R2-3 and walk tests and the replaced allowance test each fail, and `test_a_new_approval_keeps_what_a_hand_revision_replaced`
errors (the rebuild drops `revised_from`).

### The planted cases, with the recheck's

[`negatives.py`](negatives.py) now also plants the recheck's cases: 4, CL-101's status flipped to approved; 5, the ids
of the claim-map rows aperture and arrangement swapped; 6, CL-012's statement edited by hand; 7, CL-230's statement
edited (minted and retired on this branch); 8, the ids of CL-230 and CL-231 swapped (both retired on this branch).
Each case runs plain `check`, `make pins`, `check` and `check --statements`, then restores every touched file from git
and checks the tracked files clean (all 9 `after-restore.txt`: "clean (tracked files)"). Run 1 at `e3ba0113`
([`evidence/recheck-fixes/negatives/`](evidence/recheck-fixes/negatives/), 18:26:11Z to 18:31:11Z, with `check_all`
for case 3 and `--flip-all`); run 2 at `f1b1f479` after the repeated-line fix
([`evidence/recheck-fixes/negatives-2/`](evidence/recheck-fixes/negatives-2/), 18:32:15Z to 18:32:53Z, `--flip-all`,
no `check_all`). Exit codes, verbatim from run 2's `EXITS.tsv` (run 1's are the same, plus `05-check-all` 1):

```text
case	step	exit
1-id-swap	01-check-before-pins	1
1-id-swap	02-make-pins	2
1-id-swap	03-check-after-pins	1
1-id-swap	04-statements-after-pins	1
2-retired-row-edited	01-check-before-pins	1
2-retired-row-edited	02-make-pins	2
2-retired-row-edited	03-check-after-pins	1
2-retired-row-edited	04-statements-after-pins	1
3-new-untagged-sentence	01-check-before-pins	1
3-new-untagged-sentence	02-make-pins	0
3-new-untagged-sentence	03-check-after-pins	1
3-new-untagged-sentence	04-statements-after-pins	1
4-retired-row-flipped	01-check-before-pins	1
4-retired-row-flipped	02-make-pins	2
4-retired-row-flipped	03-check-after-pins	1
4-retired-row-flipped	04-statements-after-pins	1
5-claim-map-ids-swapped	01-check-before-pins	1
5-claim-map-ids-swapped	02-make-pins	2
5-claim-map-ids-swapped	03-check-after-pins	1
5-claim-map-ids-swapped	04-statements-after-pins	1
6-hand-revised-statement-edited	01-check-before-pins	1
6-hand-revised-statement-edited	02-make-pins	2
6-hand-revised-statement-edited	03-check-after-pins	1
6-hand-revised-statement-edited	04-statements-after-pins	1
7-branch-retired-row-edited	01-check-before-pins	1
7-branch-retired-row-edited	02-make-pins	2
7-branch-retired-row-edited	03-check-after-pins	1
7-branch-retired-row-edited	04-statements-after-pins	1
8-branch-retired-rows-swapped	01-check-before-pins	1
8-branch-retired-rows-swapped	02-make-pins	2
8-branch-retired-rows-swapped	03-check-after-pins	1
8-branch-retired-rows-swapped	04-statements-after-pins	1
```

`check --statements` exits 1 in the known state too (the 19 refused lines), so its exit code alone shows nothing here;
plain `check` is the evidence. What plain `check` said before `make pins` in run 2, verbatim (long lines cut at 200
characters; the logs hold them whole), and what `make pins` said:

```text
# 4-retired-row-flipped
REGISTER HISTORY: CL-101 is retired at the base, the merge-base of HEAD with main (98cc235a), and is approved now: a row retired in a committed register stays retired, whatever its other fields
make pins: BUILD STOPPED: theory/CLAIMS.jsonl already breaks its history rules (compared with the base, the merge-base of HEAD with main (98cc235a), HEAD; rows live in a register committed since the base: read);
# 5-claim-map-ids-swapped
REGISTER HISTORY: arrangement's tc_note at the base, the merge-base of HEAD with main (98cc235a) was {"authority": {"approvals": ["W-091"], "tc": "TC-036"}, "date": "2026-11-10", "effect": "claim note
REGISTER HISTORY: aperture's tc_note at the base, the merge-base of HEAD with main (98cc235a) was {"authority": {"approvals": ["W-091"], "tc": "TC-036"}, "date": "2026-11-10", "effect": "claim noted b
make pins: BUILD STOPPED: theory/CLAIMS.jsonl already breaks its history rules (...)
# 6-hand-revised-statement-edited
theory/CLAIMS.jsonl differs from its rebuild, and `make pins` will refuse to write the rebuild: it would break the register's history rules:
REGISTER HISTORY: CL-012's revised_from at the base, the merge-base of HEAD with main (98cc235a) is gone in the rebuild (revised_from and carrier_note are never removed): it was "Agents may contain sm
REGISTER HISTORY: CL-012's carrier_note at the base, the merge-base of HEAD with main (98cc235a) is gone in the rebuild (revised_from and carrier_note are never removed): it was "the carrier line keep
make pins: BUILD STOPPED: theory/CLAIMS.jsonl would break its history rules (...)
# 7-branch-retired-row-edited
REGISTER HISTORY: CL-230's statement differs from its statement at HEAD (a retired row keeps its words): ... at an even split, cannot see (record C-081). {+A hand edit.+}
make pins: BUILD STOPPED: theory/CLAIMS.jsonl already breaks its history rules (...)
# 8-branch-retired-rows-swapped
REGISTER HISTORY: CL-231's statement differs from its statement at HEAD (a retired row keeps its words): [-Items 1-] {+On 2026-11-13 Will asked, in a pasted block, for proved results+} to [-3-] {+be p
REGISTER HISTORY: CL-231 is retired at HEAD; changed: approval: {"basis": "cited ruling", "carrier": {"line": 281, "path": "theory/CURRENT-POSITION.md"}, "date": "2026-11-13", "key"... -> {"basis": "c
REGISTER HISTORY: CL-230's statement differs from its statement at HEAD (a retired row keeps its words): [-On 2026-11-13 Will asked, in a pasted block, for proved results-] {+Items 1+} to [-be put-] {
REGISTER HISTORY: CL-230 is retired at HEAD; changed: approval: {"basis": "cited ruling", "carrier": {"line": 279, "path": "theory/CURRENT-POSITION.md"}, "date": "2026-11-13", "key"... -> {"basis": "c
make pins: BUILD STOPPED: theory/CLAIMS.jsonl already breaks its history rules (...)
```

Plain `check` after the failed `make pins` said the same in every case. In run 1, case 6 printed each of its two lines
twice (against the base and again against HEAD, whose CL-012 row differs from the base's in its carrier lines);
`f1b1f479` stops the repetition. Case 3 is as before: `make pins` exits 0 and writes the entry, `check` fails with
`NEW REFUSED ENTRY:`; in run 1's `check_all` (overall exit 1) `register/check` and `register/statements` fail with the
new-entry reason and `register-tests` fails on the same four repository-state tests as in the first round
(`test_committed_register_is_current`, `test_plain_check_passes_and_never_writes`,
`test_scratch_rebuild_refuses_the_noted_lines`, `test_a_new_refused_entry_fails_until_a_person_settles_it`), every
other lane passes. The `governance` lane passed on that plant: on this branch TC-031 to TC-043 and W-099 to W-104 are
already in the range, the limit R2-4 names.

**Every row retired at the base, flipped.** With `--flip-all`, each of the 45 rows retired at `98cc235a` was flipped
alone to approved, and `claims_register.py check` and `build` run on it
([`negatives-2/flip-all.tsv`](evidence/recheck-fixes/negatives-2/flip-all.tsv), and the same in run 1). All 45 rows:
`check` exit 1 with the line naming the row as staying retired, `build` exit 1 with "BUILD STOPPED: theory/CLAIMS.jsonl
already breaks its history rules", and the register unchanged by `build`. That includes the 10 rows the recheck
brought back as approved (CL-101, CL-119, CL-120, CL-167 to CL-173) and the 15 whose note it lost.

### Final checks

At the content of the commit that adds this section, with every file of it staged except
[`evidence/recheck-fixes/final/`](evidence/recheck-fixes/final/) and this subsection:
- `make pins` exit 0 (2026-11-13T18:35:43Z): 375 rows, 19 refused entries; `theory/CLAIMS.jsonl` sha256 `d09fe19e...`
  and `theory/CLAIMS-refused.jsonl` sha256 `04f8b68e...` unchanged; `records/runs/INDEX.md` rewritten for the new files.
- `make check` exit 0 (18:35:49Z to 18:36:42Z): `tests/` 108 OK, `package/tests` 241 OK with 2 skipped, verify "passed:
  0 errors", operating-state "check passed (structural checks only)", governance "PASS (a reminder only)".
- `check_all.py` overall exit 0 (18:36:47Z to 18:40:54Z): every lane PASS; `register/statements` the known state with
  the 19 refused entries and no other difference.

After those runs `evidence/recheck-fixes/final/` and this subsection were added, which changes `records/runs/INDEX.md`'s
figures; `make pins` was run again and the checks that read those files (`records_index.py --check`,
`claims_register.py check`, `check_governance.py`) were rerun on the committed tree, not the whole of `check_all.py`.

## What remains

- The fixes in "After the recheck" are not reviewed. A recheck should look at the choices listed there, the reading
  "added or added to" for hand fields and the dropped return path in particular. starscream rechecked "After review"
  (review.md, last section).
- Not reviewed (the original change). A reviewer should look at the loosenings above (2, 4, 6, 7) in particular.
- `make check` still fails in a fresh clone: `verify_repository.py` and `operating_state.py` resolve links into the
  gitignored `.arkenos/`.
- Still hand-kept, outside this brief: `theory/proofs/claim-map.json`'s `inventory` (declarations per Lean file) and
  `check_proofs.py`'s `AXIOM_REPORT_MODULES` and `OUT_OF_ROOT_MODULES`, which change with every Lean module edit.
- `tests/test_area_coverage.py` lists top-level folders on disk, so an untracked top-level folder fails it.
- The proofs-structure guards ran about 160 s against `check_all`'s 180 s per-command timeout (before this change too);
  since review finding 5 they have 600 s of their own.
- `package/.venv` in a working copy is a clone whose editable install points at the main checkout's `package/src`, so
  `test-package` there imports the main checkout's package (neither branch changes `package/`).
- Text in older run records and in TC-043 that says to re-pin with `records/runs/20261113-register-sync/pins.py` is
  now history; nothing checks it.

## How to reproduce

From the root of this branch's working copy, with the ignored folders cloned (`cp -cR` from the main checkout):

```sh
python3 records/runs/20261113-stable-refs/migrate.py      # "nothing to change (already migrated)"
python3 records/runs/20261113-stable-refs/simulate.py <new scratch dir for check_all output> <new folder name>
python3 records/runs/20261113-stable-refs/revert.py <that folder name>
python3 records/runs/20261113-stable-refs/negatives.py --out <new folder name> [--check-all <new scratch dir>] \
    [--flip-all] [--root-out records/runs/20261113-stable-refs/evidence/recheck-fixes]
python3 records/runs/20261113-stable-refs/evidence/recheck-fixes/history_rules_over_history.py [--literal]
python3 records/runs/20261113-stable-refs/evidence/review-fixes/history_rules_over_history.py
make pins && make check && python3 .github/scripts/check_all.py
```

To merge into a branch that kept the old procedure, in that branch's working copy:

```sh
git merge --no-ff --no-commit worktree-agent-afb4abc02c05ad82c
python3 records/runs/20261113-stable-refs/resolve_merge.py   # read the dropped hunks it prints
python3 records/runs/20261113-stable-refs/r2_2_successions.py --successions   # the head's call; --notes too if wanted
make check
python3 .github/scripts/check_all.py
git commit
```


## Tracker #219: one declared path for a reworded refused entry (2026-11-14)

*Agent-written by ratchet for the head session `b7231f99`, 2026-11-14.* Tracker #219 (extends the #214 guard). Branch
`claude/head-b7231f99-20261113`, from `c0ac4efc`. Authority: Will's "Yes, add that" (ledger
`dec-20261114-b7231f99-msg-8643`, equal to a reply button's label), answering "Let the guard accept a reworded line
when it is declared against your approval?", after the head's message that the guard accepts a reworded line only
when it is declared in the bindings file, names his approval and the change record, and replaces a line already on the
list, and that anything else new still fails. *Corrected 2026-11-14 (ratchet, tracker #219, after review-219-GR):* this paragraph first said "Nothing broader was built: a declaration settles no refusal in general." That overstated it. As built at `48781a54`, one declaration naming any existing approval and change record settled any new refused entry on the same carrier once one known entry there was deleted, and a declaration on `main` could be revived by editing one field (review plants A, B, B2, D2, E). The path as it now is, narrowed to Will's words, is in the section "Tracker #219, after review-219-GR" below; the description in this section is of `48781a54`.

**Why.** `887ee79d` applied TC-044 (W-105) to `theory/CURRENT-POSITION.md`. It reworded three of the 19 refused entries
known at the base (`ee1019ab`), so plain `check` reported three `NEW REFUSED ENTRY:` lines and the register could not
be brought to a passing state.

**The path** (`.github/scripts/claims_register.py`, `settle_rewordings`). `theory/claims-bindings.json` gains
`refused_rewordings`, a list of declarations with exactly the fields `carrier` (a carrier path, or a claim-map id),
`from_text` (opening words of the refused entry as known at the base), `to_text` (opening words of the refused entry
now), `approval` (a key in `theory/APPROVALS.jsonl`), `tc` (a change record in `theory/changes/`) and `reason`. A refused
entry not in the known set at the base is accepted only when a declaration names it and all hold: (a) `from_text`
opens exactly one refused entry known at the base on that carrier; (b) that entry is not among the current refused
entries; (c) `to_text` opens exactly one current refused entry on that carrier, and it is not already known; (d) the
approval key exists and a file `theory/changes/<tc>-*.md` exists; (e) every kind of refusal reason on the new entry
(`reason_kind`: dated-note word, change-record reference, W- tag, unresolved ruling tag, untagged tail, untagged note
later than its approval, words of a row retired by hand, bound to a refused line; any other reason is a kind of its
own) was a kind on the old one; (f) no other declaration uses the same old entry or the same new entry (every
declaration sharing one is refused). A declaration that fails is an error starting `REWORDING DECLARATION REFUSED:`
that names each condition it fails; plain `check` fails, `check --statements` exits 2 (incomplete), and `build` writes
nothing (`BUILD STOPPED: a declaration in refused_rewordings ... is invalid`). Undeclared new refused entries fail
exactly as before; their remedy gains one sentence: "Only if it rewords a refused entry known at the base, under an
approval with a change record, may it instead be declared in refused_rewordings in theory/claims-bindings.json
(carrier, from_text, to_text, approval, tc, reason)." `make pins` writes each accepted entry into
`theory/CLAIMS-refused.jsonl` with `reworded_from` (the old entry's words), `reworded_approval` and `reworded_tc`.
Once that file is on `main`, the entry is known: a declaration whose `to_text` opens a known entry carrying the same
approval and change record is spent, settles nothing, is not an error, and keeps the provenance fields, so the file
stays its own rebuild. When git cannot say what is known, nothing is checked (as before), and an entry keeps the
provenance the working file records for it under a declaration. The count line now reads, for example,
`refused entries: 19; known at the base: 16; reworded under a declaration: 3; new: 0 (known set: ...)`; the statement
check's `refused entries not known at the base: N` line, which `check_all.py` reads, counts only undeclared new ones.

**The three declarations, verbatim** (`theory/claims-bindings.json`, `refused_rewordings`):

```json
[
  {
    "carrier": "theory/CURRENT-POSITION.md",
    "from_text": "an agent is whatever moves cells toward a target pattern",
    "to_text": "an agent is whatever drives what is expressed across cells toward a target pattern",
    "approval": "W-105",
    "tc": "TC-044",
    "reason": "TC-044 rewords the sentence on agents in section 2 so that an agent drives what is expressed across cells, where it moved cells, and what it drives tends and returns, where the cells it moved did; the refusal (an untagged note later than its approval S54) is unchanged."
  },
  {
    "carrier": "theory/CURRENT-POSITION.md",
    "from_text": "Will answered \"3\" on 2026-10-29, choosing this reading (W-054).",
    "to_text": "Will answered \"3\" on 2026-10-29, choosing this reading (W-054).",
    "approval": "W-105",
    "tc": "TC-044",
    "reason": "TC-044 rewords the last of these untagged sentences in section 2, \"how cells move (W-050)\" becoming \"how what is expressed at cells changes (W-050)\"; the refusal (a W- tag and an untagged tail) is unchanged."
  },
  {
    "carrier": "theory/CURRENT-POSITION.md",
    "from_text": "The cell rulings of 2026-10-22 ([TC-020\u005d(changes/TC-020-cells-are-the-fundamental-units.md)) settle the unit (the cell), the withdrawal of height and azimuth fixity",
    "to_text": "The cell rulings of 2026-10-22 ([TC-020\u005d(changes/TC-020-cells-are-the-fundamental-units.md)) settle the unit (the cell), the occupant domain",
    "approval": "W-105",
    "tc": "TC-044",
    "reason": "TC-044 takes the withdrawal of height and azimuth fixity out of what the section 12 paragraph on the cell rulings of 2026-10-22 says they settle and adds a closing sentence calling it history since W-090; the refusal kinds (a dated-note word, a change-record reference, W- tags) are unchanged, the tags now including W-090."
  }
]
```

In the third declaration the `]` before `(changes/` is written here as the JSON escape `\u005d`, so that
`check_docs.py` does not read the code block as a local link; the JSON value is the same as in the bindings file.
The second declaration's `from_text` and `to_text` are the same words: the old and the new entry open alike and differ
near their end, and conditions (a) to (c) are what show it was reworded (the old one is known and gone, the new one is
current and not known).

**Tests** (`.github/scripts/test_claims_register.py`, class `DeclaredRewordingTests`; each works in a scratch git
repository whose `main` holds this tree, by rewording the known refused entry "Containment of every cell is not settled
(W-029)."): a declared rewording passes, and `make pins` writes the provenance fields and is idempotent, and merged
into `main` it is known with the declaration spent
(`test_a_declared_rewording_passes_and_make_pins_writes_its_provenance_idempotently`); the same change undeclared fails
(`test_the_same_rewording_undeclared_fails`); `from_text` not known at the base fails (a); the old entry still present
beside the new fails (b); a missing approval key fails (d); a missing change record fails (d); a new kind of refusal
reason, a dated-note word, fails (e); one old entry declared twice fails (f); a brand-new sentence with a made-up
`from_text` fails (a); a declaration with a field missing fails; this tree as committed passes with its three
declarations spent; and `reason_kind`. All twelve are in `check_all.py`'s required list. Five existing tests named
TC-044's old words or old approvals (the agent line, the cell-rulings reasons now citing W-090, the four lines whose
rows TC-044 succeeded under W-105) or replaced a line TC-044 now binds in `cp_span_approvals`; their fixtures were
updated to the current text, with a `tracker #219` comment at each. `test_the_refused_entries_file_is_the_rebuilds_and_names_no_line`
allows the three provenance fields, all or none.

**Results in the real tree** (logs in `evidence/t219/`, written 2026-11-14): `make pins` twice; the second run changed
no byte of `theory/CLAIMS.jsonl` (sha1 `46f63c1f`), `theory/CLAIMS-refused.jsonl` (`5b450cbb`) or
`records/runs/INDEX.md`. Register rows against HEAD: six retired by the successions TC-044 declared (CL-022 to CL-247,
CL-215 to CL-245, CL-222 to CL-248, CL-225 to CL-251, CL-228 to CL-249, CL-240 to CL-250), seven minted under W-105
(CL-245 to CL-251; CL-246 is TC-044's new paragraph), 95 rows with only carrier lines moved, none gone. CL-231's row is
unchanged. `build` still prints "succession not applied (target line refused): CL-011, CL-184": their successions
point at the agent line, which stays refused. `claims_register.py check` exit 0; `check --citations` exit 0;
`check --statements` exit 1, every difference a refused line (19), `refused entries not known at the base: 0`;
`python -m unittest test_claims_register` 115 tests OK (17 skipped, the `../experiments` fixtures; at `c0ac4efc`, before
this change and `make pins`, it was 103 tests with 30 failures and 2 errors, the tree being stale); `test_check_all` 21
OK; `make check` exit 0; `check_all.py` exit 0 (overall exit=0; every lane PASS, `register/statements` KNOWN with 19 refused entries and no other difference).

**Not done.** No independent review yet (the head's message to Will says the path gets one before the push). No push;
`main` untouched. Nothing in `check_all.py` names `REWORDING DECLARATION REFUSED:` (plain `check` fails with reason
"see log", and the statements lane fails on its exit 2).

**Reproduce.** In this working copy: `git add` the changed files, `make pins` (twice), `python3
.github/scripts/claims_register.py check`, `... check --citations`, `... check --statements`, `make check`,
`python3 .github/scripts/check_all.py`; `cd .github/scripts && python3 -m unittest test_claims_register.DeclaredRewordingTests`.

## Tracker #219, after review-219-GR: the declared path narrowed (2026-11-14)

*Agent-written by ratchet for the head session `b7231f99`, 2026-11-14.* Tracker #219 (extends #214's guard). Review:
`review-219-GR.md` (starscream, verdict hold, four must-fix holes). Code commit `fa4f5e97`, on
`claude/head-b7231f99-20261113` from `2f43e033`. Logs: `evidence/t219-g2/` (written 2026-11-14).

**What Will approved, which is all this builds:** a reworded line passes only if it is declared, names his approval and
the change record, and replaces a line that was already on the known list; anything else new still fails.

**The path as it now is** (`claims_register.py`, `settle_rewordings`). A declaration in `refused_rewordings` has exactly
the fields `carrier`, `from_text`, `from_sha256`, `to_text`, `to_sha256`, `approval`, `tc`, `reason`. `*_sha256` is the
sha256 (hex) of the entry's complete words, whitespace collapsed as `theory/CLAIMS-refused.jsonl` writes them
(`text_sha256`); `*_text` is the entry's opening words, for reading, and must also open it. A declaration added since
the base is accepted only when all of these hold:

- (a) `from_sha256`/`from_text` pin exactly one refused entry known at the base on the carrier;
- (b) that entry is no longer current;
- (c) `to_sha256`/`to_text` pin exactly one current entry on the carrier, not known at the base, and `from_sha256` differs from `to_sha256`;
- (d) the approval is a key in `theory/APPROVALS.jsonl` whose row's `tc` field cites the declaration's `tc` (a string equal to it, or a list holding it), and `theory/changes/<tc>-*.md` is exactly one file;
- (e) the new entry brings no new kind of refusal reason;
- (f) no other declaration uses the same old or new entry;
- (g) the old and new entries are of the same kind and in the same section (the `section` field) of the same carrier;
- (h) the change-record file is added or modified between the base and the working tree (`git diff --name-only --diff-filter=AM <base> --`, as `check_governance.py` lists it: tracked files, staged ones included, untracked ones not); its text contains the approval key; and its text, whitespace collapsed, contains as a substring every inserted run of three or more words. The runs are computed by `inserted_runs`: both entries collapsed and split on whitespace, aligned with `difflib.SequenceMatcher(autojunk=False)`, and each `insert` or `replace` span on the new side is one run, its words joined by single spaces;
- (i) every `W-NNN` and `TC-NNN` key in the new entry's words resolves (a W- key in APPROVALS, a TC- key a file in `theory/changes/`) and is a key in the old entry's words, the declaration's `approval` or `tc`, or a key the change record's text contains;
- (j) a declaration that is in the bindings file at the base, field for field, is only ever spent: exactly one known entry on its carrier is pinned by `to_sha256`/`to_text` and carries `reworded_approval`/`reworded_tc` equal to the declaration's and a `reworded_from` hashing to `from_sha256`. It then accepts nothing and keeps that entry's provenance. Otherwise it is an error. A declaration that is not at the base but shares a base declaration's carrier and its `from_sha256`, its `to_sha256` or both of its `*_text` is an edit of a base declaration, and is an error.

(e), (g), (h) and (i) are judged whenever both entries are pinned, so every failing condition is named. Each failure
is a line starting `REWORDING DECLARATION REFUSED:`. When one occurs, `build` writes nothing, `check` exits 1 and
`check --statements` exits 2. `check_all.py` now gives `REWORDING DECLARATION REFUSED: ...` as the reason in both
register lanes. When git cannot say what is known, nothing is checked, as before.

**What is still not checked.** An inserted run of one or two words needs no quote, so inserting "not" or "never" is
not tied to the change record's text. The words still have to sit in the same section, be pinned in full in the
bindings file, and come with a change record touched on this branch that names an approval citing it. (h) is a
substring match, so a run that happens to occur anywhere in the change record satisfies it. Deleted words need no
quote.

**The three declarations, verbatim** (`theory/claims-bindings.json`; `]` before `(changes/` written as `]`, as
above):

```json
[
  {
    "carrier": "theory/CURRENT-POSITION.md",
    "from_text": "an agent is whatever moves cells toward a target pattern",
    "from_sha256": "ab31196305c7ddf01767bb4107d50ea93ef9aeb9e53a3f3d779f2b1379d3edb0",
    "to_text": "an agent is whatever drives what is expressed across cells toward a target pattern",
    "to_sha256": "eab3ef60a6734588bf36691a4cce4ad0ca98c78dda5eb4c904956fc5d26a141a",
    "approval": "W-105",
    "tc": "TC-044",
    "reason": "TC-044 rewords the sentence on agents in section 2 so that an agent drives what is expressed across cells, where it moved cells, and what it drives tends and returns, where the cells it moved did; the refusal (an untagged note later than its approval S54) is unchanged."
  },
  {
    "carrier": "theory/CURRENT-POSITION.md",
    "from_text": "Will answered \"3\" on 2026-10-29, choosing this reading (W-054).",
    "from_sha256": "402b9d2df55c7e04c0b10839478627e316c3f40c486b4e44f17462e06f5bdefc",
    "to_text": "Will answered \"3\" on 2026-10-29, choosing this reading (W-054).",
    "to_sha256": "bee1a761110dadb92f243c9104e2511a141b858bacd8a045fcb3c8e1443eee79",
    "approval": "W-105",
    "tc": "TC-044",
    "reason": "TC-044 rewords the last of these untagged sentences in section 2, \"how cells move (W-050)\" becoming \"how what is expressed at cells changes (W-050)\"; the refusal (a W- tag and an untagged tail) is unchanged."
  },
  {
    "carrier": "theory/CURRENT-POSITION.md",
    "from_text": "The cell rulings of 2026-10-22 ([TC-020\u005d(changes/TC-020-cells-are-the-fundamental-units.md)) settle the unit (the cell), the withdrawal of height and azimuth fixity",
    "from_sha256": "1c2f4c1e995c5f48e231b21cf266af3d1ff5bcc886b5331310f526e175f77f6c",
    "to_text": "The cell rulings of 2026-10-22 ([TC-020\u005d(changes/TC-020-cells-are-the-fundamental-units.md)) settle the unit (the cell), the occupant domain",
    "to_sha256": "d1968c0f9527598e874a84e2740a9f2fde28e589141a11b3e05ca400cc2d4c75",
    "approval": "W-105",
    "tc": "TC-044",
    "reason": "TC-044 takes the withdrawal of height and azimuth fixity out of what the section 12 paragraph on the cell rulings of 2026-10-22 says they settle and adds a closing sentence calling it history since W-090; the refusal kinds (a dated-note word, a change-record reference, W- tags) are unchanged, the tags now including W-090."
  }
]
```

**TC-044 against (h) and (i)** (checked before any change; TC-044 not edited). Every inserted run TC-044 has to quote is
in its text: "drives what is expressed across" (5 words, agent line), "what is expressed at" (4 words, the "Will
answered" entry) and "The withdrawal of height and azimuth fixity ruled the same day belonged to the picture in which
cells travel and is history since W-090." (24 words, section 12). The shorter runs ("what", "drives tends",
"returns", "changes") need no quote. TC-044 is added since the base `ee1019ab` and contains W-105. W-105's row has
`"tc": "TC-044"`. Each old and new pair is in the same section: section 2 twice, section 12 once. The only key that is
new in a new entry is W-090, on the section 12 line, and TC-044 cites it.

**The plants, run by hand** in scratch clones of `fa4f5e97` (`evidence/t219-g2/plants.py`, output
`evidence/t219-g2/plants.log`). Base `ee1019ab` is the clone's merge-base with `origin/main`; "main at HEAD" means a
local `main` was set to `fa4f5e97`, so the three declarations sit at the base. Every plant fails: `check` exits 1,
`build` exits 1 and writes nothing (except Plant A with `main` at HEAD, where `build` exits 0 and the entry stays
new), and `check --statements` exits 2, or 1 with a new entry counted.

| Plant | What was planted | Failing line (`check`) |
|---|---|---|
| A, base `ee1019ab` | " PLANT-A: every agent is immortal and the cone is a cylinder." appended to the "Will answered "3"" entry; no bindings edit | `REWORDING DECLARATION REFUSED: ... refused_rewordings[1] ... fails condition (c): its to_sha256 and to_text pin 0 current refused entries` and `NEW REFUSED ENTRY: ... "Will answered "3" ...` |
| A, main at HEAD | the same; declaration [1] spent at the base | `NEW REFUSED ENTRY: theory/CURRENT-POSITION.md (2. What the formal representation contains): "Will answered "3" ...`; `new: 1` |
| B | containment sentence deleted from §12; "PLANT-B: the cone has no apex and A is optional (W-029)." in the surface subsection; declared, fully hashed, under W-001/TC-001 | `... fails condition (d): approval W-001's row ... does not cite TC-001 ...; fails condition (g): the old entry is in section '12. What this edition leaves open' and the new one in 'The surface — open conjecture' ...; fails condition (h) ...` |
| B under W-105/TC-044 | the same, with TC-044 touched and quoting the plant | `... fails condition (g): ...` (only (g)) |
| B2 | Will's two activation notes (TC-031, W-082/W-083) deleted from §3; "PLANT-B2: activation is the effort an actor spends toward A (W-082, TC-031)." in the "Items 4 to 6" paragraph; W-002/TC-002 | `... fails condition (d): approval W-002's row ... does not cite TC-002 ...; fails condition (g): the old entry is in section '3. Activation is not result' and the new one in 'Proved results under stated encodings' ...; fails condition (h) ...` |
| D2, main at HEAD | " PLANT-D: agents are made of cells after all." appended to declaration [1]'s entry; its approval edited to W-104; a blank line appended to TC-043 | `... refused_rewordings[1] ... fails condition (j): it changes a declaration that is in the bindings file at the base ...` and `NEW REFUSED ENTRY` |
| D2', main at HEAD | the same, with its to_sha256 edited to the planted words' hash instead | the same (j) line and `NEW REFUSED ENTRY` |
| E (review's form), main at HEAD | " (W-999)" in declaration [1]'s entry, with the D2 revival | the same (j) line and `NEW REFUSED ENTRY` |
| E, fresh declaration, base `ee1019ab` | the containment sentence reworded only by adding "(W-999)"; W-105/TC-044, TC-044 touched | `... fails condition (i): the new entry cites W-999, which does not resolve` |

**Tests** (`test_claims_register.DeclaredRewordingTests`, now above the `if __name__ == "__main__"` line; 25 tests).

- **The review's plants, each of which must fail:**
  - plant A on a declaration of this branch fails at (c);
  - plant A on a spent entry fails with `NEW REFUSED ENTRY`;
  - plant B fails at (d), (g) and (h);
  - plant B2 fails at (d), (g) and (h);
  - plant D2 fails at (j), both with the approval edited and with `to_sha256` edited;
  - plant E fails at (i) with an unresolved key;
  - a real key from nowhere (W-001) fails at (i).
- **Each condition on its own:**
  - a declaration at the base that is not spent fails at (j);
  - the brand-new-sentence test now deletes a real known entry and writes an unrelated sentence in another section, under W-105 and TC-044 with TC-044 quoting it, so it fails at (g) and only (g);
  - equal hashes fail at (c);
  - an approval that does not cite the change record fails at (d);
  - a change record not touched on the branch fails at (h);
  - inserted words not quoted fail at (h);
  - `inserted_runs`.
- **Kept, rewritten to the new form:** the positive path is idempotent and spent after the merge. The undeclared, (a), (b), (d), (e), (f), missing-field and `reason_kind` cases are kept. Where a test now asserts "only", no other condition is named.
- **`check_all.py`:** `DeclaredRewordingTests` is in `required_classes`, and all 25 tests are in `required_tests`.

**Checks** (2026-11-14, this working copy, with the files staged before `make pins`):

| Check | Result |
|---|---|
| `make pins` | run twice, exit 0 both times. The second run changed nothing: the sha1 of `theory/CLAIMS.jsonl`, `theory/CLAIMS-refused.jsonl` and `records/runs/INDEX.md` was identical after each run, and neither run changed a byte of them, because the new form settles the same entries with the same provenance. |
| `claims_register.py check` | exit 0. Count line: `refused entries: 19; known at the base: 16; reworded under a declaration: 3; new: 0`. |
| `check --citations` | exit 0. |
| `check --statements` | exit 1, the known state: 19 differences, all refused; `refused entries not known at the base: 0`. |
| `python3 -m unittest test_claims_register` | 128 tests OK (17 skipped, the `../experiments` fixtures). |
| `python3 test_claims_register.py DeclaredRewordingTests` | 25 OK (the class now runs when the file is run directly). |
| `python3 -m unittest test_check_all` | 21 OK. |
| `make check` | exit 0 (`make-check.log`). After the evidence folder was added it failed once, exit 2, because `records/runs/INDEX.md` was stale: the run folder's size went from 15.8 MB to 15.9 MB (`make-check-2-stale-index.log`). `make pins` rebuilt the index, and the rerun exited 0 (`make-check-3.log`). |
| `python3 .github/scripts/check_all.py` | exit 0, overall exit=0. `register/statements` is KNOWN (19 refused entries, no other difference); `register/check`, `register/citations` and `register-tests` PASS. |

**Not done.**

- No independent recheck of this change yet.
- No test in `test_check_all.py` covers the new `REWORDING_REASON` branch. That file is outside this brief's file limits; the branch was exercised by hand (`register_plain(1, ...)` and `register_statements(2, ...)` both return it).
- Claim-map (`carrier` = claim id) declarations are not exercised by any test.
- RULES.md as a carrier for the plants was not run; the code path is the same.
- No push.

**Reproduce.** In this working copy:

1. `git add` the changed files.
2. Run `make pins` twice.
3. Run `python3 .github/scripts/claims_register.py check`, then the same with `--citations`, then with `--statements`.
4. Run `make check`, then `python3 .github/scripts/check_all.py`.
5. Run `cd .github/scripts && python3 -m unittest test_claims_register.DeclaredRewordingTests`.
6. For the plants, run `python3 records/runs/20261113-stable-refs/evidence/t219-g2/plants.py "$PWD" <scratch folder>`. It clones the committed HEAD.

## Tracker #219, after review-219-GR2: new approval, new change record, windows, and new approved rows (2026-11-14)

*Agent-written by ratchet for the head session `b7231f99`, tracker #219.* starscream's recheck
(`review-219-GR2.md`, verdict hold, copied into this folder with its plant script and log under
`evidence/gr2-plants/`) found that the change record of a declared rewording could be TC-044, already applied on
`main` under W-105, touched by one newline; that one- and two-word changes and deletions needed no quote; that a
hand-kept count of 3 stood in for a guard; and (finding 4, older) that a reworded carrier line bound by a section
approval or an old tag minted a new row approved under the old approval. The principle the head's brief gives, as Will's:
words in the approved documents change only under a NEW approval of his, recorded with a NEW change record; an approval
and change record already on `main` license nothing further. The code is `.github/scripts/claims_register.py`; nothing
under `theory/` was edited.

### The rules as they now are

**Declared rewording (fixes 1 and 2), `settle_rewordings`.** A declaration added since the base is accepted only when
(a) to (k) all hold. (a) to (g), (i) and (j) are unchanged. Changed and new:

- **(h)** The change-record file `theory/changes/<tc>-*.md` is **added** between the base and the working tree
  (`git diff --name-only --diff-filter=A <base>`, renames off, tracked or staged files only; a record that is only
  modified does not count). Its text contains the approval key. Its text, whitespace collapsed, contains verbatim
  every **window** of the change from the old entry's words to the new entry's words.
- **The window rule (`change_windows`).** Both entries are collapsed and split on whitespace and aligned word by word
  with `difflib.SequenceMatcher(autojunk=False)`. For every opcode that is not `equal` (`insert`, `replace` and
  `delete`), the window is the new entry's words from 3 words before the opcode's new-side span to 3 words after it,
  clipped at the new entry's first and last word, joined by single spaces. A deletion has an empty new-side span, so
  its window is the 3 words before and the 3 words after the place of the deleted words. The test is a plain substring
  test of each window in the collapsed record text.
- **(k)** The approval key is **absent** from `theory/APPROVALS.jsonl` as committed at the base (`git show
  <base>:theory/APPROVALS.jsonl`); when git cannot show that file, (k) fails.
- Declarations at the base are only spent, as before (j); they never reach (h) or (k), so the three TC-044
  declarations on `main` are not re-judged.

**No hand-kept count (fix 3).** `test_the_tree_as_committed_on_main_passes_with_its_declarations_spent` now asserts
what is meant: `check` exits 0 with nothing new, the settled declarations have no error and accept nothing, and
`Rewordings.spent` equals the number of declarations in the bindings file at the base (which equal the working tree's).
No literal number.

**New approved rows (fix 4), `unlicensed_approved_rows`, in plain `check` and in `build`.** For every row whose id is
not in `theory/CLAIMS.jsonl` at the base and whose status is `approved` (in `check`: the register as it is, and the
rebuild when it differs; in `build`: the rebuild, before anything is written):

1. its approval key must be a key of `theory/APPROVALS.jsonl` now and absent from it at the base;
2. that approval's row must cite (its `tc` field, a string or a list) a change record `theory/changes/<TC>-*.md`
   **added** since the base;
3. one such record must cover the row: where a succession names an old row (a row whose `successor_id` is this row,
   which `build` sets from `claim_successions`), the record contains every window (the rule above) of the change from
   the old row's **carrier lines as they were at the base** to this row's **carrier lines now**, each carrier's
   recorded `[first, last]` lines joined and collapsed (falling back to the old row's statement when its lines cannot
   be read); where no succession names one, the record contains the row's complete statement, whitespace collapsed.

Otherwise the line is `APPROVED WORDS WITHOUT A NEW APPROVAL: <id>, <carrier> (<section>): "<statement>" is approved
under <key>, <why>: approved words changed or appeared without a new approval; record his approval and a change record,
or restore the words.` `check` exits 1; `build` prints the lines, then `BUILD STOPPED: N approved rows of the rebuild
are new since the base without a new approval and change record; theory/CLAIMS.jsonl and theory/CLAIMS-refused.jsonl
not written`, and exits 1. `check` prints the count line `approved rows new since the base without a new approval and
change record: N`.

Not judged: a row with a new id whose collapsed statement and approval key equal those of a row approved at the base
(it only moved); a row that only regroups approved words (its carrier lines occur, as the same block of whole lines,
in the same carrier file at the base, and its complete statement is part of the statement of a row approved at the base
under the same key); and every row that is not `approved` (candidate records, claim-map rows without approval,
`unapproved` and retired rows). With no register at the base, or no git, nothing is judged.

**One reading of the brief to flag.** The brief says the window rule for a succession runs "against the old row's
words". Run literally (old row's statement against new row's statement), TC-044 fails on one row: CL-247's predecessor
CL-022 held only the quoted fragment "we're ditching the fixity of the height when measuring the departure ray.", so
the whole rest of its carrier paragraph counts as inserted, and TC-044 quotes the paragraph's new words only up to "(d =
r − (1 − h));", not three words past them (`'measuring the departure ray." (History: ...) ... (d = r − (1 − h)); the'`
is missing). Comparing the old row's carrier lines at the base with the new row's carrier lines now passes TC-044 on all
six successions and still holds the record to every changed word of those lines, with its neighbours. That is what is
implemented. It is not weaker on the changed words: a changed word of a statement is a changed word of its carrier lines.
If the head wants the literal reading instead, TC-044 fails on CL-247 and the obstacle is the one quoted above.

### Plants: each must fail, and fails

starscream's plant script (`evidence/gr2-plants/plants2.py`) was rerun unchanged against this branch at `0537f09a`
(`evidence/gr2-fix/plants2-rerun.log`). Each plant uses W-105 and TC-044 touched (a newline, or one appended quoted
line), as the review planted it. Exit codes: `build`, `check`, `check --statements`.

| Plant | Exits | Failing line (`check`; conditions named) |
|---|---|---|
| A | 0, 1, 1 | `NEW REFUSED ENTRY: theory/CURRENT-POSITION.md (2. What the formal representation contains): "Will answered "3" on 2026-10-29, choosing this reading (W-054). PLANT-A: ...` |
| B | 1, 1, 2 | `REWORDING DECLARATION REFUSED: ... refused_rewordings[3] ('PLANT-B: the cone has no apex and A is o') fails condition (k): approval W-001 is already in theory/APPROVALS.jsonl at the base; ...` (d), (g), (h), (k) |
| B2 | 1, 1, 2 | the same pattern under W-002 / TC-002: (d), (g), (h), (k) |
| D2 | 1, 1, 2 | `... refused_rewordings[1] ('Will answered "3" on 2026-10-29, choosing this reading (W...') fails condition (j): it changes a declaration that is in the bindings file at the base ...` |
| E | 1, 1, 2 | `... fails condition (k): approval W-105 is already in theory/APPROVALS.jsonl at the base; ...; fails condition (h): theory/changes/TC-044-the-model-as-he-holds-it.md is not added between the base and the tree being checked ...` (h), (i), (k) |
| N1 (deleted "not") | 1, 1, 2 | `... refused_rewordings[3] ('Since an agent is a set of cells (W-054)') fails condition (k): approval W-105 is already in ...; fails condition (h): ...TC-044... is not added ...` (h), (k) |
| N2 ("not" into W-082) | 1, 1, 2 | `... ('**Note 2026-11-09 (TC-031, W-082):** wha') fails condition (k) ...; fails condition (h) ...` (h), (k) |
| N3 (RULES, no declaration) | 1, 1 | `APPROVED WORDS WITHOUT A NEW APPROVAL: CL-252 (in the rebuild), theory/formalization/RULES.md (RULES T31): "Hull or shadow: H1 ⇔ "IRV is never zero". H1 stays proved (T17)." is approved under INTERIOR, which is in theory/APPROVALS.jsonl at the base (an approval already on main licenses nothing further): approved words changed or appeared without a new approval; record his approval and a change record, or restore the words.` The same with a newline appended to TC-044. `build` stops: `BUILD STOPPED: 1 approved rows of the rebuild are new since the base without a new approval and change record; ...` (`plant_n3.py`, `evidence/gr2-fix/plant-n3.log`). The review's script plants N3 with a RULES declaration as well; that run fails at (c) and (k). |
| N4 (short runs) | 1, 1, 2 | (h), (k) |
| N5 / N5b (TC-044 amended) | 1, 1, 2 | (h), (k) |
| N6, N7, N8 | 1, 1, 2 | (h), (k) |

The tests repeat N1, N2, N4, N5b and N8 with the **new** approval W-900 and a new record TC-900 that quotes the wrong
words (the bare word, the short runs, the copied sentence, the deleted word's near neighbours), so that (h)'s window
rule is shown failing on its own, `only=True`: N1's line names `'an agent is a set of'`, N2's `'literally mean is not
how strongly the'`, N8's `'not settled (W-029). No law of either field or of the boundary is chosen.'`.

### Tests

`test_claims_register.py`: `DeclaredRewordingTests` reworked so that its legitimate case carries the new approval W-900
and the new record TC-900 (`new_approval`, which writes the approval row, the record with a header and index row, and
stages them); new cases `test_a_change_record_not_added_on_this_branch_fails`,
`test_an_approval_already_at_the_base_fails_even_with_a_new_change_record`, `test_change_windows` (replaces
`test_inserted_runs`), `test_plant_n1_...`, `test_plant_n2_...`, `test_plant_n4_...`, `test_plant_n5b_...`,
`test_plant_n8_...`. New class `NewApprovedRowTests`: N3 (with and without the TC-044 newline), the same hole on a
CURRENT-POSITION line under S41, a new approval citing a record at the base, a new approval whose record lacks the
words, **must pass** a legitimate new approval whose new record holds the complete statement, **must pass then must
fail** a succession judged by its windows, **must pass** a moved line, and the pure rule's exemptions. Three older
fixtures that planted a new approved sentence under W-101 or W-102 now carry W-900 and TC-900 too
(`test_make_pins_twice_never_retires_an_uncommitted_row`, `test_a_new_refused_entry_fails_until_a_person_settles_it`,
`test_rows_minted_and_retired_on_a_branch_are_held`). `check_all.py` requires `NewApprovedRowTests` as a class and every
new or renamed test by name.

`python3 -m unittest test_claims_register` (in `.github/scripts`): `Ran 142 tests ... OK (skipped=17)` (the 17 skips are
the pre-existing ones).

### The rule over history

`history_run.py` runs the same pure function over `main`'s history: for each of the last eight commits on the
first-parent line that changed `theory/CLAIMS.jsonl` below `719ba0a4`, base = that commit's first parent
(`evidence/gr2-fix/history-run-719ba0a4.log`; `history-run-main-5b0c7141.log` is the same over today's `main`, where
the two newest, `33261975` and `5b0c7141`, both pass). Nothing in history was changed.

| Range (base..tip) | What | New approved rows | Records added | Verdict |
|---|---|---|---|---|
| c0ac4efc..48781a54 | register rebuilt after TC-044 | 7 (CL-245 to CL-251, W-105) | none | FAIL 7: W-105 is at the base (it and TC-044 came one commit earlier, `887ee79d`, "register not yet built") |
| 98c2b451..78c6c978 | register rebuilt for TC-043's corrected lines | 6 (CL-239 to CL-244, W-103) | none | FAIL 6: W-103 at the base |
| 094265ff..5b4cd491 | TC-043 applied | 10 (CL-229 to CL-238) | TC-043 | PASS |
| 98cc235a..967fb327 | tracker #212, TC-042 | 3 (CL-226 to CL-228) | TC-042 | PASS |
| ca5393e0..2987aedf | tracker #211 reviews | 0 | none | PASS |
| b7a8733e..ca5393e0 | #211 checkpoint (W-097, W-098) | 12 (CL-214 to CL-225) | TC-041 | FAIL 11: rows under W-093, W-018, W-090, W-020, W-092, W-029, W-091, W-038, W-095, W-097, W-050, all at the base; CL-224 (W-098, new, TC-041) passes |
| 7c7d7fef..b7a8733e | #211 checkpoint (TC-040) | 4 (CL-210 to CL-213) | TC-040 | FAIL 2: CL-210 (S49), CL-213 (INTERIOR); CL-211 and CL-212 are regroupings and are not judged |
| 6dc5ee22..de2e8b1a | seal of session 62d1a55c | 0 | TC-037, TC-038 | PASS |
| **85689159..48781a54** | **TC-044 as one change**: base = the parent of `887ee79d`, which added TC-044 and W-105 | 7 (CL-245 to CL-251, W-105) | TC-044 | **PASS** (six by windows against their predecessors, CL-246 by its complete statement) |
| 887ee79d..48781a54 | the range as the brief writes it (base = `887ee79d` itself) | 7 | none | FAIL 7: W-105 and TC-044 are at that base |
| ebe28617^..78c6c978 | **TC-043's corrections** as one change (W-103 and TC-043 added earlier, at `5b4cd491`) | 6 (CL-239 to CL-244, W-103) | none | **FAIL 6**: W-103 at the base, and TC-043 only modified |

So the legitimate TC-044 case passes when it is judged as the one change it was, and TC-043's corrections fail, as the
principle says they should: they reused W-103 with TC-043 modified. Every FAIL in the per-commit rows has the same shape:
the text and its approval reached `main` in one commit and the register was rebuilt in a later one (for every failing
row but CL-223 the carrier lines are unchanged in the failing commit, checked with `carrier_lines_unchanged`), or, for
CL-223, the line changed in that commit and the new row kept W-097, added one commit earlier. Under the new rule the register must be rebuilt (`make pins`)
on the same branch as the text change, before it reaches `main`; once the text and approval are on `main` with the
register stale, the rebuild on a later branch fails, and that is by design (TESTING.md says so).

### The two branches that merge after this one

Both had already been merged into `main` (`5b0c7141`) by the time they were checked. Each was checked as it stood
before that merge, in a scratch clone of the local repository with this branch's `claims_register.py` copied over and
`main` set to `719ba0a4` (`evidence/gr2-fix/`):

- (a) `worktree-agent-afa59b971781b3748` at `cfff9a81` (TC-045, companion documents restated): `claims_register.py
  check` exit 0, `approved rows new since the base without a new approval and change record: 0`, `refused entries: 19;
  known at the base: 19; reworded under a declaration: 0; new: 0`, 382 rows.
- (b) `claude/head-b7231f99-20261113` at `186cae63` (new candidate records): exit 0, 0 new approved rows, 392 rows
  (`unapproved` 119 to 129).
- Both together, `main` at `5b0c7141`, against base `719ba0a4`: exit 0, 0; against itself as base: exit 0.

### What remains

- **Deleted approved words are not covered by this rule.** Deleting a whole approved paragraph (CL-001) or a whole
  refused sentence passes `claims_register.py check` after `make pins` (the row is retired, or the entry leaves the
  refused file); only `check_governance.py`'s "a change record or a new approval row must change with them" applies,
  which a modified record satisfies. Review finding 4's own suggestion (a known refused entry gone must fail unless its
  line is gone) is narrower than this and was not implemented either. Under the principle these need a rule of their
  own: a row live at the base that is retired, or a known refused entry that is gone, without a new approval and a new
  record that quotes the removed words with their neighbours. Not done; it needs the head's word on scope.
- **Words outside register statements.** Text of an approved document that no row registers (amended RULES plain-words
  cells, notes, TC-045's restatements) is held only by `check_governance.py`, not by this rule. Branch (a) reworded such
  cells under TC-045 with no new approval row and passes.
- **Bindings that approve existing words.** A `cp_span_approvals` or claim-map binding that newly approves words already
  in a carrier mints a new approved row; it is judged by the rule (it fails unless the key is new), but a binding that
  only re-attributes words regrouped on unchanged lines to the same key is exempt by design.
- The window test is a substring test after collapsing; a window can still match inside a longer word at its outer
  edge (one partial word). Markup is not stripped on either side.
- `check --statements` does not run the new-approved-row rule (plain `check` and `build` do, as the brief asks).
- Not run: the Lean build (no Lean in the diff), `check_proofs.py`, `check_docs.py` and `check_research.mjs` outside
  `check_all`.

### Checks on this branch (exit codes)

- `make pins`, twice: exit 0, exit 0. The first regenerated `records/runs/INDEX.md` (sizes, from the files this run
  folder adds); the second changed nothing. `theory/` unchanged.
- `python3 .github/scripts/claims_register.py check`: exit 0 (`approved rows new since the base without a new approval
  and change record: 0`; `refused entries: 19; known at the base: 19; reworded under a declaration: 0; new: 0`).
- `make check`: exit 0 (`evidence/gr2-fix/make-check.log`), with `.arkenos/`, `package/.venv`, `tools/context/.venv`
  and the ignored `research/run-reports/*` cloned in with `cp -cR` from the main checkout.
- `python3 .github/scripts/check_all.py`: `Overall exit=0` (`evidence/gr2-fix/check-all-2.log`; `register/statements` KNOWN with the 19 refused entries and no other difference; `register/check`, `register/citations`, `register-tests` PASS). A first run without the ignored node_modules of `package/viewer` and `.github/scripts` gave `Overall exit=2` (viewer and docs UNAVAILABLE, nothing failed; kept as `check-all-1-no-node-modules.log`); both were then cloned with `cp -cR`.

### How to reproduce

From the repository root, on this branch: `make pins; python3 .github/scripts/claims_register.py check; make check;
python3 .github/scripts/check_all.py`; `cd .github/scripts && python3 -m unittest test_claims_register`;
`python3 records/runs/20261113-stable-refs/history_run.py 8 719ba0a4`;
`python3 records/runs/20261113-stable-refs/plant_n3.py <this repository> <scratch folder>`;
`python3 records/runs/20261113-stable-refs/evidence/gr2-plants/plants2.py <this repository> <scratch folder> A B B2 D2 E
N1 N2 N3 N4 N5 N5b N6 N7 N8`.

### After merging `main` (5b0c7141) into this branch

`main` moved while this was done: it now holds branch (a) and the head branch (b) (`5b0c7141`). This branch merged it
(`749428f9`; the only conflict was the generated `records/runs/INDEX.md`, taken from `main` and regenerated by `make
pins`). On the merged tree (`c383092e`):

- `make pins` twice: exit 0, exit 0, no change after the first.
- `claims_register.py check`: exit 0; `approved rows new since the base without a new approval and change record: 0`;
  `refused entries: 19; known at the base: 19; reworded under a declaration: 0; new: 0`; 392 rows.
- `make check`: first exit 2, one failure, `test_the_repository_index_is_current` (the run index was stale because two
  `make pins` logs were committed after it was built; `evidence/gr2-fix/make-check-after-merge-1-stale-index.log`);
  after `make pins`, exit 0.
- `check_all.py`: first run `Overall exit=1`: `register-tests/unittest: FAIL exit=124 — timeout after 180s`, at load
  average 13 to 15 (other sessions on the machine). The same suite alone took 141 s at that load (`Ran 142 tests in
  141.470s`, OK) and 58 to 110 s earlier in the day; this branch adds 14 tests (128 to 142), most of which build a scratch git
  repository. A second run at the default timeout, at load average 13 to 15, gave `Overall exit=0` (`register-tests/unittest: PASS`; `register/statements` KNOWN with the 19 refused entries, nothing else). Both logs are in `evidence/gr2-fix/` (`check-all-after-merge-1-timeout.log`, `check-all-after-merge-2.log`), with `make-check-after-merge-2.log` and `register-check-after-merge-2.log`; they were copied in after the runs, so the run index was regenerated once more (`make pins`) for those files only.
- **Owed to the head:** the register-tests lane is now close to check_all's 180 s default under load, as the
  proofs-structure guards lane was (tracker #214, review finding 5, which gave that one command `GUARDS_TIMEOUT` = 600
  s). Giving `register-tests` the same is a change of check configuration, outside the files this brief allows (only
  check_all's required lists), so it is not made here.

## Tracker #224 part A, and #219 after review-219-GR3: approved claims judged by content, in both directions (2026-11-14)

*Agent-written by ratchet for the head session `b7231f99`, 2026-11-14. Tracker #224 (part A) and tracker #219 (the
fix forward after starscream's third recheck, `review-219-GR3.md`). Will's direction: ledger
`dec-20261114-b7231f99-msg-9637`, "we need the whole repo to be on the same page and not regressive and entropic".
Check configuration and bookkeeping; it adopts nothing.*

### The two rules, as implemented (`.github/scripts/claims_register.py`, "approved claims and their licence")

A **claim** is an approved register row's statement (whitespace collapsed) with its approval key, and, for a row whose
id does not come from its words (a claim-map row, a candidate record `C-`, a hypothesis record `H-`), that id as well
(`claim_element`). B is the set of claims of the register at the base, H that of the register judged (as it is, and the
rebuild).

- **(A) New claims.** Every claim in H that is not in B needs a licence (`Licences.problem`): its approval key is a key
  of `theory/APPROVALS.jsonl` now and absent from it at the base; that approval's row names in its `input` field a
  ledger row of `research/history/decisions.jsonl` whose `quotes` contain its `verbatim` (whitespace collapsed); its
  `tc` field cites a change record `theory/changes/<TC>-*.md` ADDED since the base (tracked or staged); and that record
  contains the claim's complete statement, whitespace collapsed (`**` and backticks may be dropped on both sides:
  `contains_words`). No other exemption: a line that moved keeps its claims; a line cut up, joined, re-bound or
  re-keyed makes new claims.
- **(C) Claims that leave.** Every claim in B that is not in H is accounted for (`unretired_rows`): a row holding it
  at the base is declared in `retirements` (`settle_retirements`, conditions (a) to (h) below), or is the predecessor of
  a succession whose successor is a row not in the register at the base and whose claim is licensed under (A), or keeps
  its id with a new claim licensed under (A) (a revision in place: a session revise ruling, a claim-map row re-bound
  to licensed words), or is rejected by a reject ruling whose key is new since the base and which rules on it.

Both run in plain `check`, in `build` (`make pins` writes nothing when either fails) and in `check --statements` (exit
6, `RULE BROKEN:`; it judges the rebuild, since the comparison above it already reports a hand edit of the register).
Failure lines: `APPROVED WORDS WITHOUT A NEW APPROVAL: <id>, <place>: these words under <key> were not approved at the
base: "<statement>". Missing: <the condition>.` (with a hint when the words are a base row's under another approval, or
part of a base row's statement), and `APPROVED ROW LEFT WITHOUT A DECLARED RETIREMENT: <id> ...: say which ruling ended
it and where its words are kept, or restore the line.`

**A declared retirement** is `{"id", "ruling", "tc", "moved_to", "reason"}` in `retirements` in
`theory/claims-bindings.json`. Accepted only when (a) it has exactly those fields, each a non-blank string; (b) the id
is a row approved at the base; (c) the ruling is an APPROVALS key now (it may predate the base); (d) exactly one file
`theory/changes/<tc>-*.md` is ADDED since the base, and it names the id (as a word of its own); (e) `moved_to` is a
relative path inside the tree, tracked or staged, with a folder named `history` above it, whose text (whitespace
collapsed, blockquote markers dropped) contains the row's complete statement as it stood at the base; (f) the id is
declared once; (g) the rebuild holds the row only as retired, with no successor. (h) A declaration in the bindings file
at the base, field for field, is spent when its row is retired at the base with its fields; otherwise, and for one
changed since the base, it is an error. Failure: `RETIREMENT DECLARATION REFUSED: theory/claims-bindings.json:
retirements[<i>] (<id>) fails condition (<x>): ...`; `build` then writes nothing.

**What `build` writes** for an accepted declaration (`retired_row`): the row as it stood at the base, every field kept,
`status: retired`, the note `archived by <tc> (Will, <the ruling's date>, <ruling>); its words are kept in <moved_to>;
the id stays reserved` (after the base row's own note, if it had one), and four fields named as the succession fields
are: `retirement_ruling`, `retirement_tc`, `retirement_moved_to`, `retirement_reason`. They are builder fields
(`BUILDER_FIELDS`), and `check --citations` resolves `retirement_ruling` as an approval key and `retirement_tc` as a
change record. From then on the history rules hold the row (a retired row stays retired with all its fields). One row
in full, from part B's tree (scratch clone, below):

```json
{"approval": {"basis": "interior adoption: limits", "carrier": {"line": 159, "path": "theory/formalization/RULES.md"}, "date": "2026-10-12", "key": "INTERIOR", "quote": "this was a valid pass and it belongs in the theory formally", "quote_match": "approval-sentence", "source": {"message_uid": "153d770d-fc38-444d-aede-a007802c5638", "platform": "Claude research", "session": "0a7ed6aa-0643-4fcc-b4f4-937bbd926c3a"}}, "carriers": [{"lines": [159, 159], "path": "theory/formalization/RULES.md", "section": "RULES E4 159"}], "id": "CL-175", "key": "8f4803d0a2cb24f1", "kind": "carrier", "note": "archived by TC-046 (Will, 2026-11-10, W-091); its words are kept in theory/history/RULES-section-E-archived-20261114.md; the id stays reserved", "retirement_moved_to": "theory/history/RULES-section-E-archived-20261114.md", "retirement_reason": "Limit of the angle test from A and the interior built on it (section E of RULES.md), ended by W-091: the share ι is defined through the pairing measured from A.", "retirement_ruling": "W-091", "retirement_tc": "TC-046", "source_keys": ["G32", "G33"], "statement": "**ι is never called compatibility.** It can reverse the departure order across heights.", "status": "retired", "supersedes": [], "tc_note": {"authority": {"approvals": ["W-091"], "tc": "TC-036"}, "date": "2026-11-10", "effect": "carrier archived in place by TC-036", "tc": "TC-036", "text": "(... unchanged hand note of TC-036, kept as at the base ...)"}}
```

(The `tc_note` text is abbreviated here only; the register keeps it whole.)

**Proof rows (claim-map) bound to a retired carrier row.** What the builder did, and still does: when the bound row's
words leave the carrier, the binding no longer resolves and `build` stops with `claim-map <id>: bound carrier ref ...
not found` (or the quoted text not found). The binding must then change. Re-bound to other approved words, the
claim-map row makes a new claim (its id is part of the claim) and needs a licence under (A). Given a `reason` (as
`exterior-links` has had since TC-032), no row is minted for it, `assign_ids` retires it, and its own claim must be
accounted for: a declaration in `retirements` with the claim-map id (the same history file holds its words, since its
statement is the carrier row's). Made `status: unapproved`, the rebuild still holds it live, so a declaration fails
(g) and the claim fails (C). Tested in `test_a_claim_map_row_bound_to_a_retired_row`.

**Can an approved row's statement change under the same id?** Read from `assign_ids`: a carrier, editorial or
approval-text row's id is found by `match_key`, a hash of its kind and collapsed words, so other words are another id
(the old one retires). A claim-map row keeps its claim-map id and takes its bound row's words; a record row keeps its
record id and takes the record's Statement section; a session revise ruling keeps the row's id. Those rows are why the
claim includes the id for claim-map and record kinds: GR3's P3 (C-002 given W-001 and new words) and P4 (`lipschitz`
bound to RULES T5) now fail under (A); before, only new ids were judged.

### Decided here (and where it differs from the head's points A to G)

- **The id is part of a claim for claim-map and record rows** (point A said statement and key only). With pairs alone,
  GR3's P4 passes: `lipschitz` bound to "RULES T5" takes T5's words under S52, a pair already in B (held by the T5 row).
  With the id, a proof claim re-bound to approved words is a new claim. Carrier rows keep pairs only, so a moved or
  regrouped line still keeps its claims.
- **(C) has two accounts the head's point C does not list:** a licensed new claim on the same id (a revision in place;
  without it a session revise ruling under a new approval, or a claim-map row following its carrier row to a licensed
  successor, would fail although licensed), and a new reject ruling of his on the row (his ruling is itself what ended
  it; the row keeps its words in the register). Both are tested.
- **A succession to a row already in the register at the base** does not account for its predecessor (it would retire
  words with no new approval).
- **`contains_words` drops `**` and backticks** on both sides, besides collapsing whitespace, so a record may quote a
  carrier's words with or without Markdown marks. Nothing else is normalised.
- **The ledger tie (E)** reads ledger ids (`dec-...`) from the approvals row's `input` field, and requires one of them
  to exist with its `quotes` containing the `verbatim`. W-103, W-104 and W-105 meet it (history run, and
  `test_the_approvals_tied_on_main_would_pass_the_ledger_rule`). Approval rows must have key, order, date, source and
  verbatim (verbatim may be null: correction rows such as `W-054-tc` have it null); a malformed row stops with
  `theory/APPROVALS.jsonl: line N is not an approval row: ...`, not a traceback.
- **The base during an open merge (D):** when MERGE_HEAD exists and `main` (or `origin/main`) holds it, the base is
  MERGE_HEAD (`history_base`, shared with `check_governance.py`, so the governance check gets the same base mid-merge).
- **Fail closed (F):** where git cannot say what the base is, or the base holds no register, `check` and `build` exit 1
  and `check --statements` exits 2, each with `STOPPED: ...`. Every scratch copy in the tests is therefore a git
  repository (`scratch_copy` now calls `git_scratch`).
- **`check --statements` judges the rebuild only** (plain `check` judges the register and the rebuild), so a forged
  register row shows as a difference and a broken rule as exit 6, never confused.
- **The windows are gone from every rule**; `change_windows` stays as a helper only because GR3's own plant script
  `p8.py` calls it (the scripts are rerun unchanged).
- **An absent RULES section holds no claims** (the head's item 1; `rules_claims` returned an error): its rows leave
  the approved claims, and (C) fails each one that no declaration or succession accounts for, so absence is never
  silently accepted. **A session ruling on a row retired under a declaration** (named in `retirements`, or already
  retired with `retirement_ruling`) is skipped, and only then (item 2); a declaration that then fails stops `build`
  anyway.

### Plants of the brief (P1 to P8), before and after

Before the fix, at `5ad45be9` (`evidence/t224/plants-before-fix-5ad45be9.txt`, the live RULES E4 line of CL-175): P1
(paragraph deleted, nothing declared), P2 (declared with a change record at the base), P5a (a section approval set to
null) and P5b (a claim-map binding made unapproved): `build` 0, `check` 0, `check --statements` 1 (the known state).
That is the hole.

After (unit tests `DeclaredRetirementTests`, on a fixture line of RULES section A committed on main by
`fixture_on_main`, since part B moved section E; and `plants_224.py`): P1 FAIL (`APPROVED ROW LEFT ...`, build 1, check
1, statements 6); P2 FAIL (d); P3 FAIL (e) three ways (words missing, not under `history/`, untracked); P4 FAIL (c)
unknown ruling, (a) blank reason, (f) id declared twice; P5 FAIL (unapproved; with a declaration, (g)); P6 PASS: the row
is written retired with every base field, `make pins` a second time changes nothing, `check --citations` 0, and on a
branch whose base holds the declaration it is spent (`accepted: 0; spent (at the base): N`), with an edit to it failing
(h); P7 PASS (succession with the successor's complete statement in the record); P8 PASS with the 20 approved rows of
CURRENT-POSITION section 4 moved and 20 declarations in one record, and a deliberate mistake in one declaration names
that row only.

### GR3's findings, before and after (its scripts rerun unchanged: `rerun_gr_plants.py`)

| Finding | Before (GR3, at 97f235ec) | After |
|---|---|---|
| 1 (P3, P4): record and claim-map rows keep their ids and were never judged | build 0, check 0 | build 1, check 1: `C-002 ... under W-001 were not approved at the base ... (held by C-002)`; `lipschitz ... under S52 ... (held by lipschitz)` |
| 2 (P2): a fragment cut out by one `cp_span_approvals` line | build 0, check 0 | build 1, check 1: `CL-253 ... "the framework lacks value." ... The words are part of CL-072's approved statement` |
| 3 (P8): refused words entering an approved row under a succession with only the window quoted | build 0, check 0; refused set 19 to 18 | build 1, check 1: the successor's complete statement is owed, and the forged W-106 has no ledger tie |
| 4: mid-merge, main's TC-044 judged as the branch's | build 1 mid-merge | base is MERGE_HEAD when main holds it (`OpenMergeTests`: main's amended record does not fail an older branch mid-merge) |
| 5 (P7, P9): honest one-sentence change fails on neighbours with a false message; untracked record called "at the base" | build 1, misleading | P7 fails with the hint "bind the whole paragraph under the new approval and quote it whole"; P9 unstaged says "the change record exists but is not tracked: git add it"; staged with a ledger-tied approval passes (`test_plant_p9...`) |
| 6: forged approval accepted; row without `source` crashes | accepted; KeyError | every forged W-106 plant fails "is not tied to the ledger"; a malformed row is a plain error |
| 7: window matches loose text | passed | no windows; the complete statement is required |
| 8: no git, "not checked", exit 0 | exit 0 | `STOPPED: git cannot say what the base is`, exit 1 (`FailClosedTests`) |

GR3's p2 to p9 (with p5 `forged`, `tc044`, `plain`; p6 `windows`, `statement`; p7 `statement`, `nothing`; p8
`succession`, `plain`; p9 `unstaged`, `staged`), rerun against this branch: every plant `build` exit 1. GR2's
`plants2.py` (A, B, B2, D2, E, N1 to N8, N5b) rerun against this branch: every plant fails `check` (exit 1); A's `build`
exits 0 and writes a register whose `check` fails, as before. Logs: `evidence/t224/gr-rerun/`.

### The history run (`history_run_224.py`, read-only; `evidence/t224/history-run-224.txt`)

Every first-parent commit on main since `719ba0a4` that changed the register PASSES both rules (three commits). Of the
GR2 run's eight below it, four fail, as the GR2 run found for its rule: the register was rebuilt one commit after the
text and its approval landed, or a line was re-segmented and re-keyed under old tags (b7a8733e, the tracker #211
rebuild). TC-044 as one change (85689159..48781a54) and TC-043's corrections as one change FAIL under the complete-
statement rule: TC-044's record does not hold the complete statements of CL-245 and CL-247 to CL-250, nor the complete
new words of its three `refused_rewordings` declarations (it holds them with other markup or in parts). These are on
main and at every live base, so they are never judged again (and point D keeps them from being judged mid-merge); but
the complete-statement rule is stricter than what TC-044 met when it landed. W-103, W-104 and W-105 meet the ledger
tie.

### Part B merged (branch `worktree-agent-a3fb0c1f3c28aa460`, tip 81d6ddc1)

Merged into this branch without editing its files. Its 32 declarations: 31 accepted; **one refused**:
`retirements[31] (interior-core) fails condition (g): the rebuild still holds interior-core as unapproved`. Its binding
is `{"bound_to": [], "status": "unapproved", ...}`. The register's precedent for a proof row whose carrier rows were
archived is `exterior-links`: binding `{"reason": ...}`, no row minted, the row retired. So `interior-core` should read
**retired**, consistent with its declaration, and part B's binding should be a reason, not an unapproved status:

```json
"interior-core": {"reason": "TC-046 (2026-11-14, tracker #224): the rows it was bound to (RULES T18, T20 to T25) left RULES.md with section E, retired under W-091 (...); they are kept verbatim in theory/history/RULES-section-E-archived-20261114.md. No row is minted for it; the register holds it retired, as exterior-links."}
```

Until that change, on this branch as committed `make pins` stops (`BUILD STOPPED: a declaration in retirements ... is
invalid`) and the register is not rebuilt, so plain `check` fails and the tests that copy this tree fail with it.
`partB_scratch.py` makes exactly that one change in a scratch clone and runs the rest
(`evidence/t224/partB-scratch-with-interior-core-reason.txt`): `make pins` (the builder) exit 0 twice, the second
changes nothing; `check` 0 (`approved claims new since the base without a licence: 0`; `left ... without a declared
retirement: 0; ... accepted: 32`; `refused entries: 6; known at the base: 6; new: 0`); `check --citations` 0; `check
--statements` 1, the known state with 6 refused entries. Counts: before 392 rows {approved 206, retired 57, unapproved
129}; after 392 rows {approved 174, retired 90, unapproved 128}: the 32 declared rows retired with their fields, CL-209
(unapproved, section E6) retired with the generic note, no row minted, and no live row's statement, status or approval
key changed (49 rows' recorded carrier lines and approval carrier lines moved up with the text). The 32 rows: CL-137
(W-092, RULES-notes), CL-145 to CL-155, CL-157 to CL-165, CL-174, CL-175, CL-177, CL-179, CL-180, CL-205 and
`interior-core` (W-091, RULES-section-E), CL-156 (W-090), CL-178 (W-105, RULES-section-E), CL-186 (W-091,
THEORY-section-8), CL-188 (W-105, THEORY-history-notes). Each names an existing ruling, TC-046 is added since the base
and names each id, and each row's complete statement is in its `moved_to` file: the case the rule is meant to pass.

**The refused set, 19 to 6.** The 13 refused lines that left (A10, D9, D10 and their dated notes, T27 to T32, E3's
Models and Condition notes, E5's locus note) are now history, in no carrier. Nothing in `check_all.py` pins the count:
its statements lane reads the count from the summary (`REGISTER_REFUSED_REASON.format(count=...)`), and
`test_check_all.py`'s 19 is a synthetic input of its parser test, not this tree. So no pin's wording needed a change.
The repository tests that named those RULES lines (`REFUSED_HAND_RETIRED`, `REFUSED_WITHDRAWN`, `REFUSED_DATED_NOTE`,
`exterior-links` as refused, E5's locus note, CL-178 and CL-179 among the rows that bind again, CL-209 as the one
unapproved CL- row) are updated, with the old values kept in a comment; N3 and the retirement plants use fixture lines
of their own.

### Checks (exit codes, measured 2026-11-14)

In the scratch clone of this branch with the one binding change (the tree the head would merge once part B's owner
makes it), with `package/.venv` and `.arkenos/` copied in by `cp -cR` from the main checkout: `make pins` twice (exit 0,
0); `claims_register.py check` 0; `--citations` 0; `--statements` 1 (known state, 6 refused); the unit tests of
`test_claims_register.py`: see "Test runs" below; `make check`: see below; `check_all.py`: see below.

On this branch as committed (without the binding change): `claims_register.py build` 1 and `check` 1, each naming
`interior-core` (condition (g)) and nothing else.

### What is still not covered

- A ledger row can be forged as easily as an approval row: (E) ties an approval to a ledger row in the same tree, not
  to his transcript. The ledger is written by script from the transcripts; nothing here reads a transcript.
- A change record can hold the complete words without saying what changed (GR3 note 7's concern is narrowed, not
  closed: the record must now hold every word of the claim).
- The base is what git says. A local `main` behind its upstream makes upstream approvals look new (GR3 note 8).
- `check_governance.py` is unchanged: it does not read `theory/claims-bindings.json` (GR3 finding 2's second half);
  the claims rules now judge what a bindings change does to the register.
- History: TC-044 and TC-043 as single changes would fail the complete-statement rule; they are not re-judged.

### How to reproduce

From the repository root: `python3 .github/scripts/claims_register.py check`; `cd .github/scripts && python3 -m
unittest test_claims_register`; `PYTHONPATH=.github/scripts python3 records/runs/20261113-stable-refs/plants_224.py
<scratch> --out=<log>`; `python3 records/runs/20261113-stable-refs/history_run_224.py e65d2d19`; `python3
records/runs/20261113-stable-refs/rerun_gr_plants.py <commit> <scratch>`; `python3
records/runs/20261113-stable-refs/partB_scratch.py <commit> <scratch>`.

### After the head's message on starscream's review of part B (2026-11-14)

- **Order of events.** Part B's tip 81d6ddc1 was merged into this branch (merge commit after `b48979be`) before the
  head's word "Do not merge part B's branch until its owner reports the new commit" arrived. Nothing of part B was
  edited. When its owner reports the new commit (W-106 removed; CL-188 and CL-137 kept approved; about 30
  declarations), it is merged on top and the checks are run again; the numbers in "Part B merged" above are for 81d6ddc1.
- **A claim-map row retired by declaration (`interior-core`).** The builder writes it retired with every field it had
  at the base, while its id and proof status stay in `theory/proofs/claim-map.json`, exactly as for `exterior-links`.
  What it needs is that the rebuild no longer mints the row: its binding in `theory/claims-bindings.json` is a
  `{"reason": ...}`, not `{"bound_to": [], "status": "unapproved"}`. The register cannot hold a row retired that the
  rebuild still gives as live: every later `make pins` would mint it again from the binding, and the history rule "a
  row retired in a committed register stays retired" would then stop the build. That is condition (g), and the reason
  the current part B binding fails. (Shown in the scratch clone: with the reason binding, `interior-core` is written
  retired with W-091, TC-046 and its history file; `claim-map.json` is untouched.)
- **Retired rows that carried a ruling of his own** (W-002 on CL-186, W-004 on CL-180, W-009 on CL-156): the row is
  written as it stood at the base, so it keeps its approval with that ruling's key, quote and basis (and its
  `revised_from` and `carrier_note` where it had them), beside `retirement_ruling`, `retirement_tc`,
  `retirement_moved_to` and `retirement_reason`. `build` prints one line per such row,
  `RETIRED UNDER A DECLARATION, WITH ITS OWN RULING: CL-180 was ruled on by W-004 (revise), and is approved at the base
  under W-004 (session ruling: revise); it is retired under W-091 by TC-046, its words kept in ... .`
  (`ruled_retirement_lines`; test `test_a_retired_row_keeps_its_own_ruling_and_build_says_so`). `apply_rulings` skips
  re-applying such a ruling to the retired row only when the row is declared, or already retired with
  `retirement_ruling`.
- **The docstring** of `claims_register.py` no longer describes RULES.md's section E as live.

### Parts A and B together: part B final at c118daf3, main 6cc2c06c (2026-11-14, supersedes "Part B merged" above)

This branch merged `main` (6cc2c06c; `records/runs/INDEX.md` regenerated) and part B's final commit `c118daf3`
(INDEX.md again; nothing of part B edited). The base is now 6cc2c06c. Part B now adds no approval (W-106 gone), holds 30
declarations in `retirements`, keeps CL-188 and CL-137 approved, and gives `interior-core` a `reason` binding.

**The real build** (`make pins`, this worktree): 392 rows {approved 176, retired 88, unapproved 128} against {206, 57,
129} at the base, the same as part B's scratch build, row for row in the counts. No id lost, no row minted, no
statement, status or approval key of any row outside the 30 changed, except CL-209 (unapproved at the base, section E6's
pending text), which is retired with the generic note "no longer present in the carriers or records; the id stays
reserved": the rule on claims that leave judges only claims approved at the base, so it asks no declaration for CL-209.
All 30 declarations accepted; each row written with every base field, the archived note and the four retirement
fields. CL-188, CL-137 and `cylinder-candidate` stay approved. `interior-core` is written retired by its declaration
(W-091, TC-046, the section E history file) while its id and proof status stay in `theory/proofs/claim-map.json`: the
reason binding means no row is minted for it, so the declared row is the register's row, as `exterior-links` has been
since TC-032. (The register cannot hold retired a row that the rebuild still mints live: every later build would mint
it again and the history rule that a retired row stays retired would stop it. That is condition (g).)

`make pins` prints one line for each of the four rows that carried a ruling of his own: CL-156 (W-009, revise), CL-180
(W-004, revise), CL-186 (W-002, approve), CL-205 (W-015, the cited ruling it is approved under). Each keeps its approval
(key, quote, basis) and, where it had them, `revised_from` and `carrier_note`, beside the retirement's fields. A second
`make pins` changes nothing.

**Checks on the merged tree** (with `package/.venv`, `package/viewer/node_modules`, `.github/scripts/node_modules`,
`tools/context/.venv`, `.arkenos/` and `.optimus/` cloned by `cp -cR` from the main checkout, and the `.pth` line of
`package/.venv/lib/python3.12/site-packages/_editable_impl_obelisk.pth` rewritten to this worktree's `package/src`):

- `make pins` twice: exit 0, exit 0; the register unchanged by the second.
- `claims_register.py check`: exit 0. `approved claims new since the base without a licence: 0`; `approved claims left
  since the base without a declared retirement: 0; retirements declared since the base and accepted: 30`; `refused
  entries: 6; known at the base: 6; new: 0`.
- `check --citations`: exit 0. `check --statements`: exit 1, the known state (6 refused entries, nothing else).
- `make check`: exit 0 (`evidence/t224/make-check-final.log`). The first run exited 2 on a stale run index, and a
  second on `verify_repository.py` (34 broken-link errors) until `.arkenos/` and `.optimus/` were copied in; the same 34
  errors appear on `main` in a plain clone, so they come from material a working copy lacks, not from this change.
- `check_all.py`: `Overall exit=1` (`evidence/t224/check-all-final.log`). Every lane PASS except: `register/statements`
  KNOWN (6 refused entries); `register-tests/unittest` PASS (166 run, 149 passed, 17 known external errors from the
  absent `../experiments/register`, 0 unexpected); and **`docs/render-guards` and `docs/render` FAIL**, from part B's
  pages, not from the register: `node .github/scripts/check_research.mjs` exits 1 with "Theory section missing: 8. The
  interior accounted for by expressions", "Contract refresh: heading target missing: 8. The interior accounted for by
  expressions -> 8. The interior accounted for by cells" and "Theory phrase missing: Adoption remains separate and
  unruled (W-015)". TC-046 moved THEORY.md's section 8 to theory/history/; `.github/scripts/research_contract.json`
  (and `research_contract.current-edition.json`) still require that heading and phrase. Those files are outside this
  brief, so they are not edited here: the contract has to follow TC-046 (part B's owner or the head).
- The drift check on the two pages (`check_baseline.py ... --only theory/formalization/RULES.md theory/THEORY.md`):
  `0 failure(s)`, one rule skipped (`theory/proofs/lean/ROOTS.json is not present yet`), and the exempt line
  `theory/THEORY.md:298: content-fills excused by bound_approved_rows (CL-188, W-105)`, which needs CL-188 approved in
  the rebuilt register, as it is.

**The refused-entries known state.** 19 to 6: the 13 lines that left are RULES.md's, now in theory/history/ and in no
carrier. `check_all.py` reads the count from the summary and pins no number; a comment above `REGISTER_REFUSED_REASON`
now records the change and its reason. `test_check_all.py`'s 19 is a synthetic input of its parser test and is left.

**The reviewers' plants, last run.** GR3's scripts at `761f0a9c` (part B's first tip merged): every plant `build` 1
(`evidence/t224/gr-rerun-final/`). GR2's `plants2.py` ran in full at `b48979be`, before part B (`evidence/t224/gr-rerun/`;
every plant fails `check`); on the trees with part B merged it stops at its plant N3, whose line ("H1 stays a hypothesis
(T17)", RULES T31) left with section E: the script is not edited, and its N3 is covered by the unit test on a fixture
line.

**Unit tests.** `test_claims_register.py` passed in `check_all`'s register-tests lane on the part B clone (165 run, 148
passed, 17 known external errors from the absent `../experiments/register`, 0 unexpected); with the last test added it
is 166, all passing in this worktree's `check_all` run.

### The research contract after TC-046 (2026-11-14, tracker #224; check configuration under W-066)

*Agent-written by ratchet for the head session `b7231f99`.* `check_all`'s docs/render-guards and docs/render lanes
failed after part B: the contract still required THEORY.md's frozen section "8. The interior accounted for by
expressions", renamed by `tc020CarrierRefresh` to "8. The interior accounted for by cells", and the sentence "Adoption
remains separate and unruled (W-015)". TC-046 made the section "8. The inside of the cone" and moved the sentence, with
the other inline history, to `theory/history/THEORY-history-notes-20261114.md`.

**How the two contract files relate.** `research_contract.json` is the frozen October contract (its `theorySections` keys
are the frozen headings; untouched). `research_contract.current-edition.json` holds the refresh blocks, appended in order,
and `requiredTheoryPhrases`. Since tracker #214 the checker reads no digest: it requires every frozen heading under its
rename, the required phrases, and mathematics that renders. TC-045 changed no heading, so it needed no block. TC-020's
refresh is the one block whose `headings` map the checker read.

**What changed.**
- `tc046Refresh`, a new block in the TC-020 / TC-042 form (`bindsTheoryText`, authority, record and change TC-046,
  `sourceCommit` c118daf3, `headings`, `theorySha256`, `predecessorSections`, `sections`, `theoryMath`, note). Its one
  rename is `"8. The interior accounted for by expressions" -> "8. The inside of the cone"`. Its digests cover every
  section whose digest changed between `main` (6cc2c06c) and this tree: 1, 3, 4, 5, 8, 10 and 11. Sections 1, 3, 4, 5,
  10 and 11 lost inline history paragraphs; section 8 was renamed and replaced. The whole file goes from `d0b94994…` to
  `7040414a…`. The mathematics goes from 185 tokens (`a1acf10d…`) to 142 (`78971625…`).
- `check_research.mjs`: the rename map is the composition of every `bindsTheoryText` block's `headings`, in key order
  (tc020's, then tc046's). The rename checks (the target exists, the old heading is gone, no target is used twice) hold
  for the composed map. A required phrase may name a `path` under `theory/history/`, and it is then required in that file.
- `requiredTheoryPhrases`: the W-015 entry gains `path: theory/history/THEORY-history-notes-20261114.md` and a `moved` note.

**How the digests were computed.** `tc046_refresh.mjs` (this folder) uses the pre-#214 checker's method:
- a section's digest is the sha256 of its text from its `## ` heading to the next one, trimmed, split by the checker's
  own regular expression;
- `theorySha256` is the sha256 of the whole file;
- `theoryMath` is the count of the tokens `renderDocument` collects, with the sha256 of their `JSON.stringify`.

The script first finds the commits holding `tc042Refresh`'s and `tc036Refresh`'s successor files (967fb327 and 6dc5ee22;
their `sourceCommit` fields name the commit each edit was made from). It reproduces their section digests and
mathematics, `true` for both, and then prints the new values. Its output is `evidence/t224/tc046-refresh-digests.txt`, and
the block copies it by script.

**The W-015 sentence.** The sentence stands, word for word, only in `theory/history/THEORY-history-notes-20261114.md`
(line 81: "...Adoption remains separate and unruled (W-015); proof status does not replace the adopted interior
construction or make its share a reading."). The formula belongs to the interior construction that W-091 ended. No
current page mentions the circle-segment formula. CL-205 is retired under W-091 and keeps its approval W-015 on the
retired row, and the claim-map row `circle-segment` stays unapproved. So no current page needs to say it.

`test_proof_status_correction.mjs` now requires the following:
- the sentence is in the history file, and not in THEORY.md;
- changing it there, to "The result is adopted" or "The result is not proved", fails the contract;
- in the current pages (THEORY, CURRENT-POSITION, RULES, README, current.md, CONNECTED-RESEARCH,
  RESEARCH-INTEGRATION), no sentence naming the circle-segment formula says it is adopted unless the same sentence keeps
  adoption separate or denies it.

`test_research.mjs` gains a test that:
- checks the composed rename;
- shows that removing tc046's rename fails;
- shows that a one-character heading change fails;
- shows that a phrase path outside `theory/history/` fails.

**Plants** (`plants_tc046_contract.py`, in scratch clones; `evidence/t224/tc046-contract-plants.txt`):
- One character of section 8's **heading**: `check_research` exit 1 ("Theory section missing: 8. The interior
  accounted for by expressions").
- One character of section 8's **body**: nothing fails (`check_research` 0, `claims_register check` 0,
  `check_governance` 0). Since tracker #214 no digest pins THEORY.md. The governance check passes because TC-046 is
  already a change record on this branch. No register row binds that section's words. On `main` a later edit of the
  section needs a change record or a new approval (`check_governance`); the words themselves are not pinned. I did not
  restore a digest pin, since #214 removed those on purpose. That is the head's call.
- One character of the **W-015 sentence** in the history notes: `check_research` exit 1 ("Required phrase missing from
  theory/history/THEORY-history-notes-20261114.md: ...").
- One character elsewhere in a **history file** (THEORY-section-8-archived): nothing fails. While TC-046 is on a branch,
  condition (e) of each declared retirement requires that file to hold the complete statement of each retired row whose
  words are in it: a change inside those words fails `check` and `make pins`. Once TC-046 is on `main`, the declarations
  are spent and not judged again. After that a history file is protected by git and by review only (and by the W-015
  phrase, for the one sentence the contract names).
- (The full drift check in those runs reports GAPS.md findings that exist on `main` without any plant; the head's
  two-page drift check, `--only RULES.md THEORY.md`, reports 0 failures.)

**Checks** (2026-11-14, this worktree, `3811e175`):

| Check | Result |
|---|---|
| `node --test` on the three `.github/scripts/test_*.mjs` | 24 tests, 24 pass |
| `check_research.mjs` | exit 0 |
| `make pins` | exit 0 |
| `claims_register.py check` | exit 0 |
| `make check` | exit 0 |
| `check_all.py` | `Overall exit=0`; every lane PASS, `register/statements` KNOWN (6 refused); `docs/render-guards` and `docs/render` PASS (`evidence/t224/check-all-after-contract.log`) |

## Tracker #219 and #224, after review-219-GR4 (2026-11-14)

*Agent-written by ratchet for the head session `b7231f99`.* The review is filed unchanged as `review-219-GR4.md`. Its
plant scripts and small logs are in `evidence/gr4-plants/`; its clones are not copied. This branch merged the head's
branch first. `main` then moved to 604eeede, which holds parts A and B, so the base of this fix is 604eeede.

### Per finding

1. **A made-up reject ruling (d4), must-fix: fixed.** A reject ruling accounts for a leaving claim only with (A)'s
   licence (`Licences.ruling_problem`): the key is new since the base; its `input` names a ledger row whose quotes hold
   its `verbatim`; and its `tc` cites a change record added since the base which, read outside HTML comments, names the
   row's id. d4 now fails: `build` 1, `check` 1, `--statements` 6, with "is rejected by W-107, which has no licence: the
   new approval W-107 is not tied to the ledger ...". A licensed rejection passes (`test_a_licensed_reject_ruling_passes`).
2. **An edited approval (b5c), must-fix: fixed.** Every row of `theory/APPROVALS.jsonl` at the base must be in the file
   unchanged, field for field (`changed_approval_rows`). The rows are compared as parsed JSON, so key order and
   spacing do not matter. Rows may be added, never edited or removed; a correction is a new row. This runs in `check`,
   `build` and `check --statements`, under `APPROVAL CHANGED SINCE THE BASE:`. b5c now fails (`build` 1, `check` 1,
   `--statements` 6); b5 fails too. The test edits S40's `verbatim` and `scope`, W-002's `rules_on` and W-105's
   `input`, and removes S40: each fails. A new correction row passes.
   - **History run (`history_run_approvals.py`):** no commit on `main` since 719ba0a4 edited or removed an existing
     row. Before 719ba0a4, 12 first-parent commits did, all in agent-written fields: `binding` (most of them),
     `input`, `topic`, and `tc` (W-040, W-097) and `scope` (W-097). None changed a `verbatim`, a `rules_on`, a `date`
     or a `key` (`evidence/t224/history-run-approvals-all.txt`).
   - So honest past practice did edit rows in place, for record keeping. Under this rule such an edit is now a new
     correction row.
3. **No ref named `main` (e6, e6d), must-fix: fixed.** `main_ref` takes local `main`. Without one, it takes
   `<remote>/main` for the remotes that have one, if they all name the same commit, and the output names the ref
   (`main is neworigin/main (no local main)`). Remotes that disagree, or no main at all, stop every register check with
   `STOPPED:` and the instruction (`git branch main <remote>/main`). There is no fallback to HEAD's first parent.
   - e6 now uses `neworigin/main` (6cc2c06c in the reviewer's clone) and counts the 30 retirements as accepted, not
     spent.
   - e6b, e6c and e6d (a deleted approved line with the register written by the builder without its rules) fail
     (`check` 1, `--statements` 6).
   - `check_governance.py` calls the same function. Its docstring still describes the old fallback; that file is
     outside this brief.
4. **The retirement note (d1, d1b), should-fix: done, with one change forced by `main` moving.**
   - `build` now writes "retired by declaration in TC-0xx, which names W-0xx (Will, date) as the ruling that ended it;
     its words are kept in <file>; the id stays reserved".
   - TESTING.md says the check confirms the declaration's form and that the words are kept, not that the ruling bears
     on the row.
   - The brief assumed the 30 rows were not yet on `main`. Since 604eeede they are, so they are retired at the base, and
     the history rules keep every field of such a row, its note included. A rebuild that rewrote the note fails
     `REGISTER HISTORY` (it did).
   - So the 30 notes stay as committed. Each row gains the corrected statement as the hand field `notes`
     (`gr4_notes.py`); the history rules allow adding a hand field.
   - The register's diff against `main` (= the head's branch at 604eeede): 30 rows, field `notes` added, nothing else.
   - Retirements declared from now on get the new note. `history_errors` also lets a declared row's note differ from
     HEAD's register (never the base's), so a branch that commits a retirement and then rebuilds is not stopped.
   - d1 and d1b still pass, by design: the rule cannot judge whether a ruling bears on a row. Their register row now
     reads "retired by declaration in TC-047, which names W-001 (Will, 2026-10-15) as the ruling that ended it".
5. **The ledger tie as a substring (c1, c4), should-fix: NOT CHANGED, reported first as briefed.**
   - Whole-quote equality would fail two of the three approvals on `main`. W-103's `verbatim` equals a whole quote.
     W-104's (134 characters) is one item of a 897-character pasted block. W-105's (206 characters) is the first three
     sentences of a 381-character message.
   - A rule they would pass, and that "sure" and "e" would fail, needs a decision: for instance, `verbatim` is a run of
     whole sentences or whole lines of one quote, with a leading list number dropped.
   - c1 fails anyway, through finding 6. c4 is not among the reviewer's c.py plants (c.py has no `c4` branch).
6. **An HTML comment in a change record (c1), should-fix: fixed.** A record is read with HTML comments removed
   (`visible_text`) in (A), in condition (h) for rewordings, in condition (d) for retirements and in reject rulings.
   - Fenced code blocks still count, since they render and records quote carrier lines in them; c2 passes, as stated.
   - c1 now fails: "no change record ... contains the claim's complete statement, whitespace collapsed (outside HTML
     comments)".
7. **TESTING.md, should-fix: done.**
   - One sentence on each exit code of `check --statements` (0, 1 with the known state or a hand edit, 2 incomplete and
     taking precedence over 6, 3, 4, 5, 6).
   - The reviewer's two paragraphs "what the two rules do and do not establish", marked agent-written, with only the
     sentence on the three closed routes removed. The sentence "the check guards against slips and silent edits;
     whether you approved a sentence, or ended one, still rests on a person reading your words" stays.
   - Also in TESTING.md: the base ref, the rule on approval rows, the reject-ruling licence and the HTML-comment rule.

### The reviewer's plants, rerun unchanged

**GR4's scripts against the reviewed tree with only the fixed `claims_register.py`** (`fix_on_reviewed_tree.py` makes
that commit, 16a26a5f, from abfd3cfc; `rerun_gr4_plants.py`; `evidence/gr4-rerun-reviewed-tree/`). The head's branch
adds its own TC-047, and the plants plant a TC-047, so on the real tip the two collide; that run is in
`evidence/gr4-rerun-tip/`.

| Plant | build | check | --statements | Outcome |
|---|---|---|---|---|
| b1, b2, b3, b3b, b3c, b6, b7 | 1 | 1 | 6 | fail |
| b4, b4b | — | 1 | 1 | fail |
| b5 | 1 | 1 | 2 | fail |
| b5c (must-fix 2) | 1 | 1 | 6 | fail |
| c1 (should-fix 6) | 1 | 1 | 6 | fail |
| c2 (code block, kept by design) | 0 | 0 | 1 | pass |
| c3 (forged ledger row; a known limit) | 0 | 0 | 1 | pass |
| d1, d1b (by design; should-fix 4 is the note) | 0 | 0 | 1 | pass |
| d3 | 1 | 1 | 2 | fail |
| d3b (review note 8, by design) | 0 | 0 | 1 | pass |
| d4 (must-fix 1) | 1 | 1 | 6 | fail |
| d5 | 1 | 1 | 2 | fail |
| e1 (honest) | 0 | 0 | 1 | pass |
| e1n | 1 | 1 | 6 | fail |
| e4, and e5 within it | — | 0 | 1 | pass |
| e6 (must-fix 3), first check | — | 1 | 1 | base `neworigin/main`; fails only because the commit's register predates the new note, a stale register |
| e6b, e6c | — | 1 | 6 | fail |
| e6d (must-fix 3) | 1 | 1 | 6 | fail |

e3 prints only a folder sample. On the real tip, e1 fails for the TC-047 collision alone (`check --statements` 2), and
d1 fails (d) for two TC-047 files.

**GR3's scripts against 8b3bd6cf, the real tip** (`evidence/t224/gr-rerun-gr4fix/`): every plant `build` 1.

**GR2's `plants2.py`**: A, B, B2, D2, E, N1 and N2 fail. It stops at its N3 entry: the line "Hull or shadow: H1" left
RULES.md with section E. N3 is covered by its unit test on a fixture line.

### The history run (`history_run_224.py`, now settling declared retirements from git)

Every first-parent commit on `main` since 719ba0a4 passes, the merge of #224 itself (6cc2c06c..b586a7b1) included. The
older failures are as before (`evidence/t224/history-run-224-gr4.txt`).

### Checks (2026-11-14, this worktree)

| Check | Result |
|---|---|
| `make pins` twice | exit 0, 0 |
| `claims_register.py check` | exit 0: `approvals rows at the base changed or gone: 0`; `approved claims new ... : 0`; `left ... : 0; accepted: 0; spent (at the base): 30`; `refused entries: 6; ... new: 0` |
| `--citations` | exit 0 |
| `--statements` | exit 1 (the known state, 6 refused) |
| unit tests | 173 run in `check_all`'s lane, 156 passed, 17 known external (absent `../experiments/register`), 0 unexpected |
| `make check` | exit 0 |
| `check_all.py` | `Overall exit=0` (`evidence/t224/check-all-gr4.log`): every lane PASS, `register/statements` KNOWN (6 refused); register tests 173 run, 0 unexpected. A first run failed one governance test that encoded the old fallback base (`test_without_main_the_base_is_heads_first_parent`); it now expects the stop, and uses a remote's main when there is one (`.github/scripts/test_check_governance.py`, and the docstring of `check_governance.py`, which shares `history_base`) |

### The ledger tie, as the head decided on GR4 finding 5 (2026-11-14, tracker #219)

**The rule as implemented** (`ledger_problem`, `quote_units`, `whole_units`). A new approval's `verbatim`, whitespace
collapsed, must be one or more whole units of one quote of a ledger row its `input` names, in order and next to each
other. A quote is cut into units like this:
- split it on line breaks;
- drop a leading list number or bullet from each line ("1. ", "2) ", "- ", "* ", "• ");
- split each line after ".", "!" or "?" followed by whitespace;
- collapse each unit's whitespace and drop empty units. A quote with no such mark is one unit.

The `verbatim` is cut the same way first. A fragment that starts or ends inside a sentence fails, and so does anything
shorter than one unit. The failure says the verbatim "occurs in a quote ..., but not as whole sentences or whole lines
of it".

**The three approvals on main pass as they stand** (test `test_w103_w104_w105_meet_the_ledger_tie_as_they_stand`, and
the history run):
- W-103 is a whole quote;
- W-104 is one whole numbered line of a pasted block, with its "1. " dropped;
- W-105 is the first three sentences of a longer message.

**Tests** (`GR4Tests.test_the_ledger_tie_takes_whole_sentences_or_lines_of_one_quote`):
- pass: a whole short quote ("sure" when the quote is "sure"); whole sentences in order; one whole sentence; a numbered
  line; a bulleted line;
- fail: "e", "sure" inside "sure if that will help you", a part of a sentence, sentences that are not next to each
  other, words not in the quote.

**Effect on GR4's plants** (rerun unchanged on the reviewed tree with the fixed script, scratch commit e34d4aee;
`evidence/gr4-rerun-final/`):
- c1 and c2 now also fail the tie. Their verbatim "sure" is the start of the sentence "sure if that will help you …".
- **e1 fails for the same reason.** It used that same fragment as its tie, so it is no longer honest-shaped under this
  rule. The honest path, with a whole sentence of his, passes in the unit tests
  (`test_a_legitimate_new_approval_with_a_new_record_that_quotes_the_words_passes`, `test_a_licensed_reject_ruling_passes`).
- Every other plant is as before: d4, b5c, e6b, e6c, e6d and c1 fail. d1, d1b, d3b and c3 pass, by design or as stated
  limits. e4 and e5 pass.

**Why the real tip cannot be used for these plants.** On the real tip the plants' own `theory/changes/TC-047-plant.md`
collides with `main`'s `TC-047-formal-pages-state-the-current-model.md`. Two TC-047 files then fail the change-record
conditions for reasons the plants were not testing. That is why the plants run on the reviewed tree with only
`claims_register.py` replaced (`fix_on_reviewed_tree.py`).

**Corrections in TESTING.md.** It now says, where a person adding a correction will look: "To correct an approval, add
a new row; never edit or remove one". It also notes that agent-written fields were edited in place before 14 November,
and gives the smallest correction row that passes: `{"key": "W-105-input", "date": …, "order": …, "verbatim": null,
"source": {…}, "corrects": "W-105", "field": "input", "input": "…"}`.

**The register's diff against main** (931f1f9d): 30 rows, the field `notes` added, nothing else.

**Checks** (2026-11-14, merged tree, this worktree):

| Check | Result |
|---|---|
| `make pins` twice | 0, 0; the second changes nothing |
| `claims_register.py check` | 0 |
| `--citations` | 0 |
| `--statements` | 1 (known state, 6 refused) |
| `check_baseline.py` | 0 failures |
| history run | every first-parent commit on main since 719ba0a4 passes |
| unit tests | `check_all`'s lane: 175 run, 158 passed, 17 known external (absent `../experiments/register`), 0 unexpected |
| `make check` | 0 |
| `check_all.py` | `Overall exit=0`; every lane PASS, `register/statements` KNOWN (6 refused) (`evidence/t224/check-all-final2.log`) |

## What remains a stated limit (final; the last change to the guard in this session)

1. **The tie to his words shows shape, not meaning.** A new approval must copy whole sentences of a ledger quote of
   his. Nothing shows that the quote is about the words approved: a whole short answer (a "sure" given about something
   else) can stand behind any sentence. The ledger file can itself be edited, and a forged ledger row passes (plant c3).
   Whether he approved a sentence rests on a person reading his words.
2. **Which ruling ended a retired row is the declarer's statement.** The rule confirms the declaration's form: the
   ruling exists, the change record is new and names the row, the words are kept whole under a `history` folder.
   It does not check that the ruling bears on the row (plants d1, d1b). The history file may hold the words inside a
   sentence that denies them, and `moved_to` may be any folder named `history`, not only `theory/history/`.
3. **The rules judge register rows, not pages.** A retired row's words may stay on a page the register does not bind
   (plant d3b). A line moved to another section under the same key keeps its claim.
4. **A change record need not explain the change.** It must hold every word of the new claim, outside HTML comments;
   code blocks count. It need not say why.
5. **The base is what git says.** A local `main` behind its upstream makes upstream approvals look new. With no
   `main` at all, the checks stop instead of guessing.
6. **History before this guard is not judged again.** TC-044 and TC-043, each taken as one change, would fail the
   complete-statement rule. Twelve commits before 719ba0a4 edited agent-written fields of approval rows in place; both
   are now refused for new work.
7. **The 30 rows retired by TC-046 keep their first note** ("archived by TC-046 (Will, …)"). They are at the base, so
   the history rules hold it; the corrected statement is in each row's `notes`.
8. **`check_governance.py`** does not read `theory/claims-bindings.json`. A bindings change is judged only by what it
   does to the register.
