# check_all lanes for both pins (tracker #62)

```text
owner: ratchet    date: 2026-10-27    reviewer: starscream (review.md: pass with changes, 3 low)
first round: runs at HEAD 8524a51 (55b12ea + two commits that touch only other agents' run folders); committed by the
  lead as 526efd4 (check_all.py, test_check_all.py, this folder)
review fixes (F1, F3; F2 recorded): runs at HEAD cbe5136; check_all.py, test_check_all.py and LOCAL_CHECKS.md edited,
  committed at 9de8353 (recheck pass); see "Review fixes" at the end
theory/CLAIMS.jsonl: d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d before (outputs/00, 21) and after
  every run (outputs/16, 25); claims_register.py build never run; the register was never written
```

## The problem (from #61's review, F1)

`check_all.py` never ran `test_claims_register.py`, so #57's statement snapshot (re-pinned under #61) was only
enforced by hand. Its docs lane ran `test_research.mjs` (the documents pin) only when `.github/scripts/node_modules`
exists, which it does not here, and the research CLI alone passes with a stale pin. Both pins could go red silently.

## What changed

**1. New lane `register-tests`, check `unittest`.** It runs the whole of `test_claims_register.py` (49 tests) with
the checker's own interpreter (`python3 -I -B`), through a small runner (`REGISTER_SUITE`) that classifies each
test's outcome. The lane passes only when every non-passing test is a pinned pre-existing one, with its exact
exception text:

- two failures, `RepositoryRegisterTests.test_committed_register_is_current` (exactly
  `AssertionError: 1 != 0 : theory/CLAIMS.jsonl is stale: run python3 .github/scripts/claims_register.py build\n`)
  and `RepositoryRegisterTests.test_every_claim_map_id_has_a_row_or_a_reason` (exactly
  `AssertionError: False is not true : cells`);
- seventeen errors, the named `FixtureTests` tests, each accepted only as
  `FileNotFoundError: [Errno 2] No such file or directory: '<root>/../experiments/register'`, and only while that
  folder is actually absent;
