# Review: stable references and no hand-kept pins (tracker #214)

*Agent-written by starscream (independent reviewer) for the head session `b7231f99`, 2026-11-13.* Tracker #214.
Owner ratchet; reviewer starscream (not the owner).

- **Reviewed:** commit `3167e194` on branch `worktree-agent-afb4abc02c05ad82c` (same commit as `claude/pin-removal-214`),
  diff `094265ff..3167e194`. A committed version; nothing untracked was reviewed.
- **Brief:** the head's message for tracker #214 (Will's direction, ledger row 479, as the head relays it: line-number
  references into the approved text and hand-kept counts/fingerprints go; check configuration is the head's under W-066).
- **Verdict: pass with changes.** The mechanism is sound and I reproduced its main claims. Two loosenings break the
  brief's own rule that nothing catching real errors is weakened (findings 1 and 2). Both have small fixes, and both
  should land before `main`. Three should-fix findings follow, then notes.

## What I reproduced (scratch clone of `3167e194` under my scratchpad; ignored folders cloned with `cp -cR`)

- `claims_register.py check` exit 0 (354 rows), `--citations` PASS, `--statements` exit 1 with
  `19 differences (... 19 refused)`. The register's sha256 is `e4303b2e...`, the same bytes the base pinned, so the
  register itself did not change.
- `make pins` twice on the clean tip: exit 0 both times and the tree stays clean, so it is idempotent and the tip is a
  fixed point. `records_index.py --check` and `record_indexes.py --check` pass.
- `migrate.py` with the base's three data files (`094265ff`) and the tip's scripts writes data byte-identical to the
  tip's. A second run says "nothing to change (already migrated)".
- `python3 -m unittest test_claims_register test_check_all test_check_docs`: 119 tests OK (17 skipped: the fixture tree
  is absent, as before). `tests.test_generated_files`: 6 OK.
- `check_all.py` (full run, 2026-11-13): every lane PASS except `proofs-structure/guards`, which **timed out at 180 s
  (exit 124)** under machine load, so the overall exit was 1. Run alone, it passes (194.8 s at tip, 198.4 s at base).
  See finding 5. `register/statements` is KNOWN (19 refused); `register/check`,
  `register/citations`, `register-tests`, `docs/index`, `docs/render-guards` and `docs/render` PASS.
- With untracked drafts present (a C- draft with no header, a broken link and a `password:` line; an untracked run
  folder), the register, both index checks, `check_docs.py` and `verify_repository.py` all pass. Once the draft is
  staged, `verify_repository.py` fails (generic secret error) and the register check fails on the missing header.
- Lines added above an approved line, together with a dated note on that line: `make pins` stops with
  `BUILD STOPPED: 1 register rows would be retired at refused lines (CL-010)`. So the #68 stop still holds after lines
  move.
- Frozen pins: an edited preserved Lean source fails (`Preserved bytes differ`). The frozen bibliography prefix and the
  checkpoint are covered by `docs/render-guards`, which passed and still contains the negative cases.

## Findings, by severity

### 1. Must-fix before main: hand edits to the register's own ids and retired rows pass every check, and `make pins` fixes them in place

`.github/scripts/claims_register.py:2312` (plain `check`), `.github/scripts/check_all.py:283-301`, and the builder's use
of the committed register as input (`assign_ids`, line 1662; carry-forward).

The builder takes the committed `theory/CLAIMS.jsonl` as input for ids and retired rows, so that part of the register
is source data and is not derived. Only the removed pins (`REGISTER_SNAPSHOT`, `KNOWN_*`) protected it. The old suite
counted these as caught errors: the deleted `test_register_statements_pass_only_on_zero_or_the_pinned_snapshot` had
`# an id rename or swap -> fail`. What I planted, each on a fresh copy of `3167e194`:

| Planted in `theory/CLAIMS.jsonl` | plain `check` | after `make pins` (`build`) |
|---|---|---|
| a retired row's statement edited (CL-006) | **PASS** | PASS; the edit stays |
| a retired row deleted outright (CL-006, "the id stays reserved") | **PASS** | PASS; the row stays gone |
| a forged retired row appended (CL-245, invented statement) | stale | **PASS; the forged row is kept** |
| ids of two live rows swapped (CL-001/CL-002) | stale | **PASS; the swap is kept** |
| a live id renamed (CL-001 to CL-300) | stale | **PASS; the rename is kept** |
| a retired id and a live id swapped (CL-006/CL-007) | stale | **PASS; the swap is kept** |

