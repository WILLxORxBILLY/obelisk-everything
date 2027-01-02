# tracker #103: TC-026 and TC-027 applied to the carriers in one step (results)

```text
owner: alpha-trion    reviewer: starscream    lead: Obelisk head 2    date: 2026-10-29
worktree: .claude/worktrees/obelisk-head-2-a53011, branch claude/obelisk-head-2-a53011, HEAD 15cfd07 throughout
records applied: theory/changes/TC-026-an-agent-moves-cells-toward-a-target.md (tracker #101, final 9a223c2)
                 theory/changes/TC-027-l2-stays-given-from-outside.md (tracker #102, final b6e4d10)
authority: the head's judgement (brief.md), under Will's standing word "feel free to use your judgement on things, just
           note when you do"; reaches main only on Will's word
nothing committed; no tracker write; APPROVALS.jsonl, every Lean file and every package file untouched; nothing installed;
claims_register.py build never run
node v26.12.0 with the read-only modules at OBELISK_NODE_MODULES (markdown-it available); python3 3.9.6 for the checkers;
~/.venvs/obelisk python for pytest
```

## In plain words

Both records are applied as reviewed, except that three trailing approval tags were dropped (lines 35, 37 and 120 of CURRENT-POSITION; see "Choice at application" and "Changes after review"). TC-026's notes go first wherever a line is shared. Every pin the records list was re-pinned by the repository's own procedure.

No shape, region, gap or reading changes. The edits are dated notes on carrier lines and notes inside register rows. No approved sentence, register statement or proved statement changes.

**One point was settled by the head at application (option A, below).** TC-026's line-35 note as reviewed ended with the tag `[W-054]`. With it, two register tests that build the register without the dated-note guard broke the claim succession at that line. The tag is now dropped, and the checks are back at their baselines.

## Choice at application (the head's option A)

TC-026's proposed note for CURRENT-POSITION line 35 ended with the tag ` [W-054]`. Line 35 is where the register's claim succession lands: CL-011 and CL-184 pass to CL-194 under approval S54. Two register tests build the register without the dated-note guard (`test_scratch_rebuild_refuses_the_noted_lines` and `test_register_matching_the_rebuild_passes_with_hand_fields`). In that build, the trailing approval tag makes the row minted at line 35 take W-054 instead of S54, so the succession binding breaks. These tests check behaviour, not a pin.

