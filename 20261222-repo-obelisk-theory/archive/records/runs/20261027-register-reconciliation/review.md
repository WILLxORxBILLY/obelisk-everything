# Review: register and carrier reconciliation, TC-024 (tracker #60)

Reviewer starscream. Date 2026-10-27. Owner alpha-trion. Commit reviewed: `ebfede1` on `claude/obelisk-head-handover-a8d468` (parent `92e818c`). Files: this folder's RECONCILIATION.md, RESULTS.md, add_notes.py and logs; `theory/CLAIMS.jsonl`; `theory/changes/TC-024-register-notes-for-amended-carrier-lines.md`; the TC-024 row in `theory/changes/README.md`. Everything was run on `git archive` exports of `ebfede1` and its parent, plus a scratch clone for `check_docs.py`. I never ran `build` and wrote nothing outside this file.

## Verdict: pass with changes (8 findings)

The register edit is exactly what the owner says it is. Each of the six notes matches its carrier line and the TC it cites. The 54 differences are classified correctly in every row I checked, and the check outputs reproduce. The question for Will is in plain words and quotes his own words. No finding blocks the content. Three findings correct wording that claims slightly more than the evidence supports: about RULES line 139, the CL-203 note and the CL-044 authority. One is a check that is now red and needs a re-pin before merge.

## What I reproduced

1. **The register diff is six lines, adding one field each.**
   - I compared the parent and commit registers line by line with my own script.
   - Both have 286 lines. Exactly six differ: CL-029, CL-044, CL-045, CL-104, CL-179 and CL-203.
   - On each, the only change is an added `tc_applied`. No key is removed and no existing value changed. `statement`, `status` and `approval` are identical.
   - The hashes are `a43a353b…` before and `dfbdfe41…` after, as recorded. `git diff --numstat ebfede1^ ebfede1 -- theory/` touches only CLAIMS.jsonl (6/6), README.md (+1) and TC-024 (+77). No carrier changed.
   - None of the six rows had a `tc_applied` before, so none was overwritten.
2. **`check --statements` gives 54 both times, exit 1** (1 / 20 / 0 / 33).
   - My before and after outputs match the owner's logs line for line, apart from the scratch path.
   - Between before and after, only three things change: four labels go from "no hand note" to "hand note: tc_applied", the `tc_applied` count goes from 34 to 40, and the hash lines change.
   - Plain `check` reports "stale" before and after. `check_proofs.py` passes both times.
   - The register unittest gives 36 tests, 5 failures and 17 errors, the same set before and after. The snapshot test fails on 53 vs 54 (`cell-admissibility`).
   - `check_docs.py` at `ebfede1`: PASS, 308 documents.
3. **The six notes against their carriers.**
   - I read CURRENT-POSITION 77, 120, 122, 154, 247 and 271, and RULES 3, 29, 139 and 159 at `ebfede1`.
   - Every passage a note quotes from a carrier is in the carrier verbatim, or with markup stripped as declared for CL-104.
   - Every W- verbatim the notes quote matches APPROVALS.jsonl: W-016, W-018, W-019, W-020 with its 09:40 clarification, W-028 and W-031.
   - The Lean names exist and say what the note claims:
     - `Cells.outside` and `Cells.height_lt_one` are in Cells.lean, lines 112–113.
     - `Outside_of_top` (Boundary.lean:126) proves that a point at height 1 with positive departure is `Outside`.
   - CL-044's line 154 and CL-045's line 247 are unchanged, as the notes say.
4. **Spot-check of the classification.** I checked 23 of the 54 rows against the rebuild output and the carrier lines: rows 1–3, 5, 7, 9–17, 20, 21, 42–48, and the six claim-map ids.
   - The pairings are right, including the shared lines. Line 31 holds CL-009, CL-190 and CL-193 and pairs with CL-193. Line 102 pairs with CL-208. Line 271 pairs with CL-203.
   - CL-223 and CL-224 are second-copy cases: CL-044 and CL-045 each carry two lines in `carriers`.
   - CL-210, CL-227, CL-229 and CL-230 are lines marked "Superseded", "WITHDRAWN" or "no referent". The rebuild lists each as `(carrier, approved)`, which confirms the builder claim. CL-236 is `(carrier, unapproved)`.
   - The total is 42 + 1 + 4 + 1 + 6 = 54.
   - I also read the existing notes on CL-016, CL-021, CL-034, CL-178, CL-193, CL-194, CL-198, CL-207 and CL-208. Each describes its amendment. The owner's CL-039 qualification is right: line 110's note supersedes line 108's S24 sentence, which is CL-038's carrier.
