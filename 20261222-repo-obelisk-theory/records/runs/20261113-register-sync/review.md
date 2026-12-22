# Review R2: approved text TC-040/TC-041, the claims register resync, relabel notes, ledger rows 349 to 470

tracker #211, review R2. Agent-written 2026-11-13 by starscream (independent reviewer; not the owner of any reviewed file), for the head session `b7231f99`.

Reviewed commit: `ca5393e0` on `claude/head-b7231f99-20261113`, against `main` at `7c7d7fef` (`git diff 7c7d7fef ca5393e0`). The working copy had moved past the commit while this review ran (another agent, P5, editing; an untracked `resync-p5/` folder sits beside this file). Every check below was run on a byte copy of the commit's tree (`git archive ca5393e0`) in a scratch folder outside the repository, not on the working copy.

## Verdict

**Pass with changes.** Every quotation of Will checks out against the four ledger rows and against the two transcripts, word for word, with the right message ids, lines and times. A button label is recorded as a button label. Another assistant's text is recorded as another assistant's text. The approved-text paragraphs carry only the three choices, not "phase-space expansion", "geodesic gradient return routing", a reply rule or a meaning for 45°. No statement, approval key or approval quote of an existing register row changes between `7c7d7fef` and `ca5393e0`. H-001 to H-017 are byte-identical to `main`. The re-keying of CL-005 and CL-012 does what RESULTS.md says. The approval.basis change on CL-079 to CL-081 is harmless. The ledger sample is verbatim, of the right kind and free of personal details.

The changes are needed for these reasons:

- **At the commit, the register's own checks fail.** Two records added after the resync are not registered (finding 1).
- **One of the three choices rests on a reading he was never told was a reading** (finding 2).
- **One approved-text change does not name the words it rests on** (finding 3).
- **Several pages still describe the register as it was before the resync** (finding 4).

Finding 1 must be closed before merge. The others are wording.

## Findings

Ranked by severity. Each one is a change or a note.

**1. Change (blocks the checks). The register is stale at `ca5393e0`.**

What fails at the commit:
- `claims_register.py check` exits 1 with "theory/CLAIMS.jsonl is stale".
- `check --statements` reports 21 differences: 2 added (C-079, C-080) and 19 refused. The pinned count is 19.
- `python3 -m unittest test_claims_register` gives 8 failures (73 run, 17 skipped):
  - `test_committed_register_is_current`
  - `test_plain_check_passes_and_never_writes`
  - `test_build_reproduces_the_register_byte_for_byte`
  - `test_current_repository_matches_the_pinned_snapshot`
  - `test_scratch_rebuild_refuses_the_noted_lines`
  - `test_statement_check_never_changes_the_committed_register`
  - `test_fixture_copy_matches_the_snapshot`
  - `test_forged_retired_row_changes_only_the_pinned_maps`

The other three test modules pass (23 tests). The cause is `theory/conjectures/C-079-the-reply-that-conserves.md` and `C-080-the-trunk.md`, which this commit added after P3's resync at 08:44Z. I confirmed this in a second copy with those two files removed: plain `check` passes (349 rows) and `test_claims_register` gives 73 tests, OK.

RESULTS.md's table ("after": plain check exit 0, 19 differences, 73 OK) therefore describes the tree as it stood at 08:44Z, not the commit. Its own "Not verified" paragraph warns that a later conjecture statement needs a resync.

Fix: run RESULTS.md's resync sequence on the final tree, rerun the checks and the four test modules, and add a dated note. Expect exactly two ADDED rows (C-079 and C-080, unapproved) and no COMPARED line. The note should read: "*Note 2026-11-13 (agent-written; tracker #211):* the `after/` outputs were taken at 08:44Z, before C-079 and C-080 were written; at `ca5393e0` the register lacked their two rows and plain check said stale; resynced at `<commit>`, two rows added, pins re-written." Recheck only this.

**2. Change. The even split is the session's reading, and he was not told it was one.**

W-098's binding says: "'An even split between the two arms' is the session's reading of the block's 'Symmetric 45° arms', made explicit in the objections he accepted". TC-041's "What it is and is not" says the same.

