# Review: TC-026 and TC-027 applied to the carriers in one step (tracker #103)

```text
reviewer: starscream    owner: alpha-trion    lead: Obelisk head 2    date: 2026-10-29
reviewed commit: 9785475 on claude/obelisk-head-2-a53011 (base 15cfd07)
reviewed against: TC-026 as at 9a223c2, TC-027 as at b6e4d10 (both byte-identical at 15cfd07; checked)
method: git archive exports of 9785475 and 15cfd07 into my scratchpad; every check run there, never in the worktree;
        the tag probe and the adversarial edits made only in a third, throwaway export
nothing committed; no tracker write; only this file written in the worktree
```

## Verdict: PASS WITH CHANGES (5 findings, none blocking)

The application does what the two records propose, and nothing beyond it except the one recorded deviation (option A). Every proposed note is present word for word at the line the records name, placed where they say. No approved sentence was altered, and no line was added, removed or moved in any Markdown carrier or in CLAIMS.jsonl. Every pin reproduces, and every check matches the RESULTS tables. The findings are about the record text and RESULTS. None needs a re-pin or a re-application.

## What I reproduced

**1. The diff against the records' texts.** I compared all 10 Markdown carriers line by line between 15cfd07 and 9785475 (`difflib` per line):
- Line counts are equal (CP 286, THEORY 414, SIGNATURE 140, SYNTAX 90, TRACE 112, ONTOLOGY.md 156, LEAN 266, GAPS 413, CONNECTED-RESEARCH 370, CLAIM-MAP 512), and every file still ends with a newline.
- Every change is a pure insertion with no removed characters: 30 notes.
- Every inserted segment, split at the TC-026 and TC-027 boundary on shared lines, is a verbatim substring of the record texts (`\|` unescaped). The one exception is CP 35, which lacks the trailing ` [W-054]` (option A).
- Placements match the records: SIGNATURE 35 has both columns, and 85 sits before the closing `|`; TRACE 35 comes after "(D5 open)"; ONTOLOGY.md 54 is inside the label, and 134 follows the sentence; LEAN 264 and 265 come after "(D4 open)" and "(D5 open)"; CONNECTED-RESEARCH 114 follows "(D4)."; on shared lines TC-026's note comes first.
- I checked every proposed row (not the "no change" rows) of both records against the diff. All are applied, and none is missing.

ONTOLOGY.json, compared structurally: 8 string fields have a TC note appended (the prefix unchanged), and 3 `status_note` fields were added (on clusterOf, nestedIn and recognizedBy). That makes 11 notes, each a verbatim substring of the records (`\"` unescaped). Nothing else changed.

CLAIMS.jsonl:
- 286 lines and 285 ids, in the same order. Exactly 5 rows changed, and on each the old line is a byte prefix of the new one up to the closing braces.
- The only key changed is `tc_applied`. `statement` and `tc_note` are equal by id.
- Each addendum's `text` and `effect` are verbatim from the records, and `tracker` and `authority` are as proposed.
- CL-045 carries `addenda: [TC-026, TC-027]`, in that order. CL-194 gains a new `tc_applied`.
- The added `date` field and the `{tc, approvals}` shape of `authority` follow the TC-025 precedent on CL-035.

**2. Option A.** I restored ` [W-054]` on CP 35 in a throwaway export:
- `test_scratch_rebuild_refuses_the_noted_lines` fails with "Invalid claim succession: CL-011 / CL-184" and "W-007/W-008 rules on unknown or retired id".
- `test_register_matching_the_rebuild_passes_with_hand_fields` fails, ending INCOMPLETE.
- `--statements` reports line 35 as "would be approved under W-054", with the refused hash `98673eed…17d3`, the value RESULTS quotes.
- Without the tag, as committed, both tests pass, and line 35 would be approved under S54.

The stated reason holds.

