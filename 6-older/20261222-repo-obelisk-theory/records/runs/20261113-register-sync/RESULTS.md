# Results: the claims register, its checks and its tests, coherent with the approved text

tracker #211, workstream P3. Agent-written 2026-11-13 by ratchet for the head session `b7231f99`. Nothing here is a ruling of Will's or takes one; no approved statement, status, approval key or approval quote changed. Not committed.

## Findings first

- **The register is its rebuild again.** Plain `claims_register.py check` passes (it had said "stale" on every run, which `check_all.py` accepted as a known state). A second `build` writes the same bytes.
- **The eight rows a rebuild retired bind again** with their own statement, status and approval: CL-007, CL-012, CL-039, CL-104, CL-178, CL-179, CL-195, CL-198. Five because a CURRENT-POSITION paragraph is now registered one tagged segment at a time (CL-012 also needed its key re-pinned, below); three (RULES lines 29, 158, 159) because a line that holds a live row's approved words with one dated amendment inserted binds to that row.
- **Twelve sentences that carry their own ruling tag are registered under it** (CL-214 to CL-225), among them W-093 on line 23 (the reconciliation list's row 6 asked for this), W-090, W-091, W-092 and, from P2's text, W-097 and W-098.
- **`check --statements` now shows only refused lines: 19** (it showed 38; 56 were pinned). Each is refused by a named rule; none is a row that a write would retire. The statement check still exits 1 by design: refused lines count as differences, and are pinned.
- **One line stays held that the head may want registered:** CURRENT-POSITION line 35's first sentence group (the agent definition W-054 chose) carries the tag `[S48; S54]`, while the note after it says Will chose the reading with W-054. Which approval governs it is not the builder's to pick; see "For the head", item 1.
- `check_all.py`: the register lanes pass (statements: the 19 known differences match the pinned snapshot; citations; plain check passes) and register-tests passes (73 run, 56 passed, 0 known failures, 17 known external, 0 unexpected). The run still exits 1 for failures that are the same as before this change: proofs-structure (the untracked ReplyConservation module of another workstream is not imported or covered) and docs/render-guards (test 3, "CLI checks the real reading set"); viewer/build is UNAVAILABLE (local Node dependencies missing).

## What changed in the builder (`.github/scripts/claims_register.py`)

1. **Tagged segments** (`split_at_tags`). A CURRENT-POSITION paragraph is split after each ruling tag that has text after it (a Markdown link to a change record is not a tag). Each segment is registered under the keys of its own tag, so "approved words [S49] later sentence [W-020]" gives the S49 row and a W-020 row instead of one row nobody approved. Text after the last tag, with no tag of its own, is an *untagged tail*.
2. **The guard, by explicit rule** (`refuse_noted`). Unchanged: dated-note words (superseded, withdrawn, reopened, reversed, revised, formerly), change-record references (TC-n), and the words of a row the register retired by hand. Changed: a W- id that is the segment's own tag, or a ruling no later than the segment's approval, is no longer a marker (the line's tag is its approval); a W- id later than that approval, or not a key in APPROVALS.jsonl, still is. New: an untagged tail is refused; a tagged segment whose paragraph ends in an untagged note citing a later ruling is held (that ruling may govern it); a trailing tag that names no W-NNN key (a placeholder such as `[W-(key assigned in theory/APPROVALS.jsonl)]`) is refused. A refused segment after the first on a line is labelled `path:line#n`.
3. **Amended lines bind to their rows** (`bind_amendment`, `inserted_span`). When a carrier text is a live row's recorded statement with exactly one span inserted, and that span cites a TC- or W- id, the row keeps its approved words and id; the span is listed as an amendment, never minted. Only for a row whose hand note records an amendment, whose approval key is the line's governing approval, whose key is the hash of its statement, and that no session ruling revised. Amendments are printed by `check --statements` and `build` and pinned (`amendments sha256`), but are not differences.
4. **Carried forward from the register's row with the same id** (`carry_forward`, `assign_ids`, `apply_rulings`): hand fields (tc_applied, tc_note, and `notes`, reserved); a row the register retired stays exactly as recorded (its note is often a hand note naming the ruling); the 17 pointer rows H-001 to H-017 stay exactly as recorded (tracker #48 decides nothing here: they are neither retired nor changed); `revised_from` of a session revision (the text Will's revision replaced); `supersedes` accumulates (an approval once listed stays listed; the list is ordered by approval order and never holds the governing key or a later one, which also drops the self-reference a revision used to add); the recorded plain words when the plain-words cell is the recorded words with one dated amendment inserted, or when the row is bound to its amended line; a hand continuation of a builder note; for a row revised by hand under TC-021 (no session ruling; only CL-012 now), its revised_from, carrier_note and recorded approval quote while its statement and approval key are unchanged; and for CURRENT-POSITION rows the comparison rows and their THEORY.md locations, because `design/THEORY-TEXT-COMPARISON.md` cites CURRENT-POSITION lines at canonicle revision 45d302bb, which no longer match the text (matching them again would give CL-085, the conscious-receptor sentence, the state-space comparison row D12). A new row gets no comparison rows.
5. **`build` stops only for a stranded row** (`stranded_rows`): it writes nothing while a refusal would retire a live register row at its line (tracker #68's case). Other refused lines no longer stop it; they stay unregistered and are listed. The module docstring says this.

## Row changes in `theory/CLAIMS.jsonl` (b7a8733e to now), row by row

Produced by `rekey.py` then `claims_register.py build`; listed in full by `resync/rowdiff.txt`. 337 rows to 349: 12 added, 20 changed, none removed. No change touches a statement, status, approval key or approval quote of an existing row (`rowdiff.txt` marks such a change COMPARED; there is none).

**Added (12), each a tagged sentence registered under its own tag:**

| id | line | approval | text (start) |
|---|---|---|---|
| CL-214 | CURRENT-POSITION 23, first segment | W-093 | Will: "i'm pretty sure that expression is still the word ..." ... Will: "1st". |
| CL-215 | 25, first | W-018 | A cell is located at a point outside the cone with coordinates on the three axes, one point per moment at which it is present. |
| CL-216 | 25, second | W-090 | Will: "cell is "a fixed place"." |
| CL-217 | 27, second | W-020 | A cell is never level with A: ... The cell domain is height < 1. ... |
| CL-218 | 69 | W-092 | Will: "No cylinder. No need for it" |
| CL-219 | 71, second | W-029 | Containment of every cell is not settled: ... (cites W-010 as earlier history) |
| CL-220 | 79 | W-091 | Will: "the angle test from A has no meaning. it does not belong in the theory." |
| CL-221 | 140 | W-038 | A reading belongs to its stretch and is never added to another; ... |
| CL-222 | 263 | W-095 | Will, 2026-11-11: "i think, just broadly speaking, the "rule" ..." |
| CL-223 | 265 | W-097 | Asked on 2026-11-13 "Does the surface add up what arrives by the two arms?" ... (TC-040; P2 filled the tag) |
| CL-224 | 267 | W-098 | On 2026-11-13 Will sent a plan written by another assistant ... (TC-041, P2's new paragraph) |
| CL-225 | 283 (281 at HEAD) | W-050 | The theory itself does not say how cells move. |

Each new row's approval quote is chosen by the builder's existing rule (the statement if it is verbatim in the approval, else the approval's first approving sentence, else its opening); each lists the section approval it supersedes, as every other row does.

**Re-keyed, key field only (2):** CL-005: its key was set by hand under TC-038 to the hash of the whole of line 23; it is W-018's revision row, and its key is now the hash of the W-018 segment of line 23. CL-012: its key was the hash of its two-sentence text before TC-021 deleted the reversed second sentence by hand; it is now the hash of its statement, which is line 37's first segment. Without these two keys the rebuild would retire CL-005 (and W-018's session ruling would then name a retired row, an error) and mint a copy of CL-012.

**Changed in fields that are not compared (18 rows, and CL-005's source_keys):**
- *source_keys follows the line's cited keys* (CL-005 `["C03"]` to `["W-018"]`; CL-022 none to `W-017, W-022, W-023`; CL-038 none to `W-019, W-027`). These are session-revision rows; their lines now cite those keys.
- *approval.basis* "section approval" to "cited ruling" (CL-079, CL-080, CL-081): their paragraphs take their key from the key line `[S35]` (CURRENT-POSITION 249). The key (S35), quote, date and source are unchanged; only the description of how the builder found the key changed. Flagged because it is inside the approval object.
- *Lines moved by P2's insertion* of line 267 (TC-041): CL-084, CL-085, CL-087, CL-089, CL-090, CL-091, CL-197, CL-198, CL-203: `carriers` lines and `approval.carrier.line` up by 2.
- *Lean declarations* (CL-161, CL-163, CL-164): `locations` now also names the cell declarations that the RULES Lean column lists.
- *h1 bound_rows* drops `f500417b5318e48e`, the key of CL-172 (RULES T31, archived by TC-032, retired by hand). The claim-map binding still names "RULES T31"; see "For the head", item 2.

**Serialization only (82 rows):** their bytes changed, their parsed rows did not; each had been written by hand with its keys out of order, and the builder renders every row with sorted keys (`resync/serialization-only.txt` lists them).

## Refused after the resync (19), by rule

- Untagged tails (dated notes after a paragraph's last tag): CURRENT-POSITION 35#2, 37#2, 110#2 (the W-082/W-083 notes), 291#2.
- Held, its paragraph's note citing a later ruling: CURRENT-POSITION 35 (W-054's agent definition under the tag S54).
- Later rulings than its tag: CURRENT-POSITION 281, the cell-rulings summary tagged W-016 to W-029 that cites W-054 and W-055 (also "withdrawal" and TC-020).
- Words of rows retired by hand: RULES 26 (A10, also "WITHDRAWN ... Formerly"), 51 (D9), 52 (D10), 143 (T27), 144 (T28), 145 to 148 (T29 to T32), 150 (the models). The E3 section is archived (TC-032).
- Dated notes with change-record references: RULES 139 (the E3 condition naming the hull; CL-166 and exterior-links retired by hand) and RULES 162 (E5's locus note).
- The claim-map row exterior-links, bound to refused RULES lines (retired in the register).

## Tests (`.github/scripts/test_claims_register.py`), each change with its reason

In `ParserTests`, new: `test_inline_tags_split_a_paragraph_into_tagged_segments`, `test_untagged_tail_is_marked_and_its_citations_reach_the_segments_before_it`, `test_markdown_link_is_not_a_ruling_tag`, `test_placeholder_tag_is_unresolved`, `test_inserted_span_needs_one_insertion_citing_a_change_or_ruling`: the new parsing and binding, on constructed text.

Pins: `KNOWN_REGISTER_SHA256`, `KNOWN_COMMITTED_MAP`, `KNOWN_REBUILD_MAP` and `KNOWN_ENTRIES` (56 entries to 19, all `refused`) re-pinned after the resync, and `KNOWN_AMENDMENTS` (13) added, all written by `pins.py --write` from the checkout. Reason: the register and the builder changed on purpose, as above. `statement_result` also returns the amendments. The old refusal groups (`REFUSED_PAIRED`, `REFUSED_SECOND_CARRIER`, `REFUSED_NOTE_ONLY`, `REFUSED_NEW_STATEMENTS`) described the old builder (lines whose row a rebuild retired); they are replaced by one group per refusal rule, with the CURRENT-POSITION lines found by their text (`cp_line`) so the tests do not break when the text grows above them.

`StatementCheckRepositoryTests`:
- `test_current_repository_matches_the_pinned_snapshot`: also pins the amendments, and asserts that no builder field differs between the register and its rebuild (`fields == {}`); `hand_added` may now include the reserved `notes`.
- `test_statement_check_never_changes_the_committed_register`: also checks the printed amendments hash.
- `test_plain_check_behaviour_unchanged` became `test_plain_check_passes_and_never_writes`: plain check passing is job (2); the old test pinned its "stale".
- `test_scratch_rebuild_refuses_the_noted_lines`, rewritten: every refused line by its rule and reasons; no statement, status, approval, gone, returned, added, duplicate or pointer difference; the held successions at line 35 as before; without the guard a row is registered at every refused line and no other (new, or for RULES 145 to 148 and 150 the hand-retired row brought back, which is why the comparison now also counts returned rows).
- New `test_approved_words_bind_again_and_tagged_sentences_are_registered`: the eight formerly gone rows are live with their own compared content; the three amended RULES lines bind; each tagged line has a row under each tag.
- New `test_build_reproduces_the_register_byte_for_byte` (two builds on a scratch copy write the same bytes; plain check passes).
- `test_build_refuses_and_writes_nothing`, same name, new plant: a build no longer stops for any refusal, only for a stranded row, so the test plants a dated note in CL-007's words and asserts BUILD STOPPED naming CL-007 and an untouched register.

`StatementCheckFixtureTests`:
- `test_forged_statement_on_a_gone_row_changes_the_fingerprint`: no row is gone now, so it first makes CL-007 gone (a marker-free change to its words), then forges it.
- `test_forged_statement_already_differing_changes_the_fingerprint` became `test_forged_retired_row_changes_only_the_pinned_maps`: its row, exterior-links, is retired in the register now and a rebuild copies retired rows as recorded, so a forgery there changes no difference and passes plain check; the test pins that limit and shows the committed map and the register hash catch it.
- `test_forged_carrier_line_already_refused_changes_the_fingerprint`: uses RULES line 162 (refused) instead of CURRENT-POSITION line 27, whose first segment now binds to CL-007.
- `test_removed_row_bound_to_a_refused_line_stays_refused`: exterior-links is retired, so removing it is no `gone` difference; the committed map is what changes, and the line stays refused.
- `test_planted_dated_note_on_a_clean_line_is_refused`, `test_reviewers_planted_notes_are_refused`: the plants mint no CL row (they expected CL-210, which the register now holds).
- `test_marker_free_text_keeping_hand_retired_words_is_refused`: line 25's current text (W-018's and W-090's sentences); " A plain addition." after the tag is now an untagged tail, refused on its own segment (`:25#2`); CL-006's words keep their one reason.
- `test_forged_citations_fail`, `test_reviewers_forged_builder_field_keys_fail`: the keys that must not exist are W-999 and TC-999, not W-099 and TC-099, which approach use (W-098 exists).
- `test_register_matching_the_rebuild_passes_with_hand_fields`: plain check now passes with the hand note (it asserted "stale").
- New: `test_planted_amendment_binds_only_a_row_whose_hand_note_records_it`, `test_carry_forward_keeps_recorded_history_and_never_a_self_or_later_supersession`, `test_pointer_rows_retired_rows_and_hand_fields_survive_a_build`, `test_placeholder_tag_is_refused`.

`check_all.py`: `REGISTER_SNAPSHOT` re-pinned (19 differences; both maps equal), with a dated comment; `REGISTER_TESTS.known_failures` emptied, because `test_committed_register_is_current` now passes and `test_every_claim_map_id_has_a_row_or_a_reason` already passed (it was a NOTE, "known failure now passes"); either failing again now fails the lane. Three tests added to `required_tests`: `test_build_reproduces_the_register_byte_for_byte`, `test_plain_check_passes_and_never_writes`, `test_approved_words_bind_again_and_tagged_sentences_are_registered`. The comment above the stale-state text says plain check passes now; `REGISTER_STALE_REASON` itself is unchanged.

## Check results

All run on this worktree (`claude/head-b7231f99-20261113`, HEAD `b7a8733e`, with P2's uncommitted theory edits and this change). Outputs are kept: `baseline/` (before any edit) and `after/`, with the `check_all.py` lane logs in each `check_all_logs/`.

| command | before (baseline/, 2026-11-13 08:2x Z) | after (after/, 08:4x Z) |
|---|---|---|
| `claims_register.py check` | exit 1, "theory/CLAIMS.jsonl is stale" | exit 0, "PASS: claims register current: 349 rows" |
| `check --statements` | exit 1, 38 differences (8 gone, 1 added, 29 refused) | exit 1, 19 differences (19 refused; 0 of every other kind); committed map = rebuild map `80f98d85...` |
| `check --citations` | exit 0, PASS | exit 0, PASS |
| `python3 -m unittest test_claims_register` | 62 run, 13 failures, 17 skipped | 73 run, OK, 17 skipped |
| `python3 -m unittest test_claim_succession test_reconciliation_bindings test_check_all` | (not run before) | 23 run, OK |
| `check_all.py --output .../p3_check_all.json` | exit 1; register FAIL, register-tests FAIL (12 unexpected) | exit 1; register PASS, register-tests PASS (0 unexpected); remaining failures as before (proofs-structure, docs/render-guards; viewer/build unavailable) |

The baseline `check_all.py` run started at 08:29:16Z, while P2 was editing the theory files; its register lanes read whatever those files held then. The after run started at 08:47:06Z and ended 08:50:01Z; the input hashes in `resync/inputs.sha256` (taken at 08:44:50Z) still matched after it.

## For the head (not decided here)

1. **CURRENT-POSITION line 35, first segment.** Its tag is `[S48; S54]` (tracker #103 kept S54 as the line's approval); the untagged note after it says Will chose this reading with W-054 ("3"). Under K1 the later approval would govern. Registering it under either needs one binding in `theory/claims-bindings.json` (`cp_span_approvals`, the Hermes bindings file, not in this workstream's files); until then it is held and listed. The successions of CL-011 and CL-184 to that line stay held with it, as before.
2. **h1's binding** in `theory/claims-bindings.json` still lists "RULES T31", an archived line whose row is retired; the builder binds nothing there. Dropping it from `bound_to` would make the binding say what the register says.
3. **Whether `build` may now be run** is yours: the reasons it was forbidden (it would retire H-001 to H-017; it would retire rows at noted lines) no longer hold, since the pointer rows are kept as recorded and a stranded row stops the build. `check_all.py`'s REGISTER_STALE_REASON text still says "build forbidden until tracker #48"; plain check passes now, so that known state is no longer reached.
4. **The comparison table** (`design/THEORY-TEXT-COMPARISON.md`) is keyed to canonicle's line numbers; new CURRENT-POSITION rows get no comparison rows until it is redone.
5. **What a rebuild cannot see.** Hand fields, retired rows and the pointer rows are copied from the register as recorded, so a forged one passes plain check; the pinned register sha256 and committed map catch it (`test_forged_retired_row_changes_only_the_pinned_maps`). This was already so for the hand fields.
6. **Committing this run folder** adds two Markdown files (`brief.md`, `RESULTS.md`); if the research contract pins a count of checked documents, it moves with them, as at earlier checkpoints.

## How to reproduce, and the resync after any later change to CURRENT-POSITION, APPROVALS or RULES

From the worktree root, after any change to `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl`, `theory/formalization/RULES.md`, `theory/claims-bindings.json`, `theory/proofs/claim-map.json` or a conjecture's statement:

```
python3 records/runs/20261113-register-sync/rekey.py                 # prints "nothing to change" once applied
python3 .github/scripts/claims_register.py check --statements --rebuild-out "$TMPDIR/p3-rebuild/CLAIMS.rebuild.jsonl"
python3 records/runs/20261113-register-sync/rowdiff.py theory/CLAIMS.jsonl "$TMPDIR/p3-rebuild/CLAIMS.rebuild.jsonl"
#   review every ADDED and CHANGED row; any line marked COMPARED is a change to an approved statement, status or
#   approval and needs its own justification before writing
python3 .github/scripts/claims_register.py build                    # stops, writing nothing, if a row would be stranded
python3 records/runs/20261113-register-sync/pins.py --write          # re-pins test_claims_register.py and check_all.py
python3 .github/scripts/claims_register.py check && python3 .github/scripts/claims_register.py check --citations
(cd .github/scripts && python3 -m unittest test_claims_register test_check_all test_claim_succession test_reconciliation_bindings)
```

(`--rebuild-out` refuses a path inside the repository or one that exists; pick a new one.) If P2 inserts lines above a claim-map binding's `CP L<n>` reference in `theory/claims-bindings.json`, the statement check reports LAYOUT CHANGED (exit 2) and the binding refs must be updated first; none of today's refs (only `CP L75`) lies after line 23.

This run did exactly that sequence once: `resync/rekey.out`, `resync/build.out` and `build.err`, `resync/rowdiff.txt` (row by row, against `git show HEAD:theory/CLAIMS.jsonl`), `resync/serialization-only.txt`, `resync/pins.out`.

## Not verified

- The 17 `FixtureTests` (canonicle-era sibling layout) skip, as before: `../experiments/register` is not in this repository.
- No independent review (starscream) of this change yet.
- P2 had finished the parts the brief names (the TC-040 placeholder filled with W-097; W-098 and TC-041 present) when the register was resynced at 2026-11-13T08:44:50Z (input hashes in `resync/inputs.sha256`); TC-041's own file was still being edited, which the register does not read beyond its existence. Any later change to CURRENT-POSITION, APPROVALS, RULES, the claim map or the conjecture statements needs the resync below.

The register was resynced against CURRENT-POSITION and APPROVALS as they stood at 2026-11-13T08:44:50Z (P2's W-097, W-098 and TC-041 paragraph included). Nothing is committed and nothing is reviewed.

STATUS #211-P3: done

## Dated note, 2026-11-13: the resync after workstream P5 (tracker #211)

*Note 2026-11-13 (agent-written; tracker #211):* the `after/` outputs were taken at 08:44Z, before C-079 and C-080 were written; at `ca5393e0` the register lacked their two rows and plain check said stale; resynced on the working copy over `ca5393e0` (not yet committed; the commit is the head's), two rows added, pins re-written. (Review R2, `review.md` beside this file, finding 1; written in the reviewer's words by alpha-trion for the head session `b7231f99`, workstream P5.)

Agent-written 2026-11-13 by alpha-trion for the head session `b7231f99`, tracker #211, workstream P5. Nothing here is a ruling of Will's or takes one. The procedure above was run once, from 09:52Z, after all of P5's text edits (the brief's eleven fixes, review R2 findings 2 to 9 and review R1 findings 259 to 268: docstrings and comments in Lean modules; dated notes and reworded agent sentences in TC-029, TC-036, TC-038, TC-040, TC-041, the candidate records, `theory/conjectures/README.md`, `theory/formalization/LEAN.md`, `theory/proofs/CLAIM-MAP.md` and `theory/proofs/claim-map.json`). Outputs: `resync-p5/` (`started.txt`, `inputs.sha256`, `rekey.out`, `statements-before-build.out`, `rowdiff.txt`, `build.out`, `build.err`, `rowdiff-vs-head.txt`, `pins.out`).

- **Hand notes first** (review R2 findings 5 and 9), written into `theory/CLAIMS.jsonl` as `tc_note` before the rebuild, which carries them forward: CL-224 (W-098 is two typed lines read together; the quote shown is the first), CL-210 and CL-213 (approved by the line's tag; the word "cell" is TC-020's, which TC-038 leaves for Will; the row decides nothing about it). No statement, status, approval key or quote of these rows changed.
- `rekey.py`: nothing to change. Statement check before the build: 21 differences (2 added, 19 refused). `rowdiff.txt`: 349 rows to 351, **added exactly C-079 and C-080, both unapproved conjecture rows; none removed; none changed; no line marked COMPARED**, so no justification is owed under the procedure.
- `build`: exit 0, 351 rows (192 approved, 45 retired, 114 unapproved), 19 refused entries unregistered, nothing on stderr. The written register equals the checked rebuild byte for byte and a second build writes the same bytes (sha256 `6e2458ee2b42636d643f3301aa36b33ce8653fd4672b517114da1f0d15a56915`). `rowdiff-vs-head.txt` (against `ca5393e0`): the two added rows and the three hand notes, nothing else. Plain `check`: PASS (351 rows). `check --citations`: PASS.
- **Pins re-written** on the head's word for this resync (`pins.py --write`): `test_claims_register.py` (register sha256, both maps `7de7bc03...`) and `check_all.py`'s `REGISTER_SNAPSHOT`; the 19 differences and their sha256 `b5391f66...` are unchanged. `python3 -m unittest test_claims_register test_check_all test_claim_succession test_reconciliation_bindings`: 96 run, OK, 17 skipped (the canonicle-era fixture tests, as before).
- **Row diff from `main`** (review R2 finding 9): `rowdiff-7c7d7fef-to-b7a8733e.txt` beside this file, written by `rowdiff.py` from `git show 7c7d7fef:theory/CLAIMS.jsonl` and `git show b7a8733e:theory/CLAIMS.jsonl`: 285 rows to 337, 52 added, none removed, 27 changed, of which 13 change status (approved to retired, by hand; the reviewer checked each against its ruling). P3's "no approved statement, status, approval key or approval quote changed" holds from `b7a8733e`, not from `main`.
- **Item 1 above (CURRENT-POSITION line 35's first segment): not bound, and why.** Its own note names W-054 ("Will answered "3" on 2026-10-29, choosing this reading (W-054)."), so the brief's condition for adding one `cp_span_approvals` entry held, and the entry was tried. It is not kept: the same bindings file's `claim_successions` bind CL-011 and CL-184 to line 35 under S54, which TC-026's application kept on purpose (it dropped the line's `[W-054]` tag so the succession would hold). With the one entry, the guarded build registers the segment as a new approved row under W-054 (the successions stay held only because the line's untagged tail is refused), and the rebuild without the guard reports "Invalid claim succession: CL-011", the same for CL-184, and W-007 and W-008 ruling on retired ids; two register tests fail beyond the pins (`test_scratch_rebuild_refuses_the_noted_lines`, which holds line 35 as "held", and `test_register_matching_the_rebuild_passes_with_hand_fields`), and the head's expectation for this resync was exactly two new rows. Making it coherent needs the two successions re-pointed to W-054 as well (whether W-054's reading succeeds the W-008 definition is a judgement, which W-054's binding, "keeps its form with cells in place of content", supports) and two test expectations changed, outside one entry and outside P5's files. Left for the head; the line stays held.
- **Item 2 above (h1 lists "RULES T31"): left as it is.** TC-032 archived the E3 section, T31 included, in place: `theory/formalization/RULES.md` keeps it at line 147 under E3's dated archive note, and no move to another file is recorded, so the pointer still names the right line. Dropping it from `bound_to` would change what the binding claims, not correct a pointer, and is left to the head.
- **Item 3 above:** `REGISTER_STALE_REASON` in `check_all.py` now states the current state (the build keeps H-001 to H-017 as recorded and stops only for a stranded row; what becomes of those rows is still tracker #48). The comment above it still says "the text below describes the state before #211"; that line is outside P5's part of `check_all.py`.
- **What a rebuild cannot see** (review R2 finding 10, a note): an untagged addition after a line's last tag is refused on its own segment, so plain `check` still passes; such an addition is caught only through the pinned snapshot (`KNOWN_ENTRIES` in `test_claims_register.py`, `REGISTER_SNAPSHOT` in `check_all.py`).