In the transcript (line 3221), "an even split between the two arms" appears only in the list the session said it would carry "as your word, without Gemini's extra phrases". The message never says that this is a reading of the block's "Symmetric 45° arms". Nor does it say that "symmetric arms" could instead mean the arms' equal lengths, which already hold (C-041 item 2). TC-041 itself notes that "equal length is not equal share" (fork map, choice 4).

He accepted that list. His next message after the session's recommendation was: "So you're just making theoretical choices on the fly here? Prove it with math." (ledger `dec-20261113-prove-it-with-math`). The approved-text paragraph is accurate in saying the choices are "in the session's words". But "kept four of its choices" reads as if the plan itself chose an even split.

Fix, without touching the approved text:
- In W-098's binding and in TC-041, replace "made explicit in the objections he accepted" with: "listed by the session, without its saying that this was its reading, among the choices it would carry as his word; he accepted that list".
- When the lead asks Will about this merge, put one plain question to him: "When the plan you sent said the two arms are symmetric, did you mean that each place sends the same amount down each arm?" Record his answer before C-080 or any relabel note treats the even split as settled.

**3. Change. TC-041 does not name the words its edit of the theory text rests on.**

CLAUDE.md (W-066) says the theory text is never changed without Will's word. TC-040 names the words it rests on: `dec-20261113-fix-everything-now`. TC-041 says only "on the head's brief to make the theory of record coherent with the choices Will settled that day". The precedent (W-093, TC-038) names the words that were "read by the session as his word to apply".

Fix: add to TC-041's preamble: "The edit itself rests on the head's reading of his typed direction of 2026-11-13 (ledger `dec-20261113-fix-everything-now`) and on the session's recommendation of 07:54:54Z (head transcript line 3248), which proposed carrying the four choices into the approved text by one change record; his next typed message (`dec-20261113-prove-it-with-math`) did not take that up either way. He has not otherwise said to add this paragraph." The lead's merge question to Will should name both new paragraphs (lines 265 and 267).

**4. Change. Statements about the claims list are stale after P3.**

These passages describe the register as it was before the resync:
- **TC-040, "Consequences", claims list.** It says the line is refused, 38 to 39 differences.
- **TC-041, "Consequences", claims list.** It says "No row is added for the new line ... refused 29 to 31" and "`theory/CLAIMS.jsonl` is not touched by this record".
- **FORMAL-STATEMENT.md line 209, and the same note in PANEL-BRIEF.md.** They say "It is still not rebuilt (tracker #48), and the lines that carry his recent rulings ... are still not indexed: the builder refuses any line with a ruling tag".

At the commit, lines 265 and 267 are registered as CL-223 (W-097) and CL-224 (W-098). The register was written by `build`. CL-214 to CL-225 index the lines that carry his rulings.

Fix: add a dated note to each.
- In TC-040 and TC-041: "*Note 2026-11-13 (agent-written; tracker #211, P3):* the builder now registers each tagged sentence under its own tag; this line is CL-223 under W-097 [TC-041: CL-224 under W-098] (`records/runs/20261113-register-sync/RESULTS.md`); the counts above are superseded."
- In FORMAL-STATEMENT and PANEL-BRIEF: "*Note 2026-11-13 (agent-written; tracker #211, P3):* the register has since been rebuilt by its builder, which now registers each tagged sentence under its own tag (CL-214 to CL-225) and keeps H-001 to H-017 exactly as recorded; tracker #48 is still undecided."

**5. Change. CL-224's approval quote shows the condoning line alone.**

The builder picks W-098's first sentence: "This is what Gemini suggest I send after we discussed and I condone unless you have any objections". On its own, that line condones the whole block. W-098 is the two lines read together.

Fix: add a hand `tc_note` to CL-224, which the builder carries forward: "W-098 is two typed lines read together; the quote shown is the first. His second, 'Ok I accept your objections. What do you recommend doing?', limits it to the four choices the session's objections carried (W-098 binding)." Alternatively, make the quote rule use the whole `verbatim` for a two-message row.

**6. Change. "Being proved from his surface conjecture W-095" says more than the records show.**

This phrase, or the phrase "it is being proved from your surface statement", appears in:
- W-098's binding;
- TC-041 (three places);
- the head-session relabel notes in C-057, C-058, C-059, C-061, C-068, C-070 and C-078;
- FORMAL-STATEMENT (list of choices) and PANEL-BRIEF (sections 4, 5 and 7).

