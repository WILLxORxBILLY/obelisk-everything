# Carriers updated for TC-036 (the angle test from A out of the theory)

Agent-written 2026-11-10 by a subagent of the Claude Code session `62d1a55c`. No tracker issue (the owner's rules for this line of work do not use the tracker). Uncommitted. Nothing under `theory/proofs/lean/` was touched (another agent does the Lean). `theory/current-source/SOURCE-MAP.json`, `theory/claims-bindings.json`, `theory/CURRENT-POSITION.md` and `theory/history/` were not edited.

## Authority (his words, verbatim from the ledger and APPROVALS)

- W-091: "the angle test from A has no meaning. it does not belong in the theory."
- Click, not typed: the button labelled "Yes, update them", answering "Update the downstream carriers and mark the Lean that rests on the angle test?" (ledger `dec-20261110-update-carriers-tc036-click`).
- On measures along lines from A (ledger `dec-20261110-measures-from-a-kept-no-meaning`): "what are the measures? are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any constraints?"

## Rule followed in every file

The house form of TC-032 (`records/runs/20261110-archive-envelope/RESULTS.md`). Old wording stays in place as history. A dated note names TC-036 and W-091, quotes his words, and labels the rest as written by the session (agent-written). Where a carrier stated the construction as current theory, the note says it is now history and points to `theory/history/CURRENT-POSITION-superseded.md` and TC-036. Lean names stay listed as mathematics, not theory. Measures along lines from A (coordinates and depth below A, `fromA`, tilt from A, distance from A, relative departure, half-width) are described as quantities only; no note gives them a meaning or a constraint. Where the head's settlements (`SETTLEMENTS.md`) decided a "his call" item for `CURRENT-POSITION.md`, the matching carrier item follows that settlement. The ι limits go with their object; the unit sentence and the open meaning of the 45° angles stay; the earlier no-interior sentence is not restored.

No line of a register-bound row was reworded. Notes sit on blank lines, headings, non-row lines, Plain or Basis cells, or the ends of unbound paragraphs. For the Markdown files whose line numbers are cited elsewhere (RULES.md, THEORY.md and CONNECTED-RESEARCH.md are pointed into by `CLAIMS.jsonl`, `claims-bindings.json` and `READING-PATH.md`), the line count is unchanged.

## Files and lines (line numbers after the edit)

| file | lines | change | lines before → after |
|---|---|---|---|
| `theory/formalization/RULES.md` | 3 | header gains a dated TC-036 summary (W-091 quoted; which parts of §E are archived; Lean names stay as mathematics; no row reworded) | 168 → 168 |
| | 102 | the blank line under the §E heading holds the archive note: §E's plain words, E1 (D11–D16) and E2 (T18–T26) are history. It says `fromA` (D11) and tilt from A (T22) stay as quantities only (measures ruling quoted in full), and that `CURRENT-POSITION.md` line 81 keeps the unit sentence. The §E heading is not changed (four links point at its anchor) | |
| | 153 | the blank line under the E4 heading holds a note. The two ι items, the circle-segment item and the second sentence of the 45° item are archived. The first 45° sentence and the content-identity item stay. "A is only the origin of the pairing" has no object; "nothing computes A" stays | |
| | 161, 165 | the E5 heading gains a short archive note (the poles consequence is the angle test applied to the poles). The E6 heading gains a note: `CURRENT-POSITION.md` now contains neither the quoted S53 sentence nor its 12 October replacement, TC-036 did not restore it, and nothing in E6 is decided by that. Both are headings because every non-blank line under them is a register row | |
| `theory/formalization/SIGNATURE.md` | 123 | note on "No interior quantity": §2 no longer says this, because the 12 October replacement was archived and the earlier sentence not restored; §6 is history | 141 → 141 |
| | 126 | the blank line under the §6 heading holds the archive note. Σ-F30–F33 and Σ-P15 are the angle test, history. Σ-F29 `fromA` is a quantity only (measures ruling quoted) | |
| | 129–134 | Basis cell of each §6 row: "R; archived 2026-11-10 (TC-036)" (Σ-F29: "... as theory; kept as a quantity only") | |
| | 139, 140 | "origin of the pairing" has no object; `iota`'s codomain fact stays true of the module as mathematics | |
| `theory/formalization/SYNTAX.md` | 56 | "Interior terms" lead line gains the archive note (T-Pair, T-Opp, T-Int and T-Iota are history) | 89 → 89 |
| `theory/formalization/ONTOLOGY.md` | 101–106 | the mermaid comment and the five interior nodes (Pairing, Dual interior, Interior residual, IRV, ι) are labelled "archived 2026-11-10, TC-036: history, not theory" | 155 → 155 |
| | 147 | interior-layer lead: the first five bullets are history. The sixth was already archived by TC-032. The last, Will's working ontology, stays as recorded | |
| `theory/formalization/ONTOLOGY.json` | 18 entries | a dated `status_note` added, or appended where one existed. Nodes: `DualInterior`, `InteriorResidual`, `IRV`, `Iota`, `Pairing`. Edges: `dualInteriorOf`, `insideOf`, `accountedBy`, `opposes`, `originOf` (also: "nothing computes A" stays), `interiorResidualOf`, `volumeOfInterior`, `shareOf`. Invariants: I27, I28, I29, I30, I32 | 1617 → 1632 (15 new `status_note` lines; serialised as the file was: indent 2, UTF-8) |
| `theory/formalization/TRACE.md` | 25 | row 5, last cell: the 12 October sentence is archived and the earlier one not restored; `Geometry.cone` still defines nothing on the interior; `Interior.lean` is mathematics | 114 → 114 |
| | 79 | the blank line under §C's heading holds the archive note. It covers W1–W11, the section-6 answer and the ι limits; the 45° row in its first part; the §2 replacement row; and `fromA` as a quantity only | |
| | 112 | `Interior.lean` row: the angle-test declarations are mathematics, not theory; `fromA` is a quantity only | |
| `theory/formalization/LEAN.md` | 36, 37 | `Interior.lean` and `Cells.lean` rows: the construction is no longer theory and the modules stay as mathematics; `tanTilt` (tilt from A) is a quantity only | 267 → 267 |
| | 220 | the blank line under §7's heading holds the archive note. It covers the core, the self-duality results and the later extensions (CircleSegment, Lipschitz, RelDeparture, Aperture, Arrangement, DiminishingReturns, RelDepartureRecovery, Boundary, FiniteSandwich). Quantities along lines from A are quantities only (measures ruling quoted) | |
| | 239 | the blank line under §8's heading holds a note: tilt dominance as an interior ordering, the share restatements and the share witnesses rest on the archived pairing; `Cells` and departure are not the angle test | |
| `theory/formalization/STATUS.md` | 8, 10, 11, 20 | dated notes: the interior core is no longer current theory; the replacement sentence of line 10 was archived; §E and `Interior.lean` now hold the construction as history and mathematics; the circle-segment formula and bound stay proved as mathematics, 45° stays open, H1 stays a hypothesis. Line 10 was not in `DOWNSTREAM.md`; it was found in the sweep (its "replacement sentence" is the one TC-036 archived) | 26 → 26 |
| `theory/PROOFS.md` | 13, 30, 41 | `e7d-cone-dual-slope` is self-duality under the archived pairing; the circle-segment formula is no longer a statement of the theory and its proof stands; the later extensions stand as mathematics. Lines 13 and 41 were not in `DOWNSTREAM.md`; found in the sweep | 63 → 63 |
| `theory/proofs/CLAIM-MAP.md` | 15 sections | a dated TC-036 paragraph (labelled, W-091 quoted) before "Declarations:", in the TC-032 form, in `interior-core`, `full-cone-versus-bounded-solid`, `circle-segment`, `lipschitz`, `rel-departure`, `aperture`, `e7d-cone-dual-slope`, `arrangement`, `diminishing-returns`, `rel-departure-recovery`, `finite-sandwich`, `boundary`, `cells`, `cell-rules`, `week-facts`. Where a claim uses measures, the paragraph says they are quantities only, with his words quoted from "[...] just don't say ..." (full words in the ledger). Summaries unchanged | 539 → 569 (+2 per section; nothing points into this file by line except `READING-PATH.md`'s "CLAIM-MAP.md:1-", still valid) |
| `theory/proofs/claim-map.json` | same 15 claims | the same note appended to `assumptions` (TC-032 form). `full-cone-versus-bounded-solid` had no `assumptions` key, so one was added with the single note. Summaries, statuses, declarations and the `added_files`/`updated_files` ruling fields unchanged. Edited as text, because the file is hand-formatted | 3527 → 3544 |
| `theory/THEORY.md` | 258 | the first paragraph of §8 is prefixed with the archive note. The whole section is history, including "What the interior share does not mean" (329, 331, by the settlements of CP 102 and 104). Departure along the horizontal line at the cell's height (section 4) and the facts about cones under an inner product are not the angle test. Tilt from A and the coordinates from A are quantities only (measures ruling quoted). No math token, private marker or heading was added or changed | 413 → 413 |
| | 405 | the circle-segment paragraph: no longer a statement of the theory, proofs stand, "the adopted interior construction" is archived, 45° stays open | |
| `theory/CONNECTED-RESEARCH.md` | 51, 292, 330 | the formal interior construction is no longer theory (the working picture stays as recorded); "The accounted interior uses an explicit construction" is prefixed with the archive note (heading unchanged); the holographic connection now concerns a construction kept as history | 369 → 369 |
| `theory/current.md` | 29, 31, 43 | new W-091 paragraph in "Rulings of 2026-11-10 on the geometry": W-091 and the measures words quoted, with TC-036 and the ledger linked. The labelling line now reads "The plain sentences before and between his quotations in this section are agent-written ..." and cites W-091. The note on the Klein/de Sitter item: the pairing is archived as theory and stays available as mathematics, and nothing here gives it a meaning | 45 → 47 (no line pointers into this file) |
| `theory/CLAIMS.jsonl` | 50 rows | see below | 285 → 285 |

### `theory/CLAIMS.jsonl`: 50 rows tagged, edited in place

Each changed line was re-serialised alone, in the escaping that line already used. The other 235 lines are byte-identical. Statements, statuses, approvals, keys and carriers are unchanged, and every non-hand field was checked equal before and after. Each entry is `{"date": "2026-11-10", "tc": "TC-036", "authority": {"tc": "TC-036", "approvals": ["W-091"]}, "effect": ..., "text": ...}`. Its text quotes W-091, says what happened to the carrier line, and quotes the measures words in full where the row concerns a measure. It ends with "Statement, status, approval and key are unchanged in this step: the row is not retired or re-keyed here" and the agent label.

Placement, as TC-032 did it:
- **`tc_applied.addendum`**: rows with a `tc_applied` and no addendum (19 rows): CL-024, CL-029, CL-031, CL-034, CL-146, CL-147, CL-149, CL-155, CL-159, CL-160, CL-162, CL-163, CL-165, CL-179, CL-180, CL-186, CL-199, CL-205, `interior-core`.
- **Existing addendum turned into `addenda`** (kept first): CL-156, CL-207.
- **New `tc_note`**: rows with no hand note (CL-030, CL-033, CL-037, CL-145, CL-148, CL-150 to CL-154, CL-157, CL-158, CL-161, CL-164, CL-174, CL-175, CL-177, CL-206, and the claim-map rows `aperture`, `arrangement`, `boundary`, `circle-segment`, `diminishing-returns`, `finite-sandwich`, `full-cone-versus-bounded-solid`, `lipschitz`, `rel-departure`, `rel-departure-recovery`).
- **`tc_note.addendum`**: CL-208, which had a TC-020 `tc_note` only.

Counts against the 53 rows in `DOWNSTREAM.md`: 49 found and tagged. **4 have no register row**: `e7d-cone-dual-slope`, `cells`, `cell-rules`, `week-facts`. The last three are among the 14 "added" rows of a rebuild, and `e7d-cone-dual-slope` is in neither. Their notes are in `claim-map.json` and `CLAIM-MAP.md` only. **1 row added beyond the list**: CL-145, RULES §E's first plain-words line ("Make A the corner of every angle, and measure height and distance from the axis in one unit."). `DOWNSTREAM.md` lists CL-146 to CL-165, and its RULES locators are one line early (it says 103–108; the lines are 104–108). Total tagged: 50.

## Left, with the reason

- `theory/formalization/RULES.md` lines 104–159: wording unchanged. The register binds every row there by its exact words, so a note inside one would change its statement or make a rebuild refuse it.
- The §E heading (RULES 101) and every THEORY.md and CONNECTED-RESEARCH.md heading: unchanged. Links point at the RULES anchor. `check_research.mjs` pins the THEORY section names and the companion heading list.
- THEORY.md line 284 (CL-186, bound by text): not edited; covered by the §8 note at 258.
- THEORY.md line 268's first sentence (departure is not the directions from A): left, and named in the §8 note as not the angle test.
- THEORY.md line 398 (open: the interpretation of the 45° geometry): kept, matching the settlement that keeps CP 102's 45° sentence.
- CONNECTED-RESEARCH.md 286–288 (dual half-angles, the 45° cone self-dual under the Euclidean inner product): mathematics; left as research (`DOWNSTREAM.md`: history).
- ONTOLOGY.md line 154 (Will's working ontology): his explanation; stays.
- `theory/current.md` line 37 (source pointers): history.
- RULES §E3 and every TC-032 note: already archived; untouched.
- Not in this brief's list and not edited: `theory/decisions.md` (by its own rule it takes a new W-091 row), `theory/conjectures/C-013`, `theory/formalization/GAPS.md` line 412, `STATUS.md` at the root, `design/THEORY-TEXT-COMPARISON.md`, `research/operating-state.json`, and the records in `DOWNSTREAM.md` §4.
- No register row was retired, re-keyed or re-pointed (brief). After this step every one of these rows carries a hand note. So if the head later retires them by hand, a rebuild will refuse any carrier line that still contains a retired row's statement (`refuse_noted`): RULES 104–159 and THEORY 284.

## Checks, before and after

| check | before | after |
|---|---|---|
| `claims_register.py check --statements` | FAIL, 64 differences (0 statement, 0 status, 0 approval, 22 gone, 0 returned, 14 added, 0 duplicate, 0 pointer_missing, 28 refused); differences sha256 `4a966c57…`; register sha256 `6c143ce1…` | FAIL, **64**, the same set; differences sha256 `4a966c57…` (identical); register sha256 `27f67b4a…` (hand fields only). Rows with a `tc_note`: 21 → 49; with `tc_applied`: 49 → 49 |
| `claims_register.py check --citations` | PASS | PASS |
| `make check` | pass (as handed over) | pass: 101 tests OK; 241 tests OK (2 skipped); repository 0 errors, 976 canonical files, 1841 local links; operating-state passed |
| `node .github/scripts/check_research.mjs` | pass (THEORY.md sha256 `bad3949b…` = `tc034Refresh` successor) | **FAIL, 3 errors**, the expected ones from editing THEORY.md: "Theory section changed: 8. The interior accounted for by expressions", "Theory section changed: 11. Results, hypotheses, and open questions", "Theory file changed: THEORY.md sha256 differs from tc034Refresh.theorySha256.successor". There is no math error (no math token added), no heading, companion or citation error, and no privacy error. **Not re-pinned (brief).** |
| `check_proofs.py` (not asked) | (not run before) | FAIL, 93 errors. All concern Lean files on disk (unlisted modules, inventory, axiom reports), which the concurrent Lean step is changing. None names a claim, `CLAIM-MAP.md` or assumptions |
| `git diff --check` on the 15 files | — | clean |

**Re-pin values, if the head re-pins** (a `tc036Refresh` block marked `bindsTheoryText`, in the form of `tc034Refresh`):
- `theorySha256`: predecessor `bad3949b7885c40e0a097944bc5cae6d4ea9f9ad15a1f4c57a2c75a124dc713c`, successor `0608c25394d575ec1e3e805452c7a55f8cc6577702d707d176838a3135d05a09`.
- Section digests are keyed by the frozen headings. "8. The interior accounted for by expressions" (current heading "8. The interior accounted for by cells") becomes `024a9e17231469fc06cd09db5f7cab7793939e461a35d268811352b4838a863c`. "11. Results, hypotheses, and open questions" becomes `98cbc792fb3c41b2f5b4806cf3d2a1c0abdc8cb590a8118758e8daed54948c42`.
- `theoryMath` is unchanged: 164 tokens, sha256 `4476eb85…`.

These values were computed with `check_research.mjs`'s own section regex and hash on the working tree after these edits; they go stale if THEORY.md changes again.