I stopped and put two options to the head. **The head chose option A [head's judgement]:** drop the trailing tag, since the note already opens with "(TC-026, W-054)". Applied:
- the tag is removed from the carrier note;
- the same correction is made in TC-026's Section A row for line 35, with a one-line "Changes at application" entry in its Application section giving the reason;
- line 35's refused-line hash is re-pinned to `f9de13c1…e7c2`;
- `check_all.py`'s `differences_sha256` is re-pinned to `bd8e4ff0…9e06`.

No test assertion changed. The register file and both map hashes are unchanged by this step. Line 37's `[W-054]` and line 120's `[W-055]` were kept at first, because neither line is a succession target and neither caused a failure. Starscream's review (finding 1) showed that they shift attribution in the same way; they were dropped after review (see "Changes after review").

Afterwards, the register tests are back to the baseline 19, `test_check_all.py` is OK, and check_all's register and register-tests lanes pass (`outputs/41`–`46`).

## Files touched

Full diff from 15cfd07 to the final state, excluding the head's own APPROVALS.jsonl correction rows (8417dd0): `application.patch` (sha256 `1cddff75faf9c8861832416d6a426b50da9e4cc8c3a785455c3482b4090e4400`). Per-file sha256 before and after: `outputs/33-file-sha256.txt`.

| file | what changed | how |
|---|---|---|
| theory/CURRENT-POSITION.md | dated notes appended to lines 35, 37, 122, 271 (TC-026) and 120, 271 (TC-027, after TC-026's note); line 35's trailing ` [W-054]` then dropped (option A) | `apply_carriers.py`, then the option A step |
| theory/THEORY.md | notes appended to line 20 (TC-026, then TC-027), 59 and 164 (TC-026), 148 (TC-027); no `$…$` added | `apply_carriers.py` |
| theory/formalization/SIGNATURE.md | line 35 (Σ-S8a): definition column and basis column (TC-026); line 64 (TC-026); line 85 Σ-F18 (TC-027) | `apply_carriers.py` |
| theory/formalization/SYNTAX.md | lines 14 and 76 (TC-026) | `apply_carriers.py` |
| theory/formalization/TRACE.md | line 72 (TC-026); line 35 (TC-027) | `apply_carriers.py` |
| theory/formalization/ONTOLOGY.md | line 54 edge label; line 134 (TC-026) | `apply_carriers.py` |
| theory/formalization/LEAN.md | line 264 (TC-026); line 265 (TC-027) | `apply_carriers.py` |
| theory/formalization/GAPS.md | line 151 (TC-027) | `apply_carriers.py` |
| theory/CONNECTED-RESEARCH.md | line 114 (TC-026; the pinned phrase "A theory-level agent remains attractor-based" still occurs once); line 367 (TC-027) | `apply_carriers.py` |
| theory/proofs/CLAIM-MAP.md | lines 351 and 373: TC-026 note, then TC-027 note | `apply_carriers.py` |
| theory/formalization/ONTOLOGY.json | 11 notes (details below the table) | `apply_ontology.py` (byte-identical round trip checked) |
| theory/CLAIMS.jsonl | note fields only, in five rows (details below the table); no statement, status, approval or key changed | `apply_register_notes.py` |
| theory/changes/TC-026-…md, TC-027-…md | header `status: draft` → `applied`; in TC-026, the line-35 row loses the trailing ` [W-054]` and the Application section gains a "Changes at application" line (option A); the "Drafted, not applied" line replaced; an "Application (tracker #103)" section added, carrying the back-reference to W-054 / W-055 (APPROVALS untouched) | inline script, logged in this file |
| theory/changes/README.md | both index rows: status `draft` → `applied` | inline script |
| .github/scripts/test_claims_register.py | five refused-line hashes, `KNOWN_REGISTER_SHA256`, a comment | re-pin |
| .github/scripts/check_all.py | `register_sha256`, `differences_sha256`, a comment | re-pin |
| .github/scripts/research_contract.current-edition.json | new block `tc026tc027Refresh`; `checkedDocuments` re-pinned with one pin-history entry naming #101, #102 and #103 | `apply_contract_refresh.py` (byte-identical round trip checked) |
| .github/scripts/test_research.mjs | `'tc026tc027Refresh'` added to `refreshBlocks`, plus a comment | the #83 precedent: a new refresh block is listed there on purpose |

The ONTOLOGY.json notes:
- `Agent.referent_note` (TC-026);
- `cell_rulings_2026_10_22.scope` (TC-026, then TC-027);
- `mayDisaggregate.status_note` and `I24.status_note` (TC-026, then TC-027 on each);
- new `status_note` on `clusterOf`, `recognizedBy` and `nestedIn` (TC-026);
- `L2.status_note` (TC-027).

The CLAIMS.jsonl notes:
- CL-012 `tc_applied.addendum` (TC-026);
- CL-044 `tc_applied.addendum` (TC-027);
- CL-045 `tc_applied.addenda` = [TC-026's, TC-027's], the list form the brief asks for;
- CL-193 `tc_applied.addendum` (TC-026);
- CL-194: a new `tc_applied` (TC-026), its `tc_note` kept.

Every carrier edit checked the anchor text it relies on and the line number the record names. No line was added, removed or moved in any Markdown carrier or in CLAIMS.jsonl: each has the same line count before and after, and no newline was lost. Lines were added only where expected: ONTOLOGY.json gains 3 (the three new `status_note` fields); the two TC records gain their Application sections; the contract, `test_claims_register.py` and `test_research.mjs` gain the new block and comments. The edits apply the records' texts word for word, except the one tag dropped under option A, which TC-026 now records.

**Not applied, by the records' own terms:**
- the C-037 note (TC-026 Section E: the conjecture owner's call);
- the Option 3 Lean sketch;
- every "no change" row;
- the evidence file;
- REFERENCES.md;
- the package.

## Pins, before and after

| pin | where | before | after |
|---|---|---|---|
| refused CURRENT-POSITION.md:35 | test_claims_register.py KNOWN_ENTRIES | d47faf2c…9380 | f9de13c1102b5e61483985eefa88b144b383b1a7f48309c41aae465b6978e7c2 (option A; with the tag it had been 98673eed…17d3) |
| refused CURRENT-POSITION.md:37 | same | 1edc3515…b0eb | 27baaee23f04d6053b10204262091e054e999b992c3c39377d58c03e4f9929c8 (after review, tag dropped; at 9785475 it was 3a25dc9a…7f4a) |
| refused CURRENT-POSITION.md:120 | same | 9e58a3de…d9f1 | 54d6d5afce40724131ec22b66fedc141ef736518f399904d40372c2487c5c794 (after review, tag dropped; at 9785475 it was 2a8317f4…1e5e) |
| refused CURRENT-POSITION.md:122 | same | a563077b…6ba1 | bb428e339f850f3e24b29a84b73540910b5a9c798a043f74083416fc947f35b1 |
| refused CURRENT-POSITION.md:271 | same | 1f204e1e…4b23 | cecf59e5ea19f5c5c3d3b0018df823834c8c3cb55741c4398c11c4837d797d04 |
| register file sha256 | KNOWN_REGISTER_SHA256 and check_all `register_sha256` | 102a579c…40e9 | 586b3f8ac46101f10e2b5d34fa0d57d8f3fc6027550e792c27b8194b5b7bbb6d (unchanged by the review step) |
| statement differences | check_all `differences`, `differences_sha256` | 59, cf97c224…8f26 | 59, 619261b7c3d94a535b986b9f7f5f2042cb0c4faef8ccd66fc42ae8b44179ff9c (after review; at 9785475, after option A, bd8e4ff0…9e06; with all three tags, 28d5744e…e241) |
| committed map / rebuild map | KNOWN_COMMITTED_MAP / KNOWN_REBUILD_MAP; check_all | 7cb7728a… / f9995c4c… | unchanged (note fields are not compared fields; no carrier line was added) |
| THEORY §1 digest | contract, `tc026tc027Refresh.sections` | 683c7047…7dcbf (tc020CarrierRefresh) | 6f8405e1f26ef10c6ae41f2605b9b0ff3adf6b640efadcbedd5da32ca1488010 |
| THEORY §3 digest | same | 889b82ec…f562 (tc023Refresh) | 8a500df2be9e7cc44b7204b75f7421b6a3909e80739f6d56697987b9bf7a1e5c |
| THEORY §5 digest | same | 630bdc53…bc25c24 (tc020CarrierRefresh) | 8d5bfac89d6a760ab52969501b47c9bff604ee30996a4fa724cc91826d89b182 |
| THEORY.md whole file | `tc026tc027Refresh.theorySha256` | 4ae95d90…44c4 (tc025Refresh) | e81a2db34eb87881606cc27a7f34c8e71b5a05b4347417f4e717e21d03946b41 |
| theory math | `tc026tc027Refresh.theoryMath` | 164, 4476eb85… | unchanged: 164, the identical token list |
| document pin | `checkedDocuments` | 112, b6d1f408…d1c9, atCommit 0a7d9fe, theory 89 | 114, 59151b417683026cd0bddd95753c92ab03d9996eeb58a77cf4cccb13b9b5f92a, atCommit 15cfd07, theory 91; run-folder figures 390 / 504 |

The THEORY values come from `compute_theory_values.mjs` (`outputs/16`). It is the #83 script with the worktree file added, using the checker's own `renderDocument` and section regex. Only §1, §3 and §5 differ from the contract, and the math token lists are identical.

The document pin comes from `records/runs/20261027-contract-refresh-2/compute_pin.py` at 15cfd07 (`outputs/17`). The two added paths are the TC-026 and TC-027 files, and none were removed. It matches starscream's figure.

The register values come from `statement_result` in `test_claims_register.py` and `check --statements` (`outputs/14`, `15`; after review `outputs/51`, `52`). Exactly the five refused lines moved. After review, an unguarded rebuild would attribute line 35 to S54, line 37 to W-018 and line 120 to S44, as before the application (`outputs/51`). THEORY.md is unchanged by the review step, so the research pins do not move.

## Checks

| check | before (15cfd07, nothing applied) | after (applied, re-pinned) |
|---|---|---|
| `claims_register.py check` | exit 1, "stale" only (known state) | exit 1, "stale" only (known state at the new pin 586b3f8a…); rerun after option A and after review (`outputs/53`) |
| `check --statements` | 59 differences, cf97c224… | after review: 59 differences, 619261b7… (= the new pin; `outputs/51`) |
| `check --citations` | PASS | PASS (after review: `outputs/54`) |
| `check_proofs.py` | PASS | PASS |
| `check_research.mjs` (CLI) | FAIL: 8 errors, all "Unclosed inline math" in run-folder files of other runs (20261027-sources-scout, 20261028-first-real-check, 20261028-second-reader-run); no theory error; pinned 114 / 59151b41… | FAIL: the same 8 run-folder errors, nothing else; no "Theory section changed" and no "Theory file changed"; the same after review (`outputs/57`) |
| `node --test test_research.mjs` | 15/16: only the CLI test fails, on those 8 errors | 15/16: the same single failure; the refresh-block test passes with the new block listed |
| `node --test test_*.mjs` | not run before | 17/18: the same single failure |
| `test_claims_register.py` | 19 failures and errors (2 failures, 17 errors): the known baseline | after review: the same 19, an identical list (`outputs/55`); after option A, the same (`outputs/44`); with the line-35 tag, it had been 21 (`outputs/28`) |
| `test_check_all.py` | OK | OK (after review: `outputs/56`) |
| `python -m pytest package/tests` (`PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider --ignore=package/tests/repository`) | 238 passed, 1 failed (`test_installed.py::…test_console_example_writes_a_synthetic_reading`, the known baseline), 2 skipped | the same: 238 passed, the same 1 failed, 2 skipped |
| `check_all.py` | exit 1: register PASS, register-tests PASS, proofs-structure PASS, docs FAIL (render and render-guards on the 8 run-folder errors), core-python, worlds, viewer and context-offline UNAVAILABLE | after review, exit 1: register PASS (new pin, 619261b7…), register-tests PASS, proofs-structure PASS, docs FAIL (the same 8 run-folder errors, identical list), the same lanes UNAVAILABLE (`outputs/58`, `check-all-review/`); the same after option A (`outputs/46`); with the line-35 tag, register-tests had failed (`outputs/32`) |

**Baseline failures, named.** These are present before and after this change, and none is caused by it:
- 8 "Unclosed inline math" errors in run-folder Markdown of other runs;
- the 19 known register-test failures and errors, which come from the absent `../experiments` sibling and the existing `cells` claim-map row;
- `test_installed.py::InstalledWindowTests::test_console_example_writes_a_synthetic_reading`;
- check_all lanes UNAVAILABLE because they are not provisioned. Nothing was installed.

Outputs: `outputs/00`–`10` (before), `11`–`18` (application), `21`–`33` (after, with the tag), `30` (the probe), `41`–`46` and `check-all-optA/` (after option A), `50`–`58` and `check-all-review/` (after review, the final state), `check-all-before/`, `check-all-after/`. The checks that neither step touches were not rerun after them: the node tests, `check_proofs.py` and pytest. The research checker CLI was rerun after review. The research contract does not cover CURRENT-POSITION.md, and the TC-026 file counts there by path only.

## What stays stale outside the carriers (for a later issue; ratchet's)

- **Package docstrings and emitted notes saying "D5 open":**
  - `package/src/obelisk/flow.py` line 44;
  - `package/src/obelisk/cells.py` line 32;
  - `package/src/obelisk/worlds/reading.py` lines 23–24, plus the note it writes into output at lines 200 and 259;
  - `package/src/obelisk/worlds/flow_world.py` lines 23–24.
- **The viewer:** `package/viewer/README.md` line 73; `package/viewer/src/cells.js` line 9; `package/viewer/src/app.js` lines 363, 527 and 549 ("D5 open"); and lines 126–149, where "agent" is used in the old cluster sense.
- **`package/src/obelisk/worlds/planted_agents.py`:** "planted agent" pulled toward A is a test-world label, not the theory's agent.
- **APPROVALS.jsonl W-054 and W-055** still have `"tc": null`. The head appends correction rows itself.
- **The C-037 record** still reads an agent as a locked cluster; that is the conjecture owner's call (TC-026 Section E).

## Changes after review

tracker #103. Starscream reviewed the application at 9785475 (`review.md`, committed at ee683a8): pass with changes, 5 findings, none blocking. Findings 1 to 4 are applied here; finding 5 (the citation check's `tc` rule does not reach `addendum`/`addenda`) is ratchet's, for a later issue.

- **Finding 1 [head's judgement].** The trailing tags ` [W-054]` on CURRENT-POSITION line 37 and ` [W-055]` on line 120 are dropped, for the same reason as line 35. A register built without the dated-note guard would mint those lines under the new tag instead of W-018 and S44. Each note already names its ruling at its start.
  - TC-026's line-37 row and TC-027's line-120 row keep the reviewed text, with a "Changes at application" remark beside it. Each record's Application section lists the drop.
  - Re-pinned: line 37 `3a25dc9a…` → `27baaee2…`; line 120 `2a8317f4…` → `54d6d5af…`; `differences_sha256` `bd8e4ff0…` → `619261b7…`. The register file pin does not move (CLAIMS.jsonl is unchanged), and neither does any research pin (THEORY.md is unchanged).
  - `--statements` now attributes lines 35, 37 and 120 to S54, W-018 and S44, as before the application.
  - Rerun: plain register check (stale, the known state), `--statements`, `--citations`, `test_claims_register.py` (the baseline 19), `test_check_all.py` (OK), `check_all.py` (register and register-tests PASS, docs the same 8 errors) and the research checker CLI (the same 8 errors only).
- **Finding 2.** Both records' "Verification boundary" sections open with a dated sentence: applied under tracker #103 at 9785475, with this file named. The draft's boundary paragraph follows unchanged.
- **Finding 3.** TC-026's Application section now says the texts were applied exactly as reviewed (9a223c2) except for the trailing tags. Its "Changes at application" entry names both tags, line 35 (option A) and line 37 (finding 1).
  - Section A's line-35 row is restored to the reviewed text, ending ` [W-054]`, with the correction beside it rather than in place. Line 37's row has the same form. TC-027's Application section and its line-120 row take the same form.
  - The two Back-reference bullets now say that the head appended the correction rows setting W-054's and W-055's `tc` (8417dd0), instead of "stays null". That statement went stale with 8417dd0.
- **Finding 4.** `apply_carriers.py` now ends with the three tag drops, so the recipe reproduces the committed state. The replay check is described under "How to check".

## How to check

```sh
W=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011; R=$W/records/runs/20261029-apply-tc026-027
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
export NODE_OPTIONS="--import $W/records/runs/20261027-checker-scope/resolve_external_modules.mjs"
cd $W
git apply --check -R $R/application.patch                      # the worktree holds exactly the patch, relative to 15cfd07
node $R/compute_theory_values.mjs $W HEAD                      # worktree: no section differs from the contract; math 164
python3 -I records/runs/20261027-contract-refresh-2/compute_pin.py $W HEAD 0a7d9fe   # 114, 59151b41…
python3 -I .github/scripts/claims_register.py check --statements   # 59, 619261b7…
(cd .github/scripts; python3 test_claims_register.py)          # the 19 known
(cd .github/scripts; python3 test_check_all.py)                # OK
node .github/scripts/check_research.mjs                        # only the 8 run-folder math errors
```

To reproduce the application on a clean copy of 15cfd07:
1. Run `apply_carriers.py`, `apply_ontology.py` and `apply_register_notes.py`, each with the root as argument. `apply_carriers.py` writes both records' notes and then drops the three trailing tags (lines 35, 37 and 120), so it reproduces the committed carriers. This was checked by replaying all four scripts on a `git archive` export of 15cfd07: every carrier, ONTOLOGY.json, CLAIMS.jsonl and the contract are byte-identical to the worktree.
2. Run `apply_contract_refresh.py .github/scripts/research_contract.current-edition.json`.
3. Make the edits to the two TC records, the README and the three test/check files by hand, as in `application.patch`. These include the review step's TC corrections and the re-pins of lines 37 and 120 and of the differences hash.

STATUS: done, not run after the review step: node tests, check_proofs.py and pytest (the step touches none of their inputs; their earlier results stand)