The P4 notes and C-079 say instead, correctly, that the requirement that what is reflected comes back in full is "the head's reading of W-095, not Will's". W-095 is an open conjecture in his words. No reply rule follows from those words without that reading.

Fix: everywhere, replace the phrase with "is being worked from the head's reading of his surface conjecture W-095 (C-079), which is not his formalization".

**7. Change. C-059 item 5 is labelled as on the chosen branch, but it is p = 1.**

C-059's note of 2026-11-13 says "items 1 to 6 are on the theory's chosen branch". TC-041's list names "C-059" whole. But item 5 is the case with nothing cast across (p = 1), which is a split not taken.

Fix:
- In C-059's note: "items 1 to 4, and item 6 at a = b = 1, are on the theory's chosen branch; item 5, with nothing cast across, is an example of a split not taken".
- In TC-041's "On the chosen branch" list: "C-059 items 1 to 4 and 6".

**8. Change. Rows from P4 state new results from records that nobody has reviewed yet.**

In my sample, the head-session relabel notes say only which items are flat-slice examples and which are on the chosen branch. Apart from findings 6 and 7, they claim nothing new.

The P4 notes and rows are different. They state new results from C-079 and C-080:
- the notes in C-059, C-061 and C-070;
- FORMAL-STATEMENT rows J5i and K5l;
- the PANEL-BRIEF rows for C-079 and C-080.

Examples are the bracket 1 + 2√(2λ/κ) / 1 + 2√(2λ/(κ n)) and "in the build root". The commit has no independent review of C-079 or C-080: there is no `review.md` in `records/runs/20261113-reply-conservation/` or `records/runs/20261113-trunk/`. FORMAL-STATEMENT's header does not list J5i and K5l among the rows added and not yet reviewed. PANEL-BRIEF's header does not list its C-079 and C-080 rows.

PANEL-BRIEF's C-079 row also says "with your store, the cone lights for every gain at least 1 + 2√(2λ/κ)". The λ, κ store law is the family's, which is not approved. Only "per unit of surface" is his.

Fix:
- Add to both headers: "Rows J5i and K5l [PANEL-BRIEF: the rows for C-079 and C-080] were added on 2026-11-13 by alpha-trion (P4); C-079 and C-080 are not yet independently reviewed."
- In PANEL-BRIEF's C-079 row, replace "with your store" with "with a store that counts per unit of surface (your choice) under the family's store law (not yours)".

**9. Change (low). The register changes from `main` before P3 have no row-by-row record.**

From `7c7d7fef` to `b7a8733e`, the first checkpoint changed the status of 13 approved rows to retired, by hand, and added 52 rows:
- the 13 retired rows are CL-016, 024, 029, 030, 031, 033, 034, 037, 194, 199, 206, 207 and 208;
- the 52 added rows are CL-210 to CL-213, C-040 to C-078, and nine claim-map rows.

P3's "no approved statement, status, approval key or approval quote changed" holds only from `b7a8733e`.

I checked the retirements. None of the 13 retired statements is still in the approved text. Eleven of them are found in `theory/history/CURRENT-POSITION-superseded.md`. Each carries a note naming its ruling: TC-036/W-091 for ten, TC-020/W-018 for two, TC-026/W-054 for one. They are justified.

Three related points:
- CL-210 ("the cell's departure", under S49) and CL-213 ("cell identity", under INTERIOR) are marked approved. Their wording comes from TC-020, and TC-038 leaves that wording for Will.
- TC-029 says that, on a rebuild, "CL-210 is to be treated as CL-193's successor" at line 31. CL-210 now names line 49, and line 31 binds to CL-193.

Fix:
- Write `rowdiff.py 7c7d7fef:theory/CLAIMS.jsonl b7a8733e:theory/CLAIMS.jsonl` into this folder and name it in RESULTS.md.
- Add a `tc_note` to CL-210 and CL-213: "approved by the line's tag; the word 'cell' here is TC-020's, which TC-038 leaves for Will; this row decides nothing about it".
- Add a dated note to TC-029: "the id CL-210 was assigned on 2026-11-13 to line 49; line 31 binds to CL-193 itself (tracker #211)".

**10. Note. Plain `check` no longer catches an untagged addition to an approved line.**

I ran two adversarial edits on line 267 of a copy of the tree.

