# Review of TC-038 (draft): a cell is one fixed spot; expression is what sits

tracker #136. Reviewer: Starscream (Sonnet 5.5), 2026-11-11. Owner: the Opus drafter for session 62d1a55c.

**Verdict: pass with changes** (0 blocking against Will's words, 1 process blocker on the version reviewed, 5 should-fix, 4 notes).

**Version reviewed.** There is no commit. The draft folder is untracked (`?? records/runs/20261111-cell-pixel-expression/`), and the base `theory/CURRENT-POSITION.md` is the uncommitted working tree on top of `6dc5ee2`. The standing rule is to refuse untracked files. I reviewed the working-tree files anyway, as the lead asked, and pinned them by hash. This review is not against a commit, so it should be re-read against the committed version once Will says to commit.
- Base `CURRENT-POSITION.md`: sha256 `95cdcd1f…750e`.
- Proposed file: `52ba074e…0552`.
- Superseded history file: `1c6e8254…baa`, 838 lines.

## What I reproduced

- `git apply --check CURRENT-POSITION.diff` against the working tree passes.
- The proposed file differs from the current file on exactly lines 23, 25, 27, 31 and 61. Both are 293 lines, so no line number moves.
- The five "line as it stood" blocks in `SUPERSEDED-ADDITIONS.md` are byte-identical to the current lines 23, 25, 27, 31 and 61.
- The history file is 838 lines, as claimed, so the append point is right.
- The three ledger rows exist, and the quotations in line 23 match them character for character, including the curly apostrophe in "don’t".
- The session transcript has the question verbatim: "Which do you mean: each cell is one fixed spot, the same as a pixel or voxel, or "cell" is the whole canvas?". The next user turn is exactly `1st`. The two readings quoted in W-093's `input` match the transcript.
- The session's earlier sentence, "Expression is what sits at each spot and changes", is in the transcript as quoted. The draft correctly keeps "changes" out of the text.
- Register check on a scratch copy outside the repository: with the proposed text and the CL-005 and CL-022 key re-pins, the register sha256 is `586162623946…`, the value DOWNSTREAM claims. The full statement check crashed in my copy because `design/THEORY-TEXT-COMPARISON.md` was missing, so I did not re-derive "62 differences". I did confirm the base register hash (`ddbe48c0…`) and that the two pinned keys are the ones named.

## Findings

### Blocking

None against Will's words. The only blocker is procedural: the version is untracked (see above).

### Should fix

1. **The settlements and the draft disagree.**
   - `SETTLEMENTS.md` (head, written after the draft) settles the lines 23, 27, 49 and 102 items as "stays".
   - `TC-038-DRAFT.md` and `DOWNSTREAM.md` still say those items are "for his word" and "his call", and the "twelve items" count still stands.
   - Someone reading only the TC will think Will is being asked about them.
   - Fold the settlements into the TC, or mark them as proposals, before it is applied.
   - The ledger row the settlements cite (`dec-20261110-reconciliation-is-the-sessions-job`) says only that the session does the reconciliation and brings him genuine forks. It does not authorize the head to decide theory text.
   - The settlements leave text unchanged, so the risk is small. They should still be worded as agent proposals, not as settled.

2. **Line 61 is the one new agent word, and it makes the sentence inconsistent.**
   - The sentence now reads "An expression is compatible with A when it can be placed in A's space at all."
   - The same line says "departure is still measured from the surface at the cell's current height" and "the ray from A through the cell". Compatibility is now predicated of an expression while departure is predicated of the cell.
   - The reason given, "a cell is a spot of A's space, so it is not 'placed in' it", is agent inference. Will did not say it.
   - The earlier approved word was "Content", which W-018 dropped, so there is no approved word to restore.
   - Recommend making option 4 (leave the sentence or archive it whole) the default, and offering "An expression" only as the alternative. At present the recommended option 1 applies the agent's word by default.

3. **Line 23 removes more of W-018 than SETTLEMENTS says is superseded.**
   - SETTLEMENTS says W-018 is superseded "only in 'ditch expression altogether'", and that "expression shouldn't be considered a unit" agrees with W-093.
   - The proposed line nevertheless drops "expression shouldn't be considered a unit" and "content goes too" from the quotation and archives them.
   - What stays is only his last sentence, plus the agent sentence "expression and content are no longer units".
   - Either keep the quoted clauses that are said to agree, or admit that the cut is wider than the settlement. The archive entry should then say why.
   - The draft does list this for his word (option 2), but the default text does not match the settlement.

4. **The line 23 insertion mixes agent text into an approved line.**
   - The inserted text is "Asked "…" (the session's question), Will: "1st"."
   - It is labelled and quoted correctly, and I accept it as the draft's one session sentence. Without it "1st" is unreadable.
   - But `[W-093]` now tags a run containing two ledger statements that are not rulings (the pixel/voxel remark and "cell is essentially the fixed canvas right?"), plus the question.
   - The sentence "cell is essentially the fixed canvas right?" can read as the whole-canvas reading, which is the reading he did not choose. The "1st" is the disambiguator, so the order must not change.
   - Suggest a one-clause note that the first two quotations are statements, not rulings.

5. **Line 27: the bullet's own terms are now mixed.**
   - The bullet says "expressions may sit exactly on the surface" and then "A cell is never level with A … is not an occupant … The cell domain is height < 1". One bullet now uses expression for what sits and cell for the domain.
   - SETTLEMENTS' reason, "the occupant is what sits; nothing sits at height 1", is reasonable.
   - The text still reads "cell domain" and "occupant domain" as if cells were the occupants. At least say so in the TC, not only in LINE-TABLE.

### Notes

- **Restoring S49 and S54 "expressions" is accurate as a word.**
  - S53 line 27 reads "expressions may sit exactly on the surface…[S49]".
  - The superseded-file entry for line 31 reads: "the cells present at the moment…; 'expressions' before TC-020".
  - But those approvals defined expression as "how content manifests relative to A" (S47). Content is gone, so the word comes back without its definition. That is fine, because Will's "what sits in the space" supplies a meaning, but the record should not imply S47's definition is restored.
- **W-093's `scope` says it "supersedes" parts of W-018, yet the same row says that whether the rest stands is for his word.**
  - The partial-supersession claim is agent reasoning. It is labelled as the session's wording, which is enough.
  - The `topic` ("expression is the word for what sits") draws on his 2026-11-10 words, not on "1st". The `verbatim` field is correct as `1st`.
- **The moving-cell items are correctly left to #138.**
  - Lines 25 ("one point per moment at which it is present"), 35, 61 ("current height"), 273 and 275 are the pictures of cells moving. None of them is touched, apart from "current height" riding along on line 61.
  - Line 25 keeps the tag [W-018] on a sentence the draft shortened. That is acceptable because the shortening only removes the occupant clause.
  - I did not open tracker #138 to confirm the issue exists and matches that scope.
- **DOWNSTREAM's register claims are plausible.**
  - CL-005's key `6db2e02104ce6731` and CL-022's key `10706e49759d33e8` are the ones pinned in `theory/CLAIMS.jsonl`.
  - After re-pinning, the register hash reproduces.
  - The 62-difference count and the snapshot pins in `check_all.py` I did not rebuild.
- **No application leakage.** No pixel/voxel physics is added to the text. The statements about gradients of energy and coordinate transformation are kept out. "Voxel" is not in the proposed text beyond Will's own quote.
- **Adversarial case.** I tried applying the diff and the history block together as a bad input. The diff is exact and context-sensitive, so a stale base would fail `git apply --check`. The history append has no anchor check besides "838 lines" and the file hash, which is stated in the block. Re-run `--check` after any other edit lands in the same files.

## Answers to the five questions

1. The text says only what his words say, plus the flagged rewordings. The agent additions are the labelled question on line 23 and the "An expression" on line 61. Nothing in the text says expression changes, has charge, or that at most one expression sits at a spot. I found no unflagged theory sentence.
2. The rewordings at 25, 27 and 31 are faithful. Line 61 is the draft's own word (should-fix 2). Restoring "expressions" is accurate for the word (checked against S53 and the TC-029 history entries).
3. The settlements are sound in effect, since they leave text unchanged. They are not recorded as agent proposals in the TC (should-fix 1). The moving-cell items are correctly left to #138.
4. W-093 `verbatim` is `1st`, as typed. The question is quoted exactly. The "1st" is in the ledger row, and the session's contributions are labelled.
5. The archive block is verbatim, the diff applies, and the file stays at 293 lines.
6. The register claims are plausible (CL-005 and CL-022 pins confirmed; hash reproduces; 62 not re-derived).

## What I did not check

- The full 62-difference result and the snapshot pins in `check_all.py` and `test_claims_register.py`.
- Any Lean file and every other carrier in DOWNSTREAM §1 and §2 (I read the table, not the lines).
- That tracker #138, #139 and #141 exist and have the stated scope (the tracker was not read).
- The LINE-TABLE rows for the nine other lines, beyond the five changed lines.
- Whether "pixel/voxel" is the right wording to appear in the theory text at all. That is Will's call and is listed in the TC.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The TC-038 draft (tracker #136), untracked, on the working tree over `6dc5ee2`, pinned by sha256. TC-038 was applied at the seal (`de2e8b1a`), and its "Revised 2026-11-11 by the head after review" note records the fixes. I read the applied text at `theory/CURRENT-POSITION.md` lines 23, 25, 27, 31 and 61, and `theory/changes/TC-038-a-cell-is-one-fixed-spot.md`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| Process blocker (untracked) | closed | Committed in `de2e8b1a`. This recheck reads the committed text. |
| 1. Settlements against the draft | closed | TC-038 line 17: "The settlements in `SETTLEMENTS.md` are the head's proposals, put to Will with the apply question, not decisions". |
| 2. Line 61 agent word | closed | Line 61 is left unchanged ("A cell is compatible with A when it can be placed in A's space at all."). |
| 3. Line 23 cuts more of W-018 | closed | Line 23 now keeps W-018's quotation whole and adds W-093's words before it. |
| 4. Statements under the W-093 tag | **not closed** (low) | `CURRENT-POSITION.md:23` still tags with `[W-093]` a run that holds two statements ("i'm pretty sure that expression is still the word …" and "Pixel/voxel sounds good. … the fixed canvas right?"), the session's question, and "1st". Neither line 23 nor TC-038 says that the first two are statements, not rulings. TC-038 line 34's "three statements, not rulings" is about other words. Fix: add one clause to TC-038, as a dated note: "On line 23 the first two quotations are statements, not rulings (ledger `dec-20261110-expression-sits-cell-is-unit`, `dec-20261111-pixel-voxel-cell-canvas`); W-093 is "1st"." A note on line 23 itself would be theory text, so it needs his word. |
| 5. Line 27 mixed terms | closed | TC-038 line 17: "Line 27 now reads "expressions may sit" beside "cell domain" and "occupant"; read with W-093, the occupant is what sits". |

RECHECK: 1 open
