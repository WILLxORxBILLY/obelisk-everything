# Brief: THEORY §8 place symbol, register notes, candidate lists (tracker #40)

From the lead (the Obelisk head session) to alpha-trion, 2026-10-27. Reviewer: starscream. Copied verbatim.

---

tracker #40. Worktree /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468 (HEAD 0ddb202). Read CLAUDE.md first. Do not commit, do not write the tracker, do not edit CLAUDE.md, .claude/agents/, any Lean file, the claim map, or .github/ (the research contract refresh that your THEORY.md change forces is ratchet's, afterwards). You are the only writer of: theory/THEORY.md, theory/CLAIMS.jsonl, theory/changes/TC-022-*.md, theory/changes/README.md, and records/runs/20261027-theory-place-fix/ (brief.md with this brief, RESULTS.md).

Items, all integration of rulings already on record under the change protocol in theory/changes/ (read TC-020 and TC-021 first for the convention; a TC record names the ruling it applies; no new claim, no ruling inferred): (1) THEORY.md §8: commit 21b654b changed the equation's quantifier to 'for every cell c' but left the expression placement symbol place(e); fix the symbol to the cell form consistently with TC-020's text elsewhere in THEORY.md, touching the least text that makes it consistent; (2) CLAIMS.jsonl rows CL-168, CL-170, CL-171, CL-172 are unannotated after TC-021 (#38, records/runs/20261026-carrier-integration/RESULTS.md): add the note fields in TC-021's style where a ruling on record warrants it, and say in RESULTS.md where none does; (3) the register (shadow and reach) and CURRENT-POSITION line ~271 / RULES E3 (shadow, sector, Minkowski, fin) name different candidate sets: DO NOT change either; write in RESULTS.md, in plain words for Will, the two lists, where each came from (commits and rulings), and what his answer to the open question in records/runs/20261026-carrier-integration/RESULTS.md would do to each. Never run .github/scripts/claims_register.py build (it destroys hand-added notes); you may run `python3 .github/scripts/claims_register.py check` and `python3 .github/scripts/check_proofs.py` and report their output (three errors are pre-existing: two '../experiments/register' index errors and 'CLAIMS.jsonl is stale'). Record in RESULTS.md the sha256 of THEORY.md before and after and the list of §8 lines changed, for the contract refresh. Cite tracker #40 in every file. End with one status line: FINISHED: <what changed, what did not, checks run>.

---

Round 2, from the head, 2026-10-27 (verbatim):

tracker #40, head: go ahead on CL-169 (same tc_applied note, same authority TC-020, cite its witness cell_residuals_oppose_single), and on THEORY.md line 284 in §8 ("does not compute A from the expressions"): change it to the cell wording consistently with the rest of §8, under TC-022, recording the new sha256 after. Leave line 28 (CL-002's location) alone. Update TC-022 and RESULTS.md accordingly, rerun check_proofs.py and claims_register.py check, and report the final sha256 of THEORY.md. Still no commit.

---

Round 3, from the head, 2026-10-27 (verbatim):

tracker #40, head: take your recommendation. Keep line 284 word for word; add the tc_applied note to CL-186 ("expressions" reads "cells" under W-018 / TC-020, statement unchanged, approved by Will as W-002 so kept as history). Update TC-022 and RESULTS.md, rerun claims_register.py check (must be the same three errors), report the final CLAIMS.jsonl sha256. The check_proofs failure is #42's in-progress Lean file, not yours; ignore it. Then stop; I commit.

---

Errata round, from the head, 2026-10-27 (verbatim):

tracker #40, head: starscream's review is at records/runs/20261027-theory-place-fix/review.md (pass with changes, 10). Your work is committed at 35e9bce; apply the errata in the worktree (no commit): F2, F4-F10 as the review says (F4: the record should say line 28 was left on the head's instruction, nothing more; and correct line 49's claim). F1: name Will's cylinder, Gaussian bell and "penrosing it" in the account for Will, with where each was listed (RECORD-PROPOSAL line 78) and dropped (line 227), the cylinder with its reason and the other two without one; the #38 RESULTS.md already found no primary source for the bell and "penrosing it", cite that. F3: do NOT annotate the 24 other rows; instead state in TC-022 and RESULTS.md the rule that was applied (rows annotated in this pass are those the #38 review and #37 named plus CL-169 and CL-186 found on the way), list the 24 remaining rows by id with their line numbers, and mark them "not annotated; same authority would apply; a separate pass". Add an "Errata applied" section to RESULTS.md. Rerun claims_register.py check with the committed checker (use python3 -I). Report the final sha256 of CLAIMS.jsonl and THEORY.md (THEORY.md must be unchanged at 8450c6ba...). Then stop.

---

Recheck round, from the head, 2026-10-27 (verbatim):

tracker #40, head: recheck at 8bae623 gives three new findings (review.md, appended). Apply in the worktree, no commit: R1: head the paragraph "Items the notes attribute to you", drop "your"/"you called" for the bell and "penrosing it" (no source in git attributes them to Will, per #38 review 71cd35d F2(b)), and say the cylinder was offered as a measuring boundary, not a drawing; R2: mark CL-077, CL-024 (first sentence), CL-197 and CL-039 "needs a per-row reading: 'expression' is not the cell sense here" instead of "same authority would apply", in both TC-022 and RESULTS.md; R3: say the errata are committed at 8bae623. Rerun the register check with the committed HEAD checker (python3 -I). Report the final sha256 of CLAIMS.jsonl (unchanged expected) and TC-022, then stop.