The first appended " The reply is shared out." after `[W-098]`:
- plain `check` passes;
- `check --statements` lists the addition as `267#2` refused (20 differences);
- `test_claims_register` fails 5 tests.

The second inserted "with active geodesic gradient return routing" inside the sentence:
- plain check reports stale;
- the statement check reports CL-224 gone and a new row added.

So the gate still holds, but for appended text it holds only through the pinned snapshot (`KNOWN_ENTRIES`, and `REGISTER_SNAPSHOT` in `check_all.py`). Worth one line under RESULTS.md "What a rebuild cannot see".

**11. Note (bookkeeping for the lead).**

- **Tracker #48.** Its body says "Nobody rebuilds the register until Will decides". `check_all.py`'s `REGISTER_STALE_REASON` still ends "build forbidden until tracker #48". The resync ran `build` on the head's brief. The 17 pointer rows came through unchanged, so #48's question is untouched, but the issue body and that text should say that the builder now runs and keeps them.
- **Ledger row 345** (`dec-20261113-203-worker-msg-2012`). Its statement still ends "Not carried into the approved text."; TC-040 now carries it.
- **CLAUDE.md.** This range edits its "Checks" section (a dated correction of the check commands). CLAUDE.md is the rules file, which W-066 keeps for Will's word. The edit looks like a factual correction, but it should go to him with the merge.

**12. Note (ledger rows 349 to 470).**

I checked 20 rows across every kind against their transcripts: 349, 352, 360, 371, 375, 381, 389, 394, 396, 404, 406, 412, 416, 418, 439, 441, 450, 463, 465 and 470. I also checked 466 to 469 in full, and 402, 433, 448 and 457 for redactions. All of these points held:
- **Message identity.** Message id, line and time match, and every quote is exact.
- **What was left out.** System reminders are left out as stated. Option labels match the offered options: for row 394, the options at line 3619; for rows 381, 406 and 439, the button labels.
- **Pastes.** Pastes and the Gemini block are reconstructed exactly. Row 466's two quotes joined by the separator reproduce line 3194.
- **Redactions and personal details.** Row 441 replaces his full name and storage details with a marker. Rows 402 and 433 mark an omitted key. Row 457 marks an omitted link. No email address, key, token or phone number appears in rows 349 to 470.

Two small points:
- Row 448 is marked "typed", but `quotes[0]` holds a shell command together with the command's output and an app note. Its own statement says those are not his words. Fix the label: "a shell command he ran, recorded with its output and an app note, which are not his words".
- Row 466's `quotes[0]` is the Gemini block. Its statement and `quote_verified` say so, but any reader that treats `quotes` as his words should start from `quote_verified`.

## What I ran

All of this was run on the commit's tree, unpacked with `git archive ca5393e0` into the session scratchpad. I also unpacked `7c7d7fef` and `b7a8733e` the same way.

- `python3 .github/scripts/claims_register.py check`: exit 1, stale. The same at `b7a8733e`.
- `check --statements`: exit 1, 21 differences (2 added, 19 refused).
- `check --citations`: exit 0, PASS (349 rows).
- `cd .github/scripts && python3 -m unittest test_claims_register test_check_all test_claim_succession test_reconciliation_bindings`: 96 run, 8 failures (all in `test_claims_register`), 17 skipped. The other three modules alone: 23 run, OK.
- Cause test: a copy with C-079 and C-080 removed passes plain check and 73 `test_claims_register` tests.
- Rebuild in a copy (`build`): 351 rows, differing from the committed register only by the C-079 and C-080 rows.
- Row comparison of the register, `7c7d7fef` against `b7a8733e` against `ca5393e0`: statement, status, approval key, approval quote, every other field, and the H rows.
- Re-key check: recomputed `match_key` for CL-005 (W-018 segment of line 23) and CL-012 (its statement). Putting the old keys back makes a rebuild retire both and mint a new W-018 row.
- Who reads `approval.basis`: only the builder.
- Two adversarial edits to line 267 (finding 10).
- Transcripts, read only:
  - worker session `783014d6`: lines 1505 to 2131, including the question at 1510, the queued message at 1622, the boxes at 1664, 1846, 1886, 1963 and 1988, the message at 1860 and the answer at 2012, plus the human-message list for the whole range;
  - head session `b7231f99`: lines 3170 to 3260 (3194, 3215, 3221, 3224, 3237, 3241, 3248, 3258), plus the ledger sample's own transcripts.

