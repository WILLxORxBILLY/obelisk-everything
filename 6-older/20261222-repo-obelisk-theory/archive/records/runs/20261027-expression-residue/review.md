# Review: TC-023, "expression" residue (tracker #47)

tracker #47. Reviewer: starscream (not the owner; owner alpha-trion). Reviewed commit: `298ef8a16c3b2cd230d419052677d9818f2f1af5` on `claude/obelisk-head-handover-a8d468` ("Carriers (#47, alpha-trion): TC-023 ..."). The worktree's `theory/`, `.github/` and this run folder matched the commit when I checked; the only untracked paths were two other run folders (`20261027-flow-test-v5`, `20261027-ident-test-v5`), which I did not read.

## Verdict: pass with changes (5 findings)

The THEORY edit is one line. The qualification it adds is true. All 24 register rows change only by an appended field. The authorities are quoted correctly, every Lean name exists, and the Lean change is comment-only and builds. One note (CL-077) goes beyond annotation: it recasts an approved scope sentence as "history about the former term", and that disagrees with how TC-020's own carrier pass treated the same sentence in THEORY. That is the one substantive change requested. Everything else is wording or records.

## What I reproduced

| check | result |
|---|---|
| `git diff 298ef8a~1 298ef8a -- theory/THEORY.md` | 1 insertion and 1 deletion, line 49 only; 413 lines before and after; sha256 before `8450c6ba…`, after `9f8f964f…`, matching `sha256-*.txt` |
| THEORY "express" scan (my own script, every match with context) | the noun stands unquoted at lines 20, 28, 49, 59, 146, 164, 284, 359, 361 and 367. Lines 108 and 294 have it only inside quotation marks. Line 11 ("expressed state") and line 59 ("content is expressed") use the verb or adjective. Every unquoted noun falls in a place the qualification names: §1 (20), §2 (28), §3 (49, 59), §5 (146, 164), §8 (284), §10 (359, 361, 367). **The qualification is true as worded**, and "the noun" correctly excludes lines 11 and 59's verb |
| line 284 Will-approved | yes: CL-186's statement is that paragraph, and W-002's `verbatim` is "2. approve" with `rules_on` CL-186 |
| §10 items 2 and 4 Will-approved | yes: CL-188, W-010 "1. approve" (message "…2. approve revision…"); the existing `tc_note` already covers items 2 and 4 |
| line 28 not Will-approved | confirmed. The line is unchanged since the initial import (`02536b9`; also in `TC-008-sources/THEORY-9273ff30.txt`). It is a `locations` entry of CL-001 and CL-002, whose approved statements are CURRENT-POSITION lines 13 and 15 (S41 section approval) and do not contain "observed expressions" |
| 24 rows, field-removal comparison (redone independently from `git show` of both commits) | 24 changed lines, exactly those listed. For each, the only new key is `tc_applied`. The parsed row minus that key equals the old row, key order included; the old line minus its closing brace is a byte prefix of the new one; and textually removing `, "tc_applied": {…}` restores the old line byte for byte. **24 of 24.** Line count is unchanged |
| no approved row with "express" in its statement lacks a note | confirmed: every approved such row now has `tc_applied` or `tc_note`; the rest are retired or unapproved |
| authority quotes | W-002, W-010, W-017, W-018, W-020, W-021, W-024, W-025, W-026, W-028 and W-029 match `APPROVALS.jsonl` `verbatim` fields character for character. "TC-020 keeps 'expression' only in historical quotations and in Lean identifiers that are not renamed" matches TC-020 lines 66 and 109. The R2/D3 row listing T18–T21, T25, T26 and T29–T32 as standing positional facts is TC-020 line 101. The field "shadow, sector, Minkowski, fin" is TC-020 D6 (line 118); the tent is the shadow (TC-021 line 33), so the list is current |
| Lean names | every name cited exists (`Cells` fields `outside`, `height_lt_one`, `present`; `Cells.pt`, `placesAt`, `below_top_placesAt`, `departure_nonneg`, `irv_eq_zero_iff`, `irv_pos_iff`, `share_single_le_half`, `share_single_eq_F`, `irv_certificate`, `zero_sets_agree_hull`; `exprInterior`, `exprInterior_tiltDom`, `Cdir`, `Opp`, `drawn`, `StateSpace`, `interior_share_single`, `input_at_every_height`, `carved_single_le_half`, `exprInterior_towardA_iff`, `interior_residual_zero_iff`; `Ceased`, `Appeared`, `Persists`, `DrewIn`, `DrewOut`, `TiltRose`, `Turned`). The claims made about them hold: `share_single_eq_F` covers departure 0 through `departure_nonneg`; `zero_sets_agree_hull` takes `(C.present s).Finite`; `Place.Outside` excludes the apex; `irv_certificate` uses `Cdir (C.placesAt s₀)` |
| carrier claims in notes | CURRENT-POSITION lines 27, 31, 49, 59, 69, 77, 102 and 275, and RULES lines 3, 95, 121–122 and 135, say what the notes attribute to them |
| Lean diff | one changed line, inside the `sweepForm_deriv` docstring; no `sorry`, `admit` or `axiom` added; statement, hypotheses and proof unchanged. The new comment is correct: `t` is depth from A's level, so `0 < t` means below A and `t = 1` is the floor |
| `lake env lean Obelisk/NeverRaisesInstances.lean` | exit 0, no output, 49 s |
| `lake build` (whole package) | "Build completed successfully (8932 jobs)", exit 0. Deprecation warnings only, in Interior.lean, which is not touched here |
| `lake env lean check/NeverRaisesInstancesAxioms.lean` (after the build) | exit 0; 114 declarations, every one `[propext, Classical.choice, Quot.sound]`, including `Obelisk.Interior.sweepForm_deriv` |
| `python3 -I .github/scripts/claims_register.py check` | exit 1, the single error "theory/CLAIMS.jsonl is stale" (pre-existing). `build` not run |
| `python3 .github/scripts/check_proofs.py` | PASS, exit 0 |
| recorded sha256s | all five "after" values match `git show 298ef8a:<path>` |

