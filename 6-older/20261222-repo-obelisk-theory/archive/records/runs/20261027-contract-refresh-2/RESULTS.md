# tracker #61: research contract refresh after TC-024, and the register snapshot re-pin (results)

```text
owner: ratchet    lead: Obelisk head session    date: 2026-10-27 (UTC 20:36 to 20:45)
worktree: .claude/worktrees/obelisk-head-handover-a8d468, branch claude/obelisk-head-handover-a8d468
HEAD e6eae46 at start; 841ae95 from about 20:38 (the head's batch-2 report, one run-folder file; it changes nothing measured here)
files written: .github/scripts/research_contract.current-edition.json (checkedDocuments only),
  .github/scripts/test_claims_register.py (snapshot only), this folder. Nothing committed; no tracker write.
  claims_register.py build was never run; theory/CLAIMS.jsonl was never written.
node v26.12.0; python3 3.9.6 (system) for the checkers; ~/.venvs/obelisk python 3.14.8 for pytest.
```

## In plain words

**What moved, and why.**

1. **The research checker's document count went from 110 to 111.** #60 (TC-024) added one program document, `theory/changes/TC-024-register-notes-for-amended-carrier-lines.md`. The checker's "documents pin" exists to make exactly that kind of addition stop the tests until someone re-pins on purpose, and it did: before my change the CLI passed but `test_research.mjs` failed on "the pinned document set changed" (15 of 16). I re-pinned it to **111 / 7bb73aee…** and everything passes again.
2. **The register test's snapshot moved because of a claim-map rewording, not #60's hand notes.** The snapshot test pins two fingerprints: one of the committed register's compared fields, one of what a rebuild would produce. The committed side did not move. The rebuild side moved because **dc43f74 (#59, Lean admissibility errata)** reworded the claim-map summaries of three proved claim-map ids that have no register row: `cell-admissibility`, `never-raises-instances` and `week-facts`. A rebuild would add those three as new rows, so their rebuild-side hashes changed, and with them the rebuild fingerprint. I re-pinned those three hashes and the rebuild fingerprint. The test went red at dc43f74, before #60's errata; I showed this by running the comparison at four commits (below).

**What did not move.**

- `theory/THEORY.md` is unchanged: sha256 9f8f964f…, equal to `tc023Refresh.theorySha256.successor`. No section digest, math value or whole-file hash changed, so **no theory block was added and no `bindsTheoryText` marker was needed.**
- The register `theory/CLAIMS.jsonl`: sha256 **d587347a…** before and after every command I ran (recorded at the start, before Task B, after each register command, and at the end).
- The committed-register fingerprint `9697453c…` and the other 52 of the 55 snapshot entries are unchanged.
- The number of statement differences stays at **55**: 1 statement, 0 status, 1 approval, 20 gone, 0 returned, 33 added.

## Where I departed from the brief (two points, both for the lead)

**A. No `tc024Refresh` block. The pin was re-pinned in place in `checkedDocuments`, as #41 did for TC-023.** The brief asked for a `tc024Refresh` block carrying only the documents pin, on the understanding that the checker takes each value from the newest block that carries one. That rule covers only the theory values (section digests, theory math, whole-file hash), and only in blocks marked `bindsTheoryText`. The documents pin is read from one place only, `checkedDocuments.count` and `.sha256`, in `test_research.mjs` (line 25). For TC-023, #41 put the theory values in `tc023Refresh` and re-pinned the documents in place in `checkedDocuments`, extending its `note` with the pin history (records/runs/20261027-checker-scope/RESULTS.md, "The re-pin").

A `tc024Refresh` holding only the pin would therefore not be read, and the test would still fail at 110. Making the test read it would be a change to the checker's semantics, which the brief did not ask for. A block with both would leave two copies of the pin, one of them dead. So I followed what #41 actually did:
- `atCommit` 9dc19f7 → e6eae46;
- `count` 110 → 111;
- `sha256` c3245c4b… → 7bb73aee…;
- `byTopFolder.theory` 87 → 88;
- the `note` gives the new run-folder count (202, 313 checked at e6eae46) and adds "111 at e6eae46 (tracker #61, for TC-024 / #60) … THEORY.md unchanged, so no theory block".