**3. Pins** (all recomputed at 9785475):
- The refused-line hashes for CP 35, 37, 120, 122 and 271 printed by `--statements` are `f9de13c1…`, `3a25dc9a…`, `2a8317f4…`, `bb428e33…` and `cecf59e5…`, and each sits in `KNOWN_ENTRIES`.
- The register file sha256 is `586b3f8a…bb6d` (`shasum` on the file), equal to `KNOWN_REGISTER_SHA256` and to `check_all.py`'s `register_sha256`.
- The differences are 59, with hash `bd8e4ff0…9e06`. The two map hashes are unchanged (`7cb7728a…`, `f9995c4c…`).
- THEORY.md: `shasum` gives `e81a2db3…6b41` after and `4ae95d90…44c4` before. The predecessor fields match the earlier blocks' values: §1 `683c7047` and §5 `630bdc53` from tc020CarrierRefresh, §3 `889b82ec` from tc023Refresh, and the whole file and math from tc025Refresh.
- The checker's own `renderDocument` (via `compute_theory_values.mjs`) gives §1 `6f8405e1…`, §3 `8a500df2…`, §5 `8d5bfac8…` and math 164 / `4476eb85…`, with no section differing from the contract.
- The document pin is 114 / `59151b41…5f92a`, recomputed by my own script from the contract's stated definition (git ls-files, plus readingFiles, minus program_scope exclusions, minus run folders). By folder that is theory 91 with the rest unchanged. Since 0a7d9fe the only added non-run-folder Markdown files are the TC-026 and TC-027 records. At 15cfd07 the totals are 504 documents, 390 of them in run folders, as the note says.
- `tc026tc027Refresh` is listed in `test_research.mjs` `refreshBlocks`.
- Adversarial case: changing the last hex digit of the §3 digest makes the checker report "Theory section changed: 3. …". So the block is enforced, not decorative.

**4. Checks at 9785475** (my runs; all the same as RESULTS):

