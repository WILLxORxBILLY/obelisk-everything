# Review: tracker #219, the declared path for a reworded refused entry (GR)

*Agent-written by starscream (independent reviewer) for the head session `b7231f99`, 2026-11-14.* Tracker #219
(extends #214's guard). Reviewed commit: `48781a54` (diff `c0ac4efc..48781a54`), author ratchet. I did not write
any of it. All work was done in throwaway clones under the scratchpad (since removed); the repository was only read.

**Verdict: hold.** Four plants put a new, unapproved sentence into `theory/CURRENT-POSITION.md` past
`claims_register.py check`. Two of them (A and D2) also pass the whole of `check_all.py`, with overall exit 0. The
path meets the letter of Will's three conditions, but not what they mean. It never checks the new words: it
checks only their opening words. It never ties the approval or the change record to the line. And a declaration
that is already on `main` can be brought back to life by changing one field.

## What I confirmed on 48781a54

- `make pins` run twice: the second run changed nothing (`git status` stayed clean).
- `claims_register.py check`: exit 0. The count line reads `refused entries: 19; known at the base: 16; reworded under a declaration: 3; new: 0` (base `ee1019ab`).
- `make check`: exit 0. This needed the ignored material (`package/.venv`, the `research/run-reports/*` folders), copied with `cp -cR`. Without it, verify fails on 34 broken links, which is a fault of the clone, not of the diff.
- `check_all.py`: overall exit 0. `register/statements` is KNOWN, with 19 refused entries and no other difference. `register-tests` passes.
- `python3 -m unittest test_claims_register.DeclaredRewordingTests`: 12 tests OK.
- The three real declarations are backed by TC-044's text: it contains "drives what is expressed across cells", "how what is expressed at cells changes" and "history since W-090", and it cites W-105.
- Undeclared new entries still fail. `test_the_same_rewording_undeclared_fails` passes. In plant D's first step, before any declaration was touched, I got a `NEW REFUSED ENTRY:` line and `check` exited 1.
- Item (7): nothing in the diff relaxes the register history rules. `errors` from history and `would` are unchanged in `main()`. The only change to the undeclared-new failure is that `rewordings.accepted` is subtracted from it, and that set is filled only by declarations that pass (a) to (f).

## The plants

| Plant | Base | What was planted | `claims_register.py check` | `check_all.py` |
|---|---|---|---|---|
| A | `ee1019ab` | " PLANT-A: every agent is immortal and the cone is a cylinder." appended to the "Will answered "3"..." entry. **No edit to the bindings file.** | exit 0, `reworded: 3; new: 0` | **overall exit 0** |
| B | `ee1019ab` | "Containment of every cell is not settled (W-029)." deleted from §12. "PLANT-B: the cone has no apex and A is optional (W-029)." added in "The surface — open conjecture". Declared with `approval: W-001`, `tc: TC-001`. | exit 0, `reworded: 4; new: 0` | exit 1, but only because `DeclaredRewordingTests` and `test_placeholder_tag_is_refused` use the lines I touched |
| B2 | `ee1019ab` | Will's two notes on what activation means (TC-031, W-082/W-083) deleted from §3. "PLANT-B2: activation is the effort an actor spends toward A (W-082, TC-031)." (the opposite of W-082) added to the "Items 4 to 6" paragraph. Declared with `approval: W-002`, `tc: TC-002`. | exit 0, `reworded: 4; new: 0` | exit 1, caught only by `test_scratch_rebuild_refuses_the_noted_lines`, a fixture of the expected refused-line set that this very diff edits by hand |
| D2 | `main` moved to `48781a54` | " PLANT-D: agents are made of cells after all." appended to the "Will answered "3"..." entry. The spent declaration `refused_rewordings[1]` was edited to `approval: W-104`. A blank line was appended to TC-043, to satisfy the reminder-only governance check. | exit 0, `reworded: 1; new: 0` | **overall exit 0** |
| E | as D | " (W-999)" (a key that does not exist) in the new entry | exit 0: accepted, since kind "W- tag" was already present | not run |
| E' | as D | a TC reference and a dated-note word added | refused at (e): correct | not run |

## Findings (ranked)

1. **`.github/scripts/claims_register.py:863,871,878` (`opened_by` on `from_text`/`to_text`), with `theory/claims-bindings.json:428-429` (declaration [1], `from_text == to_text`). Severity: must-fix before main.**
   - **What is wrong.** `to_text` is matched only as the opening words of the new entry, so the declaration never pins the new words. Anything written after those opening words passes as "the declared rewording".
   - **Why declaration [1] is the worst case.** Its `from_text` equals its `to_text`, and that text is the entry's whole first sentence. So on this branch it covers any further change to the rest of that paragraph, repeatedly, with no edit to the bindings file at all (plant A, full `check_all` exit 0).
   - **Fix.** Make `to_text` the new entry's complete text, compared after `collapse`. Make `from_text` the old entry's complete text too, or require both as a sha256 of the collapsed text, if size matters. Then `from_text == to_text` cannot occur, so also refuse it explicitly.

2. **`claims_register.py:885-887` (condition (d)) and `:817` (`change_record_exists`). Severity: must-fix before main.**
   - **What is wrong.** "Names your approval and the change record" is checked only as "some W- key exists and some TC file exists". In plant B, W-001 and TC-001 settled a sentence they have nothing to do with. In plant B2, W-002 and TC-002 settled a sentence that reverses W-082.
   - **Fix.** Three requirements:
     - (i) The `tc` file must be added or modified in `base..HEAD`, using the same range `check_governance.py` uses.
     - (ii) The `tc` file's text must contain the `approval` key.
     - (iii) The `tc` file's text must quote words that the new entry has and the old one lacks. For example, require that some run of 6 or more words in the new entry, not present in the old, appears in the TC file. TC-044 meets this for all three real declarations.

   (i) and (ii) are the minimum; (iii) is what makes "names the change record" mean the record of *this* change.

3. **`claims_register.py:871-883` (no locality between the old and the new entry). Severity: must-fix before main.**
   - **What is wrong.** Old and new need only share a carrier. Deleting any known refused line licenses an unrelated sentence anywhere in the file, in any section (plants B and B2). This is the weakness ratchet names. In practice, only the hand-maintained refused-set fixture in the tests caught B2, and this diff shows that fixture is updated whenever the text changes (finding 7).
   - **Fix.** Require `old["section"] == new["section"]`. Better, together with finding 1, also require that the old and new texts share their opening words. TC-044's three rewordings each satisfy both.

4. **`claims_register.py:863-869` (the spent rule) and the lifetime of declarations. Severity: must-fix before main.**
   - **What is wrong.** A declaration is "spent" only while its approval and tc equal the provenance fields on `main`. Change either field, or add a new declaration with the same texts, and it is evaluated afresh. Plant D2 did this after `main` had moved: one field of `refused_rewordings[1]` changed, plus a whitespace touch to a TC, and `check_all` exited 0.
   - **Fix.** A declaration that is present in the bindings file at the base, keyed by carrier, from_text and to_text, can only be spent or an error. It can never accept. Only declarations added in `base..HEAD` can accept anything.
   - **Housekeeping.** Optionally, refuse a spent declaration whose fields differ from the provenance. Optionally, let `make pins` report spent declarations so they can be pruned.
   - **With finding 1 fixed,** a reused declaration would at least have to spell out the planted text in full. It would still pass, though, so this fix is needed as well.

5. **`claims_register.py:782-795,891-897` (`REASON_KINDS` and condition (e)). Severity: should-fix.**
   - **What is wrong.** Condition (e) compares kinds and discards values. A new entry may cite W- keys and TC numbers the old entry never cited, including keys that do not exist. "(W-999)" was accepted (plant E). The same holds for a different dated-note word within the "dated-note word" kind.
   - **What already works.** Bringing a new kind is refused correctly (plant E').
   - **Fix.** For the "W- tag" and "change-record reference" kinds, every key on the new entry must be either among the old entry's keys or the declaration's own `approval`/`tc`, or cited in that TC file. This allows TC-044's W-090. At minimum, every key must resolve in `APPROVALS.jsonl` or `theory/changes/`.

6. **`.github/scripts/test_claims_register.py:1961` (`test_a_brand_new_sentence_with_a_made_up_from_text_fails`) and the class in general. Severity: should-fix, together with findings 1 to 4.**
   - **What is wrong.** The "brand-new sentence" test uses a made-up `from_text`, so it fails trivially at (a). No test pairs a *real* known `from_text` with an unrelated new sentence, which is the case that passes (B, B2). No test covers growth after the opening words (A), reuse after the merge (D2), or unknown keys within a kind (E).
   - **Fix.** Add each of these plants as a test that must fail, and add them to `check_all.py`'s required list.

7. **The five fixture updates (item 6 of the brief). Severity: note.**
   - **What I compared.** Each changed assertion, before and after:
     - the `refused_lines` lookup words;
     - the reasons string, now ending in W-090;
     - the agent label;
     - the `keys_at` expectations;
     - the `cp_span_approvals` binding dropped inside the one fixture that replaces that line;
     - the refused-file shape test, which now allows exactly the three `REWORDED_FIELDS`, all or none.
   - **The guard is not weakened.** No assertion is loosened against the guard. Each one now tracks TC-044's new text and the register's response to it.
   - **Unverified register consequences.** Two `keys_at` changes are register consequences of TC-044 that I did not verify:
     - the cell line moves from `["W-018","W-090"]` to `["W-090","W-105"]`, so W-018 is gone from it;
     - four lines move from W-050, W-095 and W-099 to W-105.

     They belong to the #218/TC-044 review. Note also that the fixture for the refused set (`test_scratch_rebuild_refuses_the_noted_lines`) is the only thing that caught plant B2, and it is a hand-kept list, so it is not a guard.

8. **`test_claims_register.py:1815-1819`. Severity: should-fix (small).**
   - **What is wrong.** `class DeclaredRewordingTests` is defined after `if __name__ == "__main__": unittest.main()`. `python3 test_claims_register.py DeclaredRewordingTests` reports "Ran 1 test ... FAILED (errors=1)": the class does not exist yet when `main()` runs. `check_all.py` and `-m unittest` load the module fully, so the lane is unaffected.
   - **Fix.** Move the class above the guard. Also add `test_claims_register.DeclaredRewordingTests` to `required_classes` (`check_all.py:52`) next to the per-name list.

9. **`records/runs/20261113-stable-refs/RESULTS.md`, §"Tracker #219". Severity: should-fix (wording).**
   - **What is wrong.** "Nothing broader was built: a declaration settles no refusal in general" overstates what was built. Given findings 1 to 4, one declaration naming any existing approval and change record settles any new refused entry on the same carrier, provided one known entry on that carrier is deleted. Once findings 1 to 4 are fixed, the sentence can stand. Until then, it should say what is actually checked.

10. **`claims_register.py`, `settle_rewordings` (branch where `known is None`). Severity: note.**
    - When git cannot say what is known, provenance is copied from the working tree's own `CLAIMS-refused.jsonl`, which the author controls. Nothing is accepted or counted as new on that path, the same as before #219, so this affects only the provenance fields.

## Which fixes must land before main

Findings 1, 2, 3 and 4 must land. With all four applied, a planted sentence would have to:

- sit in the same section as the line it replaces;
- be spelt out in full in the bindings file;
- be quoted in a change record touched on this branch, and that record must name the approval;
- come from a declaration added on this branch.

That is what Will's "names your approval and the change record; it replaces a line that was already on the list" reads as. Findings 5, 6, 8 and 9 should land with them; findings 7 and 10 are notes.

## What I did not check

- TC-044's content, the six successions and seven mints it caused in the register, and whether W-105 approves those words (#218).
- The Lean build: the diff touches no Lean.
- `check_proofs.py`, `check_docs.py` and `check_research.mjs` outside `check_all`.
- Claim-map (`carrier` = claim id) declarations.
- RULES.md as a carrier for the plants. The code path is the same, so I expect the same holes.
- Whether the governance reminder check can be made stricter. It is reminder-only by design: a whitespace touch to any TC satisfied it.

STATUS #219-GR: hold: four must-fix holes (new words unpinned, approval/TC untied, no same-section rule, declarations on main revivable); plants A and D2 pass full `check_all.py` with exit 0