No other key in the contract changed: I loaded both versions and compared every key. The list test's five refresh blocks are untouched: no block is marked or carries theory values that was not before. If the lead wants pin refreshes in their own blocks from now on, that is a small checker and test change, and its own deliverable.

**B. The register snapshot's cause and the comment lines.** The brief said #60's errata (52ee3be) moved the whole-register hash. The test pins no whole-file hash of the register; it pins the two fingerprints described above, and 52ee3be moved neither. I re-pinned what `check --statements` prints at HEAD, which is what the brief asked for. I also added a four-line comment above the snapshot. It records the re-pin point, the cause (dc43f74) and this record, and cites tracker #61, as the protocol requires of every file. That comment is the only change outside the snapshot values.

## Task A: the research contract

### The pin, computed independently

`compute_pin.py` (this folder) recomputes the pin from its definition, using `git ls-tree` at a commit, `program_scope.json` and the four `readingFiles`. It does not read the worktree.

| commit | checked | in run folders | pinned | sha256 | file |
|---|---|---|---|---|---|
| 9dc19f7 (the old pin) | 269 | 159 | **110** | c3245c4b… (equals the committed contract) | `outputs/01-pin-at-9dc19f7.txt` |
| e6eae46 | 313 | 202 | **111** | **7bb73aee12abc42b97e5a2a5c210bcc92e3bf3a48af8fbae8c833c8fd0781aa7** | `outputs/02-pin-at-head.txt` |
| 841ae95 (HEAD moved) | 314 | 203 | 111 | 7bb73aee… (unchanged) | `outputs/02b-pin-at-841ae95.txt` |

Since 9dc19f7 one pinned path was added, `theory/changes/TC-024-register-notes-for-amended-carrier-lines.md`, and none was removed. By folder: theory 88, .claude 6, design 5, package 4, .github 2, records 2, CLAUDE.md, LICENSE.md, README.md and tools 1 each.

### Results (real markdown-it 15.0.2 / katex 0.19.0 / github-slugger 2.0.0 through #41's resolve hook)

| check | before (worktree, contract at 110) | after, worktree | after, clean clone of 841ae95 + `contract-refresh-2.patch` |
|---|---|---|---|
| CLI `node .github/scripts/check_research.mjs` | PASS, exit 0; pinned 111 / 7bb73aee…, documents 313 (`03`) | **PASS, exit 0, 0 errors**; documents 314, pinned **111 / 7bb73aee…**, run folders 203; math THEORY 164, CONNECTED-RESEARCH 15, REFERENCES 15, RESEARCH-INTEGRATION 0 (`06`) | the same (`clean-clone/01`) |
| `node --test test_research.mjs` | **15 of 16**: the CLI test fails, "the pinned document set changed" (`04`) | **16 of 16**, exit 0 (`07`) | 16 of 16 (`clean-clone/02`) |
| `node --test test_*.mjs` (all three files) | not run | **18 of 18**, exit 0 (`08`) | 18 of 18 (`clean-clone/03`) |
| `python3 -I check_docs.py` | not run | **PASS**, 314 documents, exit 0 (`09`) | PASS, 314 (`clean-clone/04`) |
| `python3 -I check_proofs.py` | not run | **PASS**, exit 0 (`10`) | PASS (`clean-clone/05`) |

The documents count in the "after" runs is 314 rather than 313 because HEAD moved to 841ae95, which adds one run-folder file. The pin does not count run-folder files, and it is the same at both commits.

## Task B: the register snapshot re-pin

### Before (`outputs/12-before-register-tests.txt`)

`python3 -I -m unittest discover -s .github/scripts -p test_claims_register.py`: 49 run, **4 failures, 17 errors**. The two snapshot tests fail (`test_current_repository_matches_the_pinned_snapshot`, `test_fixture_copy_matches_the_snapshot`), along with the two pre-existing failures and the 17 pre-existing fixture errors.

### What `check --statements` printed at HEAD (`outputs/13-check-statements.txt`)

