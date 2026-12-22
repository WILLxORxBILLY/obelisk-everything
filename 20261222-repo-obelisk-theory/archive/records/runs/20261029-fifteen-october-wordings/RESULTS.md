# tracker #105: TC-028, Will's four approved wordings of 15 October applied to the carriers (results)

```text
owner: alpha-trion    reviewer: starscream    lead: Obelisk head    date: 2026-10-29
worktree: .claude/worktrees/obelisk-head-handover-a8d468, branch claude/obelisk-head-handover-a8d468, HEAD e6e65f3 throughout
authority: W-067 (Will, 2026-10-29, button "Yes, both"), applying W-004, W-006, W-009, W-011 (Will, 2026-10-15)
change record: theory/changes/TC-028-fifteen-october-wordings.md (status applied)
nothing committed; no tracker write; APPROVALS.jsonl, CURRENT-POSITION.md, every Lean file and the package untouched;
claims_register.py build never run; nothing installed
python3 3.9.6 (-I) for the register checks; ~/.venvs/obelisk python for pytest; node with OBELISK_NODE_MODULES and the
loader hook records/runs/20261027-checker-scope/resolve_external_modules.mjs, as SETUP.md section 5 describes
```

## In plain words

The four wordings Will approved on 15 October are now in the carriers, word for word, each with a short dated note. No line was added, removed or moved in THEORY.md or RULES.md. The four register rows carry a hand-written TC-028 note saying the carrier now matches the statement. No statement, status, approval, key or `carrier_note` was edited.

No shape, region, gap, reading or proved statement changes. All four are wording changes.

**One consequence the brief did not foresee.** The register's statement check now ends INCOMPLETE instead of with its pinned 59 differences, and the check-script suite goes from 21 to 37 failing tests (39 counting two subtests). The cause is entirely the register builder:
- it names each row by a hash of the carrier's *old* text;
- it only recognises RULES line 121 by its old opening.

Putting Will's words into the carriers is exactly what the builder never expected (each row's `carrier_note` said so). A two-part fix outside this brief's files was tested on a scratch copy. With the index row added and the re-pins below, it returns the statement check to the identical 59 differences (differences sha256 unchanged) and the suite to the identical 21. It is left as a candidate for the head (see "Register: what applying the wordings does to the check").

## The four changes

| # | Will (2026-10-15) | Carrier | Before (the part that changes) | After |
|---|---|---|---|---|
| 1 | W-004 "4. recommended revision" | RULES.md 163 | "…pole placement of G29 (S49), at A's own level \*\*input opposes output and local opposes global\*\*: … S49 said only "a placement, not a claim of independence". This follows from the ruling; it is not a separate choice. It is listed for Will with the §2 wording (SECTION2-DRAFT.md)." | CL-180's statement word for word ("…pole placement of S49, at A's own level input opposes output and local opposes global: … This follows from the ruling; it is not a separate choice.") + dated note |
| 2 | W-006 "nix the last sentence" | THEORY.md 379 | "… volume calculations. They do not supply an empirical coordinate reader, a population, or a causal mechanism." | "… volume calculations." + dated note |
| 3 | W-009 "and okay" | RULES.md 121 | "\*\*Still ADDED (encoding choices, not ruled):\*\* the bookkeeping words appeared, ceased, persists, moved in, moved out, outermost; …" | "Encoding choices: the bookkeeping words appeared, ceased, persists, moved in, moved out and outermost; …" + dated note |
| 4 | W-011 "2. approve revision" | THEORY.md 337–344 | list items "… required work; / energy; / change in residual volume." | "… required work; / change in residual volume." Line 344 is now the dated note, indented as a continuation of the last item. |

The full texts, the readings and the narrower choices are in TC-028. Will's table is `WILL-TABLE.md`.

**Narrower readings applied, recorded in TC-028:**
- **W-011** removes "energy" from the list only. The density sentence (line 346) and line 348 keep "energy". CURRENT-POSITION §5 already lists the quantities without energy and keeps the density sentence.
- **W-009** concerns line 121 only. Line 122 (TC-020, cells) is unchanged; its "likewise ADDED" now points back at a line that no longer says ADDED.
- **W-004**: nothing replaces the dropped `SECTION2-DRAFT.md` reference, and the §E5 heading is unchanged.

**CURRENT-POSITION.md** holds none of the four sentences and was not touched.

