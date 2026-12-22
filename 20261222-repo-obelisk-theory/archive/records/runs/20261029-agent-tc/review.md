# Review: TC-026 (an agent moves cells toward a target pattern; it is not a cell)

tracker #101. Reviewer: starscream. Owner: alpha-trion. Reviewed: `theory/changes/TC-026-an-agent-moves-cells-toward-a-target.md` and the `theory/changes/README.md` index row, as committed at **710f0c0** on `claude/obelisk-head-2-a53011`. The carriers are byte-identical between `fe9c30e` (the commit the record read from) and 710f0c0. The only other change in that span is the W-056 row in APPROVALS.jsonl. All checks below ran on `git archive` exports of 710f0c0, fe9c30e and main (13afad7) in my scratchpad. Nothing in the repository was edited except this file, and nothing was committed.

## Verdict: PASS WITH CHANGES

The record is careful. It keeps Will's "3" apart from the head's wording of reading 3, keeps the old words in place, proposes no motion law, no persistence rule, no target dynamics and no count of agents, and leaves Core.lean alone with sound reasons. The register-row list is complete: 13 rows mention agents, and I found the same 13. Four things must change before the head applies it. One of them is a check that the commit 710f0c0 has already broken (F1).

## Findings, by severity

**F1 (medium; already live on the branch). Committing the record moved the research checker's pinned document set, and the record does not say so.** `research_contract.current-edition.json` `checkedDocuments` pins `count 112, sha256 b6d1f408…` (file lines 127–135). `test_research.mjs` lines 24–27 assert that pin. Every earlier change record has needed a re-pin here: the pin history in the same block lists TC-022, TC-023, TC-024 and TC-025, one each. I recomputed the set from the definition in that block, using `git ls-tree` with `program_scope.json` and the run-folder pattern. My result matches the committed pin exactly at 0a7d9fe and at fe9c30e (112, `b6d1f408…c1d1c9`). At 710f0c0 it is **113, `974fd4c16366c3a1b6679486a4faa2a08dd3ca1546cef4f8ada194b223c3f778`**: the added path is the TC-026 file. So `test_research.mjs` now fails on the branch. Its "Tests and checks" item 4 (record line 211) catches the index row as something that "applies already, to the draft". It misses this pin, which is in the same position. Change: the head re-pins `checkedDocuments` (count, sha256, a pin-history entry naming TC-026 and tracker #101), and the record adds this to item 4. I could not run the node test itself (see "Not checked"). The finding rests on the recomputation, which reproduces the existing pin byte for byte.

**F2 (medium; would fail on application). THEORY.md line 20 is not in the preamble; it is in §1, which has its own section digest.** Record line 209 says "line 20 is in the preamble, which only the whole-file pin covers". In fact `## 1. What the model represents` starts at THEORY.md line 7 and runs to line 21. Its digest `683c7047…` is pinned in `tc020CarrierRefresh.sections` (contract line 96), and `check_research.mjs` lines 155–160 enforce it. I hashed the sections with the checker's own regex: line 20's text lies in §1, line 59's in §3 and line 164's in §5. Applying the line-20 note without a §1 digest in the new `tc026Refresh` block would fail with "Theory section changed: 1. What the model represents". Change: list §1 beside §3 and §5 in item 2.

**F3 (medium; fidelity). Three proposed notes settle the question they then put to Will.** The notes for CURRENT-POSITION 35 (record line 76), THEORY 59 (line 92) and the CL-194 `tc_applied` text (line 139) all say: "The clause 'to some varying degree, that content is expressed' has no cell counterpart in that reading". That is a finding about meaning, and it is the open question. The record's own "does not decide" list (line 191) and Question 2 (line 220) ask whether the clause has a cell counterpart, for example how active the cells are. It also sits badly with W-054's binding, which says the definition "keeps its form with cells in place of content and expression as the things worked on". A kept form would carry the clause. Change, in all three places: "The reading put to Will does not mention the clause 'to some varying degree, that content is expressed'; whether it has a cell counterpart is not yet said." With that wording, Question 2 is clearly needed rather than already answered.