In every case `--statements` then shows only the 19 refused lines and `--citations` passes. Where the check does say
"stale", its message tells the user to run `make pins`, and doing so writes the error in. The realistic route is a
conflicted merge of `CLAIMS.jsonl` (two branches minting the same next id), which `resolve_merge.py` settles by taking
one side whole and rebuilding.

**Fix (no pin, no hand step in ordinary work).** Add to plain `check`, when git can answer:
- (i) every id in `git show $(git merge-base HEAD main):theory/CLAIMS.jsonl` is still present;
- (ii) each such id's collapsed `statement` is unchanged, unless the current row has `revised_from` (a revise ruling);
- (iii) when the working register differs from `HEAD`'s, no id that is absent from `HEAD`'s register is `retired`.

`build` should refuse to write over a register that already fails (i) to (iii), so `make pins` cannot fix a swap in
place. I ran these three invariants over all 26 first-parent revisions of the register in history, over `main` to
`98c2b451`, and over `main` to `3167e194`:
- (i) and (iii) never fail.
- (ii) fails only on hand statement edits. Of the 11 same-id statement changes in history, 9 carry `revised_from`. The
  other 2 (CL-197 and CL-203 in `6dc5ee22`) are hand edits of approved rows with no ruling, which is the kind of change
  that should be flagged.

After the fix, update the three tests that now only record the gap (`test_forged_retired_row_changes_only_the_committed_map`,
`test_id_swap_is_invisible_...` and `test_id_rename_is_invisible_...`) so that they assert the new check fails. A planted
edit to a *live* row's statement is not in this class: the rebuild takes live statements from the carrier and
restores them.

### 2. Must-fix before main: a new approved-looking sentence with no register row passes `check_all` as a "known state"

`.github/scripts/check_all.py:283-301` (`register_statements`), and `REGISTER_REFUSED_REASON`.

I added a two-sentence paragraph to section 1 of `CURRENT-POSITION.md`: "A new approved sentence about the reference.
[W-101] A second sentence, written after the tag, with no tag of its own." Then I ran `make pins`. The second sentence
is refused as an untagged tail and gets no register row. `make pins` prints "20 refused entries stay unregistered" and
exits 0. Plain `check` passes. `register_statements` returns
`('known', 'KNOWN STATE ... 20 refused entries ...')`, so the lane passes. Before this change the 19 to 20 move failed
the lane: the difference count and fingerprint were pinned. This is the brief's "a claim with no binding": a sentence
in an approved section with no register row and no approval bound to it. Tracker #68 says a person settles each refused
line, and nothing now makes anyone look.

**Fix.**
- `make pins` writes the refused entries to a generated, committed file, e.g. `theory/CLAIMS-refused.jsonl`: path,
  section, collapsed text and reasons, with no line numbers.
- Plain `check` requires that file to equal the rebuild's, as it does for the register.
- The known state requires every refused entry to be present in the file at `git merge-base HEAD main`. A new entry
  fails, naming the sentence, its reason and the remedies. Both remedies are words, not lines: tag the sentence, or
  bind it in `cp_span_approvals`. If the first merge finds no file on `main`, it establishes it.

This brings back a decision point only when an approved edit contains a sentence the register cannot bind, which is
when tracker #68 says a person must decide. If the head or Will rule that even this must need no step, the minimum is
the generated file without the growth check: then a new refused line at least shows in the commit's diff. That is a
trade-off between Will's "no hand step" and "nothing weakened", and the head should settle it explicitly.

### 3. Should-fix: a quoted-words binding can jump to a different block and change its approval with no failure

`.github/scripts/claims_register.py:296-310` (`resolve_anchor`: `words in collapse(text)`), and the same substring test
in `claim_successions` (lines 1279 and 1290).

What fails loudly, as intended:
- A quote found in two blocks fails: "is ambiguous: it is in 2 carrier blocks; quote more words" (tested by planting).
- A quote whose words are gone fails and names the binding.
- A THEORY.md quote must occur exactly once.