## What I did not check

- **The Lean.** I did not rebuild `Trunk`, `ReplyConservation` or the build root, and I did not run their axiom reports. I read only `records/runs/20261113-trunk/build_root.log` ("Build completed successfully (8980 jobs)") and the two axiom logs, which name only `propext`, `Classical.choice` and `Quot.sound`, with no `sorry`. C-079 and C-080 are outside this review.
- **The full check suite.** I did not run `check_all.py` or `make check`. From the statement check, the register lane would fail at the commit (21 differences, not 19).
- **The builder diff.** I read the parts that bear on segments, the guard and amendments, about half of the 401-line diff. I did not read each changed test in `test_claims_register.py`.
- **The other relabel notes and records.** I checked C-057, C-058, C-059, C-061, C-068, C-069, C-070 and C-078 in full. I checked C-062 and C-064 only against TC-041's lists. I did not read C-044, C-054, C-066, C-067, C-071 to C-075, C-079 or C-080.
- **The rest of the ledger.** About 100 of rows 349 to 470 were not sampled.
- **Everything else in the 257-file range**, including `records/runs/INDEX.md`, `STATUS-WORDS.tsv`, the tracker export, `sessions.jsonl`, `status.json`, `operating-state.json`, CURRENT.md, the claim map and `reproduce.sh`.
- **The working copy** after `ca5393e0`, including `resync-p5/`.

## sha256 of the reviewed files at `ca5393e0`

```
d6f9d8504beb7ff2a1e2537899eb01655f09579d687c614ba108e693d3b36bc7  theory/CURRENT-POSITION.md
1e8d23d8355bea23699199349f987d5268db89793e5f16f4080a29c39b846220  theory/changes/TC-040-the-surface-adds-what-arrives-by-the-two-arms.md
fb719cf51c0f5e7f54da4e898804749819e82ddf4dcf3b1c427778993089d161  theory/changes/TC-041-the-count-the-store-and-the-split.md
9be8cae81b5ea97d01928335ab0017fa4ce6211bd18b893040017e998abfb80b  theory/changes/README.md
3fdfe1b717e8d156d92a062e29fdc36dc330b0a99be9b4de1e004259013b551c  theory/APPROVALS.jsonl
200472d61e7a3dc12b2cb618cd50b3fb960640a74c6a91a75e6df50418fead92  research/history/decisions.jsonl
55cc2579f05ec0fdbb17249161b1656d663d8e69fef866fd1ad3536768d62e29  .github/scripts/claims_register.py
759f511d2a9435fd2a8e7b3948f7a3ff4e99773e5c0ea2d1eab5be401cbc2dcd  .github/scripts/test_claims_register.py
1cf5cb1f9e116804f52baf223813c1e64e034a2ad45b7d4d0c563df842bb591e  .github/scripts/check_all.py
cf6795d3b0b9fd354f595a591e25effedfe657939bfe65554ea16a057e71035e  theory/CLAIMS.jsonl
05b3ed1d33ee83d724a8a73225ed74db14216cbba79cdf72e180ce7b01b34855  records/runs/20261113-register-sync/RESULTS.md
bcab0dc4e33daeb3acb07a2a3f5bc4cdcf7c8de7fb6f5d637a27e83a65212a64  records/runs/20261113-register-sync/resync/rowdiff.txt
b5ecc518cea05c4c95b7f1c10845a4238dd31b299051ac8f1197d9f8652b218b  records/runs/20261113-register-sync/rowdiff.py
0a116d7d3f11c3e9fa0a08ce0f640ddf66bb3ff12a9abd594d517b6ae7ebf59d  records/runs/20261113-register-sync/rekey.py
10d17274aeb5178080984083db8bf105432dbd4c9709f29f3e6919bf28092791  records/runs/20261113-register-sync/pins.py
1d2784cecb569fb71419b90eeb671e297449ed3247cc73d5c112908d31494739  theory/conjectures/C-057-the-cones-own-switch.md
4c53fd927d12420414ea774f53e97d4674e8c0416896c71f19d505dfb198c301  theory/conjectures/C-058-the-cone-with-its-stores.md
2e4b416a8353ac13b1d7e138297f0fabaec56e129910ba51c11de9823a679306  theory/conjectures/C-059-round-the-axis.md
d623d75bce52e9323eacbeae17d48da8b6b3088ff180fab66e7f72568f2653c7  theory/conjectures/C-061-stores-round-the-axis.md
cdf274c1178bc45389acbd3f9e4192b93410f921b305c778f8e9503efe86a0a5  theory/conjectures/C-068-the-cone-folds.md
39df0981cb827232149fac13156ef267d3cea7e6357a47c2d1d5b779c30ba690  theory/conjectures/C-069-what-the-landing-keeps-and-destroys.md
a8476cfa77eb99516e932a288d30bc9b9cd276e3591cc001407e8b48a7db41b0  theory/conjectures/C-070-the-replys-count.md
22d1cc3ed36cd83cc92b627061a72e56d09286fa9153d6586e79e08442b4b9a5  theory/conjectures/C-078-a-lit-patch-rests.md
05b745602fc1424f2310065346fb1667acf2498c2257816c147a730382caad6f  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
995f9ecdb5eaead363ee26191199c21c07d44f3912161bacd71f164524063642  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
```