5. **Adversarial check: a note on a row whose amendment is not about cells, as #47 found.** None.
   - All six amendments are TC-020 cell notes.
   - CL-029 is the occupant read as "cell". CL-044 is D5, whether L2 may be computed from cells. CL-045 is D4, the agent's referent after W-018. CL-104 and CL-179 are height below 1 for cells. CL-203 is TC-020's summary of the cell rulings.
   - Each note's carrier line is the row's own line, not a neighbour's.
6. **The research pin: 110 becomes 111, as stated.** The only Markdown file outside run folders added between the pin commit `9dc19f7` and `ebfede1` is TC-024.
7. **Will's words for W-031.** The `verbatim` field is Will's own message, not option text. The pictures-for-Will review (`records/runs/20261026-pictures-for-will/review.md`, item 10) traced it to row 944, so Q1 may quote it as his.

## Findings, by severity

**F1 (medium; required before merge, head/ratchet). The research check is now red.**
- `research_contract.current-edition.json` pins 110 non-run documents at `9dc19f7`. With TC-024 committed there are 111, and `test_research.mjs` compares the two.
- The owner flagged this and did not run the checker, because `markdown-it` is missing. I could not run it either.
- The re-pin (#41 pattern) must land with or before the merge of `ebfede1`. Otherwise main carries a known red check.

**F2 (medium-low, owner). "Read as a whole, line 139 is accurate" claims too much.**
- The claim appears in RECONCILIATION rows 1 and 11, under disposition (b), in RESULTS §1 and in TC-024's "Not changed".
- Line 139 is accurate about the hull. But it also contradicts itself about the reach:
  - Its approved words say "The hull, shadow and reach rules are **candidates**".
  - Its dated note says "The remaining field (shadow, sector, Minkowski, fin) is recorded in TC-020", which leaves the reach out.
- So the line holds, within itself, the same disagreement Q1 asks Will about.
- The disposition "not (b), (c) Will" is right. The sentence should be narrowed to something like: "accurate about the hull under the file's convention; the reach and the rest of the list are Q1."
- The #57 review's reading, that the note carries the current reading, does not settle the reach either. TC-021 and the #38 review both found that no ruling removes it.

**F3 (low, owner). CL-203's new note puts the disputed list on an approved row without saying it is disputed.**
- The note reports the carrier summary's field: "shadow, sector, Minkowski and fin remaining; none selected". That is an accurate report of line 271.
- But the register's own CL-166 and `exterior-links` list shadow and reach, and the owner classes CL-203 as (c) Q1.
- Someone reading only the register now meets two lists in hand fields and statements, and no pointer between them.
- Fix: add a clause saying the list is the carriers' and that the register's CL-166 differs (Q1, Will's).

**F4 (low, owner). CL-044's `authority.approvals` names W-019, which by its own scope does not decide the question.**
- The amendment on line 120 is TC-020's D5 note (Will: "Unsure"). W-019's scope says it "does not decide whether L2 stays received (S44) or may be computed from cells (D5, open)", and the note text says so too.
- Listing it as authority misreports what the note rests on. Use `approvals: []`, or move W-019 into the text alone. TC-024's table already has it right ("cited as not deciding").

**F5 (low, owner/head). How Q1 describes the drawings.**
- (a) The blade's description drops the depth limit that the #38 review's errata added: "reaching down no farther than a set depth at or below the cell's own level" (`records/runs/20261026-carrier-integration/errata-applied.md`, line 36). Without it, the blade reads as if it could reach the floor.
- (b) "Your answer … took out only the drawing that wraps everything in one lump" presents a recorded reading as the effect of his words. The #57 review (item 5) noted that removing the hull "from the candidate list" is W-028's scope text, not Will's. Wording such as "we took your answer as removing …" keeps that apart.
- (c) The register holds a third wording. CL-035 says "The shadow rule remains a candidate", which is not exclusive, so it is not a separate list, but "two places" simplifies.
- Q1 otherwise follows principle 4. There are no labels. "Tent" is Will's word. W-028 and W-031 are quoted verbatim.
- The claim that no ruling settles the list holds. W-016 to W-035 contain none, W-031's "sector and sweep in play" is recorder scope, and TC-021 and the #38 review say the same.

**F6 (low, owner). The builder harm is understated for the 20 pairs.**
- Head item 1 names only the four hand-retired lines and CL-236 as rows a rebuild would mint wrongly.
- The rebuild also lists all 20 pair rows (CL-211 … CL-235) as `(carrier, approved)`. Each would be an approved row whose statement includes TC-020 recorder text that Will never approved: CL-214 includes the reversed sentence, CL-231 the hull sentence.
- The #38 review recorded this for three of them. Item 1 should cover the class, because that is the stronger reason never to run `build`.

**F7 (advisory, head/ratchet; tooling, not this owner). A forged note passes every check.**
- In a scratch copy, I rewrote CL-104's `tc_applied` to claim "Will retired this axiom (W-099)", with authority TC-099, effect "retired".
- `check --statements` output was identical apart from hashes: 54, same labels. The unittest run was unchanged and `check_proofs.py` still passed.
- Nothing checks that `tc_applied.tc` names an existing change record, or that `authority.approvals` keys exist in APPROVALS.jsonl.
- The accuracy of the 40 `tc_applied` notes rests on review alone. A cheap resolver check belongs with #57's F-list.

**F8 (advisory, owner/head). Stale or inconsistent text in committed files.**
- RESULTS.md and TC-024 say "Nothing is committed; the head commits", "No review yet" and "Reviewer starscream (pending)". These are now stale. Point them to this file.
- RESULTS §1 says "Five further rows wait on decisions Will already has open under tracker #9", while the §2 table lists six (CL-012, CL-194, CL-045, CL-044, CL-195, CL-198).
- The RESULTS check table's `check_docs` line ("TC-024 and this folder are untracked") is superseded: at `ebfede1` it passes with 308 documents.

## What I did not check

- The tracker itself: I have no tracker access in this session. That includes the claim that tracker #8 lists the field without the straight-down cone, and the D4, D5 and D2 entries under #9.
- `node .github/scripts/check_research.mjs` and `test_research.mjs`: `markdown-it` is not installed, and I did not install it. F1 is inferred from the pin definition and the file diff.
- `lake build` or any Lean axiom report. No Lean changed. I confirmed only that the cited declarations exist and read `Outside_of_top`'s statement.
- The package suite (`python -m pytest package/tests`). `package/` is untouched.
- The existing notes on all 16 previously annotated gone rows. I read 9 of them, plus CL-207.
- Whether Q1, as worded, has been or should be put to Will separately from #8. That is the head's call.
- The uncommitted working-tree changes to `claims_register.py` and its test (#57). I used the committed `3213efc` version via the exports.

## Recheck (tracker #60), errata commit `52ee3be`

Commit rechecked: `52ee3be` (parent `c765b53`), the latest commit touching this folder. Between `52ee3be` and HEAD (`c7a6e99`), nothing under `theory/`, in `claims_register.py` or in this folder changed. Everything below was run on `git archive` exports of `52ee3be` and its parent. I never ran `build`.

**Verdict: pass.** Errata F2 to F6 and F8 are applied as asked. One wording nit (R1) is optional and does not block. Finding 1 (the research contract re-pin, 110 to 111) is still open as tracker #61 and must land with or before the merge. Finding 7 is the head's.

**What I checked**

1. **Register: exactly two lines changed, notes only.**
   - The sha256 is `dfbdfe41…` before (unchanged since `ebfede1`) and `d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d` after, matching `register-errata-edits.txt`. `check --statements` did not change the file: the hash was the same before and after each run.
   - In a JSON comparison of all 286 lines, only CL-044 and CL-203 differ.
   - On both rows, only `tc_applied` changed. Every other field and the key order are identical.
   - Within `tc_applied`, CL-044 changed `authority` and `text`, and CL-203 changed `text` only.
2. **The reworded notes say what the review asked.**
   - **CL-044 (F4).** `authority.approvals` is now `[]`. The text says no ruling decides D5 and that the authority is TC-020's note recording it as open. It names W-019 as "not the authority; its recorded scope says it does not decide D5".
   - **CL-203 (F3).** The text now says the list is the carriers' list (TC-020's notes). It says the register's own list differs, quoting CL-166 and `exterior-links` (shadow and reach) and CL-035 (shadow "remains a candidate"). It says no ruling settles which is right and that Will has to (Q1; tracker #8).
   - The rest of each note is unchanged.
3. **Q1 as reworded (F5).**
   - **(a)** The blade's description now carries the depth limit word for word as in the #38 errata ("reaching down no farther than a set depth at or below the cell's own level").
   - **(b)** Will's "no i don't believe so" is quoted whole. The question he answered is given as the record words it ("count the space between them as gap", W-028's scope), introduced as "The record gives the question". "That reading is ours, not your words" is present.
     - "Gap" appears only inside that quotation and is glossed at once in plain words. I accept that under principle 4.
   - **(c)** CL-035's third wording is in the question ("A third place names only the tent, saying it 'remains a candidate'"). The paragraph for the head quotes it exactly.
   - The 26 October words are still W-031's verbatim. There are no labels in the question to Will.
4. **Builder harm for the whole class (F6).**
   - RECONCILIATION head item 1 and RESULTS §3 now cover:
     - all 20 paired rows, i.e. CL-211 to CL-235 less CL-223, CL-224, CL-227, CL-229 and CL-230 (20 ids, checked);
     - CL-223 and CL-224;
     - the four hand-retired lines;
     - CL-236;
     - CL-206's re-keying.
   - The rebuild output lists each of these rows as `(carrier, approved)`, as stated.
5. **Row 55 (CL-206).**
   - The committed checker reports: "CL-206: register INTERIOR 'this was a valid pass and it belongs in the theory formally'; rebuild W-026 'same cell'".
   - CURRENT-POSITION line 102 holds CL-206's three sentences, word for word the register statement, followed by CL-207's and CL-208's text and TC-020's appended sentences. The line ends with the tag "[W-020; W-026]".
   - The builder's `cited_keys` reads bracketed W- keys from the block text (`claims_register.py`, around line 399). That is consistent with the owner's inference, which is honestly labelled "inferred from the output, not traced in the code". I did not trace the approval-selection step to the end either.
   - The register side is current: the three sentences are the INTERIOR adoption's words, and W-026 ("same cell", cell identity) does not bear on them.
   - Classing this as (n), a builder limitation for the head/ratchet with no register change, is correct.
6. **TC-024's errata section.**
   - It is present and lists F2, F3 and F4 with the hash chain `dfbdfe41…` → `d587347a…`.
   - The header now names this review and the first commit `ebfede1`.
   - "Not changed" is narrowed to "accurate about the hull … not settled about the reach … a question for him".
   - It claims nothing beyond the two note edits. The `theory/changes/README.md` index row is unchanged and still accurate.
7. **`check --statements` with the committed checker (`4815cbb` version).**
   - It gives 55 both before and after: 1 statement, 0 status, 1 approval, 20 gone, 0 returned, 33 added; exit 1.
   - The two outputs are identical apart from the register and rebuild hash lines and the scratch path. My output matches the owner's `check-statements-after-errata.txt` apart from those lines.
   - Plain `check` says "stale" and `check_proofs.py` passes, before and after.
   - Register unittest: 36 tests, 4 failures, 17 errors, with the same set before and after the errata:
     - `committed_register_is_current`;
     - `every_claim_map_id_has_a_row_or_a_reason` (`cells`);
     - the two #57 snapshot tests, red on `cell-admissibility`, which is #57's to update;
     - the 17 errors are the missing fixture.
   - The errata change none of these. The test file's "register sha256 a43a353b" is a comment, not an assertion, so the owner's guess that the snapshot hash will need to follow the register is moot for now.

**R1 (advisory, wording).** RESULTS.md's header and §7 still say "the errata in section 7 are uncommitted, and the head commits". They were committed at `52ee3be`.

**Not rechecked:** `check_research.mjs` and `test_research.mjs` (no `markdown-it`; F1 / tracker #61 remains open); the tracker itself; the final selection step in `claims_register.py` that picks W-026 over W-020 for CL-206.

REVIEW: pass (recheck of `52ee3be`; F1 open as tracker #61 and must land with or before the merge; one advisory wording nit)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-register-reconciliation/review.md