The case that goes quiet is when the bound block is reworded and its quoted words now occur *inside another block*.
Planted: the `h1` anchor quotes "no rule on whether the gap reaches zero." I reworded line 77 to "nothing says whether
the gap reaches zero." and appended "There is no rule on whether the gap reaches zero." to the paragraph above it. The
`h1` claim-map row moved to that paragraph: its statement became the paragraph and its governing approval went from
**S50 to S40**. Before `make pins` the statement check showed the change. After `make pins` every check passed.

The ≥8-word minimum makes such a collision more likely. `migrate.py`'s `snippet()` only ever writes leading words, and
every current anchor and to_text, including the six R2-2 successions, is a block prefix.

**Fix:** match on the start of the block, not anywhere in it: `collapse(text).startswith(words)` in `resolve_anchor`,
and the same at lines 1279 and 1290. Add a test that plants this rebind and expects "not in" or "ambiguous". A stronger
version also fails when an anchor resolves to a row other than the one the committed register records for that
claim-map id.

### 4. Should-fix: `check_proofs.py` accepts a tracked import of an untracked module

`.github/scripts/check_proofs.py:702-704`: `if not imported.is_file()`.

Lean files are now read only if tracked, but import resolution still looks at the disk. Planted: an untracked
`Obelisk/DraftFoo.lean` holding `theorem draftFoo : 1 = 2 := by sorry`, with `import Obelisk.DraftFoo` appended to the
tracked `Obelisk.lean`. `check_proofs.py` gives **PASS**. The base checker failed it (placeholder, inventory, import
errors). Committed like that, every clone has a broken import. Locally, `lake build` compiles a `sorry`.

**Fix:** treat an import whose file exists but is not tracked as broken: `if not imported.is_file() or (tracked is not
None and imported.resolve() not in tracked)` with "imports an untracked module; `git add` it". Add a test.

### 5. Should-fix (pre-existing, not caused by this change): `proofs-structure/guards` runs past the 180 s limit under load

`.github/scripts/check_all.py:468`, with the default `--timeout 180`.

My full `check_all.py` run at `3167e194` failed this lane by timeout (exit 124, 44 of 73 tests done), so the overall
exit was 1. ratchet's evidence shows the lane passing at about 160 s and names the risk. I timed the same three test
modules alone, one after the other, while other sessions kept the machine's load average at 13 to 21:
- base `094265ff`: 73 tests OK in **198.4 s**;
- tip `3167e194`: 73 tests OK in **194.8 s**.

Both are over 180 s, and the tip is no slower, so this change does not cause it. The diff does not touch
`test_check_proofs.py` or `test_package_workflow.py`. The cause is that the lane leaves no margin, so `check_all` fails
under ordinary load for reasons unrelated to the work. Before the head relies on `check_all`'s exit code for the merge,
raise this command's timeout (or split the guards) and say so in `LOCAL_CHECKS.md`.

### 6. Note: `verify_repository.py` no longer scans untracked files for secrets

`tools/verify_repository.py:309`. This matches the stated design. A secret cannot reach a commit without being staged,
and a staged file is scanned whenever the checks run: I staged the draft and the check failed. Scanning untracked files and *failing* on them
would break "untracked drafts never fail a check". If the head wants the old safety net for copies of the working tree,
the smallest form is a **warning** for untracked files with a credential-like name or a PEM block, never an error. No
change is needed for links.

### 7. Note: THEORY.md is no longer protected beyond headings, four sentences and rendering

`.github/scripts/check_research.mjs:184-215`. The old negative tests `V(W)=L2(W)\,L3(W)` to `L2(W)+L3(W)` and
"no verdict" to "Unsigned" now pass. RESULTS states this honestly (item 6). THEORY.md declares itself editorial, and
CURRENT-POSITION.md was never hash-pinned. Even so, the head should tell Will in plain words that a formula or sentence
in THEORY.md can now change with every check passing, and that only review of the diff catches it.

### 8. Note: the current bibliography after source 83

`.github/scripts/check_research.mjs:153`. Besides the documented title and URL edits, removing the *last* source
together with its citation also passes: ids stay consecutive from 1, and the count is no longer pinned. Only the
frozen prefix (1 to 83) is protected. Acceptable, but worth one line in RESULTS item 7.