| check | result |
|---|---|
| `claims_register.py check` | exit 1, "stale" only |
| `check --statements` | 59 differences, `bd8e4ff0…` |
| `check --citations` | PASS (285 rows) |
| `check_proofs.py` | PASS |
| `check_research.mjs` | FAIL, only the 8 "Unclosed inline math" errors in other runs' folders; 505 documents (391 in run folders; RESULTS.md adds one), pinned 114 / `59151b41…` |
| `node --test test_*.mjs` (markdown-it via OBELISK_NODE_MODULES) | 17 of 18; only the CLI test fails |
| `test_claims_register.py` | 2 failures, 17 errors. The sorted list is identical to the 15cfd07 baseline and to `outputs/44` |
| `test_check_all.py` | OK (19 tests) |
| `check_all.py` | exit 1: proofs-structure, register (KNOWN STATE at the new pin) and register-tests PASS; docs FAIL on the same 8 errors; core-python, worlds, viewer and context-offline UNAVAILABLE |
| package pytest (the brief's command) | 238 passed, 1 failed (`test_installed.py::…test_console_example_writes_a_synthetic_reading`), 2 skipped |

RESULTS left four checks unrun after option A: the research checker, the node tests, `check_proofs.py` and pytest. I ran all four at the final commit, so that gap is closed.

**5. Status, untouched files, reproducibility.**
- Both records' headers say `status: applied`, and both README index rows say `applied`.
- `git diff --stat 15cfd07 9785475` is empty for APPROVALS.jsonl, `theory/proofs/lean`, `package`, `claim-map.json`, `theory/conjectures`, RULES.md and REFERENCES.md. W-054 and W-055 still have `tc: null`, as the brief requires.
- `application.patch` (sha256 `47f85eaa…`) is line for line the committed `git diff 15cfd07 9785475 -- theory .github/scripts`.
- Replaying the four `apply_*.py` scripts on a clean 15cfd07 export reproduces every carrier file, ONTOLOGY.json, CLAIMS.jsonl and the contract byte for byte, except CP 35 (see finding 4).

## Findings (by severity)

**1. (Low-medium) The trailing tags kept on CP 37 and 120 shift what an unguarded rebuild would attribute, by the same mechanism option A fixed at line 35.** At 15cfd07, `--statements` lists CP 37 as "would be approved under W-018" and CP 120 as "would be approved under S44". At 9785475 they read W-054 and W-055. Line 120 carries S44's sentence (CL-044). If the dated-note guard were ever lifted, or a build were allowed (tracker #48), a row minted there would carry S44's words under W-055.

RESULTS ("Choice at application") keeps the two tags because "neither line is a succession target, and neither caused a failure". That is true for the tests, but it leaves this shift unsaid. Line 37 had the same kind of shift before (W-018 on S48's sentence), so this is precedent, not a new defect.

Change: say so in RESULTS and in TC-027's Application section, as a known state for whoever lifts the guard. Whether to drop the two tags as well is the head's call. Dropping them would move two refused-line pins and the differences hash; recording the shift moves nothing.

**2. (Low) Both records' "Verification boundary" still says the opposite of their status.** TC-026 line 280 and TC-027 line 242 read "This record is a draft. Nothing in it was applied or run against the carriers." Under `status: applied`, with an Application section at the top, that is a reader trap. Change: one dated sentence on each, pointing to `records/runs/20261029-apply-tc026-027/RESULTS.md`. TC-025's boundary already does this. The pins cover these files by path only, so no pin moves. Rerun `claims_register.py check` and `check_research.mjs` afterwards.

**3. (Low) TC-026's Application text overstates "exactly", and the line-12 sentence no longer holds for one row.**
- The Application section says "Option 1's proposed texts were applied exactly" and then lists a change at application.
- Line 12 says "The tables keep the old text beside the proposed text as reviewed". But Section A's line-35 row was edited in place, so it no longer shows the text as reviewed at 9a223c2.

Change: "applied exactly, except the one change listed below", and say in that entry that the row's proposed text was edited from the reviewed version (9a223c2), whose text ended in ` [W-054]`.

**4. (Low) RESULTS' reproduction recipe misses the option A step.** `apply_carriers.py` still writes ` [W-054]` on CP 35. A replay following "How to check" therefore differs from 9785475 on that line, by exactly those eight characters, and `git apply --check -R` would hold only after the hand edit. Change: add "drop the trailing ` [W-054]` from CP line 35 (option A)" to step 3, or update the script.

**5. (Low; the checker's, for a later issue, not this application's) The citation check's strict rule on a `tc` field does not reach addenda.** The rule ("not a TC-<n> id") matches only the field paths `tc_applied.tc` and `tc_applied.authority.tc`, never `tc_applied.addendum.tc` or `tc_applied.addenda[].tc`.

Adversarial case: in a throwaway export I set CL-045 `addenda[1].tc` and `authority.tc` to `"W-055"`. `check --citations` reported PASS. The same value at `tc_applied.tc` is flagged DANGLING.

The gap predates this commit (TC-025's `addendum` on CL-035), and the new `addenda` list extends it. The committed values are correct, and the register sha256 pin catches any later edit. For ratchet: widen `CHANGE_RECORD_PATHS` to the addendum paths.

## Not claimed, and not checked

- Option A is a deviation from the reviewed record text, taken on the head's judgement. It is not Will's approval. Applying the records adopts nothing beyond W-054 and W-055 as already approved, not ratified. Will's three TC-026 questions and his one TC-027 question stay open.
- I did not re-review the records' content: they were reviewed and rechecked earlier.
- I did not rebuild Lean or run the axiom reports. No Lean file changed (diff empty), and `check_proofs.py` passes.
- I did not run the check_all lanes that are UNAVAILABLE here (core-python, worlds, viewer reading and build, context-offline). Nothing was installed.
- I did not run `claims_register.py build`.
- I did not check the package and viewer "D5 open" strings beyond reading the RESULTS line numbers; spot-checked, they are correct. They are ratchet's, for a later issue.
- I did not review the APPROVALS.jsonl correction rows the head will append.
- I did not check the 19 known register-test failures for cause beyond confirming the list is identical to the baseline.

STATUS: tracker #103 reviewed at 9785475: PASS WITH CHANGES (5 findings, none blocking; no re-pin needed for findings 2–4)

## Recheck at c85af56 (tracker #103)

```text
reviewer: starscream    rechecked: ee683a8..c85af56 (alpha-trion's fixes for findings 1-4; the head took finding 1 as
"drop the tags" [head's judgement])    method: git archive export of c85af56, plus a fresh export of 15cfd07 for the
replay; nothing run in the worktree; nothing committed; only this section appended
```

**Verdict: PASS. Findings 1–4 are closed. Finding 5 stays open for ratchet, as intended, in a separate issue.**

- **Finding 1 (tags dropped on lines 37 and 120).**
  - *Only those two lines changed.* In CURRENT-POSITION.md, between ee683a8 and c85af56, only lines 37 and 120 differ. Each new line is the old line minus exactly ` [W-054]` or ` [W-055]`, and the file still has 286 lines.
  - *The three lines keep their baseline approvals.* At c85af56, `check --statements` reports lines 35, 37 and 120 as "would be approved under" S54, W-018 and S44. Those are the 15cfd07 values I recorded in the first review.
  - *The two named tests pass:* `test_scratch_rebuild_refuses_the_noted_lines` and `test_register_matching_the_rebuild_passes_with_hand_fields`.
  - *Re-pins reproduced.* The refused-line hashes are 37 = `27baaee2…29c8` and 120 = `54d6d5af…c794`, both in `KNOWN_ENTRIES`. Lines 35, 122 and 271 are unchanged (`f9de13c1…`, `bb428e33…`, `cecf59e5…`). There are 59 differences, with hash `619261b7…ff9c` in `check_all.py`. The register file pin is unchanged at `586b3f8a…bb6d` (shasum), and the map hashes are unchanged.
  - *No research pin moved.* The research contract and `test_research.mjs` are unchanged between ee683a8 and c85af56. THEORY.md is still `e81a2db3…`, and the checker reports pinned 114 / `59151b41…` with math 164.
- **Findings 2 and 3 (the records' text).**
  - *Verification boundaries.* Both records' "Verification boundary" sections now open with an "Applied 2026-10-29 under tracker #103" sentence. The draft paragraph is kept and labelled as the draft's.
  - *Restored rows.* TC-026's line-35 and line-37 rows and TC-027's line-120 row are restored to the reviewed text. Each is byte-identical to its row at 9a223c2 or b6e4d10 up to the closing cell. Only a "Changes at application (tracker #103)" sentence is added, in the reason column.
  - *Application sections.* They now say the texts were "applied exactly as reviewed … except for the trailing approval tags". They name each tag and its reason: option A for line 35, review finding 1 for lines 37 and 120.
  - *Back-reference rows.* The back-references now cite the head's correction rows at 8417dd0. I read those two appended APPROVALS rows: `W-054-tc` and `W-055-tc`, with `corrects` and `field: tc`, setting TC-026 and TC-027, and leaving the original rows untouched. I checked only that they say what the records cite.
  - *Nothing else moved.* No other line of either record changed.
- **Finding 4 (replay).** `apply_carriers.py` now ends with the three tag drops. I replayed the four scripts from c85af56's run folder on a fresh export of 15cfd07. All 13 target files come out byte-identical to c85af56: the 10 Markdown carriers, ONTOLOGY.json, CLAIMS.jsonl and the research contract.
- **No other line changed.** Between ee683a8 and c85af56 the theory and scripts diff is confined to CURRENT-POSITION lines 37 and 120, the two TC records' Application, row and boundary text, and the two pins in `test_claims_register.py` and `check_all.py` (plus one comment). The diff is empty for `package/`, `theory/proofs/`, `theory/formalization/`, THEORY.md, CONNECTED-RESEARCH.md, CLAIMS.jsonl and APPROVALS.jsonl. HEAD has moved on to 6c2e960 (tracker #99), which touches none of these.
- **Checks at c85af56 (all at baseline).**

  | check | result |
  |---|---|
  | `claims_register.py check` | exit 1, "stale" only |
  | `--citations` | PASS |
  | `check_proofs.py` | PASS |
  | `test_claims_register.py` | 19 failures and errors, the sorted list identical to 15cfd07's |
  | `test_check_all.py` | OK |
  | node tests | 17 of 18; only the CLI test fails |
  | `check_research.mjs` | FAIL on exactly 8 errors, all "Unclosed inline math" in other runs' folders |
  | `check_all.py` | exit 1: register PASS (KNOWN STATE at `586b3f8a…`, snapshot `619261b7…`), register-tests PASS, proofs-structure PASS, docs FAIL on those 8 errors, the unprovisioned lanes UNAVAILABLE |

  I did not rerun the package tests, because no package file changed after 9785475, where they gave 238 passed and the 1 known failure.

Not checked in this recheck: the RESULTS.md prose beyond its finding 1–4 entries and pin table; the new `outputs/50`–`58` files, beyond the fact that my own runs agree with what they name; and the 8417dd0 correction rows as approval-carrier edits, which are the head's and outside this review.

STATUS: tracker #103 rechecked at c85af56: PASS (findings 1–4 closed; finding 5 open for ratchet, later issue)