REVIEW: pass with changes (12 findings)

## RECHECK, 2026-11-13 (tracker #211)

Agent-written 2026-11-13 by starscream for the head session `b7231f99`. Nothing here is Will's word.

**What was rechecked.** The working copy `.claude/worktrees/head-b7231f99`, uncommitted on top of `ca5393e0`, with the fixes made by workstream P5 and the head. Its fingerprint at 10:14Z is the sha256 of `git diff ca5393e0`: `59c76400f6df7c7aea38dfacf5f37406c379b6f945a7624bb88550cc5eafffe9`. That hash does not cover the untracked files: `resync-p5/`, `rowdiff-7c7d7fef-to-b7a8733e.txt` and this file. The commit should reproduce the fingerprint and add those files. If it does not, recheck only the difference.

### Verdict: pass with changes. Every R2 finding is closed in the files except a trivial remainder of 11.

Finding 1, which blocked merge, is closed. Three small open items remain. Some actions fall to the lead at the merge; they are listed at the end and not counted. One problem sits in this review's domain but comes from R1 finding 259: the W-098 binding now says his word reaches the core-build move. See R1's recheck (`records/runs/20261113-trunk/review.md`, 259 and N1). It is counted there.

| Finding | Recheck |
|---|---|
| 1 | **Closed** (pending commit). See "Finding 1 in detail" below. |
| 2 | **Closed in the files.** The W-098 binding and TC-041 carry the wording verbatim. The plain question to Will about "symmetric arms" is due at the merge (the lead's). The binding's R2-2 and R2-6 parts are right; its new core-build sentence is R1 259's problem. "His even split" is left in two records (new item a). |
| 3 | **Closed.** The TC-041 preamble is verbatim. In the head transcript, line 3248 is the session's recommendation, 07:54:54.059Z. Naming lines 265 and 267 in the merge question is the lead's. |
| 4 | **Closed.** The four dated notes are in TC-040, TC-041, FORMAL-STATEMENT and PANEL-BRIEF. |
| 5 | **Closed.** CL-224 has the `tc_note`, carried by the build. Its "limits it to the four choices" now conflicts with the binding's new core-build sentence (R1 259). |
| 6 | **Closed.** "Being worked from the head's reading of his surface conjecture W-095 (C-079), which is not his formalization" now stands in W-098, TC-041 (three places), C-057, C-058, C-059, C-061, C-062, C-064, C-066, C-067, C-068, C-070, C-073, C-078, FORMAL-STATEMENT and PANEL-BRIEF. Grep finds no "being proved from" or "proved from his/your surface" left in `theory/`, `records/runs/`, the ledger or `.github/`. |
| 7 | **Closed.** C-059's note and TC-041's list are verbatim. |
| 8 | **Closed.** Both headers are fixed, and the PANEL-BRIEF C-079 row carries "a store that counts per unit of surface as you chose, under the family's store law and answer (not your choices)". |
| 9 | **Closed.** `rowdiff.py` rerun on `7c7d7fef` and `b7a8733e` reproduces `rowdiff-7c7d7fef-to-b7a8733e.txt` line for line, apart from its added header line: 285 to 337 rows, 52 added, 27 changed. RESULTS.md names the file. The `tc_note` on CL-210 and CL-213 and the TC-029 note are in. The file is untracked; commit it. |
| 10 | **Closed.** The P5 note in RESULTS.md has the bullet "What a rebuild cannot see". |
| 11 | **Partly closed.** `REGISTER_STALE_REASON` is rewritten and accurate, and ledger row 345 has its dated note. Remaining: the comment above `REGISTER_STALE_REASON` in `check_all.py` still says "(the text below describes the state before #211)". That is no longer true, since the text below was rewritten. P5 flagged this itself. Fix → "(the text below says what the state means since #211 and what it meant before)". The tracker #48 body and the CLAUDE.md "Checks" edit are the lead's, at the merge (not checked). |
| 12 | **Closed.** Row 448 has a dated note that only the words he typed are his. The "typed" label in its statement and `quote_verified` is kept as written and corrected by the note, the ledger's practice of appending notes. |

**Finding 1 in detail.**
- Plain `check`: PASS, 351 rows (192 approved, 45 retired, 114 unapproved).
- `check --statements`: exit 1 with exactly the 19 refused lines (0 statement, 0 status, 0 approval, 0 gone, 0 returned, 0 added). Its differences sha256 is `b5391f66…`, which equals the pin.
- `check --citations`: PASS.
- The four register test modules plus `test_check_proofs`: 144 run, OK, 17 skipped.
- The register sha256 `6e2458ee…` equals both pins (`test_claims_register.py` and `check_all.py`) and was unchanged by every check.
- Against `ca5393e0` the register changes by exactly C-079 and C-080 (added, unapproved) and three `tc_note` fields (CL-210, CL-213, CL-224). No statement, status, approval key or quote changed.

**Decision (b), CURRENT-POSITION line 35 left held: acceptable.**
- The line is not silently registered. `check --statements` lists both segments as refused and names the held successions ("succession not applied (target line refused): CL-011, CL-184"). Both hashes are pinned in `KNOWN_ENTRIES`, so a change to the line still moves a pin.
- Binding it means deciding which approval governs the line, S54 or W-054. It also means re-pointing two successions that TC-026 kept on purpose. Both are judgements about his approvals, not a builder fix.
- Holding is the status quo at `main` and at `ca5393e0`. One condition: keep it as an open item for the head (P3's RESULTS "For the head", item 1, and P5's note), so that it does not drop out of sight.

### New problems, ranked

**a (note, low).** Two records still say "his even split", while C-059's note was changed: C-054 line 57 ("With his even split (the same row)") and C-061 line 56 ("Items 3 and 4 hold at his even split (the same row)"). Fix, for consistency with the corrected binding → "the even split (W-098, the session's reading that he accepted)".