### 9. Note: `linkBases` fallback

`.github/scripts/check_docs.py` and `check_research.mjs` `declaredBaseTargets`. Without the sha256, a link added later
to a listed run-folder copy that resolves *only* against the declared folder passes silently. #149's review finding 2
pinned the files to stop exactly this. The link still resolves somewhere, so this is low risk; noted for completeness.

### 10. Note: line-number labels remain

`theory/claims-bindings.json:235, 248, 253, ...`. The `ref` labels of `approval_text` and `unapproved_editorial`
("TH L32 (comparison B7)", "TH L337-344 ...") are line numbers, and the builder copies them into the register rows'
`section` field. Several `note` strings also cite lines ("CURRENT-POSITION line 65", "THEORY.md line 369"). They are
correct today and will go stale the first time THEORY.md grows above them. They are labels only (the match key is
`kind + text`), so renaming them, e.g. to "TH comparison B7", costs one `make pins`. Will's direction was to remove the
line-number references, so they should go.

### 11. Note: frozen pins check the disk, not the index (pre-existing)

`.github/scripts/check_proofs.py` (preserved-source check). `git rm --cached` of a preserved Lean source, with the file
left on disk, passes `check_proofs.py`. The base behaved the same, so this is not a regression. It is inconsistent with
"checks read what git tracks" for exactly the files that are meant to be frozen.

### 12. Note: a deleted record (pre-existing)

`git rm` of `theory/conjectures/C-079-...md`: the check says "stale", and `make pins` retires its row. Every check then
passes, and `theory/conjectures/README.md` keeps a row for a record that no longer exists. `check_indexes` checks only
missing rows, not orphaned ones. Deleting needs Will's word anyway. A reverse check would be cheap.

### 13. Note: "one command" means `git add`, then `make pins`

RESULTS and TESTING.md say so plainly. If `make pins` runs before `git add`, it silently leaves the new record out, and
the checks catch it only after the commit, naming `make pins`. That is acceptable as documented. If the head wants it
tighter, `make pins` could print the untracked `C-`/`TC-`/run-folder paths it skipped.

### 14. Note: the "tested gap" tests

`.github/scripts/test_claims_register.py:927, 1166, 1178`. These tests assert that a forgery changes the committed map
hash against an unforged copy, but no check holds that copy. They document the gap and do not guard against it. See
finding 1.

## Not a finding

- `LineMap` and the stop. The range fallback errs toward more stops. `bind_amendment` still needs an exact
  single-insertion match, so a wide range cannot bind an amendment to the wrong row.
- `record_indexes.py`. It refuses to index a record whose header id collides with another (the register check names
  the collision), it escapes `|` in titles, and it never rewrites an existing row.
- `resolve_merge.py` takes the receiving branch's data files and resolves only the conflicting hunks of the two
  scripts, printing what it drops. That is safe for this merge, because this branch did not change the register's
  bytes.
- RESULTS states the loosenings it made openly, and says it is not reviewed. Nothing is claimed as adopted or approved.
  No Lean source, theory text or approval row is changed by the diff.

## What I did not check

- I did not read Will's ledger row 479; the direction is taken as the head relays it.
- I did not rerun the two trial merges or `r2_2_successions.py`. Whether R2-2 is applied is the head's call. I checked
  only that its quotes are block prefixes, which matters for finding 3.
- I did not rerun `check_all.py` after the guards timeout. Its other lanes passed in the one run, and the guards
  modules pass when run alone.
- I did not run `make check` end to end (`package/tests` through the cloned venv). I ran `tests/test_generated_files.py`
  and the verify, register and docs scripts directly.
- No Lean build: the diff changes no Lean source, only `check_proofs.py`.
- I did not check `simulate.py`'s run against an expected result written down first. It is a software smoke test, not
  an estimand.
- I did not check whether the `operating_state.py` and `.arkenos/` link failures in a fresh clone are unchanged from
  the base; RESULTS lists them as remaining.

STATUS #214-R: pass with changes (14 findings; 1 and 2 must-fix before main; 3 to 5 should-fix; 6 to 14 notes)

## Recheck of 55fe112b..e315ce44 (tracker #214)