**F4 (low–medium; fidelity). The notes on the old cluster field and edge read them over to cells, and that carries over a condition that no ruling supplies.** The SIGNATURE 64 note (record line 107) reads: "For cells, an agent's relation to cells is the set of cells it moves". The ONTOLOGY.json notes (line 115) read: clusterOf "for cells this edge reads as the cells an agent moves", and recognizedBy "for cells, the pattern is the motion of the cells it moves…". The C-037 proposal (line 142) reads: "a locked cluster would be the cells an agent moves". Σ-F26 is `cluster_nonempty`, and `clusterOf` has `"out": "1..*"`. Read over to cells, these say that every agent has one definite set of cells and moves at least one. The record's own Option 3 sketch (line 168) marks exactly that as "ADDED: no ruling says an agent moves at least one cell". Change: say that these fields and edges encode the old unit and do not carry over to cells, as the TRACE 72 note already does, rather than giving them a cell reading.

**F5 (low; completeness). Lines that speak of agents but are missing from the list.** Line 38 says every line in the carriers and their companions was searched, but the following were not listed:
- `formalization/ONTOLOGY.md` line 54, a mermaid edge label: `AGT -- "associated content (1..*); referent open, D4" --> CT`. It says "referent open, D4" and is stale in the same way as line 134.
- `formalization/ONTOLOGY.json` `cell_rulings_2026_10_22.scope` (line 1610): "Open: D2, D4, D5, … D15." D4 and D15 are now answered.
- `formalization/SIGNATURE.md` line 35: the note is appended to the definition column, but the basis column of the same row still ends "referent open." Both cells need it.
- These need no change but are missing from a list that claims to be complete: SIGNATURE.md 74 (Σ-F7 "Agents, L1 and L2 are not part of a configuration"), TRACE.md 35 ("no agent computation") and 104 (inventory), `design/THEORY-TEXT-COMPARISON.md` C8–C10 (location rows), and the historical duplicate `theory/formalization/lean/Obelisk/Core.lean`. That duplicate is byte-identical to the live file and marked historical by its README, and the sweep did not cover it. `formalization/draft/L2.lean` line 19 is consistent and also not covered.
- Application side, next to the `planted_agents.py` flag: `package/viewer/src/app.js` lines 126–149 use "agent" in the older scenarios ("Agent control u differs per agent", "One agent", "two agents"), in the cluster sense. Same vocabulary collision; flag only.