**The 15 October Hermes exchange is not available** on this machine: it is not in `~/.hermes` state.db or sessions, nor in the repository or `.arkenos/`. The readings rest on the APPROVALS fields `verbatim`, `message_verbatim`, `rules_on.wording` and `wording_source`.

## Files touched

| file | sha256 before (e6e65f3) | sha256 after | what |
|---|---|---|---|
| theory/THEORY.md | e81a2db34eb87881606cc27a7f34c8e71b5a05b4347417f4e717e21d03946b41 | cedbdd7005e0bbd30b9ae9f43ee5152721c5d64ef43abd9324c4a6d4b33f1bb6 | lines 343, 344, 379 (`apply_carriers.py`) |
| theory/formalization/RULES.md | 5d8e8e9ba1dd0a66cc1fccd72e2cdb57de2ddeb29bdb763b6b55b4c8b4410f60 | 15132de7506d7998435e860ffd22b01830f1656a0a3680707ce086d5e00042f1 | lines 121, 163 (`apply_carriers.py`) |
| theory/CLAIMS.jsonl | 586b3f8ac46101f10e2b5d34fa0d57d8f3fc6027550e792c27b8194b5b7bbb6d | 18b7851e1164ad879800971afbd0ced3c55e00143c7c48adf1271bc38e8f31a3 | `tc_applied` on CL-180, CL-187, CL-189; `tc_applied.addendum` on CL-156 (`apply_register_notes.py`) |
| .github/scripts/research_contract.current-edition.json | 48124ed4…36ec5c | ce401ea0791e8d97ec1b5e63360335bf573a69a90f9561d55646a3bb9f5c271f | new block `tc028Refresh`; `checkedDocuments` re-pinned (`apply_contract_refresh.py`) |
| .github/scripts/test_claims_register.py | aec207ec…f9904 | f4222840043f8d3d93ee4aa2b7bc995f13533f3accb68ac39fffbfa7f3f9387c | `KNOWN_REGISTER_SHA256` + comment |
| .github/scripts/check_all.py | 768e576d…76f30 | efe9963dc2a6518358026f68982099cebddb291ef6a3c2ba9a16d860c7444714 | `register_sha256` + comment |
| theory/changes/TC-028-fifteen-october-wordings.md | (new) | see `outputs/34-file-sha256-before-after.txt` | the change record |

Full diff relative to e6e65f3, including the new TC-028 file: `application.patch`. Line counts are unchanged: THEORY.md 413, RULES.md 168, CLAIMS.jsonl 285. `apply_carriers.py` replayed on a clean `git archive` of e6e65f3 gives byte-identical THEORY.md and RULES.md. Every edit script checks the exact old text and refuses on any mismatch.

## Pins, before and after