*Agent-written by starscream (independent reviewer) for the head session `b7231f99`, 2026-11-13.* Tracker #214.
Owner ratchet; reviewer starscream.

- **Rechecked:** branch `claude/head-b7231f99-20261113` at `e315ce44`, a committed version. Diff `354d14ed..e315ce44`
  without `research/history`; `2d1d6b6f` (ledger rows only) is not part of this. Done in a throwaway clone under my
  scratchpad, with local `main` at `98cc235a` (the real merge-base). The clone was removed afterwards.
- **Verdict: pass with changes.** Findings 1 to 5 are closed for every case I planted. One must-fix remains before
  `main`: ratchet's choice "a retired row may come back live under its own key" lets a one-field hand edit bring a
  withdrawn claim back as approved, with every check passing (R2-1). Then three should-fix findings and three notes.

### What I reproduced

- **At the tip:**
  - plain `check` exits 0: 375 rows, history rules against `98cc235a`, 19 refused entries, 0 new;
  - `make pins` leaves the tree clean, and `check_governance.py` exits 0;
  - `python3 -m unittest test_claims_register test_check_governance test_check_all`: 121 tests OK (17 skipped, as
    before), and `test_import_of_an_untracked_module_fails` OK.
- **Finding 1.** My six plants from the table now each fail plain `check` with `REGISTER HISTORY:`, and `make pins`
  stops with `BUILD STOPPED: ... already breaks its history rules` and writes nothing. The six: a retired row edited
  (CL-006), a retired row deleted, a forged retired row (CL-400), live ids swapped (CL-001/CL-002), a live id renamed
  (CL-001 to CL-300), and a retired and a live id swapped (CL-006/CL-007). A whole-row id swap of two revised rows
  (CL-005/CL-012) also fails.
- **Finding 2.** The two-sentence paragraph fails plain `check` and `--statements` before and after `make pins`
  (`NEW REFUSED ENTRY:`, `refused entries not known at the base: 1`). It still fails after the plant is committed.
