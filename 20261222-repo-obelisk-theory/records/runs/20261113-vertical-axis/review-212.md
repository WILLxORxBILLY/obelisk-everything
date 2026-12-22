# Review of tracker #212: Will's answers to the eighteen-item list carried

tracker #212. Reviewer: `starscream` (Opus 5.5), subagent of the head session `b7231f99`, 2026-11-13. Agent-written.
Reviewed: commit `967fb32762598e942d043eb0464431d433f3b88a` against `main` at `98cc235a` (`git diff 98cc235a 967fb327`, 53 files).
The working copy later held uncommitted edits to `research/history/decisions.jsonl` (row 475) and its README. They were not reviewed. Every check below was run on content that is identical at `967fb327`, or read from that commit with `git show`.

## Verdict: pass with changes (10 findings)

The theory carrier changes match his words.
- The three new lines of `theory/CURRENT-POSITION.md` (27, 267 and 273) and W-099 to W-102 quote him byte for byte. I checked each quotation by script against the ledger and both transcripts.
- The paste is recorded as a paste everywhere.
- The item-2 differences are stated and left unresolved: L1, "state"/"vacuum", "remains", "moves into", and H1 kept apart.
- The Lean diff is comments plus one removed import. No statement changed.
- The register, proof and research checks pass, and the 19 refused lines are the same 19 fingerprints as at `98cc235a`.

No finding blocks the merge. One finding is a factual error in the rules file (finding 1). The rest are bookkeeping: coverage, stale text and attribution.

## Findings, by severity

### 1. Medium: CLAUDE.md's new Hermes paragraph states a fact the record contradicts
The new paragraph says: "The folder never existed on this machine and no comment was ever logged, so nothing is lost". The record says otherwise:
- `STATUS.md` line 125 and tracker #151's search note (`records/tracker/export-20261111/issues/i151.json`, `note_search_20261111`) both say the folder *existed on this computer before its reset*. The recovery ledgers list it on 1 November with one file of 1,542 bytes. Nobody has read that file, and whether it is a comment is not known.
- The head's own item 15 said the folder "no longer exists on this computer".

So "never existed" is wrong, and "nothing is lost" is not established. "No comment was ever logged" is true.

