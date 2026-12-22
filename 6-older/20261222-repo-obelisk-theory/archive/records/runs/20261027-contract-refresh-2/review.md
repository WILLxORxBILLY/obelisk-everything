# Review: contract refresh 2 and statement-snapshot re-pin (tracker #61)

```text
reviewer: starscream    owner: ratchet    date: 2026-10-27
reviewed commit: e665ba5 (branch claude/obelisk-head-handover-a8d468), plus 990b646 (brief.md only, committed during the review)
work done in: scratch clones (git clone --shared) of e665ba5, 841ae95, ac24218, dc43f74, c765b53, ebfede1, 52ee3be, e6eae46
worktree: nothing written except this file; theory/CLAIMS.jsonl d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d
  before and after every step; claims_register.py build never run
```

## Verdict: pass with changes (3 findings, all low)

The two re-pins are correct and minimal, the cause attribution for the snapshot drift is right, and the owner's
reason for not adding a `tc024Refresh` block is right. None of the findings touches the pinned values. They concern
the follow-up wording and the run record.

## What I reproduced

1. **The documents pin, recomputed my own way.** I wrote a node script, not the owner's `compute_pin.py`. It
   follows `test_research.mjs`'s written-out definition (`inRunFolder`: starts with `records/runs/` and has more
   than three path parts), uses JS default sort and reads `git ls-tree` at each commit.
   - 9dc19f7: 110 / c3245c4b… (theory 87).
   - e6eae46, 841ae95 and e665ba5: 111 / 7bb73aee12abc42b97e5a2a5c210bcc92e3bf3a48af8fbae8c833c8fd0781aa7
     (theory 88).
   - The only path added between the two pins is `theory/changes/TC-024-register-notes-for-amended-carrier-lines.md`.
   - The owner's `compute_pin.py` gives the same result.
   - One clarification on the brief to me: at the parent commit 841ae95 the document set is already 111. The value
     110 belongs to the old `atCommit` 9dc19f7. That is consistent with the record.
2. **The contract diff.** I walked both JSON trees key by key (841ae95 against e665ba5).
   - The only differences are `checkedDocuments.atCommit`, `.count`, `.sha256`, `.byTopFolder.theory` and `.note`.
   - The key order is unchanged and no new block was added.
   - `contract-refresh-2.patch` equals the commit's `.github/` diff.
3. **Would a `tc024Refresh` pin block be read?** No. The owner's claim is confirmed.
   - `test_research.mjs:25` reads the pin only from `checkedDocuments`.
   - `check_research.mjs` reads `checkedDocuments` only for `runRecordPattern`. Its newest-block selection
     (`newest()`) applies to `sections`, `theoryMath` and `theorySha256` in `bindsTheoryText` blocks only.
   - Planted test at 841ae95: I added `tc024Refresh` carrying 111 / 7bb73aee… and left `checkedDocuments` at 110.
     test_research then ran 15 of 16, failing on "the pinned document set changed".
