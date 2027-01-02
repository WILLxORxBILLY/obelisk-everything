# Repairing the claims register so it stays current: scope (tracker #104, W-070)

Owner ratchet, 2026-10-29. Desk scope only: no code, theory, register or pin was changed. Evidence was taken from a clean export of the committed tip `37b2778` (register sha256 `3d7386ab…`, the pinned value). The outputs are in `probes/outputs/` and the method is in `brief.md`.

Will's word W-070 ("Keep it"): the claims register (`theory/CLAIMS.jsonl`) stays live and is kept up to date. Its binding: "The rule 'never run claims_register.py build' stands until the builder can run without retiring the 17 old hypothesis rows (tracker #48, Will's question) and without misattributing dated-note lines; repairing that is now wanted work, to be scoped and put to Will."

---

## In plain words

The register is a list with one entry for every sentence of the approved theory. Each entry gives the sentence, which of Will's messages approved it, and what it replaced. It was designed to be rewritten automatically from the theory text by a script, the "builder". The builder recognises a sentence by a fingerprint of its exact wording. That design rests on one assumption: the words in the theory text are the approved words, and they change only when the approval changes.

Since 22 October that assumption no longer holds. Will's later rulings were written into the theory text as dated notes beside the old sentence. Since this week (the fifteen-October wordings and the clean edition), they have also been written in as rewritten sentences in place. The register, meanwhile, keeps the words Will actually approved, plus hand-written notes explaining the difference. So the theory text and the register now legitimately say different things in about a dozen places, and the builder cannot tell a legitimate difference from an error. If it were allowed to write, it would:

- drop 18 approved entries because their sentences were reworded,
- mark the 17 old hypothesis entries as retired,
- throw away the hand-written notes on 36 entries,
- and credit one sentence to the wrong ruling.

A guard added in tracker #68 now stops it before it writes anything. That is why every theory change since then has needed a person to hand-adjust fingerprints and update a set of check values ("re-keys and re-pins"). TC-028 and TC-029 each needed this, and each produced three or four candidate scripts and their own review findings.

The repair I recommend is to stop asking the script to *write* the register and ask it to *check* it. The register becomes the record, kept by hand as it already is in practice, with each entry pointing at its sentence by its opening words rather than by a fingerprint or a line number. The script then answers two questions on every run:

1. Is every entry's sentence still in the theory text, or does the entry say why not?
2. Does every sentence of the theory text have an entry?

A theory edit then needs no re-keying and no re-pinning. It needs only the entries the edit really touches, and the check names any it missed. No entry's sentence, status or approval changes in the switch.

I tested the premise cheaply. 175 of the 186 live sentence entries are found word for word in today's theory text. All 11 that are not already carry a note explaining why. Not one is unexplained. The test also found that 7 current sentences of the theory text have no entry today. They are listed in section 1. The register already falls short of "kept up to date" on them.

Only one small piece depends on Will's answer about the 17 old hypothesis entries: whether the check treats them as kept or as retired. Everything else can be built and reviewed without that answer, and nothing about those entries changes until he gives it.

---

## 1. Why `build` cannot run today

Evidence: `probes/outputs/01-check.txt` (plain `check`), `02-check-statements.txt`, `03-check-citations.txt`, `04-register-tests.txt`, all on the export of `37b2778`.