`python3 -I .github/scripts/claims_register.py check --statements` rebuilds into a temporary folder outside the repository, which it then removes. Its output:
- the register: 285 rows, sha256 d587347a…;
- the rebuild: 318 rows, sha256 c8ad74d2…;
- **55 differences**;
- committed map sha256 **9697453c…** (as pinned);
- rebuild map sha256 **af4d7e39395cc7c8e2c4b70334a90e3e377ff33bc192629f6b7495c8487de50b** (pinned: 9252b00e…);
- differences sha256 914381bb…;
- the line "register sha256 after: d587347a… (unchanged)"; exit 1, which means "differences found".

`diff_snapshot.py` (this folder) compares the test's own `statement_result` with the pinned snapshot, in memory (`outputs/14`). Exactly three entries differ, all on the rebuild side of claim-map ids that have no register row:

| entry | pinned | now |
|---|---|---|
| added `cell-admissibility` | 9bc315d7… | 710c01731f513a52af7e0f8d376b635f6301164f4192eaaa46699892c5618814 |
| added `never-raises-instances` | 0948a6c3… | fdbfcbfc4a02c3e48a52446f8766d97c8ee2a63a6eb728908899e8fbb40a086e |
| added `week-facts` | a4a1326b… | 1a984bbde380922a2bf11d5966b4498916b65ddd8f40c28edc6aa205cc371211 |

### Where it moved (`outputs/15-cause-bisect.txt`)

I ran the comparison in scratch clones at four commits; `claims_register.py` and the test file have not changed since 4815cbb.

