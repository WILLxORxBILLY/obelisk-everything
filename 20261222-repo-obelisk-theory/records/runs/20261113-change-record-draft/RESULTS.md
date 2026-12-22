# Results: the review of TC-043 applied (tracker #213)

tracker #213 · agent-written 2026-11-13 by an alpha-trion subagent of the head session `b7231f99` · on the head's third brief (`brief.md`, "Third brief") and the review `review.md` (starscream; pass with changes, 13 findings)

Nothing here is a ruling of Will's. His words are quoted from `AS-PUT-TO-WILL.md`, which copies them from the head session's transcript by script. No Lean file changed and nothing was rebuilt or downloaded.

## Commit A: records only

No line of `theory/CURRENT-POSITION.md` changed.

- **Finding 1, what he read.** `AS-PUT-TO-WILL.md` (new) holds, byte for byte, the head session's messages at transcript lines 5290 and 5306, his typed messages at lines 5300 and 5310, and, after the review, the session's question and buttons at line 5858, its message at line 5863 and his answer at line 5867. A script wrote it and read it back, and each block equals its source. Corrected to say that he answered the session's shorter rewording, not the record or its plain-word list: `PLAIN-WORDS.md` (the note at the top); W-103 `topic` and `input`; W-104 `topic` and `input` (2) (the `topic` is not in the review's list, but carries the same claim); TC-043's ruling line, its "Applied" paragraph, its authorship paragraph and a note under "Will's ruling (verbatim)"; `theory/current.md`, `theory/decisions.md`, `theory/changes/README.md`, `PANEL-BRIEF.md` and `FORMAL-STATEMENT.md`. Each correction is dated and gives the old claim. The ledger row for line 5300 is the head's: `dec-20261113-stays-out-invalidating-question`, row 481.
- **Finding 2, three clauses he had not seen.** W-103's `binding` and TC-043 name the three clauses. They were not in the text his answer at line 5310 replied to. They were put to him at line 5863, and his answer "Yes, push it" (line 5867; ledger `dec-20261113-yes-push-tc043-with-fixes`, row 482) keeps them: approved by that answer.
- **Finding 6.** Dated notes say that C-081 to C-085 are candidate records since TC-043: `theory/proofs/CLAIM-MAP.md` (the thirty-second note), `theory/formalization/LEAN.md` (the same note) and `FORMAL-STATEMENT.md` row K5l.
- **Finding 10.** TC-043 part (b) states that its line numbers are those at the draft (211 is now 213, and 73 is now 75).
- **Finding 13.** In C-085, "Why it matters", the 45° chain to C-084's arrow is labelled "by reading, not a Lean theorem", with the reason.
- **Finding 12.** The checks were run at the commit (below). `atCommit` in the research contract stays as it is, as the brief says.
- TC-043 has a "Reviewed" paragraph listing what was done with each finding. `brief.md` records the third brief.

## Checks, commit A

Run on the working copy at HEAD `5b4cd491` with commit A's changes, before committing. The head's uncommitted ledger rows in `research/history/` were present and were not committed.

| command | exit | result |
|---|---|---|
| `claims_register.py check` | 0 | PASS, 369 rows; register sha256 `2dbc2424…` unchanged |
| `claims_register.py check --citations` | 0 | PASS |
| `claims_register.py check --statements` | 1 (by design) | 19 differences, all refused, differences sha256 `7b2325bb…` as pinned |
| `check_docs.py` | 0 | PASS (1146 documents) |
| `check_proofs.py` | 0 | PASS |
| `python3 -m unittest test_claims_register test_check_all test_check_proofs test_claim_succession test_reconciliation_bindings` | 0 | 144 run, OK, 17 skipped |
| `node check_research.mjs` | 0 | PASS |
| `node --test test_research.mjs` | 0 | 18 of 18 |
| `make check` | 0 | tests 101 OK; package 241 OK (2 skipped); verify_repository passed; operating_state passed |

## Commit B: the corrections to the approved text, and the records that go with them

tracker #213 · agent-written 2026-11-13 by an alpha-trion subagent of the head session `b7231f99`, on the head's fourth brief (`brief.md`, "Fourth brief"), resumed after the machine restart from HEAD `36580ae9`.

### The result