- **Finding 3.** My rebind plant (h1's line reworded, its words appended to the paragraph above) now fails: "is not in
  theory/CURRENT-POSITION.md as the first words of a block".
- **Finding 4.** An untracked `Obelisk/DraftFoo.lean` holding a `sorry`, imported from the tracked `Obelisk.lean`,
  fails: "imports an untracked module; `git add` it".
- **Finding 5.** Read only, not timed: `Runner.run` uses `max(timeout, --timeout)`, and the guards get 600 s.

### Findings

**R2-1. Must-fix before main: a hand flip of one field brings a withdrawn claim back as approved, and every check
passes.**

Where:
- `.github/scripts/claims_register.py:488`: the history rule lets a row retired at the base become live again under its
  own key;
- `:1633-1635`: `hand_retired` is read from the working register's `status`;
- `.github/scripts/test_claims_register.py:997-998`: asserts the allowance.

What I planted, on a clean tip: in `theory/CLAIMS.jsonl`, I changed CL-101's `"status": "retired"` to `"approved"` and
nothing else. CL-101's note reads "withdrawn by TC-020 (Will, 2026-10-22); the id stays reserved".
- Plain `check` says "stale: run `make pins`".
- `make pins` exits 0. It writes CL-101 as `approved` under S52, without its note, and drops its line from
  `theory/CLAIMS-refused.jsonl` (19 entries to 18).
- After that, plain `check` exits 0, `--citations` exits 0, and `--statements` is the known state with
  `refused entries not known at the base: 0`.
- Committing the result changes none of this.

Why it happens: the builder refuses the carrier line only while the register holds the row as retired with a hand
field. Once `status` says otherwise, the line is registered again under its old key, and `assign_ids` gives back the
old id.

I flipped each of the 45 rows retired at the base, one at a time, and ran `build`:

| Outcome | Rows |
|---|---|
| Comes back **approved**, every check passing | 10: CL-101, CL-119 and CL-120 (withdrawn by TC-020); CL-167 to CL-173 (archived by TC-032, Will, 2026-11-10) |
| Retired again, but its provenance note is replaced by the generic "no longer present in the carriers or records" | 15 (CL-006's "withdrawn by TC-020 (Will, 2026-10-22)" among them) |
| The build stops | 2 |
| Unchanged | 18 |

At `094265ff` the register sha256 and the pinned difference count (19 to 18) caught this. It also passed at
`3167e194`, and my first review missed it. RESULTS says "A hand flip of `status` alone still fails plain `check` as
stale, and the rebuild retires the row again." For these 25 rows that is not so.

**Fix:**
- A row retired at the base stays retired: drop the "under its own key" exception at line 488. No ordinary work
  depends on it. In all 30 commits that touch `theory/CLAIMS.jsonl` (all refs of a fresh clone), no row ever went from
  retired to live.
- If the head wants to keep a way back for a reverted edit, allow it only for a row that has no hand field and no
  withdrawn or archived note at the base, and read `hand_retired` from the base register as well as the working one.
- Change the test at lines 997-998. Add a plant: with CL-101's status flipped, `check` fails and `build` refuses.

**R2-2. Should-fix: the fields carried forward by id, other than the statement, are unprotected, so `make pins` launders
a hand edit by moving or dropping them.**

Where:
- `claims_register.py:480-487`: rule (ii) compares only `statement`, and only for `CL-` and retired rows;
- the carry-forward by id at `:1827`, `:1852` (`HAND_ADDED_FIELDS`) and `:1864` (hand revisions).

Ratchet's choice 1 says "a hand change in the register is undone by `make pins`". That is true for statements. It is
not true for the fields the builder copies from the committed row with the same id. Two plants, each followed by
`make pins`, after which every check passes:
- **(a) Ids of the claim-map rows `aperture` and `arrangement` swapped.** The statements come back, but the two rows'
  `note` and `tc_note` are now swapped. These carry TC-036 and Will's words, e.g. "No founder-approved carrier states
  the aperture theorem ...". 74 live rows carry hand fields.
- **(b) CL-012's statement edited by hand** (a row revised under TC-021). The statement comes back, but `revised_from`,
  `carrier_note` and the recorded approval quote are dropped. The register no longer says that the statement was
  revised from the carrier line.

My first review was wrong to put a planted edit of a live row outside finding 1's class.

**Fix:** extend rule (ii) to every row at the base:
- `tc_applied`, `tc_note` and `notes` may be added, never changed or removed;
- `revised_from` and `carrier_note` are never removed;
- a retired row keeps every other field.

Over first-parent history this fires only at `6dc5ee22`, which is already flagged. The two other changes to retired
rows (CL-011's `tc_note` in `a26c4e8c`, CL-101's `tc_applied` in `01b4849b`) are additions.

**R2-3. Should-fix: rows minted or retired on the branch since the merge-base are not covered at all, and the remedy
text can renumber them.**

Where:
- `claims_register.py:441-457`: in `register_history`, rules (i) and (ii) read only the base's rows;
- `:500-502`: `HISTORY_REMEDY` says "or from the base".

At the tip, CL-226 to CL-244 were minted since `98cc235a`. What I planted:
- **CL-230 (retired on this branch), statement edited:** plain `check` **exits 0** and does not even say "stale".
- **CL-230 and CL-231 swapped:** "stale"; `make pins` keeps the swap; then PASS.
- **Following the printed remedy "from the base"** (`git checkout 98cc235a -- theory/CLAIMS.jsonl`, then `make pins`):
  - 13 of the branch's live rows are renumbered (CL-226 to CL-245, CL-227 to CL-247, and so on), and all 19 branch
    ids are gone;
  - `check` and `--citations` pass;
  - I verified this in a scratch commit with the six R2-2 successions removed. At the real tip those successions name
    CL-230 to CL-238, which is the only reason the build stops there;
  - branch records cite these ids, e.g. `records/runs/20261113-change-record-draft/` and
    `records/runs/20261113-restart-resume/RESUME.md`.

**Fix:**
- Apply rules (i) and (ii) against HEAD's register as well as the base's (and against MERGE_HEAD's during a merge;
  matching either is enough). Ratchet's own run over history shows consecutive committed registers break the rules
  only at `6dc5ee22`, so this adds no false positive.
- Drop "or from the base" from the remedy.
- Optional: walk the register's revisions in `base..HEAD`. That would also catch the committed forged retired row of
  choice 5. Ratchet's run shows that no commit has ever introduced a retired row its parent lacked, and this repository
  merges without squashing.

**R2-4. Should-fix (wording; the check is new, so this is not a regression): the governance check catches a bare edit,
but any touch of any TC record satisfies it, and on the head's branch it is satisfied for good.**

Where: `.github/scripts/check_governance.py:73` and `.github/scripts/LOCAL_CHECKS.md:27`.

I moved local `main` to the tip to stand in for a fresh branch, then planted each of these:

| Planted | `check_governance.py` |
|---|---|
| a THEORY.md sentence added | FAIL, as intended |
| an existing APPROVALS row's `verbatim` edited | FAIL, as intended |
| an untracked TC file | does not count, as intended |
| the THEORY.md edit plus one space appended to an unrelated `TC-001` | PASS |
| the THEORY.md edit plus `git rm` of `TC-001` | PASS |
| the THEORY.md edit plus a staged one-byte `TC-999-x.md` | PASS |
| the THEORY.md edit plus a forged `W-999` row | PASS |
| the APPROVALS edit plus a space in `TC-001` | PASS |

On this branch every approved-text edit passes, because TC-031 to TC-043 are already in the range. Pairing per commit
would be stronger, but on this branch it flags the WIP commit `06be791d`, so it is not a drop-in change.

Does it matter? As a reminder against forgetting the change record on a short worker branch, the check works. As a
guard against an approved-text change without a record, it does nothing.

**Fix:**
- Count only added or modified TC files, not deleted ones (`--diff-filter=AM`).
- Reword LOCAL_CHECKS ("It replaces what the theory-text pins were for") to say this is a reminder: it does not show
  that the record fits the edit, and any branch that has changed a TC record already satisfies it.
- Note 7 stands: a THEORY.md sentence or formula can still change with every check passing. The head should not
  present this check to Will as closing it.

**R2-5. Note: a "stale" message that points to a command that refuses.** `claims_register.py:2619-2620`. I swapped the
ids of CL-005 and CL-012 and left each `revised_from` with its id. Plain `check` says "stale: run `make pins`".
`make pins` then refuses with "would break its history rules" and gives the right remedy. The plant is caught; only the
first message misleads. Running `history_errors(rows, ...)` in `check` as well would fix it.

**R2-6. Note: the refused-entry remedy for RULES lines.** `claims_register.py:584`. As ratchet says, `cp_span_approvals`
binds CURRENT-POSITION spans only. Name the remedy by carrier path.

**R2-7. Note: ratchet's other choices are acceptable.**
- `revised_from` naming the base's own `revised_from` matches `apply_rulings`, which keeps the first `revised_from`
  across a second revise ruling. I planted a loose `revised_from` with a hand-changed live statement, and the rebuild
  restored the statement.
- Rows that were never committed are dropped and their numbers reused.
- With no `main` ref, the base is HEAD's first parent.
- On `main`, the governance check covers only uncommitted edits.
- Outside git the check exits 2.
- Choice 5 is confirmed as stated: once a forged retired row is in HEAD, `make pins` keeps CL-400 and `check` passes.
  It is acceptable as disclosed, and the optional fix in R2-3 would close it.

### Against 094265ff (question d)

Everything in `55fe112b..e315ce44` adds checks. The only test changes are these:
- the three tests that recorded the gap were replaced by tests that assert the failure;
- the `resolve_anchor` test was rewritten for prefix matching, and still covers "ambiguous" and "is not in".

Three gaps are weaker than at `094265ff`, and the review did not accept them: R2-1, R2-2 and R2-3. The register snapshot
pin failed each of them until someone re-pinned. R2-1 is the one that changes what the register says Will approved.

### What I did not check

- I did not run the full `check_all.py` or `make check` on the tip; ratchet reports exit 0 for both. I ran the
  register, governance and check_all unit tests, and the one proofs test.
- I did not time the guards under the 600 s limit.
- I did not rerun simulation run 3, `negatives.py` or the trial merges.
- I did not check the effects on the other open branches when they next merge `main`.
- No Lean build: no Lean source changed.
- I did not read ledger row 479 or `2d1d6b6f`.

STATUS #214-R2: pass with changes (7 findings; R2-1 must-fix before main; R2-2 to R2-4 should-fix; R2-5 to R2-7 notes)