| commit | register sha256 | committed map | rebuild map | snapshot |
|---|---|---|---|---|
| ac24218 (dc43f74^) | dfbdfe41… | 9697453c… | 9252b00e… | matches |
| dc43f74 (#59 errata: claim-map wording) | dfbdfe41… | 9697453c… | **af4d7e39…** | the 3 entries above differ |
| c765b53 (52ee3be^) | dfbdfe41… | 9697453c… | af4d7e39… | the same 3 differ |
| 52ee3be (#60 errata: two hand notes) | **d587347a…** | 9697453c… | af4d7e39… | the same 3 differ |

The hand notes moved the register's file hash and nothing the test pins, because hand fields (`tc_applied`, `tc_note`) are not compared. The claim-map wording (`theory/proofs/claim-map.json`, three `summary` fields) moved the snapshot.

### The re-pin and after

The edits:
- the three entry hashes;
- `KNOWN_REBUILD_MAP` 9252b00e… → af4d7e39…;
- the four-line comment.

`KNOWN_COMMITTED_MAP` is unchanged.

Checks after the edit:
- **The snapshot against the CLI.** I parsed the 55 entry lines printed by `check --statements`. They are the same set as the new snapshot, and both map hashes appear in that output (`outputs/17`).
- **`diff_snapshot.py` after:** no differences (`outputs/16`).
- **Register tests after:** 49 run, **2 failures, 17 errors**, in the worktree (`outputs/18`) and in the clean clone (`clean-clone/06`).
  - The 2 failures are the pre-existing ones. `test_committed_register_is_current` fails on "theory/CLAIMS.jsonl is stale: run … build". `test_every_claim_map_id_has_a_row_or_a_reason` fails on `cells`.
  - The 17 errors are all `FixtureTests.setUp`, `FileNotFoundError: …/../experiments/register`, the missing canonicle fixture.
  - Nothing else fails.

### The register's sha256 across the run

`d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d`, every time it was recorded:
- at the start (`outputs/00`);
- before the node runs (`05`) and before Task B (`11`);
- before and after `diff_snapshot.py` (`14`, `16`);
- in the `check --statements` output (`13`);
- after the register tests;
- after pytest;
- at the end (`21`).

## Also run: the package tests (CLAUDE.md check)

- **The first run tested the wrong checkout.** The `~/.venvs/obelisk` editable install imports `obelisk` from another worktree, `.claude/worktrees/loving-vaughan-7a9d78/package/src`. Run plainly, pytest (with `package/tests/repository` ignored) gave 16 failed, 166 passed. The failures were missing attributes such as `obelisk.polar.OMEGA_STABLE_BELOW`, plus older label strings. Kept as `outputs/20a-pytest-WRONG-CHECKOUT-venv-imports-loving-vaughan.txt`.
- **Run against this checkout** (`PYTHONPATH=<worktree>/package/src`, import path recorded in `outputs/20-pytest-import-path.txt`): **181 passed, 1 failed, 2 skipped** (75.9 s, UTC 20:43 to 20:44, load average about 27). The failure is `test_installed.py::…::test_console_example_writes_a_synthetic_reading`, the known baseline failure (`outputs/20`).
- **Without `--ignore`**, collection stops on `package/tests/repository/` (`No module named 'oversight'`), as recorded under #41 (`outputs/19`).
- A first attempt used `timeout`, which macOS does not have. Exit 127, nothing ran (`outputs/19a`).

This change touches no package file. I report these results as found and claim nothing from them.

## Follow-ups (not fixed here)

1. **#60's tooling finding (from its review; I did not re-test it).** A forged hand note that cites a ruling which does not exist passes every check. `check --statements` ignores hand fields (`tc_applied`, `tc_note`) by design. Not fixed; it needs its own deliverable.
2. **The snapshot was red from dc43f74 until now, and the errata step did not notice.** #59's errata ran `check_proofs.py`, which passed; `test_claims_register.py` was not part of that step. Any claim-map wording change moves this snapshot. Either `test_claims_register.py` is run with claim-map edits, or the lead accepts that it lags.
3. **The shared venv tests another checkout.** `~/.venvs/obelisk`'s editable install points at `loving-vaughan-7a9d78`, so a plain `python -m pytest package/tests` in this worktree tests that worktree's source. Use `PYTHONPATH=<worktree>/package/src`, or re-point the install. Re-pointing it means changing a shared environment, so I did not.
4. **`brief.md` is missing from this folder.** It is the lead's file under `records/runs/README.md`; I did not write it.

## Not run

- The GitHub workflow (no GitHub) and node 22, the workflow's version.
- The full Python checker suite (`unittest discover -s .github/scripts`); only `test_claims_register.py` was run.
- No new negative controls beyond the before-run. The old pin (110) failing `test_research.mjs` is the control for Task A; the pre-re-pin failure of the two snapshot tests is the control for Task B. The #41 adversarial contracts were not rerun, because no theory value or checker code changed.
- `claims_register.py build`: never run, by instruction.

## How to reproduce

```sh
W=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468
R=$W/records/runs/20261027-contract-refresh-2
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
export NODE_OPTIONS="--import $W/records/runs/20261027-checker-scope/resolve_external_modules.mjs"
cd $W
python3 -I $R/compute_pin.py $W HEAD 9dc19f7            # expected: pinned 111, 7bb73aee…
node .github/scripts/check_research.mjs                 # expected: PASS, pinnedDocuments 111 / 7bb73aee…
node --test .github/scripts/test_research.mjs           # expected: 16/16
node --test .github/scripts/test_*.mjs                  # expected: 18/18
python3 -I .github/scripts/check_docs.py; python3 -I .github/scripts/check_proofs.py   # expected: PASS, PASS
shasum -a 256 theory/CLAIMS.jsonl                       # d587347a…
python3 -I .github/scripts/claims_register.py check --statements   # 55 differences; maps 9697453c… / af4d7e39…
python3 -I $R/diff_snapshot.py $W                       # expected: no new or gone entries
python3 -I -m unittest discover -s .github/scripts -p test_claims_register.py   # expected: 2 failures, 17 errors
shasum -a 256 theory/CLAIMS.jsonl                       # still d587347a…
PYTHONPATH=$W/package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q --ignore=package/tests/repository
```

`contract-refresh-2.patch` holds the whole `.github/` diff (sha256 recorded in the final report). The clean-clone check applies it to a `git clone --shared` of HEAD in the scratchpad.

STATUS: done, not run: GitHub workflow / node 22, full Python checker suite, #41 adversarial re-runs (no theory value or checker code changed); claims_register.py build deliberately never run


## Review follow-up recorded by the head (review.md F1, tracker #61)

`check_all.py` has no lane that runs `test_claims_register.py`, and it runs `test_research.mjs` only when `.github/scripts/node_modules` exists (it does not here); the research CLI passes even with a stale documents pin. So both pins are enforced only when someone runs the tests by hand and will go stale silently. Filed as a follow-up for ratchet (a check-all lane for both, using OBELISK_NODE_MODULES when set); not fixed in this batch.