**F6 (low; the record's own prose, not proposed carrier text). Three sentences go past W-054.**
(a) Line 28: the agent "is not a point or a region anywhere in the picture." W-054 says it is not a cell, not one cell and not a cluster of cells. Whether an agent has any place in the geometry is not decided, and that belongs in the "does not decide" list.
(b) Line 32: "an agent that does its work" and "an agent's work". In this theory "work" is a technical quantity (THEORY §9; supplied work and required work are distinct from activation and from change in residual volume). Say "an agent that moves c1 toward t1".
(c) Line 189, inside the "does not decide" list: "Evidence for an agent is a disturbance-and-return pattern across moments". This is stated as settled, and it is in effect a detection criterion. The Consequences table (line 232) repeats it. Write "a disturbance-and-return pattern across moments is the natural kind of evidence, for the application to declare; no criterion is adopted."

**F7 (low). The "does not decide" list covers all five items the brief named, plus more, but misses three points.**
- Whether an agent, or its target pattern, is part of the full predictive state. CURRENT-POSITION line 31 already says "A target or response variable affecting subsequent behavior belongs in the specified state or an explicitly conditioned application input". An agent's target affects later behaviour by definition. So "not part of a configuration" is settled, but "not part of the state" is not, and the record's "an agent is not in the configuration" should not be read as the latter.
- Whether agents are, or belong to, the governing dynamics of THEORY §9.
- How agents relate to activation beyond S48's sentence. W-055 keeps L2 supplied; whether an agent's moving bears on activation is unspecified (standing fact).

**F8 (low; Option 3 sketch only).** `target : Agent → Label → Place` (line 169) gives every agent a target place for every label. That pre-empts "What the target pattern covers" (line 192), which the record says is open. The sketch is labelled not built and not proposed, so this matters only if it is ever built.

## The seven checks of the brief

1. **Completeness.** All 13 register rows found (my JSON scan returned the same 13 ids). Every CURRENT-POSITION and THEORY agent line is listed, and the line numbers and old texts match 710f0c0. Formalization companions: see F5.
2. **Fidelity.** No motion law, no persistence rule, no target dynamics and no count of agents is added. Will's word is quoted as "3", and the quoted reading is attributed to the head ("choosing the reading put to him as"). Exceptions: F3 and F4 in the proposed carrier text, and F6 in the record's prose.
3. **"Does not decide".** Correct as far as it goes. Additions in F6a and F7.
4. **Pins** (each confirmed by reading the check code):
   - CURRENT-POSITION 31, 35, 37, 122 and 271 are refused-line entries in `test_claims_register.py` lines 435–442.
   - Line 247's row key is live, so a note would turn it into a newly refused line. That follows from `refuse_noted`, lines 1059–1089.
   - `KNOWN_REGISTER_SHA256` (line 396) and `check_all.py` `REGISTER_SNAPSHOT` (line 74) agree at `102a579c…`.
   - The Core.lean sha256 `30ba2e17…bc29` matches `SOURCE-MANIFEST.json` line 47, and `check_proofs.py` line 341 fails on any byte change.
   - `requiredConcepts` pins "A theory-level agent remains attractor-based" in CONNECTED-RESEARCH, and the proposed insertion keeps it once.
   - The `test_state_clarifications.mjs` phrase is kept.
   - The `addendum` form follows the TC-025 precedent (CL-035, CL-203).
   - Option 2's need for `rules_on` is confirmed by `apply_rulings`.
   - Wrong or missing: the §1 digest (F2) and the documents pin (F1).
5. **C-037 and the stale Lean `Agents`.** Rightly handled: flagged, notes beside, no hand edit to the register row or to the preserved bytes. No `.lean` file uses `Agents`, `GoalDirected`, `nestedIn` or `cluster_nonempty` outside Core.lean, and `claim-map.json` and `claims-bindings.json` do not cite them. `check_proofs.py` passes at 710f0c0. The proposed C-037 note's own wording falls under F4.
6. **Questions for Will.** Both are plain words. Each quotes his own words, uses no labels, and offers a picture. Question 2 is needed, all the more once F3 is fixed. Question 1 is reasonable and correctly marked as not blocking. Its example (the smaller agent moves some of the same cells toward part of the bigger target) leads a little, but the question offers "or should that sentence wait".
7. **`claims_register.py check` at 710f0c0** (read-only commands only; `build` was never run):
   - Plain `check` exits 1 with one line, "theory/CLAIMS.jsonl is stale". The output is identical at fe9c30e and at main 13afad7, so this is the known accepted state. `check_all.py` accepts it because the register sha256 equals the pin.
   - No "TC-026 missing from index" error. The index check passes.
   - Adversarial runs: deleting the README row brings back `theory/changes/README.md: TC-026 missing from index`, and setting `status: aplied` is rejected. So the checker would have caught a bad record.
   - `--statements`: 59 differences, differences sha256 `cf97c224…`, the same as at fe9c30e and as `check_all.py`'s pin.
   - `--citations`: PASS.
   - `unittest test_claims_register test_check_all`: the same 2 failures and 17 errors at fe9c30e and at 710f0c0, with an identical list. They come from my export having no `../experiments` sibling, plus the existing `cells` claim-map row. None is new.

## Not checked

- `node --test test_research.mjs` and `check_research.mjs` were not run: `markdown-it` is not installed anywhere on this machine, and I do not install packages. F1 and F2 rest on recomputing the hashes with the checker's own definitions and regex. Those recomputations reproduce the committed pins exactly.
- `python -m pytest package/tests`: pytest is not available in either python3, and the record touches no package code.
- Lean: no Lean file changed, so I did no rebuild. The record makes no Lean verification claim, and the Option 3 sketch is declared not built.
- I did not see the full message as put to Will, because the records hold it only with ellipses, in W-054's scope field. The picture `q3-what-is-an-agent.png` was viewed.
- H-005's source (outside this checkout).
- The tracker itself: I had no tracker read tool in this session. Issue #101 is taken from the brief.

REVIEW: pass with changes (8 findings)

## Recheck at 80e173e

tracker #101. Scope: `git diff 710f0c0 80e173e -- theory/changes/TC-026-an-agent-moves-cells-toward-a-target.md`, which is the only file the commit changes (86 lines). Read as a word diff, then the "Questions for Will" section in full. Re-ran the read-only checks on a `git archive` export of 80e173e:
- Plain `check`: only the known "stale" line.
- `--citations`: PASS.
- The header still parses: no index or status error.
- Document-set recomputation: 114.

**Verdict: PASS.** All eight findings are closed. Nothing added goes past W-054. Two wording nits remain (R1, R2). Neither blocks application.

| finding | status at 80e173e |
|---|---|
| F1 document pin | Closed as a record. Item 4a records 112 → 113 (`974fd4c1…`) with this file and 113 → 114 with TC-027's, as the head's re-pin at application. Item 4a says the 114 hash "has not been computed". It has: at 80e173e (and at 0d322ec) the set is **114, sha256 `59151b417683026cd0bddd95753c92ab03d9996eeb58a77cf4cccb13b9b5f92a`**. The head can pin that value directly. `test_research.mjs` still fails on the branch until then. |
| F2 §1 digest | Closed. Item 2 lists §1 (lines 7–21, `683c7047…`) with §3, §5 and the whole file, and marks the correction. |
| F3 "varying degree" | Closed. The three notes (CURRENT-POSITION 35, THEORY 59, CL-194) now read "The reading put to Will does not mention the clause …; whether it has a cell counterpart is not yet said", and Question 2 is the open question. |
| F4 old cluster fields | Closed. SIGNATURE 64, ONTOLOGY.json `clusterOf`/`recognizedBy` and the C-037 proposal now say the old fields encode the old unit and do not carry over. The "GoalDirected reads …" cell gloss is gone. The ONTOLOGY.md 54 label keeps "(1..*)" as old words, which is acceptable because its reason says the edge does not carry over. |
| F5 missed lines | Closed. ONTOLOGY.md 54, the cell-rulings scope and SIGNATURE 35's basis column now have notes. The no-change rows are listed. The viewer is flagged for ratchet. The header and Consequences are updated. |
| F6 prose past W-054 | Closed, (a) to (c). The "place in the geometry" point moved to the "does not decide" list. "Work" was removed, with a reason given. The evidence wording is now "natural kind of evidence, for the application to declare; no criterion is adopted" in all three places. |
| F7 does-not-decide | Closed. The full state as against the configuration (CURRENT-POSITION 31 quoted correctly), the governing dynamics, and activation are all added. |
| F8 Lean sketch | Closed. `target` is now defined only on `targetCells g`, `movesCells_nonempty` is dropped, and `movesCells` is marked ADDED. Still not built and not proposed. |

The new "does not decide" items and notes stay within W-054. They only mark things as undecided, or restate W-054's own "not a cell, not one cell and not a cluster of cells". The only new substantive item is Question 3.

**Question 3 ("Which cells an agent moves").** It is warranted. It is the open point F4 exposed: whether an agent has one definite group of cells, and at least one. Every reading of the old `cluster`/`clusterOf` fields over to cells would need that answer, and the Lean sketch now leaves it as data. It is in plain words with no labels. It is not needed for applying Option 1. It is also adjacent to S47 ("Whether agents persist across moments is empirical"), so it should be put as a question of meaning, not of persistence. Two nits:

- **R1 (low).** The sentence is garbled: "one definite group of cells that it moves, at least one cell, or can …". Suggested: "Does an agent always move one fixed group of cells, at least one, or can the cells it moves change from one moment to the next, or be none at all for a while? Or should this wait until it is needed?" The last sentence mirrors Question 1's option to defer, which suits a question that blocks nothing.
- **R2 (low).** The section's lead-in still says "Both would be put in plain words, with a picture, one at a time". It should now say "All three". Item 4 under Tests also still carries the "Proposed row, for the head to add when committing", which the head already added at 710f0c0. It is harmless, but it is history now.

Not rechecked: lines of TC-026 outside the diff (unchanged since my review at 710f0c0), and the node research tests (same reason as above).

REVIEW (recheck): pass