## Findings, ranked

**F1 (medium, required). The CL-077 note changes what the row means for the successor unit.** The row (approved) says: "Gene expression and verbal expression illustrate the intended scope of “expression”; they do not establish a common measurement instrument." The quoted “expression” is the theory's unit term, and the sentence makes a scope claim about that unit. The note says no reading as "cell" applies, calls the sentence "history about the former term", and sets THEORY line 51 aside as "not a reading of this row". But TC-020's own carrier pass (`21b654b`) rewrote THEORY's counterpart sentence, "Expression is not restricted to language. A text application and a biological application require different mappings…", as "The cell is not restricted to language…". In other words, TC-020 already carried this scope point over to the cell. The note does the reverse: it turns a live, approved scope claim into history about a retired word. That is a change of force, not an annotation, and it is the adversarial case the brief asked about. **Fix:** say that "gene expression" and "verbal expression" are the ordinary sense and are not read as cells, and that the scope point made through the quoted term (the unit is not restricted to human, social or linguistic phenomena) carries to the cell, as THEORY §3 line 51 states under TC-020. Alternatively, list CL-077 as unresolved rather than annotate it. Will is not needed: the reading follows from TC-020's existing carrier text.

**F2 (low). The CL-024 and CL-197 notes say "no reading as 'cell' applies", then leave open the reading "the cells of a state taken together".** The formalization defines the aggregate expression as the state's expression points taken together (SIGNATURE Σ-F10, GAPS line 193, ONTOLOGY `aggregateOf`), so it is built from the unit. Leaving the successor open is correct, and both notes do so explicitly. The `effect` field, though, reads as if the phrase had nothing to do with cells. **Fix:** word the effect as "not a single cell; successor of 'the aggregate expression' left open".

**F3 (low, records). The occurrence map and the RESULTS status lines are inaccurate.** RESULTS.md (item 1, point 2) says the occurrences at "108, 146, 294 and inside 49" are all inside quotation marks. Line 146 also has an unquoted "rested on content and expression as units", and TC-023's map gives "§5 = 164" without it. The THEORY qualification is still true, because it names §5 rather than lines. **Fix:** add 146 to the map in both files. RESULTS.md also says "Nothing is committed by me" (true) and lists "Files written (all uncommitted)" (now committed at `298ef8a`); add a line naming the commit.