**b (note, low).** In `records/runs/STATUS-WORDS.tsv` the header row `folder	status	note` has moved from line 5 to the last line (216), sorted in with the rows. `records_index.py` (line 314) skips a `folder` row wherever it is, so nothing breaks, but a reader of the file sees no header. Fix: put it back after the comment lines.

### What I ran

Everything below ran in the working copy, read-only.
- **Register checks.** `claims_register.py check`, `check --statements` and `check --citations`. A sha256 check of `CLAIMS.jsonl` before and after.
- **Unit tests.** The five unittest modules (144, OK).
- **Policy and docs checks.** `check_proofs.py` and `check_docs.py`: both PASS.
- **Row diffs.** A field-by-field diff of `APPROVALS.jsonl`, `decisions.jsonl` and `CLAIMS.jsonl` against `ca5393e0`. `rowdiff.py` rerun from `7c7d7fef` to `b7a8733e` into my scratchpad.
- **Grep.** Searches for the phrases of findings 2, 6 and 8, and for "his/your even split" and "your store".
- **Transcript.** Head transcript lines 3194, 3221, 3237, 3241 and 3248.

### Not checked

- `check_all.py`, `make check` and `reproduce.sh` (running).
- The contents of `resync-p5/` beyond its file list and what RESULTS.md says of it.
- The tracker #48 body.
- The rows of `CLAIMS.jsonl` other than the three changed and the two added.

### For the lead at the merge (not counted as open)

- The R2-2 question about "symmetric arms".
- The R2-3 merge question naming lines 265 and 267.
- The R2-11 CLAUDE.md "Checks" edit, to go to Will, and the tracker #48 body.
- Commit the untracked files named above.

RECHECK: 3 open (11, a, b).