4. **The real node checker** (markdown-it, katex and github-slugger loaded through #41's resolve hook, node v26.12.0),
   in a clean clone of e665ba5:
   - CLI: PASS, exit 0, 0 errors. Documents 315, pinned 111 / 7bb73aee…, run folders 204. Math: THEORY.md 164,
     CONNECTED-RESEARCH.md 15, REFERENCES.md 15, RESEARCH-INTEGRATION.md 0.
   - `test_research.mjs`: 16/16. All `test_*.mjs`: 18/18.
   - Negative control: at 841ae95 (pin 110), test_research runs 15/16 with the pin assertion failing.
   - Planted changes (scratch clones of e665ba5):

     | planted change | test_research result |
     |---|---|
     | add a tracked `theory/changes/TC-999-planted.md` | FAIL (15/16, the pin) |
     | rename the TC-024 file, same count | FAIL (15/16, the pin) |
     | add a markdown file inside a new run folder | pass, 16/16 (by definition) |
     | add an untracked markdown file outside run folders | pass, 16/16 (by definition: `git ls-files`) |
   - `check_docs.py`: PASS (315 documents). `check_proofs.py`: PASS.
5. **The snapshot re-pin.** `claims_register.py` and `test_claims_register.py` have not changed since 4815cbb except
   for e665ba5. At each commit I ran e665ba5's scripts against that commit's inputs and compared the result with
   the old snapshot (841ae95) and the new one (e665ba5):

   | commit | register | committed map | rebuild map | old snapshot | new snapshot |
   |---|---|---|---|---|---|
   | ebfede1 | dfbdfe41 | 9697453c | 9252b00e | matches | 3 differ |
   | ac24218 (dc43f74^) | dfbdfe41 | 9697453c | 9252b00e | matches | 3 differ |
   | dc43f74 | dfbdfe41 | 9697453c | af4d7e39 | 3 differ | matches |
   | c765b53 | dfbdfe41 | 9697453c | af4d7e39 | 3 differ | matches |
   | 52ee3be | d587347a | 9697453c | af4d7e39 | 3 differ | matches |
   | e6eae46 and e665ba5 | d587347a | 9697453c | af4d7e39 | 3 differ | matches |

   The three entries are `cell-admissibility`, `never-raises-instances` and `week-facts`.
   - dc43f74 changed exactly those three claim-map entries: their `summary`, plus `assumptions` on two of them.
     Only `summary` feeds a compared field (`statement` = `summary`, claims_register.py:905), so the owner's "reworded
     summaries" is the exact cause.
   - 52ee3be moved the register file hash and neither map hash, as stated.
   - `check --statements` in the clean clone of e665ba5:
     - exit 1;
     - committed 285 rows, rebuild 318 rows;
     - maps 9697453c… / af4d7e39…;
     - 55 entry lines, parsed from the CLI output and equal as a set to the committed `KNOWN_ENTRIES`.
   - Register tests in the clean clone: 49 run, 2 failures, 17 errors.
     - The 2 failures are the known ones: "theory/CLAIMS.jsonl is stale" and "cells".
     - All 17 errors are `FileNotFoundError …/experiments/register`.
6. **THEORY.md** is 9f8f964f…, equal to `tc023Refresh.theorySha256.successor`.
   - No reading file, `research_contract.json`, `program_scope.json`, `check_research.mjs` or `test_research.mjs`
     changed since the last refresh (a2024ef).
   - The `bindsTheoryText` set is still the five listed blocks.
7. **The shared venv.** `~/.venvs/obelisk` imports `obelisk` from
   `.claude/worktrees/loving-vaughan-7a9d78/package/src` (`_editable_impl_obelisk.pth`), as the owner says.

**Adversarial runs on the snapshot**, each against the three snapshot tests:
- A0, unmodified: OK.
- A1, one entry hash forged with the same count of 55 (week-facts, last hex digit changed): both snapshot tests
  FAIL, naming the entry.
- A2, one entry replaced by a duplicate of another (count 55): FAIL.
- A3, rebuild map hash forged: FAIL.
- A4, a planted claim-map summary rewording with the snapshot unchanged: FAIL on week-facts.

## Findings (ranked)

**F1 (low; follow-up wording, no change to the pins).** Follow-up 2 is correct, but it understates the gap, and it
covers only one of the two pins.
- `check_all.py`, the local orchestrator, has no lane that runs `test_claims_register.py`. The `register` lane runs
  only `claims_register.py check`. Only `.github/workflows/architecture.yml` runs all `test_*.py`, and that workflow
  is not used (no GitHub).
- `check_all.py` runs `test_research.mjs` only when `.github/scripts/node_modules` exists, which it does not in this
  worktree. In that case the lane is reported unavailable.
- The research CLI itself does not fail on a pin mismatch: it passed at 841ae95 with the stale 110 pin.
- So both pins re-pinned here are enforced only by hand runs. A claim-map rewording or a new change record will
  leave them red again until someone runs the tests by hand, as happened between dc43f74 and e665ba5.
- The follow-up should say this. Wiring the tests into `check_all.py` would be its own deliverable.

**F2 (low; run record).** `brief.md`, committed at 990b646 as "brief as sent", says "Refresh the pin the #41 way"
and does not ask for a `tc024Refresh` block. RESULTS.md, section A, describes a departure from a brief that "asked for
a `tc024Refresh` block carrying only the documents pin". The head's brief to me also describes it as a departure.
Either brief.md is not verbatim or RESULTS.md misstates the brief. The lead should reconcile the two, since brief.md is
the lead's file. The owner's choice is right either way.

**F3 (low; cosmetic).** In `test_claims_register.py` the old first line, "Snapshot of the differences at HEAD 8b854d3
(register sha256 a43a353b...aa05)", still stands above the new re-pin note. The pinned values are now e6eae46's, so
that line describes values the snapshot no longer holds. The note is accurate, so this only risks confusing a reader.
The comment itself goes beyond the brief's "nothing else in the test file", but RESULTS.md discloses that.

No finding against: the pin values, the minimality of the contract diff, the snapshot values, the cause attribution,
or the register's integrity.

## What I did not check

- Node 22 (the workflow version) and the GitHub workflow itself.
- The full Python checker suite. I ran only `test_claims_register.py`.
- The package pytest run, with or without `PYTHONPATH`. RESULTS.md reports it as found, and nothing in #61 touches
  `package/`.
- #41's adversarial contract set. No checker code or theory value changed.
- #60's hand-note tooling gap (follow-up 1). I did not retest it.
- Whether the 55 differences are themselves correct as claims. That belongs to #57 and #60, not this re-pin.

REVIEW: pass with changes (3 findings)