Six lines of the subsection "Proved results under stated encodings" in `theory/CURRENT-POSITION.md` are corrected (lines 279, 281, 283, 285, 290 and 291; findings 3, 4, 5a, 5b, 7, 8 and 11 of `review.md`). The lines themselves changed in the WIP commit `06be791d`, before the restart; this commit carries every record that goes with them. Will's word for the corrections is "Yes, push it" (2026-11-13T15:08:49.965Z UTC, transcript line 5867; ledger `dec-20261113-yes-push-tc043-with-fixes`, row 482; equal to a reply button's label, typed or clicked not shown), answering "Push it with those fixes?" after the head session's message at line 5863, whose pick was to "correct the description, trim those lines to exactly what's proved, keep the three sentences, swap the jargon for plain words, and push" (`AS-PUT-TO-WILL.md`, sections 5 to 7). That his answer approves these corrections and keeps the three clauses of finding 2 is the head's reading, carried here; the wording of each corrected line is the session's, written to that pick, and he was not shown the lines word for word.

Geometrically nothing moves. The cone, its surface, A, the places, the cast and the scale of height are where they were, and no proved result changes: the corrections make the six lines say what the theorems say, or less, in plainer words. The one change of substance is in the description of hidden information. The old line called it the part of a link between a place's distance from the centre line and its depth below A. A single place off the surface, holding all the amount m, already carries m log 2 of it, though over one place distance and depth are fixed and have no link (`checks/B/single_place.out`). The new line describes the number as it is defined: half of each place's amount where its arm down lands and half where its arm across lands, how much knowing where one half lands tells about where the other lands, the halves not told apart, times the total amount.

### What was done, file by file

- **`theory/changes/TC-043-proved-results-and-modal-reachability.md`.**
  - The "Reviewed" paragraph now says the corrections were applied on row 482; it is dated and keeps its old claim.
  - A dated finding-3 note under "Hidden information" in part (a) gives the single-place counterexample, the true description, and the plain link of item 3's start, ½ log(32/27) ≈ 0.085, which carries no hidden information. It also says the record's "hidden link between distance … and depth" is a name.
  - Item 1's plain sentence and exact hypotheses now say every place answers by the same rule (finding 5a).
  - Item 3's plain sentence and its check against the Lean now say "a pattern" at which the spreading rests, adding that uniqueness is not proved (finding 5b). The check also says why item 6's condition fails for the ring medium: its rates are read off `ringRate`, down 2 and 2/3, across 1.
  - Item 6's plain sentence now says the conclusion does not carry over round the axis (finding 4).
  - A pointer in part (c) says which lines of the block were corrected.
  - A new section, "Corrections after review (tracker #213)", gives what was put to him, his answer, the twelve changes old and new by line and finding, the check of each against the Lean, what did not change, the records changed with it, and what the brief left to the head.
  - Each corrected sentence carries a dated note with its old wording.
- **`theory/APPROVALS.jsonl`.** A dated note is appended to W-103's `binding`, approved by row 482: what was corrected and why, read as his word that the subsection stands as corrected, the wording the session's. It adds that "sharp casting" in the binding is what line 281 now says in plain words and that finding 9 is not applied. Only that field of that row changed; the old binding is a prefix of the new one, and the row was written back byte for byte in the file's own form (raw UTF-8, `", "` and `": "` separators; checked by a round trip of the unchanged row). The file is 150 rows, sha256 `f2f237890b1d8e67872eec0ed705b5c64d263722d3d7ed59ef25c30e016df7d4`.
- **`theory/changes/README.md`.** The TC-043 row's "touches" column now names the corrections and the notes, and its ruling column names row 482.
- **`theory/conjectures/C-081-…md`.** Two dated finding-3 notes: under the picture, which also says the unfolding does not lay distance along one direction and depth along the other, and under "In plain words". No statement changed.
- **`theory/conjectures/C-084-…md`.** A dated finding-3 note under "In plain words". No statement changed.
- **`theory/current.md`** (line 65) and **`records/runs/20261111-defense-prior-art/PANEL-BRIEF.md`** (line 43), finding 7. "and gives the pairing no meaning" now reads "; no meaning is given here to the pairing", with a dated note saying the limit is the record's, not his.
- **`records/runs/20261111-formal-edition/FORMAL-STATEMENT.md`**, row J6e: a dated note that "Round the axis it fails" says too much, for the reason of finding 4. This was not in the brief's list. It is the formal edition's copy of the overstatement in item 6's plain sentence, and the file is one this brief names me the only writer of.
- **`records/runs/20261113-change-record-draft/PLAIN-WORDS.md`.** Dated notes under items 1 (finding 5a), 3 (findings 3 and 5b) and 6 (findings 3 and 4), in plain words. The items' text is unchanged.
- **This folder.** `brief.md` (the fourth brief), this section, and `checks/B/`, which holds the two scripts and every output below.

