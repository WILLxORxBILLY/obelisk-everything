# Results: tracker #212, Will's answers to the eighteen-item list carried

tracker #212. Agent-written 2026-11-13 by a subagent of the head session `b7231f99`, in the fix pass of review findings 1, 2, 3, 4, 6, 8 and 10 (`review-212.md` in this folder). Nothing here is a ruling of Will's or takes one. The brief is `brief.md` in this folder. TC-042 (`theory/changes/TC-042-answers-of-13-november.md`) is the results record for the theory changes, with its own verification section.

## Commits

- **`967fb327`** (branch `claude/head-b7231f99-20261113`, from `main` at `98cc235a`; 53 files). It carries his pasted answer (ledger row 472):
  - TC-042 and APPROVALS W-099 to W-102: the top point as pasted, with its differences from the approved text stated and not resolved; his sentence on the right-angle cast and his words on "fixed" as a coordinate transformation; the rows H-001 to H-017 kept as pointers (tracker #48).
  - Dated notes: the even split as his meaning, the step-by-step rule as read from item 3, "a fixed place" beside 18 lines picturing cells moving (tracker #137), TC-031's notes kept (#155), D1 to D7 retired (#5).
  - The claims register resynced (354 rows), and the research pin moved to 355 documents.
  - ConeDynamics out of the build root (#140). The Hermes comments route ended in CLAUDE.md, with a note in `records/hermes-comments/LOG.md` (#151). The literature note (in `records/runs/20261113-cone-state-space/PRIOR-ART.md` and C-080).
  - Will's two Gemini exports filed as held sources under `research/handoffs/`. `ANSWER.md` (#156). `TESTING.md` on the viewer lane. Ledger rows 472 to 474.
- **The fix pass** (this page, uncommitted). The head commits it.

## The review

`review-212.md` (`starscream`): pass with changes, 10 findings, none blocking.

## The fix pass, finding by finding (2026-11-13, uncommitted)

1. **Applied.** In `CLAUDE.md`'s paragraph "Hermes's comments: route ended", the sentence "The folder never existed on this machine and no comment was ever logged, so nothing is lost; `records/hermes-comments/LOG.md` is kept as history." is replaced with the reviewer's wording. The new text says the folder existed before the reset of 1 November and held one unread file of 1,542 bytes (tracker #151; `STATUS.md`). Not applied: the optional gloss on the W-064 paragraph above it, because this pass was limited to the Hermes paragraph and his pasted words name "the CLAUDE.md paragraph". Left for the head.
2. **Applied.** In `theory/APPROVALS.jsonl`, W-078's `binding` ends with the reviewer's dated note: the route is ended by item 3 of his paste. No other field or row changed, and no new key was added. The claims register is unchanged (`check` PASS, 354 rows, sha256 `e4303b2e…` as pinned), so no resync was needed.
3. **Applied in part; the rest listed.**
   - Notes added, in the item-6 form: in `theory/formalization/LEAN.md` §8, at the end of the bullet "What the witnesses state" (line 324 at `967fb327`). In `theory/proofs/claim-map.json`, a field `note_2026_11_13` on the claims `cells` and `cell-rules`. The `cell-rules` field also covers its `ADom` assumption, which is a string in a list and cannot carry a field of its own. No summary or assumption changed.
   - `theory/THEORY.md` lines 292, 298 and 299 are not noted. They are listed under TC-042's "Not noted, and why": `THEORY.md` is pinned whole by `tc042Refresh`, and this pass was not to touch the research contract.
   - TC-042's item 6 records both.
4. **Applied.** The question drafted for Will in TC-042's "What stays open" is reworded as the reviewer gives it, without the label, and marked next in his one-at-a-time queue. A dated note says why.
5. Not this pass's: the head does it (ledger rows 473 and 474, and the README count).
6. **Applied.** `ANSWER.md` ends with the reviewer's dated note on rows 473 and 474. Whether #156 closes is the head's to record.
7. Not this pass's: the head sets `atCommit` at the commit.
8. **Applied: comments and printed wording only.**
   - `.github/scripts/claims_register.py`: the docstring, two comments, and the statement check's printed line now say the 17 rows are kept as pointers (W-102, TC-042; tracker #48). The printed line is now `(H-001 to H-017: records outside this repository, kept as pointers (W-102))`.
   - `.github/scripts/records_index.py`: the closing sentence of the start-here section now names the refused lines as the statement check's known failure, and W-102 for the pointer rows.
   - `records/runs/INDEX.md` was not regenerated. It was out of date before this pass, because run folders were added after it was written, and other agents are adding folders now. It still carries the old sentence.
9. Not this pass's: the head writes `STATUS.md` and row 472's disposition.
10. **The bundled nits.**
   - (a) **Applied.** Both Gemini `PROVENANCE.md` files now quote the list's item 13 verbatim, labelled as the head session's wording, in place of the made-up quotations. A dated correction note follows.
   - (b) **Applied in TC-042.** Its line on W-101's source now cites transcript line 3973 of session `62d1a55c` (message `cdb781ac-feb2-4170-a3ae-126d483ac003`, 2026-11-10T22:14:51.302Z). This pass re-checked it: his typed text is in that message byte for byte, after the message's system reminders. Not changed: W-101's `input` in `theory/APPROVALS.jsonl` still says "not machine-checked", because this pass's APPROVALS edit was limited to W-078. Left for the head.
   - (c) Not this pass's: the head tells Will in one line.
   - (d) **Applied:** `brief.md` and this page.

## Checks (on the fix pass's working tree, 2026-11-13)

- `python3 .github/scripts/check_docs.py`: PASS. It counted 1136 Markdown documents, which includes untracked files that git does not ignore. That count takes in this page, `brief.md`, and another agent's new run folder.
- `python3 .github/scripts/check_proofs.py`: PASS.
- `python3 .github/scripts/claims_register.py check`: PASS, 354 rows (195 approved, 45 retired, 114 unapproved). `check --citations`: PASS; register sha256 `e4303b2ec86f2235554f9f6be61cb75ebcd966308cf4670f792b91b19281faa2`, unchanged.
- `check --statements`: exit 1 with 19 differences, all refused, as pinned. The differences sha256 is `3d63cb52…`, and both maps are `16f21754…`, the values `check_all.py` pins. The pointer-rows line prints the new wording.
- `cd .github/scripts && python3 -m unittest test_claims_register test_check_all test_check_proofs`: 141 run, OK, 17 skipped (the canonicle-era fixture tests; `../experiments/register` is absent).
- Also run: `python3 -m unittest test_claim_succession test_reconciliation_bindings test_check_docs`: 19 run, OK.
- `node .github/scripts/check_research.mjs`: PASS, with pinned documents 355 and sha256 `b48ce710…` (unchanged). `node --test .github/scripts/test_research.mjs`: 18 of 18 pass.
- `records_index.py` has no tests. Its build runs, and the new sentence renders. `--check` reports INDEX.md out of date, as it did before this pass.

## Not run, not checked

- Lean: no Lean file is touched by the fix pass, and nothing was built. The lake build figures in TC-042 are that record's, not re-run.
- `check_all.py` (with its viewer lane) and `make check`.
- The tracker: not read or written by this pass.

## Left for the head

- Findings 5, 7, 9 and 10c, and the optional part of finding 1.
- W-101's `input` ("not machine-checked").
- TC-042's item 7 bullet still says the register script's docstring and printed line "would retire them". That described the script when TC-042 was written; the fix pass has since changed that wording.
- Regenerating `records/runs/INDEX.md` (`python3 .github/scripts/records_index.py`) at the commit.
- Whether tracker #156 closes.

STATUS #212-F: findings 1, 2, 3, 4, 6, 8 and 10 (a, b, d) applied, uncommitted; 3 partly listed rather than noted (THEORY.md pinned); checks pass as before (statement check: 19 refused, as pinned).