Exact fix: replace that sentence with
> The folder is not on this computer now. The record shows it existed here before the reset of 1 November, holding one file of 1,542 bytes that nobody has read and that is not known to be a comment (tracker #151; `STATUS.md`). No comment was ever logged. `records/hermes-comments/LOG.md` is kept as history.

Optional: line 95's agent gloss, "Hermes's comments on Obelisk reach the head by a route that does not pass through Will", now describes a route that no longer exists. Append "(no such route is in use since 2026-11-13; see below)".

### 2. Low: W-078 still reads as governing in `theory/APPROVALS.jsonl`
Will's item 3 ended the route that W-078 (kind `process`) set up. No row and no note marks that. Item 7 got its own process row (W-102), but item 15 got neither a row nor a note. Since "the latest Will approval governs", W-078 still reads as current.

Exact fix: append to W-078's `binding`
> *Note 2026-11-13 (agent-written; head session b7231f99, tracker #151, #212):* ended by his pasted direction of 2026-11-13 (ledger dec-20261113-answers-to-the-list-pasted, item 3, a paste): "End that route and update the CLAUDE.md paragraph accordingly". No folder is checked or recreated; W-064 stands.

Alternatively, add a W-103 process row with that item verbatim.

### 3. Low: item 6 ("a dated note beside each of those lines") misses lines of the same kind
The 18 notes are append-only and identical, and nothing else on those lines changed. That part is correct. But the following lines picture cells moving, carry no note, and are not in TC-042's "Not noted, and why":
- `theory/THEORY.md` 298–299: "one cell moving from (3,0,0) to (0.05,0,0.99)…" and "two cells … whose azimuths turn…". This is the same witness whose `CLAIM-MAP.md` line was noted.
- `theory/THEORY.md` 292 (arguably): "Moving farther out on a horizontal line…".
- `theory/formalization/LEAN.md` 324: "One cell moving from (3,0,0) to (0.05,0,0.99)…".
- `theory/proofs/claim-map.json` lines 1731 (`cells` summary), 1895 (`cell-rules` summary) and 2247 (the `ADom` assumption). These are the JSON twins of the `CLAIM-MAP.md` paragraphs that did get notes.

Exact fix: add the same note to each line, ``*Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090)``. In the JSON, use a `note_2026_11_13` field, as in `ONTOLOGY.json`. Or list each line under TC-042's "Not noted, and why" with its reason. A note on THEORY.md changes its hash, so `tc042Refresh` must then be re-measured.

### 4. Low: the question drafted for Will about "L1" uses a label he is not to be asked with
Line 273 now uses "L1" for places on the surface, and "L1 = 0" at A. The approved text uses L1 = 0 for "Inoperative" (line 178), and CL-228 indexes line 273 as approved. Recording this as pasted, with the difference stated, follows his "Record that exact distinction" and the brief. But the drafted question in TC-042's "What stays open" asks him about "L1" by that label. The rule of 2026-10-22 forbids labels like this in questions to Will, and it names "L3" as an example.

Exact fix: reword the draft as
> Your pasted answer about the top point gives a number that is above zero on the surface near the top and zero at the top point itself, and calls it by the name the approved text uses for whether A is in force at all (one when it is, zero when it is not). Did the paste mean that same thing, or a different quantity, such as distance from the top point?

Keep it next in his one-at-a-time queue, since the approved text now uses one name for two incompatible things.

### 5. Low: ledger rows 473 and 474 bookkeeping
All three quotations (rows 472–474) are byte-equal to the transcript, and the message ids, lines and timestamps match. The problems:
- **Row 473 claims an action that did not happen.** It has `disposition` "acted on: tracker #212, #156" and `current_paths` ["package/viewer/"]. But no file under `package/viewer/` changed in `967fb327`. The drawing labelled "z  height" is outside the repository and was left untouched.
- **Row 473's reading goes beyond his words.** It reads him as saying the drawings should label the axis "by its two ends, material and constitutive". That naming was the head's own proposal, made after his message (transcript lines 4697 and 4740), not his words.
- **The README's omission count is stale.** It still says "5 rows leave something out behind a marker". With row 474, six rows carry an `[omitted…]` marker.

Exact fix:
- Row 473 `disposition`: "answered; no file changed: the drawing labelled "z  height" is outside the repository and untouched, and the repository viewer has no such label (records/runs/20261113-vertical-axis/ANSWER.md)".
- Row 473 `current_paths`: [].
- Row 473 reading, second sentence: "Read (agent-written) as his word that, in the 3D drawing, the upright axis is not to be labelled "height"; naming it by its two ends, material and constitutive, was the head session's proposal in reply (transcript line 4697), not his words."
- README: "6 rows leave something out behind a marker (three API keys, a link to his Perplexity session, his name and computer details in a text in another assistant's voice, and an insult)".

### 6. Low: ANSWER.md is stale within the same commit
It says "you have not answered that reply … it is yours to answer". Its flag 3 says row 472 is "not committed at 98cc235a". But rows 473 and 474, his answer, are committed in `967fb327`.

Exact fix: append
> *Note 2026-11-13 (agent-written; head session b7231f99, tracker #156, #212):* after this answer Will typed "Ok well in the 3d model it just makes literally no sense to label it height???" (ledger dec-20261113-height-label-makes-no-sense, row 473) and, asked whether to drop "height" everywhere or only in the drawings, "I'm not making some new global rule. This is trivial. What next?" (row 474; an insult omitted). Read by the head as: no change to the approved text's or the records' "height". Rows 472 to 474 are committed at 967fb327.

The head records whether #156 now closes.

### 7. Low: the document pin's `atCommit` does not match its count
`checkedDocuments` now pins count 355 and sha256 `b48ce710…`, measured with TC-042. But `atCommit` stays `2987aedf`, where TC-042 is absent and the set is 354. The note says it is "to be set at the commit", and that was not done in `967fb327`.

Exact fix: set `atCommit` to the commit that carries TC-042 (`967fb327`, or the commit that lands it), as `032acfa8` did for #211.

### 8. Low: stale "undecided" wording on tracker #48 in the register scripts
These lines still call keeping or retiring the pointer rows "Will's decision" and say "a rebuild would retire them", though W-102 now decides it:
- `.github/scripts/claims_register.py` lines 22, 1494, 1565 and 1819;
- `.github/scripts/records_index.py` line 141 (it still ties a known failure to tracker #48).

TC-042 names this for the head.

Exact fix: reword to "kept as pointers on Will's pasted answer of 2026-11-13 (W-102, TC-042; tracker #48)". In line 1819, say "H-001 to H-017: records outside this repository, kept as pointers (W-102)".

### 9. Low: the arXiv visit rests on the head's reading, and Will is not told
Skyfire requested `arxiv.org/robots.txt` and the abstract page of arXiv:2504.12487 on the head's brief ("reading the abstract page is fine"). Two points:
- Under W-066, outside sites are "Never without Will's word". His item 4 asked for a reference to be added, not for a site to be visited.
- The visit is recorded transparently (PRIOR-ART.md; the crawl-delay lapse in RESULTS.md). But its authority is not recorded as the head's reading, and it is not on `STATUS.md`.

Exact fix: add under `STATUS.md` "decided for you since you last looked"
> To check the reference you asked to be added, a helper read arXiv's public abstract page for arXiv:2504.12487 once (and its robots file); nothing was downloaded or signed into. That was the head's reading of your item 4, not your word.

Also add one clause to row 472's `disposition`.

### 10. Low (nits, bundled)
- **(a) Quotation marks around words nobody said.** Both Gemini PROVENANCE.md files quote "file both" and "file both, with the email address in one blanked out" as "Will's accepted pick". Those words are neither his nor the list's. Quote the list item verbatim instead, labelled as the head session's wording: "**Your two Gemini exports:** … File both in the repository as held sources, with the email address in one of them blanked out? *My pick: yes.*"
- **(b) A quote marked unchecked has now been checked.** W-101's `input` and TC-042 line 73 say his "fixed" quote is "not machine-checked". I checked it: it is byte-equal to `62d1a55c` transcript line 3973 (message `cdb781ac-feb2-4170-a3ae-126d483ac003`, 2026-11-10T22:14:51.302Z). Cite that line. As written, TC-042 line 71 ("checked by script") and line 73 ("not machine-checked") disagree.
- **(c) The list misdescribed item 9 to Will.** TC-031's new note records this honestly, and since he answered "keep", nothing changes. Tell him in one line that the nine proof-record notes quote his W-073 words, not his activation words, and that both kinds stay.
- **(d) #212 has no run-folder brief.md or RESULTS.md.** `records/runs/20261113-vertical-axis/` holds only ANSWER.md and this review. Either name TC-042 as #212's results record in the FINISHED comment, or add a short RESULTS.md giving commits and what was not run.

## What was right, checked
- **(1) CURRENT-POSITION and TC-042.** Lines 27, 267 and 273 sit where TC-042 says. Every other line is unchanged; the old file's sha256 is `d6f9d850…6bc7`, as cited.
  - The quotes of W-100 and W-101 are byte-equal to `62d1a55c` lines 4867 and 3973.
  - W-099's quote is byte-equal to the paste at `b7231f99` line 4482. The list text is at line 4478 (`9f1d5ddc…`, 12:49:52.662Z), with nothing of his between them.
  - Each list item quoted in W-096, W-098, W-099, W-100, W-101 and W-102 is the list's text verbatim.
  - The house pattern holds: same fields, `tc` TC-042, orders 2550–2580, dated agent-written notes appended to W-096 and W-098 with no existing `verbatim`, `input` or `scope` changed, the paste labelled "(pasted text)", and the session's question labelled as the session's.
  - TC-042's derivation that the cast reaches exactly the punctured lateral surface is correct under C1 and W-020's domain, and it is labelled an agent's derivation.
- **(2) Notes.** All 18 item-6 notes and the TC-031, TC-038, TC-040, TC-041, C-054, C-059, C-061, C-066, C-072, C-080, FORMAL-STATEMENT, PANEL-BRIEF and PROTOCOL §11 notes only append; no existing text on those lines changed. PROTOCOL's D1–D7 note matches QUEUE-CUT item 8.
- **(3) ConeDynamics out of the build root.**
  - The comment-and-string-stripping comparison: `ConeDynamics.lean` and `ConeMirror.lean` are identical after stripping; `Obelisk.lean` differs only by `import Obelisk.ConeDynamics`. No `sorry`, `admit` or `axiom` was added.
  - The root imports 54 modules and 52 are outside it. No module in the root's import closure imports ConeDynamics; only `LevelMotionFacts`, which is out of root, does.
  - Adversarial checks on a scratch export of `967fb327`: re-adding the import to `Obelisk.lean` makes `check_proofs.py` FAIL ("imports out-of-root module ConeDynamics"), and deleting its `lake build` line from `reproduce.sh` makes it FAIL ("does not build added module ConeDynamics").
- **(4) Claims register.**
  - 351 to 354 rows: CL-226 to CL-228 added, none removed, 88 changed in line numbers only, 0 changed in any other field.
  - `check --statements` refuses 19 lines with the same 19 fingerprints as at `98cc235a` (compared on both exports).
  - The moved bindings (h1 CP L77, CL-011/CL-184 to line 37) point at the right lines.
  - The test edits do not weaken the tests. Three tests find lines by text and now also check the three new tagged lines. One assertion flips to `assertIn(OUT_OF_ROOT_MODULES)`, matching the move. The pins are re-measured. The `tc042Refresh` chain is right: its predecessor equals `tc037Refresh`'s successor (`8d578103…`), which is THEORY.md at `98cc235a`, and its successor (`3d25061d…`) is THEORY.md at `967fb327`.
  - Seen in passing, not this change's: the builder marks CL-226 as "superseding" S40, and CL-227 and CL-228 as superseding W-095. This is its section-candidate rule, also applied to CL-214, CL-216 and CL-218 before. It does not mean his new words withdraw S40 or W-095.
- **(5) The literature note.**
  - It says what is proved, matching the cited theorems' statements, including `cornerMap_isometry_iff` for k > 0, `mirror_eq_self_iff`, `halfMirror_fixed_iff` and `halfMirror_reflection`.
  - It says what is not proved: no indefinite form in `ConeMirror`; no theorem that `mirrorPt` fixes surface points; nothing round the axis; the base is not fixed.
  - It attributes the contrast to the paste, says only the abstract was read, and claims no novelty.
  - Small understatement, not a finding: `mirrorPt_mem_cone` is a three-dimensional statement, not only "one flat slice".
- **(6) Hermes and viewer notes.** The W-064 paragraph is kept unchanged. LOG.md's note is accurate. TESTING.md's viewer note is accurate: the lane is green only where the git-ignored `package/viewer/node_modules` is present, here as a clone. A fresh clone stays UNAVAILABLE until `npm ci`, which needs his word. Say that scope plainly when reporting item 5 as done.
- **(7) Gemini filings.** The PROPOSAL and polarity TRANSCRIPT copies are byte copies (sha256 equal to the main checkout's originals). In the review TRANSCRIPT, the original with its single email address replaced by `[email address omitted]` equals the filed copy byte for byte. The filed copies hold 0 email addresses, 0 key patterns, and no surname or phone number (counts only).
- **(8) ANSWER.md.** Every quotation of his is found verbatim in RULINGS, APPROVALS or the ledger. The drawing's sha256 (`e2df7967…`), its line 52 and its axis labels match. The explorer's slider label is at `0394ed86` `records/runs/20261028-3d-explorer/explorer/explorer-ui.js:263`. It proposes no meaning. (It is stale: finding 6.)
- **(9) Ledger rows 472–474.** Verbatim, as above. Row 472 is recorded as `owner_paste`; row 474's omission is marked.

## What I ran
- `python3 .github/scripts/check_proofs.py`: PASS.
- `cd .github/scripts && python3 -m unittest test_check_proofs test_claims_register test_check_all`: 141 tests run, OK, 17 skipped. The skips are the canonicle-era fixture tests, because `../experiments/register` is absent.
- `python3 .github/scripts/claims_register.py check`: PASS, 354 rows (195 approved, 45 retired, 114 unapproved).
- `claims_register.py check --citations`: PASS.
- `claims_register.py check --statements`: FAIL with 19 differences, all refused, as expected. The register sha256 is `e4303b2e…`.
- `node .github/scripts/check_research.mjs`: PASS. `node --test .github/scripts/test_research.mjs`: 18 of 18 pass. `python3 .github/scripts/check_docs.py`: PASS.
- Scripts that compared the quotations against the transcripts and ledger; the strip comparison of the Lean files; an import-graph walk; the sha256 and redaction comparisons; the claims-row diff; the refused-fingerprint comparison on `git archive` exports of both commits (in the scratchpad); and the two adversarial `check_proofs.py` cases.

## What I did not check
- **Lean.** I did not build anything, as briefed. The head's `reproduce.sh` was still running. In its log so far, `check/ConeDynamicsAxioms.lean` prints only `propext`, `Classical.choice` and `Quot.sound` for its declarations. That is a reading of the head's run, not my build. `ConeMirror`'s compile after its docstring edit and the full reproduce exit status were not seen. TC-042's lake build figures (8979 jobs, warning counts, log hashes) were not reproduced.
- **Other checks.** I did not run `check_all.py` (its viewer lane included) or `make check`.
- **arXiv.** I did not open the arXiv abstract. The paper's metadata and abstract are taken from PRIOR-ART.md.
- **The tracker.** I did not read it (no tracker tool here). The issue number is from the brief.
- **List items 12, 14, 16, 17 and 18.** I did not check how they were carried out: the activation-answer branch, the parked branches, the backup archive, the stray PDF's deletion outside the repository, and the cloud question. None is in this diff.
- **Uncommitted ledger work.** I did not check the working copy's uncommitted row 475 or its README edit.

REVIEW: pass with changes (10 findings)