| # | Reason | Evidence | What a build would do |
|---|---|---|---|
| R1 | **The guard stops it** (tracker #68). The builder refuses to mint a row from any carrier line carrying a dated-note word, a `TC-` reference or a `W-` tag, or holding the words of a row retired by hand. It writes nothing while any line is refused. | `check --statements`: "Refused (tracker #68): 26 carrier lines and 1 claim-map rows". Test `test_build_refuses_and_writes_nothing` asserts "BUILD STOPPED". | Exit 1, nothing written. This is the guard working as designed. Every reason below is what it protects against. |
| R2 | **Row identity is a hash of the carrier text** (`match_key(kind, text)`, `assign_ids`). Any rewording of a carrier sentence makes its row "vanish" (retired) and a new row appear. | `check --statements`: **18 "gone"** (CL-007, 012, 016, 029, 034, 035, 104, 166, 168, 169, 178, 179, 193, 194, 195, 198, 208, exterior-links). All 18 are approved and carry hand notes. `08-gone-vs-refused.txt`: for 7 of them the carrier now holds the row's words plus an appended note ("prefix"). For 9 the carrier words themselves were rewritten ("words differ"). CL-193's text moved to a new block (minted as CL-210), and exterior-links is the claim-map row bound to the refused RULES 139. | 18 approved rows retired. Their 15-October and later rulings would point at retired ids, as in TC-028's INCOMPLETE state. |
| R3 | **The 17 hypothesis rows H-001..H-017** point at `../experiments/register/hypotheses/` in the old canonicle repository. The builder reads records only from `theory/conjectures` and `theory/changes` (tracker #41), so it finds no record and retires them. | Scratch rebuild: H-001..H-017 all `retired` (status today: `unapproved`, kind `hypothesis`). Tracker #48 is open, owner Will. Head's provisional pick (2026-10-27, 2026-10-29): keep them as pointers. | 17 rows change status unapproved → retired. That is a status change only Will may make. |
| R4 | **Hand-written fields are dropped.** `assign_ids` copies only the id from the old row. `tc_applied` (44 rows) and `tc_note` (19 rows) are never emitted. | Scratch rebuild: 36 live rows lose their hand notes (the rest are on rows R2 would retire anyway, which keep them because retired rows are copied whole). | The register's main explanation of why carrier and statement differ (TC-020..TC-029) is erased. |
| R5 | **A trailing ruling tag governs the whole block, every span piece.** Line 102's block is split by the one exact-span binding (W-015) into three rows. The block's tag `[W-026; W-020]`, belonging to its third sentence, is the latest cited key, so it governs the first piece too. | `check --statements`: "CL-206: register INTERIOR …; rebuild W-026 'same cell'". The same mechanism made TC-026/027 drop Will's tags from CP 35, 37, 120 (inventory A, P3). | One approved row re-attributed to a ruling that did not approve it. The guard does not catch this, because CL-206's key is live. |
| R6 | **Dated notes in places the guard does not read.** The guard reads only the statement and `source_keys`. RULES table "plain" cells carry notes too. | Scratch rebuild: 8 rows' `plain` differs. For example, CL-097's plain gains "**Reopened 2026-10-22 (TC-020, W-029):** …". | Note text silently merged into a row field. |
| R7 | **Revise rulings are re-applied to carriers that already hold the revised words.** `apply_rulings` sets `revised_from` to the current carrier text. | Scratch rebuild: `revised_from` differs on CL-005, 022, 038, 156, 180, 187, 189. For example, CL-005's `revised_from` would become Will's own revised sentence instead of the old one. | The record of what the text was before the revision is overwritten with nonsense. |
| R8 | **Line numbers are used as keys in three places.** Claim-map bindings (`"CP L35"`, `"RULES E3 note 139"`), `claim_successions` (`to_line`), and the RULES refs (`"RULES E1 added 121"`). The stored carrier line numbers in rows go stale when lines move. | Scratch rebuild: `carriers` differs on 10 rows (for example CL-087 at 273 → 281, CL-198 at 275 → 283). `07-coverage-probe.txt` shows rows naming lines that now hold other sentences. The builder prints "LAYOUT CHANGED" when a binding line moves. | Bindings fail or bind to the wrong sentence after any edit that adds or removes a line. |
| R9 | **New rows would be minted that nobody has approved for the register.** 9 claim-map ids (`cells`, `cell-rules`, `week-facts`, `never-raises-instances`, `heredity`, `cell-admissibility`, `wedges`, `attraction`, `reach-in-sweep`) as unapproved rows. CL-210 at CP 31 as **approved under S54**. | `check --statements`: 10 "added". | The unapproved rows are harmless in kind. CL-210 would credit the cells wording of the state sentence to S54, a reading TC-023 recorded but Will never approved as a register row. |
| R10 | **The tests that would show a build is safe cannot run here.** 17 `FixtureTests` copy `../experiments/register` and `../experiments/runs` (canonicle folders) and error with `FileNotFoundError`. 2 repository tests fail by design (plain `check` "stale"; claim-map id `cells` has no row). | `04-register-tests.txt`: 62 run, 17 errors, 2 failures. `05-…txt`: with the two missing folders dropped from the copy list, **10 of 17 pass and 7 still fail**. 2 plant an H-900 record into the canonicle path. 5 copy the *live* repository and so inherit R1 to R5 ("BUILD STOPPED: 27 refused entries", "stale", the W-026/INTERIOR span). | No safety net for any builder change. Vendoring the folders alone does not restore it. The fixtures must be a small frozen synthetic theory, not a copy of the live one. |

Not a reason: `check --citations` passes (285 rows, 218 TC- and 161 W- citations, 504 approval keys, 4 successor ids, all resolve).

Also found, and relevant to "kept up to date": 7 current sentences have no live register row. They are CP 25 (the cell definition, tagged W-016/W-018), 140, 273, 275, 277, 279 and 31 (the cells wording of the state sentence). The test file itself groups six of them as `REFUSED_NEW_STATEMENTS`. `07-coverage-probe.txt` shows that the rows naming those line numbers hold other sentences at stale line numbers. RULES 26, 51 and 52 (hand-retired) and RULES 162 (carried as CL-180's `tc_note`) are uncovered by design.

---

## 2. What "kept up to date" should mean

**Definition I propose** (for the head and Will to accept or change): the register is up to date when (a) every live row's statement is found word for word in its carrier, or the row carries a note that says why not, citing a change record and a ruling that exist; (b) every sentence block of the carriers is covered by a live row, or is on a short explicit list of uncovered lines, each with a reason; (c) every cited ruling and change record exists (today's `--citations`). A theory edit that changes no sentence's approval then needs no register edit. An edit that does change one needs exactly the rows it touches, and (a) or (b) names any it missed. Nothing in that definition is a hash, so nothing needs re-pinning.

That definition is what the register already is in practice: TC-020..TC-029 maintained it by hand. The options differ in whether the script *writes* it (as designed) or *checks* it (as used).

### The floor: repairs any option needs

| Item | What changes | Hours | Statement/status/approval changes? |
|---|---|---|---|
| F1 Synthetic fixtures | Replace the 17 `FixtureTests`' copy of the live repository and the canonicle folders with a small frozen theory in `.github/scripts/fixtures/register/` (a few CP sections, a RULES excerpt, approvals, bindings, one C- and one H- record), so the tests pin the builder's behaviour, not the live text. | 3–4 | None (tests only). |
| F2 Pointer rows carried | The builder carries the 17 H- rows unchanged as external pointers, as `check --statements` already does (`POINTER_ROWS`), instead of retiring them. One setting, whose value is Will's answer to #48. | 1 | None if "keep" (the head's provisional pick). If "retire", 17 statuses change, on Will's word. |
| F3 Hand fields carried | `assign_ids` carries `tc_applied` and `tc_note` forward on rows it keeps. | 1 | None. |
| F4 Guard reads every field | `note_markers` reads `plain` (and any carrier-derived field), not only the statement. | 1 | None. |
| F5 Revise is idempotent | `apply_rulings` leaves `revised_from` alone when the carrier already holds the revised wording. | 1–2 | None (`revised_from` only). |
| F6 Tag scope is not guessed | When a block is split by span bindings and also carries a trailing tag, the builder refuses to choose which piece the tag governs and lists it, instead of applying it to all pieces. Which sentence a tag governs is a reading of the theory, so the software must not pick it. CL-206 stays INTERIOR as committed. | 1–2 | None. |
| Review | starscream, one pass, with the fixture tests as the evidence. | 2–3 | |

Floor total: about 10–14 hours including review. It makes the tests meaningful and removes R3, R4, R5 (as a refusal), R6, R7 and R10. It does not by itself let `build` run, because R1, R2, R8 and R9 remain.

### Option 0: keep doing it by hand (today)

What changes: nothing. Each theory edit gets candidate re-key scripts, re-pins of the register sha256, both map hashes, `KNOWN_ENTRIES` and the differences hash in two files, plus review findings on them. Effort: none up front, about 2–4 hours per theory change (TC-028: one builder line, 4 re-keys, 3 pins; TC-029: 3 re-keys and three rounds of pins, `pins_candidate.py`, `_review_fixes.py`, `_w069.py`). Risk: a re-key also makes a row bypass the #68 guard (a live key is never refused), so hand re-keys weaken the protection each time. The 7 uncovered sentences stay uncovered. Statement/status/approval changes: none. Will sees: nothing, except the cost in each change record.

### Option A: keep the hash-keyed builder, add a `rekey` command

What changes: the floor, plus a command that, for rows whose carrier changed under a cited change record, recomputes the key from the row's anchored line and prints the diff for a person to accept. Pins still move with every edit; plain `check` stays "stale"; `build` still never writes (R1, R2). Effort: floor + 4–6 hours. Risk: medium. It automates the guard bypass in Option 0 rather than removing it. Statement/status/approval changes: none. Will sees: smaller change records, same "stale" check.

### Option B: stable ids by words, and the builder writes the register

What changes: the floor, plus each row gets an anchor in the register (carrier path, section and opening words) instead of the text-hash key. Claim-map bindings and successions point at row ids instead of line numbers (R8). Rows whose approved words differ from the carrier keep a `statement_held` marker with the change record and ruling, and the builder keeps their statement instead of copying the carrier. The builder refuses to change an approved row's statement, status or approval without a ruling in `APPROVALS.jsonl`. Refused lines get per-line resolutions in the bindings. The migration generates 175 anchors mechanically and about 25 by hand (the 11 noted rows, claim-map rows, records). Effort: floor + 16–22 hours. Risk: medium-high. The builder still derives statements from carriers, so a migration slip could silently rewrite a statement, and the statement check is the only net. The first build would add the 9 unapproved claim-map rows (adding rows is visible, and they say "unapproved"). CL-210 must be held, not minted approved. Statement/status/approval changes: none for existing rows if done right. New rows: 9 unapproved, CL-210 held for Will. Will sees: a passing check, and a list of new "not approved" entries.

### Option C (recommended): the register is the record; the script checks it

What changes: the floor (F1–F6 apply to the check's parser and to the frozen fixture), plus:

1. Each live row gets an `anchor` (path, section, opening words, no line number), generated once from today's register, by the same words-match the anchor probe uses.
2. `check` becomes the definition above: (a) statement found at its anchor, or a note citing an existing TC and W; (b) every carrier block covered, or on an `uncovered` list in `claims-bindings.json` with a reason; (c) citations, as now.
3. `build` is retired as a writer and kept as `propose`. It writes a draft of rows for uncovered or changed blocks into a scratch file outside the repository, for a person to copy in and Will to approve where an approval is involved. It never writes the register.
4. The register-file sha256 pin and the statement snapshot pins in `test_claims_register.py` and `check_all.py` are retired, because plain `check` can now pass outright. The only remaining "known state" is the uncovered list, which is data, not a hash.
5. Claim-map rows bind by row id (R8).

Effort: floor + 12–16 hours (anchors and generator 3–4, the check 4–5, `propose` 2, retiring pins and rewiring `check_all.py`'s register lanes 2–3, review 2). Total with the floor: about 22–30 hours. Risk: medium-low. Statements are never machine-written, so the script cannot misattribute. The danger is the opposite: hand-kept rows drifting. (a) and (b) are exactly the guard against that, and the probe says (a) holds today with 0 unexplained misses. Statement/status/approval changes: none. The migration adds only the `anchor` field. The first run of (b) will list the 7 uncovered current sentences. Whether they get rows, and under which ruling, is a question for Will, not something the check decides. Will sees: one line in each change record ("register: 3 entries touched, check passes"), never a hash, and a short list of current sentences that have no entry yet, put to him once.

### Option comparison

| | Re-keys per edit | Re-pins per edit | `build` writes | Can misattribute | Hours (with floor) |
|---|---|---|---|---|---|
| 0 | yes, by hand | yes | never | (guard holds; re-keys weaken it) | 0 now, 2–4 per edit |
| A | yes, by command | yes | never | as 0 | 14–20 |
| B | no | no | yes | possible on a migration slip | 26–36 |
| C | no | no | no (`propose` drafts only) | no | 22–30 |

---

## 3. What depends on Will's answer to tracker #48

**Depends on #48:** only the value of one setting (F2). That is whether the 17 H- rows are carried as external pointers (pick: keep, the head's provisional pick of 2026-10-27/29) or retired with a note under a TC record. In Option C the check either accepts them as pointer rows or expects them retired. Retiring them is the only status change anywhere in this scope, and it happens only on his word.

**Does not depend on #48:** everything else. That covers F1 and F3–F6, anchors, the new check, `propose`, retiring the pins, and the claim-map binding by id. The work can be built and reviewed with F2 set to "carry unchanged". That is reversible, and it changes nothing until he answers.

**A separate question for Will, also not #48:** the 7 current sentences with no entry (CP 25, 31, 140, 273, 275, 277, 279). Option C surfaces them, and Option B would have to hold them. Each needs an entry under the ruling Will gives. That is a theory-record decision, not software.

---

## 4. Recommended plan

1. **Cheapest killing test (already run).** The premise of Option C is that a hand-kept register can be anchored by words and checked. Probe: is every live sentence row found word for word in today's carriers, and is every miss explained? `probes/anchor_probe.py` on `37b2778`: **175 found, 11 not found, all 11 carrying `tc_applied`/`tc_note`/`revised_from`, 0 unexplained** (`06-anchor-probe.txt`). One caveat: CL-187 is a multi-line THEORY list that the flat match misses. It is noted anyway, but the real check needs a list-aware match. If this had shown unexplained misses, Option C would be dead and B the fallback. The reverse probe (`07-coverage-probe.txt`) gave the 7 uncovered sentences.
2. **Next killing test before building anything (about 1 hour, scratch only).** Generate anchors for all live rows in a scratch copy and run the proposed (a)+(b) check on the current tip, then on the tips before TC-028 and TC-029 (`7b4f926^`, `1b25041`). It should pass on each with only the hand notes those tips had, and with no re-key. If any tip needs a re-key or a pin to pass, the design is wrong.
3. **Build the floor (F1–F6) with F2 = carry unchanged**, then Option C, on a ratchet branch with its own tracker issue. Review by starscream. Merge on Will's word.
4. **Put the 7 uncovered sentences to Will once**, in plain words, after the check exists to list them.
5. **#48 stays Will's.** When he answers, flip F2 and, if "retire", write the TC record.

Not touched by any of this: the theory text, any row's statement, status or approval, and Lean.

### One question for Will (plain words)

> The list that ties each sentence of the approved theory to the message where you approved it has to be hand-adjusted after every change to the theory text. That is because a script tries to rewrite the list from the text and gets confused when your later rulings have reworded a sentence. I'd like to stop the script from rewriting the list. It would only check it: every entry's sentence is still in the text or says why not, and every sentence in the text has an entry. No entry would change; the old hypothesis entries would stay as they are until you decide about them. About three to four days of software work, reviewed before it lands. Shall I go ahead?
>
> Pick: **Yes, make it a checker** (recommended). Alternative: **Keep fixing it by hand**.

---

## Reproduce

```bash
# from a clean export of 37b2778 (never inside a worktree another agent is editing)
git -C <worktree> archive 37b2778 | tar -x -C <scratch>/head
cd <scratch>/head
python3 .github/scripts/claims_register.py check                # exit 1, "stale"
python3 .github/scripts/claims_register.py check --statements   # exit 1, 56 differences (0 statement, 0 status, 1 approval, 18 gone, 10 added, 27 refused)
python3 .github/scripts/claims_register.py check --citations    # exit 0, PASS
(cd .github/scripts && python3 -B -m unittest test_claims_register)   # 62 run, 17 errors, 2 failures
python3 -B <run folder>/probes/anchor_probe.py <scratch>/head    # 175 found, 11 noted, 0 unexplained
python3 -B <run folder>/probes/coverage_probe.py <scratch>/head  # refused lines and the rows that name them
```

Python: `/usr/bin/python3` 3.9.6, standard library only. Nothing installed, no network.

Not run: `build` (forbidden); `check_all.py`; the full `.github/scripts` suite; the second killing test (step 2 of the plan). The worktree's current `CLAIMS.jsonl` (being edited by another agent, sha256 `1a0eda34…`) was not checked. Every figure here is for the committed tip `37b2778`.
