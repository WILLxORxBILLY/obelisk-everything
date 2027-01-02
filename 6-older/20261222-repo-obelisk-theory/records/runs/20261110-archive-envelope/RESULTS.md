# Results: the tent and the envelope measurement basis archived; the cylinder in the text

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`. Applied, uncommitted. No tracker issue.

## His words (APPROVALS W-085 to W-088, verbatim)

- W-085: "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature. if we can't figure out dynamics activation coordinate positioning etc then none of it matters anyway."
- W-086: "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact"
- W-087: "no fuckface i said nothing about L3. i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed."
- W-088: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model."

## What changed in `theory/CURRENT-POSITION.md`

- Added at line 69 (§2, after the cone's dimensions), his words only: the W-088 ruling. Which cylinder it is (radius 1, from the cone's bottom edge up to A's height) is stated only in the W-088 binding, marked as the session's reading.
- Moved to `theory/history/CURRENT-POSITION-superseded.md`, word for word, dated, with W-085 to W-087 as the reason: §2a's "outside links" paragraph (old line 100); the sentence on cells moving down the slope of the extra room (from old line 275); the drawing-rule paragraph naming the four drawings and the tent as working default (old 277); the fin paragraph (old 279); and two clauses naming drawing rules, from old line 271 (the trace paragraph: "the current viewer using the hard-max shadow" and the drawing-rule clause before it) and old line 269 ("shadow drawing rule" in a list). No word was added to the text.
- Unchanged, with no note: L3, V, the State Law, the residual space and volume L3 is defined on, H1, §5, and every L3 sentence of the trace paragraph.
- Change records: `theory/changes/TC-032-archive-tent-and-envelope-measure.md`, `theory/changes/TC-033-cylinder-is-invariant.md`; index rows in `theory/changes/README.md`; approvals W-085 to W-088 appended to `theory/APPROVALS.jsonl` (verbatim fields his words; binding text marked as the session's); `theory/claims-bindings.json` H1 pointer moved from line 73 to 75.

## Checks

- `make check`: passes (101 tests, 241 tests with 2 skipped, both verifiers).
- `claims_register.py check --statements`: failed before the change (58 differences) and fails after (60). The two new "gone" rows are CL-035 (the outside-links paragraph, now in history) and CL-203 (the trace paragraph, two clauses moved). Updating the register rows is part of the downstream work below.

## Not done (listed in `DOWNSTREAM.md`)

The other carriers that still state the tent or the drawing rules as theory: `theory/THEORY.md`, `theory/formalization/RULES.md`, `SIGNATURE.md`, `ONTOLOGY.json`, `LEAN.md`, rows of `CLAIMS.jsonl`, the claim map and bindings notes, `theory/decisions.md`, `STATUS.md`. The Lean drawing modules stay in place as history; nothing is deleted.

## Downstream carriers updated

Agent-written 2026-11-10 by a subagent of the Claude Code session `62d1a55c`, on Will's word (button "Yes, update them", ledger row `dec-20261110-update-downstream-carriers`). No tracker issue. Uncommitted. No Lean source, no file under `research/handoffs/` and no other run folder was edited. His explanations later the same day (`dec-20261110-explanations-not-new-positions`) were not used for any change.

Rule followed in every file: old wording stays, marked in that file's own history form with the date 2026-11-10 and TC-032 or TC-033; the only new sentences are his quoted words, or one plain sentence labelled as the session's (agent-written). W-087 is quoted from its second sentence on in the readable carriers ("i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed."); its full verbatim is in `theory/APPROVALS.jsonl`. Nothing about L3, V, the State Law, the residual space or volume, or H1 was changed.

### Files and lines

| file | lines (after) | change |
|---|---|---|
| `theory/THEORY.md` | 98 | W-088 in his words appended after the cone's dimensions (`*Applied 2026-11-10 (TC-033, W-088):*`) |
| `theory/THEORY.md` | 307 | dated archive note (W-085 to W-087 quoted, one labelled session sentence) prefixed to §"Conditional links with the exterior"; the whole subsection (307–325) kept word for word as history |
| `theory/THEORY.md` | 389 | dated archive note prefixed to the three hull-or-shadow sentences of the H1 section; H1 (385–387) untouched |
| `theory/formalization/RULES.md` | 3 | header gains a dated 2026-11-10 summary: §E3 archived in place; W-088 quoted; "No row of this file encodes the cylinder yet." |
| `theory/formalization/RULES.md` | 138 | the blank line under the §E3 heading now holds the archive note (W-086, W-087 quoted; the session's note; T32's "cylinder drawing" is the cylinder used as a drawing rule, which TC-033 does not make one). Lines 139–150 unchanged, so no RULES line number moves |
| `theory/formalization/SIGNATURE.md` | 53 (Σ-C1), 135 (Σ-F34) | Σ-C1: W-088 quoted, "No symbol in this file encodes the cylinder yet."; Σ-F34: archive note appended, source gains TC-032, basis gains "archived 2026-11-10" |
| `theory/formalization/ONTOLOGY.json` | `ReferenceCone.status_note` (new, W-088), `Normalization.candidates[fixedCylinder].status_note` (new: stays a candidate), `DrawingRuleCandidate.status_note` (appended), edge `conditionFor.status_note` (new), invariant `I31.status_note` (appended) | dated notes only |
| `theory/formalization/ONTOLOGY.md` | 115, 153 | diagram node labelled "archived 2026-11-10, TC-032: history, not theory"; dated note on the outside-links bullet |
| `theory/formalization/LEAN.md` | 33, 226 | Residual.lean row: W-088 note (docstrings still say candidate; `cylinderNorm` stays a candidate); T27–T32 item: archive note naming the drawing modules as mathematics and history |
| `theory/formalization/TRACE.md` | 94, 112 | dated archive notes on the W12–W17 row and on "the candidate drawing rules as conditions" (not listed in DOWNSTREAM.md; found in the sweep) |
| `theory/PROOFS.md` | 56, 58 | `exterior-links` row: archive note; `cylinder-candidate` row: W-088 note (not listed in DOWNSTREAM.md; found in the sweep) |
| `theory/proofs/claim-map.json` | one entry appended to `assumptions` of `exterior-links`, `cell-rules`, `week-facts`, `never-raises-instances`, `heredity`, `cell-admissibility`, `wedges`, `attraction`, `reach-in-sweep` (lines 608, 1756, 2003, 2245, 2441, 2809, 3121, 3467, 3522) | dated TC-032 note, the TC-030 form; summaries, statuses and `added_files` ruling fields unchanged |
| `theory/proofs/CLAIM-MAP.md` | 87, 286, 389, 412, 432, 451, 472, 494, 513, 531 | a dated paragraph before "Declarations:" in the same nine sections (TC-032) and in `cylinder-candidate` (TC-033, W-088); summaries unchanged |
| `theory/claims-bindings.json` | 176–211 | the `note` of the eight unapproved drawing claim-map bindings (`cell-rules` to `reach-in-sweep`) gains a dated TC-032 sentence. (Line 100, "CP L73" to "CP L75", was the earlier step.) |
| `theory/CLAIMS.jsonl` | see below | |
| `theory/decisions.md` | 15, 16 | two new rows, W-085/W-086/W-087 and W-088, his words quoted, summary sentences labelled agent-written; the 2026-11-04 drawing-rule row stays |
| `theory/current.md` | 23–30 | new section "Rulings of 2026-11-10 on the geometry": his words, links to TC-032 and TC-033, the two plain sentences labelled |
| `STATUS.md` | 15 | the "drawing is a parameter" bullet gains an "Overtaken later on 2026-11-10" note (W-086, TC-032; W-088, TC-033). Lines 13 and 14 are history and were left |
| `design/THEORY-TEXT-COMPARISON.md` | 88, 89, 91, 92, 98, 100, 101 | CP pointers moved by two (D12, D13 L69→L71; D15 L71→L73; D16 L71, L73→L73, L75; E1 L79-89→L81-91; E3 L91-98→L93-100); E4's CP cell "none since 2026-11-10 (was line 100)" and a dated archive note. J12–J14, already two off since TC-029, not moved |

### `theory/CLAIMS.jsonl` (25 rows touched; no statement of Will's reworded)

- **Retired by hand, archived by TC-032** (status `retired`, note "archived by TC-032 (Will, 2026-11-10); the id stays reserved", statement and approval kept; a TC-032 entry with effect `retired` added as `tc_applied` addendum, or as a new `tc_note` where the row had none; a single existing `addendum` was turned into `addenda` keeping it first, as TC-030 did on CL-035): CL-035, CL-166, CL-167, CL-168, CL-169, CL-170, CL-171, CL-172, CL-173, `exterior-links`. CL-167 (Models) and CL-173 (T32) were not named in DOWNSTREAM.md; they are retired because the §E3 note archives the whole section.
- **Statement follows the carrier, approval kept** (statement = the line's text now, key recomputed by the builder's `match_key`, as TC-028 and TC-029 re-keyed rows; the old statement kept as `statement_before` in a TC-032 addendum): CL-203 (line 271, W-014) and CL-197 (line 269, S54). CL-197 was not named in the brief; it is the same case, since the application also moved "shadow drawing rule" out of line 269. Correction to the earlier "Checks" section above: the two rows that the application made "gone" were CL-197 and CL-203; CL-035 was already gone before it.
- **Line pointers +2** (`carriers` and `approval.carrier`): CL-026, CL-195, CL-027, CL-028, `h1` (approval carrier 73→75), CL-029, CL-030, CL-031, CL-032, CL-196, CL-199, CL-033, CL-034. Each new line was checked against the carrier text.

### Checks, before and after

| check | before (working tree as handed over) | after |
|---|---|---|
| `make check` | pass (101 tests; 241 tests, 2 skipped; repository 0 errors; operating-state passed) | pass (same counts; repository 0 errors, 1781 local links) |
| `claims_register.py check --statements` | FAIL, 60 differences (0 statement, 0 status, 1 approval, 21 gone, 10 added, 28 refused) | FAIL, **56** (0 statement, 0 status, 1 approval, 14 gone, 10 added, 31 refused); register sha256 `ca9669dd…`, differences sha256 `96528b97…` |
| `claims_register.py check --citations` | PASS | PASS |
| `claims_register.py check` | stale | stale |
| `tools/research.py check` | passed, tests_returncode 0 | passed, tests_returncode 0 (each run writes a folder under `.arkenos/runs/`; two were written) |
| `node .github/scripts/check_research.mjs` (not asked; run because THEORY.md is hash-pinned) | pass | pass, 0 errors, with the `tc032Refresh` pin added to `.github/scripts/research_contract.current-edition.json` (a bookkeeping re-pin after an allowed change; see the last bullet of "Left" and "Review findings 3 to 7 applied"). Without the pin it failed with 4 errors (THEORY.md sections 4, 8, 11 and the whole-file hash) |
| `check_proofs.py` (not asked) | FAIL, 53 errors (untracked Lean modules) | FAIL, 53, the same |

Differences this work touched: 7 "gone" removed (CL-035, CL-166, CL-168, CL-169, `exterior-links` by retirement; CL-197, CL-203 by following the carrier); 2 "refused" removed (CURRENT-POSITION 269 and 271, whose rows now match); 5 "refused" added: `RULES.md` lines 145, 146, 147, 148 and 150 (T29, T30, T31, T32, Models). Each is refused because it "contains the statement of" a row retired by hand: the builder's rule for wording a carrier keeps in place after a hand retirement, so a rebuild never re-mints an archived row. Lines 139, 143 and 144 stay refused (now for both their old notes and the retirement), and the `exterior-links` claim-map row stays refused with them. The eight drawing claim-map rows in "added" keep their count; their content hash moved with the binding notes. The other 14 gone, 1 approval and 26 refused are as they were (CL-029, CL-034 and CL-195 were re-pointed but stay gone, their lines being refused for their tags).

### Left, with the reason

- `theory/THEORY.md` line 361 and line 396: left at first as **ask** items; both were marked after the review (see "Review findings 3 to 7 applied").
- `theory/formalization/RULES.md` line 35, `SIGNATURE.md` Σ-F10, `GAPS.md` 196, THEORY 116–125: keep (no drawing named; W-087).
- Lean sources, including the `cylinder` and `cylinderNorm` docstrings that still say "candidate": not edited (brief); LEAN.md and CLAIM-MAP.md carry the notes.
- `theory/proofs/claim-map.json` `added_files` and `updated_files` ruling fields: records of their time. The `cylinder-candidate` claim (status `candidate_not_selected`, required by `check_proofs.py`) is unchanged in JSON; the W-088 note is in CLAIM-MAP.md and PROOFS.md.
- `research/operating-state.json`: not in this brief's list; adding the 2026-11-10 directions there is the head's integration step.
- `package/` drawings: DOWNSTREAM marks **ask**; untouched.
- `theory/CONNECTED-RESEARCH.md`, `theory/REFERENCES.md`, `theory/APPROVALS.jsonl` rows W-021 to W-052: history.
- Pins not moved: `.github/scripts/test_claims_register.py` fingerprints and counts (already stale); the research contract's pinned document count (no Markdown file was added by this step). The THEORY.md refresh block was added later (next bullet).
- **Later the same day, on the coordinator's instruction (bookkeeping re-pin after an allowed change):** a `tc032Refresh` block (TC-032/TC-033, W-085 to W-088, dated 2026-11-10) was appended to `.github/scripts/research_contract.current-edition.json`, re-pinning THEORY.md sections 4, 8 and 11 and the whole-file sha256 (`cedbdd70…` → `2be829f7…`; theory math unchanged, 164 tokens); nothing else in that file changed. `check_research.mjs` FAIL (4 errors) → pass (0 errors); `make check` pass → pass. This replaces the "not written here" in the checks table and the pins bullet above.

## Review findings 3 to 7 applied

Agent-written 2026-11-10 by a subagent of the Claude Code session `62d1a55c`, on the coordinator's instruction after `review.md` (pass with changes). Findings 1 and 2 are left to the coordinator. No change to the wording of `CURRENT-POSITION.md`, and nothing about L3, V, the State Law, the residual space or volume, or H1.

- **Finding 3 (left, listed): a known dangling pointer.** `theory/CURRENT-POSITION.md` lines 71 and 283 and `theory/formalization/GAPS.md` line 196 still say "Its drawing rule stays open (§12)" (GAPS: "The drawing rule stays open (§12)"), but the §12 paragraphs on drawing rules (old CP lines 277 and 279) are now in history, so "(§12)" points at nothing. They are not edited because each sits in the sentence that sets out L3's basis, the state space and residual space (W-087). The same "(§12)" sits in `RULES.md` §A's not-axiom item (line 35), which is marked only from the header (below).
- **Finding 4.**
  - `theory/THEORY.md` lines 116–125 (the definition of the state space through a drawing rule, its containment, height and volume conditions, and "The general theory does not select one drawing rule"): **left, listed**. This paragraph defines the state space whose difference with the cone, at line 127, is the exterior residual L3 is read from: it is about L3's residual space itself.
  - `theory/THEORY.md` line 361 (application item 4, "the drawing rule"): a dated note goes on line 367, after the list, not on 361. The list (356–365) is the approved editorial row CL-188, bound by its exact words, on which W-010 rules; a note on line 361 made the register check INCOMPLETE ("W-010 rules on unknown or retired id 'CL-188'"), so it was moved.
  - `theory/THEORY.md` line 396 (open work: "selection and evaluation of exterior drawing rules"): marked archived in place, dated, TC-032, W-086 quoted, the session's sentence labelled. Not bound by any register row.
  - `theory/formalization/RULES.md` line 35: the line is the approved row CL-108, bound by its exact words, so an in-place note would make a rebuild refuse it and retire CL-108. Instead the dated header note at line 3 names the item, says it is kept as written for that reason, and says its "(§12)" points at paragraphs now in history.
  - `theory/formalization/RULES.md` line 133 (T24): a dated note in the Plain column only ("no drawing rule" says this interior law needs none; the named drawing rules are archived). The Statement column, which is CL-163's statement, is unchanged, so the register is unaffected.
- **Finding 5.** Every partial quotation of W-087 is now marked: `"[...] i said the tent ... nothing has changed." (W-087, from his second sentence; full words in theory/APPROVALS.jsonl)`. Places: THEORY.md 307; current.md; decisions.md; RULES.md 138; SIGNATURE.md Σ-F34; ONTOLOGY.json DrawingRuleCandidate; CLAIM-MAP.md (nine paragraphs); claim-map.json (nine assumptions entries); CLAIMS.jsonl (12 rows' TC-032 note text; statements untouched). The full quotations in APPROVALS.jsonl, TC-032 and the history file were not touched.
- **Finding 6.** Labels added ("agent-written, session `62d1a55c`"): RULES.md line 3 (his W-088 words now come first, then the labelled note) and line 133; PROOFS.md lines 56 and 58; TRACE.md lines 94 and 112; the CLAIM-MAP.md paragraphs (the label now leads each of the ten); SIGNATURE.md Σ-C1's sentence; the ONTOLOGY.json ReferenceCone note; the ONTOLOGY.md diagram node; the THEORY-TEXT-COMPARISON.md E4 note. The checks table above is corrected for `check_research.mjs`. The W-086 `topic` in `theory/APPROVALS.jsonl` now reads "The tent and the envelope measurement basis that had been landed on are archived: no longer part of the theory, a historical artifact (scope as W-087 gives it)" (topic field only; verbatim and every other field unchanged).
- **Finding 7.** There is no `theory/CLAIMS.jsonl` row for W-088 or for CURRENT-POSITION.md line 69. The line carries a W- tag, so a rebuild refuses to mint a row from it (tracker #68), as it does for lines 25, 27 and 140. A row would have to be added by hand, and no row was added here. The cylinder ruling is therefore in the carriers and in `APPROVALS.jsonl`, not in the register.
- **Re-pin.** The THEORY.md edits above changed sections 8, 10 and 11 again, so `tc032Refresh` was amended in place: four section digests (4, 8, 10, 11) and the whole-file sha256 `2be829f7…` → `cc4c21eb…`, with the review named in its authority. The theory math is unchanged (164 tokens).
- **Checks.** Before this pass: `make check` pass; register FAIL 56; `check_research.mjs` pass. After: `make check` pass (101; 241 with 2 skipped; repository 0 errors, 1783 local links); register FAIL 56 (0 statement, 0 status, 1 approval, 14 gone, 10 added, 31 refused), the same set; citations PASS; `check_research.mjs` pass, 0 errors; `check_proofs.py` FAIL 53, as before.
