# tracker #83: research contract refresh after TC-025 (results)

```text
owner: ratchet    lead: Obelisk head session    date: 2026-10-27 (UTC 2026-10-28 04:25 to 04:35)
worktree: .claude/worktrees/obelisk-head-2-a53011, branch claude/obelisk-head-2-a53011
HEAD 49a56fc at start; it moved under me to 0a7d9fe (#81), fe6492f (#80 errata, 04:28:49 UTC) and 3cbf925 (#80 recheck,
  04:31:40 UTC). None of the three touches THEORY.md, the research checker or the pinned document set (checked below).
files written: .github/scripts/research_contract.current-edition.json (checkedDocuments re-pinned, one new block tc025Refresh),
  .github/scripts/test_research.mjs (one name added to the refresh-block list, plus a comment; see "Departure"), this folder.
  Nothing committed; no tracker write; no theory/ file edited; claims_register.py build never run.
node v26.12.0; python3 3.9.6 (system) for the checkers; ~/.venvs/obelisk python 3.14.8 for pytest.
node modules: /Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules, read only, through
  records/runs/20261027-checker-scope/resolve_external_modules.mjs (#41). The path was readable from this account.
```

## In plain words

TC-025 (tracker #80, 7bd9dfc) added one dated note to the paragraph on THEORY.md line 316, which sits in section 8, and added one change record, `theory/changes/TC-025-the-four-drawings-stay-in-play.md`. Both tripped the research contract, as designed:

1. **The theory values.** The checker pins each THEORY.md section and the whole file. Section 8's digest and the whole-file hash moved, so the CLI failed with two errors. I added one block, `tc025Refresh`, in the same form as `tc022CarrierRefresh` and `tc023Refresh`. It carries the new section 8 digest **74509552…** and the new whole-file hash **4ae95d90…**. Both are the reviewer's figures.
2. **The documents pin** (the count of program documents). It went from 111 to **112**, sha256 **b6d1f408…**, because the TC-025 record is a new program document outside the run folders. Before my change the CLI did not report this, because the CLI does not enforce the pin; `test_research.mjs` does. As #61 found, the pin is read only from `checkedDocuments`, so I re-pinned it in place there. So yes, **the form required the documents pin to be bumped**. The edition fields (`currentEdition`, `schema`, `authority`, `predecessor`) did not need to change, and did not.
3. **The math did not move.** TC-025 wrote no formula. The note's "45°" is plain text. Rendered with the real markdown-it 15.0.2 and KaTeX 0.19.0 exactly as `checkCoverage` does, THEORY.md still has **164** math tokens. The token list is identical at 7bd9dfc^ and 7bd9dfc, sha256 4476eb85… (equal to `tc023Refresh.theoryMath.successor`). The new block repeats that value as both predecessor and successor, which moves nothing.

After the change: CLI PASS, `test_research.mjs` 16/16, all node tests 18/18, `check_docs.py` and `check_proofs.py` PASS. In `check_all.py`, every lane that can run here passes. I got these results in the worktree and again in a clean clone of 3cbf925 with the patch applied.

## Departure from the brief (for the lead)

**I edited `test_research.mjs` as well as the contract.** That file is not literally "the contract file". The test `only the listed refresh blocks may carry theory values (tracker #41, recheck R1)` holds a fixed list of the blocks marked `bindsTheoryText`, and its comment says: "A new refresh block is added to this list on purpose, together with its "bindsTheoryText": true marker."
- With the contract edit alone, the CLI passed but this one test failed: 15 of 16 (`outputs/05`, `outputs/06`).
- I added `'tc025Refresh'` to the list, with a one-line comment citing tracker #83. That brought it to 16 of 16.

The edit is in its own file in the patch. If the lead wants the contract change without it, revert `test_research.mjs` and that one test fails, as `outputs/06` shows.

## Step 1: before

| check | result | file |
|---|---|---|
| CLI, worktree at 49a56fc | **FAIL, exit 1**: `Theory section changed: 8. The interior accounted for by expressions`; `Theory file changed: THEORY.md sha256 differs from tc023Refresh.theorySha256.successor`; documents 397, pinned 112 / b6d1f408…, run records 285, math 164/15/15/0 | `outputs/01-before-cli.txt` |
| `test_research.mjs`, worktree | **12 of 16**. Failing: the proof-status successor test, the CLI test, the whole-file (preamble) test and the coverage test, each on the two errors above | `outputs/02-before-test-research.txt` |
| CLI and `test_research.mjs`, clean clone of 3cbf925, no patch | the same two errors; 12 of 16, the same four failures | `outputs/clean-clone-3cbf925/00-before-cli.txt`, `00b-…` |

## Step 2: the values, computed as the contract's tooling computes them

`compute_tc025_values.mjs` (this folder) is #41's `compute_tc023_values.mjs`, changed in two ways: it takes the list of revisions as arguments, and it selects the pinned values only from `bindsTheoryText` blocks, as the current checker does. It reads git objects, not the worktree. It imports the checker's own `renderDocument`, splits sections with the checker's regular expression, and hashes `match[0].trim()` with sha256. Output: `outputs/03-theory-values.txt`, and again at fe6492f in `outputs/14-…`.

| value | 7bd9dfc^ | 7bd9dfc = 0a7d9fe = fe6492f = 3cbf925 | reviewer's figure |
|---|---|---|---|
| THEORY.md whole-file sha256 | 9f8f964f… (= the tc023Refresh pin) | **4ae95d90ec6fbe54fdd61deb17bd53d5092fe02d378923f7b41ab3244cf744c4** | 4ae95d90… agrees |
| section 8 digest (frozen key "8. The interior accounted for by expressions", current heading "8. The interior accounted for by cells") | 84e693fa… (= the tc022 pin) | **74509552789dfcae88b59b259a7b1b52879efcf0dbf63d6f89ff092ba1754c67** | 74509552… agrees |
| other sections | equal to the contract | equal to the contract (only section 8 differs) | |
| theory math | 164, 4476eb85… | 164, 4476eb85…, token list identical | |

The documents pin was recomputed from its definition with #61's `records/runs/20261027-contract-refresh-2/compute_pin.py`, which reads git objects only:
- at e665ba5 (#61's pin): 111, 7bb73aee… (`outputs/04`);
- at 0a7d9fe: **112, b6d1f40886558a16501e2a06462661b046720963f4afc7857a8c9e727696d1c9**, theory 89, with one path added, `theory/changes/TC-025-the-four-drawings-stay-in-play.md`, and none removed (`outputs/04`);
- the same at fe6492f (`outputs/15`) and at 3cbf925 (`outputs/19`);
- the CLI reports the same pair.

## Step 3: the exact fields changed

`apply_tc025_refresh.py` (this folder) wrote the change. It checks that the committed file round-trips byte for byte (indent 2, non-ASCII kept, trailing newline). It also checks the old values it replaces, and refuses to run twice. Every key in the contract was compared before and after (`outputs/20-contract-key-diff.txt`). Twelve of the thirteen old blocks are identical; only `checkedDocuments` changed, and one block was added.

**`checkedDocuments`** (re-pinned in place, the #41/#61 form):
- `atCommit` e6eae46… → 0a7d9fec3e41764685a2ed8d1cfe3d4d9ec2a4d6;
- `count` 111 → 112;
- `sha256` 7bb73aee… → b6d1f40886558a16501e2a06462661b046720963f4afc7857a8c9e727696d1c9;
- `byTopFolder.theory` 88 → 89;
- `note`: run-folder figures 202 / 313 → 285 / 397 at atCommit, and a new pin-history entry: "112 at 0a7d9fe (tracker #83, for TC-025 / #80), adding theory/changes/TC-025-the-four-drawings-stay-in-play.md (7bd9dfc); THEORY.md changed there too, so the theory values are in tc025Refresh."

**`tc025Refresh`** (new, last in key order, so the checker reads it as the newest block):
- `bindsTheoryText`: true;
- `authority`: "head session, tracker #80 (contract refresh recorded under tracker #83), 2026-10-27: refresh after 7bd9dfc (TC-025, Will's W-040 'The four': THEORY.md line 316 dated note on which drawings stay in play); no theory text changed by this block, and it adopts nothing";
- `record`: this RESULTS.md; `change`: `theory/changes/TC-025-the-four-drawings-stay-in-play.md`; `sourceCommit` 7bd9dfc3…;
- `theorySha256` 9f8f964f… → **4ae95d90…** (the successor is enforced; the predecessor is documentary);
- `predecessorSections` / `sections`, under the frozen key for section 8: 84e693fa… → **74509552…**;
- `theoryMath`: predecessor = successor = {164, 4476eb85…};
- `scope`: says the block carries hashes only, that the math is unchanged, and that nothing else changes.

**`test_research.mjs`**: `'tc025Refresh'` appended to `refreshBlocks`, plus the comment `// tc025Refresh: tracker #83, for TC-025 / #80.` Nothing else in the file changed. The literal `164` in the CLI test still holds.

`contract-refresh-tc025.patch` is the whole `.github/` diff, sha256 8bc3c9a009225aeed0d611803a79a5c38f7695463d7f15f82d8b6859b50583eb. At the end it is byte-identical to the worktree diff.

## Step 4: after

| check | worktree | clean clone of 3cbf925 + patch |
|---|---|---|
| CLI `check_research.mjs` | **PASS, exit 0, 0 errors**; documents 397, pinned 112 / b6d1f408…, run records 285, math 164/15/15/0 (`outputs/07` at 0a7d9fe, `outputs/16` at fe6492f) | **PASS, exit 0** (`clean-clone-3cbf925/01`) |
| `test_research.mjs` | **16 of 16** (`outputs/08`) | **16 of 16** (`02`) |
| all `test_*.mjs` | **18 of 18** (`outputs/09`, and `17` at fe6492f) | **18 of 18** (`03`) |
| `check_docs.py` | PASS, 400 documents (`outputs/10`) | PASS, 397 documents (`04`) |
| `check_proofs.py` | PASS (`outputs/11`) | PASS (`04`) |

`check_docs.py` counts 400 documents in the worktree because the worktree has untracked run-folder Markdown that the clone lacks: this folder, and other agents' folders.

### `check_all.py`, every lane

The command was `python3 .github/scripts/check_all.py --python ~/.venvs/obelisk/bin/python --output <run folder>`, run with OBELISK_NODE_MODULES set and NODE_OPTIONS unset (check_all applies #41's hook itself).

| lane | worktree, fe6492f (`outputs/18`) | clean clone 3cbf925 + patch (`clean-clone-3cbf925/05`) |
|---|---|---|
| core-python | UNAVAILABLE (exit 2): "Installed source differs from checkout: polar.py". The shared venv's editable install points at another worktree, as #61 recorded | UNAVAILABLE, same reason |
| worlds | UNAVAILABLE: dependencies PASS, tests not run (needs core-python) | UNAVAILABLE |
| viewer | UNAVAILABLE: node, auditor and entry PASS; reading not run; build not run (no local node dependencies, nothing installed) | UNAVAILABLE |
| proofs-structure | PASS | PASS |
| register | PASS: statements match the pinned snapshot (59 differences); citations PASS; plain `check` in its KNOWN state (stale, register sha256 102a579c… = pin) | PASS |
| register-tests | PASS | PASS |
| docs | PASS: guards, scope, links, render-guards (node tests through OBELISK_NODE_MODULES) and render | PASS |
| context-offline | UNAVAILABLE: no `tools/context/.venv` | UNAVAILABLE |
| **overall** | **exit 2**: no failure, some coverage unavailable | **exit 2** |

**A failing run is kept, and it is not caused by this change.** `outputs/12-check-all.txt` is the first worktree run, 04:28:17 to 04:28:44 UTC. It reported register FAIL and register-tests FAIL: the statement snapshot differed. At that moment the worktree held the #80 errata uncommitted: `test_claims_register.py`, `claim-map.json`, `CLAIM-MAP.md`, `ONTOLOGY.json` and `CURRENT-POSITION.md`, as shown in `outputs/00-start-state.txt`. They were committed as fe6492f at 04:28:49. A clean clone of 0a7d9fe with my patch passed both lanes (`clean-clone/04-check-all.txt`), and so did the worktree rerun at fe6492f. My patch touches neither lane's inputs.

**[review M1, applied by the head] A withdrawn remark.** The first version of this record said that `git status` in `outputs/18` did not list the two modified files during the run. The reviewer checked the committed `outputs/18`: it lists both files, at the start (lines 4-5) and at the end (lines 46-47). The remark had no support in the record and is withdrawn; no index change by another session is claimed.

### Negative controls (clean clone of 3cbf925 + patch; `negative_controls.sh`, `clean-clone-3cbf925/06`)

| case | CLI |
|---|---|
| control, the patch as applied | PASS |
| `tc025Refresh` section 8 digest off by one hex digit | FAIL: `Theory section changed: 8. …` only |
| `tc025Refresh` whole-file hash off by one hex digit | FAIL: `Theory file changed: … tc025Refresh.theorySha256.successor` only |
| `bindsTheoryText` set false | FAIL: `Contract: tc025Refresh carries theory values but is not marked bindsTheoryText`, plus the section 8 and whole-file errors against tc023Refresh (the block is not read) |
| contract unedited, the TC-025 note's wording altered | FAIL: section 8 and whole file |
| a formula `$c$` inserted into the TC-025 note | FAIL: section 8, whole file, `Original theory mathematics changed` |

The first version of the script restored the contract to HEAD, not to the patched copy, after each case. Every case after the control therefore ran against the unpatched contract. That output is kept as `clean-clone-3cbf925/06a-negative-controls-FLAWED-restore-went-to-HEAD-not-patch.txt` and is not evidence for the block. The script was fixed and rerun; the table above is from the rerun (`06`), and afterwards the clone's diff equalled the patch.

### Package tests (the brief's command)

`PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider --ignore=package/tests/repository`:
- **181 passed, 1 failed, 2 skipped**, 38 subtests passed, in 45.8 s (UTC 04:30:07 to 04:30:53, at fe6492f);
- `obelisk` was imported from this worktree's `package/src`, as recorded in the output;
- the one failure is `test_installed.py::InstalledWindowTests::test_console_example_writes_a_synthetic_reading`, the known baseline failure (`outputs/13-pytest.txt`).

No package file changed between fe6492f and 3cbf925, and this change touches none.

## What is pinned and what is not

- **Pinned by the research contract:**
  - the four reading files' content checks (`theory/THEORY.md`, `CONNECTED-RESEARCH.md`, `REFERENCES.md`, `RESEARCH-INTEGRATION.md`);
  - THEORY.md section by section and as a whole file;
  - THEORY.md's math tokens;
  - the companion headings and required phrases;
  - the bibliography;
  - the first 1,784 bytes of `theory/README.md` (the checkpoint);
  - the set of program Markdown paths outside run folders (the documents pin: paths only, not content).
- **Not pinned:**
  - `theory/CURRENT-POSITION.md`. It is in `program_scope.json` `excluded`, and neither contract file nor the checker names it. TC-025's note at its line 271, and fe6492f's rewording there, are not covered by this check. [review L1, applied by the head] They are guarded elsewhere: the register's statement snapshot pins that refused line's text, so a one-word edit at line 271 changes the snapshot hash (the reviewer measured cf97c224... to 2a6c9406...) and `check_all.py`'s register lane fails. "Not covered by the research contract" does not mean unguarded.
  - Everything under `theory/formalization/` is not covered by the research contract either (whether the register snapshot guards those lines was not tested here) (RULES, SIGNATURE, LEAN, ONTOLOGY.json).
  - The content of the TC-025 record. Only its path counts toward the documents pin; fe6492f and 3cbf925 changed its text and moved no pin.
  - The register and the claim map; those are check_all's register lanes and `check_proofs.py`, not this contract.

## Not run

- The GitHub workflow (no GitHub), and node 22, the workflow's version.
- The full Python checker suite (`unittest discover -s .github/scripts`). check_all's guards and register-tests lanes ran parts of it.
- The #41 adversarial contract set was not rerun; the checker code did not change. The new negative controls above cover the new block.
- These check_all lanes were not provisioned, so they report UNAVAILABLE: core-python and worlds tests, viewer reading and build, context-offline. Nothing was installed.
- `claims_register.py build`: never run.

## How to reproduce

```sh
W=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011
R=$W/records/runs/20261027-contract-refresh-tc025
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
export NODE_OPTIONS="--import $W/records/runs/20261027-checker-scope/resolve_external_modules.mjs"
cd $W
node $R/compute_tc025_values.mjs $W HEAD 7bd9dfc^ 7bd9dfc     # section 8 74509552…, file 4ae95d90…, math 164 unchanged
python3 -I records/runs/20261027-contract-refresh-2/compute_pin.py $W HEAD e665ba5   # pinned 112, b6d1f408…
node .github/scripts/check_research.mjs                     # PASS
node --test .github/scripts/test_research.mjs               # 16/16
node --test .github/scripts/test_*.mjs                      # 18/18
python3 -I .github/scripts/check_docs.py; python3 -I .github/scripts/check_proofs.py   # PASS, PASS
(unset NODE_OPTIONS; python3 .github/scripts/check_all.py --python ~/.venvs/obelisk/bin/python --output <new dir>)  # exit 2, no FAIL lane
PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider --ignore=package/tests/repository
# clean-clone check: git clone --shared $W <scratch>; git -C <scratch> checkout 3cbf925; git -C <scratch> apply $R/contract-refresh-tc025.patch
# negative controls (in that clone, NODE_OPTIONS pointing at the clone's hook): sh $R/negative_controls.sh <scratch>
```

STATUS: done, not run: GitHub workflow / node 22, full Python checker suite, #41 adversarial re-runs; check_all lanes core-python, worlds, viewer reading/build and context-offline unavailable (not provisioned); claims_register.py build deliberately never run