### Checks, commit B

Run on the working copy at HEAD `36580ae9` with this commit's changes, before committing. The head's uncommitted ledger row in `research/history/` (row 483, `dec-20261113-go-after-restart`, and its README count) was present in the working copy, was not touched and is not in this commit.

| command | exit | result |
|---|---|---|
| `python3 -I checks/B/old_new_pairs.py <CURRENT-POSITION at cc34abe7> theory/CURRENT-POSITION.md` | 0 | the twelve replacements listed in TC-043 turn the six old lines into the six new ones exactly; changed lines 279, 281, 283, 285, 290, 291 only; 325 lines both |
| `python3 -I checks/B/single_place.py` | 0 | one place off the surface: hidden information m log 2 (0.6931… per unit), plain distance–depth link 0; one place on the surface: 0 |
| `python3 .github/scripts/check_docs.py` | 0 | PASS (local file links in 1148 tracked Markdown documents) |
| `python3 .github/scripts/check_proofs.py` | 0 | PASS |
| `python3 .github/scripts/claims_register.py check` | 1 (expected) | "theory/CLAIMS.jsonl is stale"; the register is regenerated by the head (tracker #214) |
| `python3 .github/scripts/claims_register.py check --citations` | 0 | PASS |
| `python3 .github/scripts/claims_register.py check --statements --rebuild-out <scratch file>` | 1 (expected) | 31 differences: exactly the six rows of the corrected lines would retire (CL-230, CL-231, CL-232, CL-234, CL-237, CL-238) and six would be minted (CL-239 to CL-244, at lines 279, 281, 283, 285, 290, 291, each approved under W-103); 0 statement, status or approval differences on any other row; the 19 refused lines as before; the register's sha256 stays `2dbc2424…` |

The statement check is read-only: the register is never written, and its rebuild went to a scratch file outside the repository that is not kept. It was run only to show the head the scope of the regeneration.

### Assumptions

- That "Yes, push it" approves these six lines as worded is the head's reading of his answer to a message that described the corrections and gave the pick, not the lines. That reading is carried in W-103's binding and in TC-043, and is labelled as such.
- The Lean statements are as cited in TC-043 part (a), read in the modules at the hashes in C-080 to C-085. Nothing was rebuilt, and no Lean file changed.
- The step from "a positive pattern with no hidden information" to "a folded product of a positive profile", which item 5's corrected sentence uses, rests on `sharedInfo_eq_zero_iff` and an elementary step: a positive product table equal to its own mirror is a multiple of u ⊗ u. That step is by reading, not a Lean theorem.

### What this does not establish

- No new result. In particular, it does not establish that the count of places is the only resting pattern of item 3's medium, or anything about hidden information beyond what TC-043 already lists as proved.
- Not a review. Commit B has not been rechecked by starscream against `review.md`; that is step 4 of the head's resume note.
- The claims register, its pins, `test_claims_register.py`'s line expectations and the research contract are not updated. They were not run either, apart from the read-only register checks above. Neither were the five unittest modules, `check_research.mjs`, `test_research.mjs`, `make check` or `check_all.py`. Each is left to the head's regeneration with the command of tracker #214, after which they should be run on the merged tree.

### How to check

- `git show 06be791d -- theory/CURRENT-POSITION.md` gives the six line changes. TC-043, "Corrections after review (tracker #213)", lists them old and new. `checks/B/old_new_pairs.py` checks that the list and the diff agree.
- `checks/B/single_place.py` recomputes the counterexample from the Lean definitions (`TheWall.fold`, `sharedInfo`). By hand: m/2 on each of two mirror entries, m/4 on each entry of the product, so 2 · (m/2) · log 2 = m log 2.
- `git diff 36580ae9 <this commit> -- theory/APPROVALS.jsonl` shows a single changed row, W-103, and a single field, `binding`, which only grew.