**F4 (low). The CL-007 `effect` field says the row is "narrowed for cells by W-020".** The row's sentence (on the surface, except the apex) is not narrowed. On the 45° cone the only surface point at height 1 is the apex, so W-020 narrows the beyond-the-surface domain, not this sentence. The note text gets this right ("the same holds… narrower still"), and so does the carrier ("for cells the same holds, and in addition…"). **Fix:** change the effect to something like "'expressions' reads 'cells'; W-020 adds the height-below-1 domain beside it".

**F5 (low, handoff to the head and ratchet). The contract refresh needs more than the THEORY hash.** I ran the real checker using #41's resolve hook (`records/runs/20261027-checker-scope/resolve_external_modules.mjs`, with `OBELISK_NODE_MODULES` pointing at the installed folder). The hook works. `node .github/scripts/check_research.mjs` gives **FAIL, exit 1**, with three errors:
- "Theory section changed: 3. Content, expression, state, and observation"
- "Theory file changed: THEORY.md sha256 differs from tc022CarrierRefresh.theorySha256.successor" (the contract's successor value is `8450c6ba…`, the pre-commit hash, so this commit causes the error)
- "Original theory mathematics changed": the qualification adds one math span (`$A$` in the quoted §8 sentence), so THEORY's math count goes from 163 to 164.

The CLI also reports 110 pinned documents (TC-023 is a new change record outside the run folders), while the contract's `checkedDocuments` still pins 109 at `9f7f9b8`. `node --test test_research.mjs` gives 11 of 15 passing; the failures are the CLI test, the whole-file pin, coverage, and proof-status successor. RESULTS' "For the contract refresh" section lists the hash and the changed line. **Fix:** also list the §3 digest, the math count and hash (163 → 164), and the re-pin (110, adding TC-023). The refresh itself is ratchet's.

## The specific questions

**(3) Is reading line 28 as "the observed cells" a consequence or a new decision?** It is a consequence. TC-020 sets the vocabulary rule for every carrier ("'cell' for the unit", line 109), and line 28's "observed expressions" is the unit sense: the axiom is not inferred from the placed occupants. `21b654b` simply missed the line. The reading is the same substitution TC-022 recorded, and review accepted, for line 284 (CL-186). It does not narrow CL-001 or CL-002, whose approved statements are independent of the line. Owner and head may keep it. Naming line 28 without a reading would also be acceptable, but the record does not need it.

**(4) The three open items.**
1. *What "the aggregate expression" now reads.* Correctly left open. Will is not needed: the point-set sense reads "the cells of a state taken together" as the same TC-020 consequence, and the drawn region it encloses is already the open drawing-rule question (D6). The head can settle the wording in a later carrier pass, together with SIGNATURE Σ-F10, ONTOLOGY line 11 and GAPS.
2. *THEORY line 11, "the system's expressed state".* Correctly left open. It is THEORY's own wording from the initial import, no register row locates at line 11, and it is outside line 49's scope (the verb). This is a head or owner wording choice, not a Will question.
3. *Line 28's reading.* See (3).

None of the three needs Will.

**(6) and (7).** See the table and F5.

## Context for the head (not a finding against this commit)

The register cannot be rebuilt without losing these notes. A side-effect-free, in-memory run of `claims_register.build()` against this commit (nothing written; `build` not run) produces a register that differs in 81 rows. 17 of the 24 new `tc_applied` notes and CL-186's TC-022 note are dropped. Seven annotated rows (CL-007, CL-016, CL-021, CL-039, CL-193, CL-195, CL-198) flip from approved to retired as "no longer present in the carriers", because TC-020's carrier notes changed their CURRENT-POSITION text. The #38 review (carrier-integration F4) already recorded this. It predates #47, but every further hand-added note raises the cost of the eventual rebuild. TC-023's verification boundary should say so in one line.

## What I did not check

- `python -m pytest package/tests` and the Python checker unit tests: not run, since nothing in `package/` or the checker scripts changed.
- The register's content outside the 24 rows and CL-186/CL-188, and the carriers outside THEORY and CLAIMS (SIGNATURE, ONTOLOGY, GAPS were read only where a note pointed to them).
- Whether `lake build` actually re-elaborated NeverRaisesInstances. Lake reported the package up to date: the `.olean` is dated 11:45, before the 12:13 commit, but lake's source-hash check accepted it. My own `lake env lean` run on the committed file is the elaboration evidence.
- Will's source messages behind W-0xx: checked against APPROVALS.jsonl and TC-020 only.
- The GitHub workflow and Node 22.

REVIEW: pass with changes (5 findings)
`/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-expression-residue/review.md`

---

## Recheck of errata F1–F4 (tracker #47)

Recheck of commit `9dc19f715443061c751f55faa12f2a5e85ed16c7` ("Carriers (#47): review errata F1-F4 applied …"), against the review commit `08d6c81`. I rechecked only what changed. F5 (the contract refresh) is ratchet's and is outside this recheck. At this commit the worktree's `theory/`, `claims_register.py` and `check_proofs.py` match `9dc19f7`. Uncommitted `.github` edits from ratchet's refresh exist in the worktree; I did not read or use them.

**Scope of the change.** `git diff 08d6c81 9dc19f7` touches `theory/CLAIMS.jsonl` (4 lines), TC-023, and the run folder's RESULTS, comparison and check outputs. THEORY.md and `theory/proofs/` are unchanged, and THEORY's sha256 is still `9f8f964f…`.

**Row comparison, redone** from `git show`, against `298ef8a~1`. 24 rows changed; in each, `tc_applied` is the only added key. Removing it restores the base line byte for byte, and the parsed row matches with key order intact: 24 of 24. Against `08d6c81`, only CL-007, CL-024, CL-077 and CL-197 differ. Each differs only inside `tc_applied`: `effect` in all four, plus `text` in CL-077. Every other key is identical.

| finding | status | what I checked |
|---|---|---|
| F1 (CL-077) | **closed** | The new text says that "gene expression" and "verbal expression" are the everyday sense and are not read as cells. It says the quoted term is the unit term, and that its scope point (not restricted to human, social or linguistic phenomena) carries over to the cell, citing `21b654b`. The rewrite it quotes, "Expression is not restricted to language" → "The cell is not restricted to language", matches `git show 21b654b`, and the kept sentences match THEORY line 51. The words "history about the former term" are gone, and the statement and status are unchanged. The row's force is preserved |
| F2 (CL-024, CL-197) | **closed** | The `effect` fields now read "not a single cell; what replaces it is left open". The note texts are unchanged, as the finding asked. Their "(the observed aggregate is not a cell)" glosses the "no reading as 'cell'" clause, so the remaining tension is acceptable |
| F3 (line 146; status lines) | **closed** | RESULTS item 1 and TC-023 now list 146 among the unquoted occurrences and map §5 = 146, 164, which agrees with my scan. RESULTS names `298ef8a` |
| F4 (CL-007) | **closed** | The `effect` field now reads "W-020 adds, beside it, that a cell is never level with A (height below 1)", and "narrowed" is gone. The TC-023 table matches |

**Checks at `9dc19f7`.** `python3 -I .github/scripts/claims_register.py check` exits 1 with the single pre-existing error "theory/CLAIMS.jsonl is stale"; `build` was not run. `python3 .github/scripts/check_proofs.py` passes (exit 0). The recorded sha256 values for CLAIMS.jsonl (`a43a353b…`) and TC-023 (`f6ec6ac2…`) match the commit.

**Note, not a finding.** RESULTS.md ("Errata applied … not committed"; "errata uncommitted") and TC-023's header ("the review fixes are applied after it") predate the commit. The errata are committed at `9dc19f7`. The owner or the head can add that commit name when the branch is next touched; it does not block.

**Not rechecked:** THEORY.md and Lean (unchanged since the first review), the other 20 rows (byte-identical to `08d6c81`), and F5.

REVIEW: pass
`/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-expression-residue/review.md`
