# Review: check_all lanes for both pins (tracker #62)

```text
reviewer: starscream    owner: ratchet    date: 2026-10-27
reviewed commit: 526efd4 (parent 8524a51) on claude/obelisk-head-handover-a8d468
files: .github/scripts/check_all.py, .github/scripts/test_check_all.py, records/runs/20261027-check-all-lanes/
theory/CLAIMS.jsonl in the worktree: d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d before and after
  this review; claims_register.py build never run; every run below was in a scratch clone
```

## Verdict

**Pass with changes (3 findings, all low).** I reran the headline results in clean clones of the commit and of its parent,
and they hold. With `OBELISK_NODE_MODULES` set, at 526efd4: register-tests PASS (49 run, 30 passed, 2 known failures,
17 known external errors, 0 unexpected), render-guards 18/18, the CLI PASS (pinned 111 / 7bb73aee...), and overall exit 1,
caused only by `register/check`. That lane fails with the same single line at the parent. Without the variable, the run
prints the SKIP line and the `SKIPPED (not run, not a pass)` line, `summary.json` gets a `skipped` list, and the exit is 1.

When I planted a stale pin, only the docs lane failed. A rewording made in both claim-map files fails only register-tests.
At the parent the same rewording leaves every lane's outcome and the `register/check` text exactly as in the clean run,
so the claim "nothing caught it before" holds. The subtest-masking fix is real, and the regression test catches the old
runner. Exact-text matching of the known failures works. All three findings concern the strength of guards and the
wording around them. None of them breaks the result.

## What I reproduced

1. **Pre-existing lanes unchanged.** The diff touches only the two script files. `git diff 526efd4^ 526efd4` equals
   the committed `check-all-lanes.patch` byte for byte. The committed file hashes match `outputs/16`. Between a parent run
   and a HEAD run (both with the variable set), every check has the same status and exit except three. `docs/render` went
   from unavailable to pass, and `docs/render-guards` and `register-tests/unittest` are new. `docs/links` counts one more
   tracked Markdown document (this run folder). When local `node_modules` is present, the node tests get the same
   environment dict as before. Their logs now carry one extra `environment additions: {}` header line. That case is
   unit-tested only (no local node_modules here).
2. **Register-tests lane at HEAD.** I ran the lane in full, and also directly through `REGISTER_SUITE` with the committed
   `REGISTER_TESTS`. The result was 49/30/2/17/0 both ways. `../experiments/register` was absent, and only then are the
   17 FileNotFoundErrors accepted (the fixture also covers the present-tree case).
3. **Node lane.** With the variable set, the log records `NODE_OPTIONS=--import file://.../resolve_external_modules.mjs`
   and the folder. Without it, both checks are `unavailable`, `skipped: ['docs/render-guards', 'docs/render']`, and the
   docs lane is UNAVAILABLE. A stale pin (the contract as at 841ae95) fails render-guards 17/18 with "the pinned document
   set changed". The CLI passes even with the stale pin, which confirms #61 F1's point that the CLI alone is not enough.
4. **Planted rewording in both claim-map files ("about" to "concerning" in week-facts).**
   - At HEAD: proofs-structure PASS, register/check FAIL (the same stale line as clean), register-tests FAIL. The two
     unexpected failures are the snapshot tests (`('added', 'week-facts', ...)`).
   - At the parent: proofs-structure PASS, register/check FAIL with the identical stale line, so the outcome matches
     the clean parent run exactly.