| pin | where | before | after |
|---|---|---|---|
| register file sha256 | `KNOWN_REGISTER_SHA256` (test_claims_register.py) and `register_sha256` (check_all.py) | 586b3f8ac46101f10e2b5d34fa0d57d8f3fc6027550e792c27b8194b5b7bbb6d | 18b7851e1164ad879800971afbd0ced3c55e00143c7c48adf1271bc38e8f31a3 |
| statement snapshot (`KNOWN_ENTRIES`, differences 59 / 619261b7…, committed map 7cb7728a…, rebuild map f9995c4c…) | test_claims_register.py, check_all.py | as listed | **not re-pinned**: the check is INCOMPLETE, so there is no complete snapshot to pin (see below) |
| THEORY.md whole file | `tc028Refresh.theorySha256` | e81a2db34eb87881606cc27a7f34c8e71b5a05b4347417f4e717e21d03946b41 (tc026tc027Refresh) | cedbdd7005e0bbd30b9ae9f43ee5152721c5d64ef43abd9324c4a6d4b33f1bb6 |
| THEORY §9 digest | `tc028Refresh.sections` | e5ee3d9a30ae11af57c108d6ba9534efdb4761b42ce178215c34dbf5d9acc17b (frozen research_contract.json) | 2d2d8361ee433d30c4fe1fd4139b1adebf5e221ba24bd9174116e5e9802d5663 |
| THEORY §11 digest | same | eceb3533410566bdea6017a6f6394b7be43948bc14d371304771de6739504a7c (tc020CarrierRefresh) | a044eb017e50dbab8ab3f7a460dd2d0acd012240d2249755fbe3b839f9afc1ba |
| theory math | `tc028Refresh.theoryMath` | 164, 4476eb85… | unchanged: 164, identical token list |
| pinned documents | `checkedDocuments` | 118, 78caa74bfdf2c8ff4e9c4c222c4af920f5936f2f4cb4161b20f16175c303aa06, theory 91 | 119, b76c1301d1a6a669229a718e0e9dc534af4e2410a60e7e4bdf484bbace446052, theory 92 (the set at e6e65f3 plus the TC-028 path; it holds once the head's commit tracks TC-028) |

The section and file values come from `compute_theory_values.mjs` (`outputs/10`). It is tracker #103's script, unchanged in logic, and uses the checker's own `renderDocument` and section regex: only §9 and §11 differ, and the math token lists are identical. The document pin is the `checkedDocuments` definition applied to e6e65f3 with and without the TC-028 path (`outputs/11`). Without the path it reproduces the committed 118 / 78caa74b…, which validates the method.

## Checks

| check | before (e6e65f3) | after (worktree, as applied) |
|---|---|---|
| `claims_register.py check --statements` | exit 1: FAIL, 59 differences, differences sha256 619261b7…, register 586b3f8a… (`outputs/00`) | **exit 2: INCOMPLETE.** Four errors: "W-004 rules on unknown or retired id 'CL-180'", and the same for W-006/CL-189, W-009/CL-156 and W-011/CL-187. Listed: 25 gone (the 21 + CL-156, CL-180, CL-187, CL-189), 11 added (the 9 + CL-210 at THEORY 337 and CL-211 at THEORY 379), 29 refused (the 28 + RULES.md:163, which carries the dated note). Differences sha256 49dc7034… (`outputs/20`). |
| `claims_register.py check` (plain) | exit 1, "stale" only (`outputs/04`) | exit 1: "TC-028 missing from index" (the head's index row), the same four ruling errors, "stale" (`outputs/21`) |
| `claims_register.py check --citations` | PASS (`outputs/05`) | PASS: TC-028 and W-067 resolve (`outputs/22`) |
| check-script suite (`PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -B -m pytest .github/scripts -q -p no:cacheprovider`) | **21 failed, 114 passed**, 76 subtests passed (`outputs/01`; the 21 are SETUP.md's) | **39 failed, 98 passed**, 74 subtests passed (`outputs/23`). That is 37 distinct tests: the same 21 plus 16 new (`outputs/24-new-failures.txt`), plus 2 subtest failures of `test_duplicate_id_is_counted_whichever_copy_comes_first`. None of the 21 went away. |
| research checker CLI (`node .github/scripts/check_research.mjs`) | FAIL, 9 errors: the 8 run-folder "Unclosed inline math" and the step2 DECISIONS link; pinned 118 (`outputs/03`) | the same 9 errors and no others: no "Theory section changed", no "Theory file changed" (`outputs/25`). In the worktree TC-028 is untracked, so it is not yet counted (118). On a committed copy it is 119 / b76c1301…, matching the new pin, with the same 9 errors and TC-028 rendering and link-checking cleanly (`outputs/27`). |
| `node --test test_research.mjs` | 15/16 (only the CLI test fails, on the 9 errors) (`outputs/02`) | 14/16: the CLI test (baseline), plus "only the listed refresh blocks may carry theory values", because `refreshBlocks` must list `tc028Refresh` (`outputs/26`). With `test_research-refreshBlocks.patch` applied on a committed copy: 15/16, the baseline (`outputs/29`); all node tests 17/18 (`outputs/30`). |
| Lean | not run | not run: no Lean file changed, and no Lean declaration encodes these sentences |
| `python -m pytest package/tests`, `check_all.py` | not run | not run: no package file changed; check_all's register lane would report the INCOMPLETE state above |

**The 16 new failures, explained.** Every one is a register test that builds the register (in the repository or in a copy of it) and expects no build errors:
- `StatementCheckRepositoryTests` (4): `test_build_refuses_and_writes_nothing`, `test_current_repository_matches_the_pinned_snapshot`, `test_scratch_rebuild_refuses_the_noted_lines` ("27 carrier lines" expected; 28 now, because RULES.md:163 is a newly refused noted line), `test_statement_check_never_changes_the_committed_register`.
- `StatementCheckFixtureTests` (12): `test_fixture_copy_matches_the_snapshot`, `test_forged_approval_quote_is_counted`, `test_forged_pointer_style_row_is_compared`, `test_listed_pointer_row_removed_or_reshaped_is_counted`, `test_planted_carrier_edit_is_caught`, `test_planted_dated_note_on_a_clean_line_is_refused`, `test_planted_removed_row_is_caught`, `test_planted_statement_edit_in_register_is_caught`, `test_rebuild_out_refuses_the_repository_and_existing_files`, `test_register_matching_the_rebuild_passes_with_hand_fields`, `test_reviewers_planted_notes_are_refused`, `test_status_flipped_to_approved_is_counted`. These copy the repository and get exit 2 (INCOMPLETE) or extra error lines where they expect exit 1. "TC-028 missing from index" adds to some of them.

Adding the index row alone (scratch copy, `outputs/31`) leaves the same 39. The ruling errors are the cause.

## Register: what applying the wordings does to the check

The builder reads each carrier line and names the row by `match_key`, a hash of the line's text. It then re-applies each 15 October ruling (`APPROVALS.jsonl` `rules_on`) to the row whose id the old hash gave. With Will's words now in the carriers:
- the four hashes change, so a rebuild retires CL-156, CL-180, CL-187 and CL-189 and mints new ids (CL-210, CL-211 for the THEORY rows);
- the four rulings then point at retired ids, which is an error;
- for RULES line 121, `rules_claims` only picks up a line starting `**Still ADDED`, so after the change it mints no row there at all.

No edit within this brief's files avoids this. The rows' `key` and the builder are outside it.

**Candidate fix, tested, not applied: `register_fix_candidate.py`.**
1. In `claims_register.py` `rules_claims`, widen one condition: `line.startswith("**Still ADDED") or line.startswith("Encoding choices:")`.
2. Set the `key` of the four rows to the hash of their carrier text as it now stands, computed with the builder's own functions:

| row | key before | key after |
|---|---|---|
| CL-156 | 95743c929ed25894 | a3f2b4013521d969 |
| CL-180 | 4616f9576fdfb38f | 18e4201d16009ee3 |
| CL-187 | 846a34bd184e2433 | eb252a22bdb28f19 |
| CL-189 | 0b394346e081fc6e | 27686549a0bcb3b9 |

On a scratch copy of the applied state, with the TC-028 index row added and this candidate applied:
- `check --statements` gives FAIL with the **identical 59 differences** (0 statement, 0 status, 1 approval, 21 gone, 9 added, 28 refused) and the **unchanged differences sha256 619261b7c3d94a535b986b9f7f5f2042cb0c4faef8ccd66fc42ae8b44179ff9c** (`outputs/32`);
- with the three re-pins below, the check-script suite returns to **21 failed / 114 passed, the identical 21** (`outputs/33`).

Re-pins the candidate needs (test_claims_register.py and check_all.py, together):

| pin | value with the candidate |
|---|---|
| register file sha256 | 78381bdc3f8c8716473bcbfd99f414117861bfbee5f76916531fefe28aaa1579 |
| committed map sha256 (`KNOWN_COMMITTED_MAP`, `committed_map_sha256`) | 8289e40e49f77bbb06b08958fcc5bafdb281f5d13fcb56577404ccfe48cead88 |
| rebuild map sha256 (`KNOWN_REBUILD_MAP`, `rebuild_map_sha256`) | 46e3d877ab05e9bcd62f6bbc64d3c71ff2b50851ee7218414a5b02a6ec4518ae |
| differences (count, sha256) | unchanged: 59, 619261b7… |

These values hold only for the carrier and register bytes as they are now. Any later edit to those four lines or rows changes them. The candidate changes builder code (ratchet's domain) and a register field the brief kept off-limits, so it is the head's call. The alternative is to accept the INCOMPLETE state until the register question (tracker #48) is settled.

## For the head (not done here: outside the brief's files)

1. **Index row** in `theory/changes/README.md`, after TC-027: the text is in `index-row.txt`.
2. **`test_research.mjs`**: add `'tc028Refresh'` to `refreshBlocks`, with a comment line. The ready patch is `test_research-refreshBlocks.patch`; `git apply --check` passes on the worktree.
3. **APPROVALS.jsonl W-067** has `"tc": null`. A correction row can set it to TC-028, as 8417dd0 did for W-054 and W-055.
4. **The register decision** above: apply `register_fix_candidate.py` with its three re-pins, or leave the check INCOMPLETE.
5. **A research observation, not applied (TC-028, "Flagged").** TC-020's locus note on RULES line 162 says "at any height, poles half a turn apart are more than a right angle apart at A". That is exact only when at least one of the two cells lies beyond the cone's surface.
   - Two cells both *on* the surface, half a turn apart, are exactly a right angle apart: D12 gives −(1−h)(1−h′) + (1−h)(1−h′) = 0, and D13 is strict. This is the 45° cone's self-duality.
   - At A's own level, the locus of Will's sentence, the angle is always more than a right angle. Will's wording itself is not affected.
   - A qualification to TC-020's note would be a theory change.
6. **Not touched, stale copy.** `theory/proofs/upstream/RULES.md` lines 121 and 163 keep the old wording; it is a frozen upstream copy.

## What this does not establish

- No theory claim is adopted, changed in meaning or newly proved. The four wordings were adopted by Will on 2026-10-15; this only puts them in the carriers.
- It does not settle whether energy should leave §9 altogether, whether the cell bookkeeping words are ruled, or what replaces the §2 draft reference (TC-028, "What this record does not decide").
- It does not make the register rebuildable; tracker #48 still governs that.
- The 15 October exchange was not re-read: it is not on this machine. The readings rest on APPROVALS.

## How to check

```sh
W=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468; R=$W/records/runs/20261029-fifteen-october-wordings
cd $W
git apply --check -R $R/application.patch          # the worktree holds exactly the patch, relative to e6e65f3 (TC-028 included)
python3 -I .github/scripts/claims_register.py check --statements   # INCOMPLETE, the four ruling errors (outputs/20)
python3 -I .github/scripts/claims_register.py check --citations    # PASS
PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -B -m pytest .github/scripts -q -p no:cacheprovider   # 39 failed / 98 passed
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
export NODE_OPTIONS="--import $W/records/runs/20261027-checker-scope/resolve_external_modules.mjs"
node $R/compute_theory_values.mjs $W HEAD          # worktree: no section differs from the contract; math 164
node .github/scripts/check_research.mjs            # the 9 baseline errors only
```

To reproduce the application on a clean export of e6e65f3:
1. Run `apply_carriers.py <root>`, `apply_register_notes.py <root>` and `apply_contract_refresh.py <root>/.github/scripts/research_contract.current-edition.json`.
2. Re-pin the register file sha256 in the two pin files by hand, as in `application.patch`.
3. Add the TC-028 file.

To test the candidate, do the same on a copy, then add the index row, run `register_fix_candidate.py <copy>`, and re-pin the three values above.

STATUS: done, not run: Lean (nothing changed), package pytest, check_all.py; register statement check left INCOMPLETE pending the head's decision on register_fix_candidate.py

## Applied by the head (7b4f926), 2026-10-29

Addendum after the owner's report; the text above describes the state before it. The head applied the owner's `register_fix_candidate.py` as bookkeeping under W-066: the builder in `.github/scripts/claims_register.py` recognises the E1 line by its old start or by "Encoding choices:" (one condition widened); the `key` of the four rows set to the hash of their current carrier text: CL-156 `95743c92…` → `a3f2b401…`, CL-180 `4616f957…` → `18e4201d…`, CL-187 `846a34bd…` → `eb252a22…`, CL-189 `0b394346…` → `27686549…`. No statement, status or approval changed. Also: the index row added to `theory/changes/README.md`; the correction row W-067-tc appended to APPROVALS (W-067's `tc` is TC-028); `'tc028Refresh'` added to `test_research.mjs`'s list. Pins: register sha256 `18b7851e…` → `78381bdc…`; committed map `7cb7728a…` → `8289e40e…`; rebuild map `f9995c4c…` → `46e3d877…`. Final results: `check --statements` 59 differences, differences sha256 `619261b7…` (as before TC-028); `check --citations` pass; check-script suite 21 failed / 114 passed, the same 21; research checker pins match (119 documents); `test_research.mjs` 15 of 16 (the one pre-existing failure). Reviewed: `records/runs/20261029-fifteen-october-wordings/review.md` (pass with fixes; fixes applied). In the picture above, the cells are drawn at height 0.5: that illustrates the 22 October note (lower down), not the sentence's own level.