- and `StatementCheckRepositoryTests` and `StatementCheckFixtureTests` (the #57 snapshot) must have run.

Any other failure, error, skip, failing subtest or missing required class fails the lane. A known failure that
starts passing is accepted and printed as a `NOTE` so the list can be trimmed.

*Why the explicit list rather than running only the #57 classes.* Running only the snapshot classes would leave the
other 30 passing tests (parser tests, the approval-quote test, the record-row test, the snapshot's fixture tests)
unguarded. The explicit list keeps all of them and still tolerates the 19 known outcomes. Matching the exact text,
not just the name, means a known-failing test cannot hide a new defect: if the stale-register test's message gains
a second diagnostic line, or the claim-map test stops on an id other than `cells`, the lane fails. One limit: the
claim-map test stops at the first missing id, so a new missing id *after* `cells` in claim-map order is masked
while `cells` is still missing.

A defect found while building it: `test_claims_register.py` uses `subTest` (5 places). A failing subtest suppresses
its parent's `addSuccess` and is reported only through `addSubTest`, so a first version of the runner would have
counted such a failure as nothing at all. The runner now records failing subtests under their own ids (never a known
name) and cross-checks that every failure and error unittest counted was attributed. There is a regression test for
this (`reg-subtest`). Runs 01 to 07 used the version before this fix; runs 10 to 16 use the final version.

**2. The docs node tests can use an external `node_modules`.** The existing `docs/render-guards` (all `test_*.mjs`,
including `test_research.mjs` with the documents pin) and `docs/render` (`check_research.mjs`) checks are unchanged
in what they run and in their gates. What decides whether they run is now `node_test_environment()`:

- local `.github/scripts/node_modules` with every dependency: run as before, environment unchanged;
- otherwise `OBELISK_NODE_MODULES` set to an absolute folder holding every dependency in `package.json`
  (github-slugger, katex, markdown-it): run with `OBELISK_NODE_MODULES` and
  `NODE_OPTIONS=--import file://.../records/runs/20261027-checker-scope/resolve_external_modules.mjs` (#41's resolve
  hook, which maps only those three bare names) added to these two commands only; each log records the additions;
- otherwise both checks are recorded as `unavailable` (never pass), the console prints
  `SKIP: node tests (set OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules)`,
  the summary ends with `SKIPPED (not run, not a pass): docs/render-guards, docs/render`, and `summary.json` gains a
  `skipped` list. A variable that is set but relative, missing a dependency, or without the hook file also skips,
  with the reason in the SKIP line.

I kept both node checks in the `docs` lane rather than moving them to a lane of their own, so that every existing
lane keeps its checks. Before this change the no-dependency case recorded only `docs/render` as unavailable; it now
records both checks it did not run.

**3. `Runner`** gained `skip()` and an optional per-command `env`; `run()` without `env` behaves exactly as before.
No other lane, probe or status rule changed.

**4. Tests** (`test_check_all.py`, run by the existing `proofs-structure/guards` check): four new tests. The
register runner accepts pinned outcomes and fails on a reworded known message, a new failure, a failing subtest, a
skip, a missing required class, an unlisted external error and an external error while the tree exists, and notes a
recovered test. The node-environment decision covers local, external, skip, missing dependency, relative path and
missing hook. A skip is unavailable and is listed in the summary. Per-command environment additions are logged.

## Runs

All with system `python3` 3.9.6 (the checker interpreter) and node v26.12.0. Output folders and console captures
are in `outputs/`; each capture's first line has the UTC time and HEAD.

| run | setting | register-tests | docs/render-guards | docs/render | overall |
|---|---|---|---|---|---|
| 01 baseline, before the change (20:55Z) | variable set (ignored by the old code) | (no lane) | (not recorded) | unavailable | exit 1 |
| 12 final code, worktree | `OBELISK_NODE_MODULES` set | **PASS** (49 run, 30 passed, 2 known failures, 17 known external errors, 0 unexpected) | **PASS** (18/18) | **PASS** (pinned 111 / 7bb73aee…) | exit 1 |
| 13 final code, worktree | variable unset, no `node_modules` | **PASS** | **SKIP** (unavailable) | **SKIP** (unavailable) | exit 1; `SKIPPED` line printed |
| 14 control, scratch clone | set | PASS | PASS | PASS | exit 1 |
| 14 stale pin, scratch clone | set | PASS | **FAIL** (17/18: "the pinned document set changed") | PASS | exit 1 |
| 14 claim-map rewording, scratch clone | set | **FAIL** (2 unexpected: both snapshot tests) | PASS | PASS | exit 1 |
| 14 claim-map rewording with carrier, scratch clone | set | **FAIL** (2 unexpected: both snapshot tests) | PASS | PASS | exit 1 |

Runs 02, 03 and 04 are the same matrix with the code before the subtest fix; their results are identical.

**Overall exit is 1 in every run, before and after the change, because of `register/check`.** At HEAD
`claims_register.py check` prints only `theory/CLAIMS.jsonl is stale: run python3 .github/scripts/claims_register.py build`.
`register_external()` treats a stale register as external only together with the missing-sibling-index diagnostics,
and those no longer appear, so the existing lane reports FAIL. That is pre-existing (run 01) and outside this brief.
It must not be made green with `build`. So "check_all PASS at HEAD with the variable set" holds for the new and
changed checks (`register-tests` PASS, `docs` lane PASS with 18/18 node tests and the CLI), not for the whole command.
The other non-pass lanes are unavailable, not failing: `core-python` and `worlds` (the checker's Python is 3.9 and
no matching Obelisk install), `viewer/reading` and `viewer/build` (no package interpreter, no viewer node_modules),
and `context-offline` (no `tools/context/.venv`).

**The planted cases.** Each is a `git clone --shared` of the worktree at 8524a51 in the scratchpad, with the working
copies of the two changed files copied in and one planted change (`planted.sh`):
- *stale pin*: the contract file as at 841ae95 (documents pin 110 / c3245c4b…, before #61);
- *claim-map rewording*: "about" changed to "concerning" in `week-facts`' summary in `theory/proofs/claim-map.json` only.
  `check_proofs.py` also catches this one ("CLAIM-MAP.md does not carry claim week-facts"), so it does not by itself
  show what the new lane adds;
- *claim-map rewording with carrier*: the same word changed in both `claim-map.json` and `CLAIM-MAP.md`, as a deliberate
  rewording would be made (the dc43f74 pattern). `proofs-structure` passes, and `register/check` prints the same single
  stale line as at HEAD, so before this change nothing in `check_all.py` would have noticed. `register-tests` fails
  on `('added', 'week-facts', …)`.

In every clone `theory/CLAIMS.jsonl` was d587347a… before and after.

**Other tests.**
- `python3 -B -m unittest discover -s .github/scripts -p test_check_all.py -v`: 15 tests, OK (`outputs/15`;
  `outputs/05` is the earlier version, 15 OK).
- `python -m pytest package/tests` (PYTHONPATH set to this worktree's `package/src`, `~/.venvs/obelisk` Python 3.14.8):
  interrupted at collection by `package/tests/repository/test_retained_obelisk_integrity.py`
  (`ModuleNotFoundError: No module named 'oversight'`; `outputs/06`). The exit line there is empty because zsh has
  no `PIPESTATUS`; collection was interrupted, so pytest exited nonzero.
- Rerun with `--ignore=package/tests/repository`: 1 failed, 181 passed, 2 skipped, exit 1 (`outputs/07`). The failure is
  `test_installed.py::InstalledWindowTests::test_console_example_writes_a_synthetic_reading`, the known
  editable-install example failure. `package/` is untouched by this change.

## Known limits and what is not verified

- **The forged-citation gap (#60 review, F7) is not closed.** A forged `tc_applied` note (for example a claimed
  retirement citing a change record or approval key that does not exist) passes `check --statements`, these unit tests
  and `check_proofs.py`. Nothing resolves `tc_applied.tc` against the change records or `authority.approvals` against
  APPROVALS.jsonl. The new lane runs the existing tests, so it inherits this gap.
- The register-tests lane trusts the known-outcome list in `check_all.py`. Changing that list is a reviewable edit,
  but nothing else guards it. The same goes for the `KNOWN_ENTRIES` snapshot in the test file.
- The masked-id limit of the `cells` test is described under §1.
- Not run: the lane with a local `.github/scripts/node_modules` (there is none, and installing one is out of scope).
  That branch is covered only by the unit test.
- Not run: anything on Windows; `NODE_OPTIONS` carries a `file://` URI so paths with spaces need no quoting, but this
  is untested on Windows.
- The hook path is a run-record file (`records/runs/20261027-checker-scope/resolve_external_modules.mjs`), as the brief
  asks. If that folder is ever moved, the lane reports a SKIP naming the missing hook. It does not fail.
- `LOCAL_CHECKS.md` still says "seven lane statuses" and has no row for `register-tests` or for `OBELISK_NODE_MODULES`.
  The brief limited writes to `check_all.py` and its test, so this is a follow-up.
- The pre-existing `register/check` FAIL (above) keeps the overall exit at 1 on this checkout. Deciding how that lane
  should classify a stale-only register is a separate deliverable.
- Evidence note: `outputs/08-hashes-final.txt` was deleted by mistake after the subtest fix. It was restored, with
  a note and the exact values printed at the time, as `outputs/08-hashes-before-subtest-fix.txt`.
- Run 01's capture does not record HEAD; it ran at 20:55Z, at 55b12ea or 8524a51. The two differ only in the other
  agents' run folders.

## Hashes (final, `outputs/16-hashes-final.txt`)

```text
44ad7fafbd534962f8bf068b6e892a801cfa1625d50d51abfdcb958f81778e26  .github/scripts/check_all.py
7ad1fb012e07ce6a6a586e606297533bbccd3c39c355169a1d931abe3068e72e  .github/scripts/test_check_all.py
82e521f53373e7c3324159ba49ba1249e87509fc48d8e2771763c38236e5f38c  records/runs/20261027-check-all-lanes/check-all-lanes.patch
814d1a99504a234ded5e81879ad86d9bf06a874caccec426266ba22cd261d2e3  records/runs/20261027-check-all-lanes/planted.sh
d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d  theory/CLAIMS.jsonl
```

`check-all-lanes.patch` is `git diff` of the two changed files against HEAD.

## Reproduce

```sh
W=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468
cd $W
shasum -a 256 theory/CLAIMS.jsonl                         # d587347a... before
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
python3 .github/scripts/check_all.py --output <new dir>   # register-tests PASS; docs PASS (render-guards 18/18)
env -u OBELISK_NODE_MODULES python3 .github/scripts/check_all.py --output <new dir>   # SKIP line; SKIPPED in summary
PREFIX=20 records/runs/20261027-check-all-lanes/planted.sh $W <scratch dir> <outputs dir>   # control, stale pin, rewordings
python3 -B -m unittest discover -s .github/scripts -p test_check_all.py -v               # 15 OK
shasum -a 256 theory/CLAIMS.jsonl                         # d587347a... after
```

## Review fixes (starscream, review.md)

**F1, applied: the pin tests are required by name.** The comment in the first round claimed that the two #57 classes
"must run and pass in full", but the runner only checked that each class ran at least one test. The reviewer renamed
`test_current_repository_matches_the_pinned_snapshot` to a non-test, and the lane still passed (48 run). `REGISTER_TESTS`
now has a `required_tests` list, and each test on it must appear in the run. A test that runs but does not pass was
already unexpected. The list holds the three tests that assert the pinned values:
- `test_current_repository_matches_the_pinned_snapshot`, which asserts `KNOWN_ENTRIES` and both map hashes;
- `test_statement_check_never_changes_the_committed_register`. I took this to be the "whole-register-hash test": it
  asserts that the register file's sha256 is unchanged, the `KNOWN_ENTRIES` count and the committed map hash;
- `test_fixture_copy_matches_the_snapshot`, which asserts `KNOWN_ENTRIES` and both map hashes on a fixture copy.

That is one more test than the coordinator named. I included it because it carries the same pins, and requiring it
costs nothing. The class-level check stays, and the comment now says what it checks. Removing or renaming any of these
three tests is now a visible edit to `check_all.py`.

- **New fixture case.** `test_register_suite_accepts_only_pinned_outcomes` gains `reg-pin-renamed`. In it the pin test
  is renamed to a non-test while its class still runs another test, so the class check alone would pass. The lane
  must fail with `UNEXPECTED: missing test_fixreg.Snap.test_snap -- 'required pin test did not run'`.
- **The new case catches the bug it targets.** The same unit test, run against `REGISTER_SUITE` with the by-name check
  removed in memory, fails with `AssertionError: 'pass' != 'fail'` (`outputs/20`).
- **On the real suite.** `planted.sh` has a new case, `pin-test-renamed`, which renames the real test in a scratch
  clone. Result: register-tests **FAIL**, 48 run, 1 unexpected,
  `missing ...test_current_repository_matches_the_pinned_snapshot -- 'required pin test did not run'`
  (`outputs/23-pin-test-renamed`).

**F2, recorded: the overall exit is 1 in every run, because of the pre-existing `register/check` lane.** This holds
before and after this change, in clean and planted runs alike. At HEAD `claims_register.py check` prints only the
stale-register line. `register_external()` accepts a stale register as external only together with the missing-index
diagnostics, so the lane is FAIL. A caller that reads only the exit status therefore sees no difference when a pin
goes stale or a claim-map summary is reworded. The new detection shows in the per-lane lines and in `summary.json`, so
"caught" in this record means caught at lane level. How `register/check` should treat a register that is only stale
is its own item for the lead to file. It must never be fixed by running `build`.

**F3, applied: `LOCAL_CHECKS.md` updated** (the brief was widened to allow it). The changes:
- "eight lane statuses";
- a table row for `register-tests`: the known-outcome list, matched by exact text; external errors only while
  `../experiments/register` is absent; pin tests required by name; never `build`;
- the `docs` row now names `render-guards` and `render` and says they are skipped without dependencies;
- a paragraph on SKIP: the line printed, recorded as unavailable, listed under `skipped`, and the `SKIPPED (not run,
  not a pass)` summary line;
- an `OBELISK_NODE_MODULES` section: local `node_modules` wins; otherwise an absolute folder with every dependency,
  used through #41's hook on the two rendering commands only; otherwise skip; with the example command.

**Advisories A1 to A3.** No change was made for any of them.
- A1: NOTE lines appear in the lane log only.
- A2: the hook maps three hard-coded names; `registerHooks` needs a recent Node; the hook file has no hash pin.
  These remain as the review states them.
- A3: the stale header above is now updated.

### Runs after the review fixes (HEAD cbe5136 plus the edits since committed at 9de8353; `OBELISK_NODE_MODULES` set)

| run | register-tests | docs/render-guards | docs/render | proofs-structure | overall |
|---|---|---|---|---|---|
| 22 worktree | **PASS** (49 run, 30 passed, 2 known failures, 17 known external errors, 0 unexpected) | **PASS** (18/18) | **PASS** | PASS | exit 1 (`register/check`, F2) |
| 23 control (clone) | PASS | PASS | PASS | PASS | exit 1 |
| 23 stale pin | PASS | **FAIL** (17/18, the pin) | PASS | PASS | exit 1 |
| 23 claim-map rewording | **FAIL** (both snapshot tests) | PASS | PASS | FAIL (CLAIM-MAP.md) | exit 1 |
| 23 rewording with carrier | **FAIL** (both snapshot tests) | PASS | PASS | PASS | exit 1 |
| 23 pin test renamed | **FAIL** (required pin test did not run) | PASS | PASS | PASS | exit 1 |

Also: `docs/links` PASS in run 22 with the edited `LOCAL_CHECKS.md`. `test_check_all.py`: 15 tests OK (`outputs/24`).
`theory/CLAIMS.jsonl` was d587347a… before (`outputs/21`) and after (`outputs/25`), and in every clone.
`review-fixes.patch` is `git diff` of the three edited files against cbe5136.

Hashes after the review fixes (`outputs/26-hashes-after-review-fixes.txt`):

```text
8975844692eae36138772cedbe93dc2e7d6fc13e0bfb89db62ad7994c6d0398b  .github/scripts/check_all.py
845038ef1a31f1259082298a5577987105db10ffd503f79a235a1928467b0ab8  .github/scripts/test_check_all.py
abdb69f7d5eb45c561ddac86a5c88a78d73e27f323066dae53fd089691f9ccd9  .github/scripts/LOCAL_CHECKS.md
eedd47a89dcb65b398a409df3577e2bf86c5d4a6bfba0d2cb38462ff2999f846  records/runs/20261027-check-all-lanes/review-fixes.patch
b424c7d4d37aeed094b886b84abc51be2c4831148b5f4ff820b98a5d0897cc63  records/runs/20261027-check-all-lanes/planted.sh
d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d  theory/CLAIMS.jsonl
```

Reproduce the review-fix runs with the commands under "Reproduce", using `PREFIX=23`. `planted.sh` now runs five
cases by default, `pin-test-renamed` included.

Still not run: the local `node_modules` branch (unit test only), Windows, and the `pytest package/tests` rerun
(`package/` is untouched).