5. **Adversarial cases against the runner,** each in a scratch clone at 526efd4:

   | planted change | lane |
   |---|---|
   | new failing test in a new class | FAIL (1 unexpected) |
   | new failing test inside `ParserTests` | FAIL |
   | new test whose second subtest fails | FAIL (`... test_adversary_sub (i=2)`) |
   | `cells` message changed by one character (`cells.`) | FAIL (known failure no longer matches) |
   | stale-register message gains a diagnostic line (new claim-map id with no binding) | FAIL (stale test's text changed; snapshot tests also fail) |
   | new claim-map id **after** `cells`, with a binding and no row | `cells` test still "known" (masked, as stated); lane FAILS anyway via both snapshot tests (`added zz-adversary`) |
   | `test_current_repository_matches_the_pinned_snapshot` renamed to a non-test | **PASS** (48 run, 0 unexpected); see F1 |
   | `test_every_claim_map_id_has_a_row_or_a_reason` deleted | PASS, with a NOTE in the lane log only |

6. **Subtest masking.** The owner's first runner version was not kept, so I rebuilt the "old" runner. I removed the
   `addSubTest` override and the attribution cross-check from the committed `REGISTER_SUITE`.
   - Against the real register suite with one planted failing subtest, the old runner reported
     `49 run, 30 passed, ..., 0 unexpected`, exit 0, even though unittest itself counted `failures=3`.
   - The committed runner reports the failure.
   - The committed regression test `test_register_suite_accepts_only_pinned_outcomes` **fails** against the
     rebuilt old runner. It fails on the `assertIn("UNEXPECTED: failure test_fixreg.Snap.test_snap (case=1)")`
     line. The status assertion alone would not have caught it: in the fixture, the old runner also fails, but for
     another reason (the required class appears to have run nothing).
7. **Unit tests.** `python3 -B -m unittest discover -s .github/scripts -p test_check_all.py`: 15 tests, OK.
8. **The evidence slip (outputs/08) is labelled honestly.** The file opens with a note that it was restored from the
   transcript. Its checker hash `f36cc458...` matches the `checker_sha256` that `check_all.py` itself wrote into
   `config.json` for runs 02 to 04. Runs 12 to 14 record `44ad7faf...`, the committed file, and run 01 records the
   parent's checker. So the restored values are corroborated by independent evidence.
9. **Stated limits.** `cells` masking: accurate for that one test. It is conservative for the lane, because
   a claim-map addition masked there is still caught by the snapshot tests (row 6 of the table). Forged-citation gap:
   the statement matches #60 review F7 (`records/runs/20261027-register-reconciliation/review.md`). Nothing resolves
   `tc_applied.tc` or `authority.approvals`, and the new lane only inherits the existing tests.
10. **LOCAL_CHECKS.md is stale, as RESULTS says.** Line 9 still says "seven lane statuses" (there are now eight). There
    is no row for `register-tests` and no mention of `OBELISK_NODE_MODULES` or the SKIP/`skipped` behaviour.

## Findings

**F1 (low; owner). The "required classes" guard is class-level, so the pin test can be removed with the lane still PASS.**
- The code comment says the two snapshot classes "must run and pass in full". The runner only checks that at least
  one test of each class ran.
- Renaming `test_current_repository_matches_the_pinned_snapshot` to a non-test name leaves the lane PASS (48 run,
  0 unexpected). That test is the #57 pin this lane exists for.
- The exposure is the same kind as the one RESULTS already names: re-pinning `KNOWN_ENTRIES` is also a test-file
  edit. So this is a wording fix at minimum.
- Better: require the two pin tests by name, or pin each class's test count. Then removing a pin test becomes a
  visible change to `check_all.py` rather than a silent one.

**F2 (low; head). The exit code shows none of what this deliverable adds until `register/check` is resolved.**
- In every run, before and after the change, clean and planted, the overall exit is 1, because `register/check`
  fails on the stale register at HEAD.
- So a stale pin or a rewording is "now caught" only in the per-lane lines and `summary.json`. A caller that reads
  only the exit status sees no difference.
- RESULTS discloses this plainly, and the commit message says it too. It needs its own tracker item: deciding how
  `register/check` classifies a stale-only register (never by running `build`). Until then, "caught" should be read
  as "caught at lane level".

**F3 (low; head to file, owner to write). `LOCAL_CHECKS.md` is stale.** It says "seven lane statuses" and documents
neither the new lane, nor `OBELISK_NODE_MODULES`, nor the meaning of SKIP and `skipped`. The brief limited what the
owner could write, so RESULTS correctly lists this as a follow-up. It should have a tracker item so it is not lost.

**Advisory (no change required).**
- A1: The `NOTE` lines (a known failure that now passes, or no longer exists) go only to the lane log. The console
  just shows PASS, so deleting a known-failing test is not visible at console level.
- A2: The external `node_modules` check tests every `package.json` dependency, but the #41 hook maps a hard-coded
  three names, and `registerHooks` needs a recent Node, while the node probe accepts 22 and up.
  - A fourth dependency or an older 22.x would give FAIL rather than SKIP. That fails closed, but the cause would
    be confusing.
  - The hook is a run-record file, and nothing checks its hash.
- A3: The RESULTS header still says the files are "uncommitted; the lead commits" at HEAD 8524a51. They are now
  committed in 526efd4, and the hashes match, so this is cosmetic.

## What I did not check

- The local `.github/scripts/node_modules` branch (none present). It is covered only by the unit test.
- Windows behaviour or `file://` hook paths with spaces.
- `python -m pytest package/tests` (`outputs/06`/`07`). `package/` is untouched by this commit.
- The forged-citation gap. I did not reproduce it, because it would mean editing a clone's `CLAIMS.jsonl`. I relied
  on #60 F7 and on reading that the lane runs only existing tests.
- The owner's actual first-version runner. I tested a reconstruction (committed runner minus the subtest handling),
  not the lost file.
- The per-command timeout behaviour of the new lane, and any machine other than this one (python3 3.9.6,
  node v26 via `/opt/homebrew/bin/node`).

REVIEW: pass with changes (3 findings)
`/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-check-all-lanes/review.md`

## Recheck (errata commit 9de8353)

```text
rechecked: 9de8353 (F1 and F3 applied, F2 recorded), against 526efd4 and this review (committed by the head in cbe5136)
committed hashes: check_all.py 89758446..., test_check_all.py 845038ef..., LOCAL_CHECKS.md abdb69f7... (match outputs/26)
theory/CLAIMS.jsonl: d587347a... in the worktree before and after, and in every clone; build never run
all runs: fresh `git clone --shared` at 9de8353 in the scratchpad, OBELISK_NODE_MODULES set
```

**F1 is closed.**
- `REGISTER_TESTS` gains `required_tests`, and each test named there must appear among the run's outcomes. A
  required test that runs but does not pass was already reported as unexpected. The class-level comment now says
  only what that check does.
- On the real suite, I renamed each of the three required tests away in turn. Each time the lane FAILED with
  48 run, 1 unexpected, `missing <test> -- 'required pin test did not run'`.
  - For `test_current_repository_matches_the_pinned_snapshot` I ran the full `check_all.py`: register-tests FAIL,
    every other lane as in the clean run.
  - For the other two I ran the runner directly.
- The new unit-test case `reg-pin-renamed` catches the bug it targets. With the three-line by-name check deleted
  from `check_all.py`, `test_register_suite_accepts_only_pinned_outcomes` fails with `AssertionError: 'pass' != 'fail'`.
  With the check restored it passes.
- The owner added `test_fixture_copy_matches_the_snapshot` as a third required test. That is reasonable. It asserts
  `KNOWN_ENTRIES` and both map hashes on the fixture copy, and the planted-edit fixture tests all compare against
  that copy as their baseline. If it vanished, those tests would lose their anchor without failing. Requiring it
  costs nothing.

**F3 is closed.** `LOCAL_CHECKS.md` at 9de8353 now matches the code:
- it says "eight lane statuses", and `summary.json` has 8 lanes;
- it has a `register-tests` row: exact-text known outcomes, the external errors accepted only while the tree is
  absent, any other failure, error, skip or failing subtest fails, the three pin tests required by name, never `build`;
- the `docs` row names `render-guards` and `render` and says both are skipped without dependencies;
- the SKIP paragraph describes the `SKIP:` line, unavailable status, the `skipped` list and the `SKIPPED (not run, not
  a pass)` line, all of which I observed in the first round;
- the `OBELISK_NODE_MODULES` section is accurate: local folder first, then an absolute path holding every dependency
  through #41's hook on the two rendering commands only, with skip conditions that match `node_test_environment`.
- `docs/links` PASS (321 tracked Markdown documents).

**F2 is recorded.** RESULTS ("F2, recorded") says the overall exit is 1 in every run because of `register/check`, that
"caught" means caught at lane level, and that the classification of a stale-only register is a separate item, never
fixed by `build`. Filing that item in the tracker is the head's job, and I cannot see the tracker from here.

**Clean run at 9de8353:**
- register-tests PASS (49 / 30 / 2 / 17 / 0 unexpected);
- render-guards 18/18, render PASS;
- proofs-structure PASS;
- `register/check` FAIL with the same stale line as before, overall exit 1.

`test_check_all.py`: 15 tests OK.

**What is left (advisory, no change required):**
- The RESULTS header still says the review-fix edits are "uncommitted (the lead commits)". They are in 9de8353,
  with matching hashes. This is cosmetic, the same kind as A3.
- A1 and A2 stand as advisories, as the owner recorded.

**Not rechecked:** the planted stale-pin and rewording cases at 9de8353. The runner change only adds a check, and the
owner's `outputs/23` shows the same results as the first round. I did not recheck the local `node_modules` branch,
Windows, or `pytest package/tests`.

REVIEW: pass
`/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-check-all-lanes/review.md`
