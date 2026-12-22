# Review: the v5 reruns of the flow test and the identifiability test (tracker #45)

```text
reviewer: starscream                     tracker: #45                owner: ratchet
commit reviewed: dc4e8895b0057ccecf3b162ebef5f078408eb618 ("v5 reruns (#45, ratchet) ...") on claude/obelisk-head-handover-a8d468
run folders: records/runs/20261027-flow-test-v5/  and  records/runs/20261027-ident-test-v5/
protocols: flow PROTOCOL §13 and ident PROTOCOL §17 (v5, PREPARED, NOT IN FORCE; v4 governs; tracker #39)
compared with: records/runs/20261025-flow-test-rerun/ and records/runs/20261025-ident-test-v4/ (committed 2026-10-25, f78e7a0 and 2c7a0b7)
```

## Verdict

**Pass with changes (4 findings).** The central claim holds as worded, and I reproduced it: on the frozen starts and grids of both protocols, the package at the v5 blobs gives every number of the v4 records bit for bit. The flow test is 77 of 77 PASS, overall "yes". The identifiability run is COMPLETE. The text differences are only the two status strings and run times. The drivers change only what §13 and §17 require. The pins, the gate under G5 and the cache hash all check out. Both stops work on deliberately bad input.

None of the four findings changes a number or a verdict. One concerns the G5 code: it does not enforce G5's "bound to v5, no chaining" clause (F1). The other three are record wording: a missing W-030 quote (F2), stale "not committed / no reviewer" lines (F3), and an ident wall time that leaves out the report write (F4). Fix F1 before this driver is used for a run under v5 in force, or copied into a later one.

What the evidence establishes, and what it does not. The protocols wrote down the expected result before the run: §13.2 and §17.2 argue that no number can move, by construction. So the effect follows from the equations, and this run is a check of that argument, not a finding about the law. It does add something the earlier evidence lacked. §13.2 stated that "the driver itself was not rerun on the v5 blobs". §17.2 listed "the sector generating side at D seeds 20–199" as "not exercised by any check". The ident rerun recomputes every truth job, all 200 D seeds under all three drawings included, and matches v4 bit for bit. So both stated gaps are now closed, on this machine and interpreter (the same as v4's). It says nothing about real systems or about which drawing is right. It adopts nothing. v5 is still not in force, and G5 is still not in force: G5 needs Will's own word (§17.3).

## Findings, by severity

**F1 (medium). G5 is not tied to the v5 pins in code.** §17.3 says G5 is "Bound to v5, no chaining: G5 holds only for the v5 pins". The table there has two columns, the v5 pin and the accepted v4 blob. The driver's `G5_ACCEPT` keeps only the v4 blob for each file, and `check_gate` accepts that blob whatever `PINS[name]` says.

Adversarial case: in a scratch copy of `run_ident.py` I changed the worlds/flow_world.py pin from f2e499c779e5 to f2e499c779e6. `check` then printed `check: worlds/flow_world.py: f2e499c779e5 != f2e499c779e6` but also `gate: OK`. `run` was refused (exit 2) only because the package check failed.

In this run PINS are the v5 constants, so nothing was exposed. But drivers in this project are made by copying the last driver and changing its PINS, which is exactly how this one was made. A v6 copy that re-pins flow.py and forgets `G5_ACCEPT` would let the gate accept the v4 record through v5, which is the chaining §17.3 forbids.

Fix: key the table as {file: (v5 pin, v4 blob)}, accept the v4 blob only while `PINS[file]` equals that v5 pin, and add a selftest that changes a v5 pin and expects a gate failure.

**F2 (low). Neither RESULTS quotes W-030's scope from §0.** §13.4 says "RESULTS of any v5 run still quotes W-030's scope from §0 as the governing status", and §17.4 says the same. Both RESULTS.md files carry the lead's status paragraph and quote the new package strings, but not §0's recorded scope. These are evidence runs, not runs under v5 in force, but they claim to follow §13 and §17. Add the §0 quote to each.

**F3 (low). The status lines are stale after the commit.** Both RESULTS headers say "nothing here is committed" and "reviewer: none yet". Both "Not done" lists say "Nothing is committed". At dc4e889 the records are committed. They should name the commit and this review.

The "Not done" lists are right that the driver check §13.3 and §17.3 require ("checked against this text before the run") did not happen before the run. This review does that check after the fact, for driver blobs d08bba882e8c (flow) and 1eb9fc602783 (ident). With F1 fixed, the ident driver needs a recheck of that change only.

**F4 (low). The ident runtime leaves out the report write.** RESULTS gives the wall time as 2,311 s. That is the driver's own clock, which stops before `ident_report.write`. `state.json.gz` was written at 12:50:08 and `report.md` at 12:50:46, so the run took about 2,351 s from the start stamp to its last output. This is the same gap the v4 review's R4 named, and v4's RESULTS was corrected to "at least".

Startup is covered: START.txt and the first run.log line share the same second in both runs. Not counted anywhere: the pre-run `check` and `selftest` (about 15 s each), the two flow comparisons and the ident comparison (about 30 s), and the CPU of the report write.

Say "at least 2,311 s (about 2,351 s to the last output file)". The flow figures need no change: its clock runs from start until `criteria.json` is written, in the same second as "RUN end".

The shared-machine statement ("load reached about 20 on 10 cores") is not in the record. START.txt records only the load before each start: 2.95 for flow, 8.73 for ident. Either cite a source for the figure or drop it. Times are not results, so this does not affect any outcome.

### Brief item 7, the fixed text "carried, bit-identical on v4": acceptable

The string sits in the flow record three times in `criteria.json` and once on line 5 of `criteria.md`, although those carry jobs ran on the v5 blobs. Changing it would have broken "output format identical" and created a text difference the comparison would have had to explain away. RESULTS discloses it in plain words. No change is needed for this run.

Before any run under v5 in force, the protocol owner, not the driver, should decide two things: whether §12.1's carry check still belongs in a v5 run, and what its label says. Note also that the carry check compares parsed JSON with `==`, not bits. Here that does not matter, because `compare_v4.py` compared C0 and the two C11 carry jobs bit for bit against v4.

## What I reproduced

1. **Driver diffs (item 1).** I regenerated `diff -u` of each committed driver against its v4 original. Apart from the header lines, they are identical to the committed `driver.diff` files. `ident_report.py` is byte-identical to v4's (blob c5bb32d8bd04).
   - Flow: only the three v5 pins, the docstring and the pins comment.
   - Ident: the three pins, `G5_ACCEPT` (exactly the three-file table), `CACHE_BLOB`, the G5 blob comparison in `check_gate`, `check_cache` with its log-and-stop after J0 (placed before V1(a), so no phase starts), the §17.3 selftests, and the docstring.
   - No criterion, seed, start, grid, σ, draw count, key, timeout, cap (7,043 s), worker count (5), stop rule or output format changed.
   - One implementation change is not named in the brief. `check_gate` now parses the CHECK line's JSON instead of searching for the substring `"name": "pin"`. On the real record the two are equivalent. The parse is stricter on a malformed line, since a missing or unparsable line fails all nine files. I accept it as part of implementing G5.
   - The blobs logged in run.log (d08bba882e8c, 1eb9fc602783) equal the committed drivers.
2. **Pins (item 2).** I ran `git hash-object` on the nine package files at HEAD (2e42fa2), in the worktree and in dc4e889, and on the three side files (lik.py c94086e7cf8a, build_cache.py 9f6ead3aa121, _load.py c7c55fb3b956). All equal the v5 ids. No commit between 0ddb202 and dc4e889 touches a pinned file, the v4 records, the protocol folders or `_load.py`. The only package change in that range is `package/src/README.md`.
3. **Comparison (item 3).**
   - I reran `compare_v4.py flow` and `compare_v4.py ident` (all 1,956 ident files, 21,110,661 leaves, 29 s). Both outputs are byte-identical to the committed `compare-output.txt` files: 0 NUMBER, 0 STRUCTURE.
   - Flow text differences: `law_status` in 24 leaves of criteria.json and in 48 job files, and `activation_in_law` in 24 job files, nothing else. criteria.md has 0 differing lines.
   - Ident: 0 text differences. report.md differs on two lines, both times.
   - The flow script's first attempt (kept in the folder) differs only by 302 NUMBER and 151 TEXT leaves. That is 151 jobs × (wall_self, cpu_self) and × started, which together make the 453 run-metadata leaves of the corrected run.
   - I read the comparison code. Floats are compared by `float.hex`, kinds are checked strictly, and the run-metadata patterns cover only times and the salt. Re-keying the ident trial ids drops no field: every out/ file has exactly `job`, `map` and `result`.
4. **Spot rebuilds, bit for bit, from the committed drivers, following the v4 review's method.**
   - Flow: I rebuilt world-105-sector, C9-sector and C12-2-sweep with `run_protocol.py job <id> --out <scratch>`. All 5,262, 73 and 2,686 leaves equal the v5 out/ files. Against v4 the only difference is the expected `law_status` string in world-105-sector.
   - Ident: I rebuilt truth-D-197 and truth-G-7 with `truth_job`. They equal v5 out/, v4 out/ and state.json.gz's truths.
   - I then built score payloads with my own salt and ran `score_job` against a sector grid I rebuilt myself. score-D-197-0.01 (72 trials), score-G-7-0.03 (144 trials) and score-D-197-0.0 (3 trials, with F1's extra scores and separations) match both v5 and v4 in every trial, every arm and every decision, after matching trials on (truth, draw). The `outside_cache` and `bound_exhausted` fields also match.
5. **Cache hash (item 4).** run.log reads "J0 cache git hash-object 5ec09901ab5199ccddd8946c2c515a40c839dfb9; required ...: equal". I checked the v4 cache in `flow-test-run-f86d00`, read only: `records/runs/20261025-ident-test-v4/work/sector_cache.json` hashes to 5ec09901ab51... and `cmp` finds it equal to this run's untracked `work/sector_cache.json`. I also rebuilt the grid on the v5 files (`build_cache.py 0.005 0.005 1.9 5`, /usr/bin/python3, 66.8 s wall). It hashes to 5ec09901ab5199ccddd8946c2c515a40c839dfb9.
6. **Gate under G5 (item 5).** I reran `check_gate` on both flow records: 38 rows, all PASS, gate OK. In the gate run's CHECK line, exactly three recorded blobs differ from the v5 pins: flow.py 694ee7f4f492, polar.py 18dc8c661cb8 and worlds/flow_world.py cb0d33e1a421, which is the table. The other six equal the v5 pins.
7. **Selftests.** I reran both drivers' `selftest` from scratch copies: SELFTEST PASS, with output identical to `pre-run/` apart from the scratch paths. That covers the G5 cases (polar.py 2cfb7bebe382, flow.py at two foreign ids, regions.py, flow_world.py, all failing; the three v5 ids passing) and the end-to-end stop on a cache of another hash.
8. **Adversarial runs.**
   - Each driver with one v5 pin changed in a scratch copy (flow: polar.py back to its v4 pin; ident: worlds/flow_world.py by one hex digit): `check` exits 1, `run` is REFUSED with exit 2, no out/ is written and no job starts.
   - The ident driver with `CACHE_BLOB` changed by one digit, run for real (not mocked): J0 built the real grid, logged "MISMATCH", and ended STOPPED with "G5 lapsed: ...". out/ was empty and no PHASE line was written.
9. **Status (item 6).** Both RESULTS and both briefs carry the required paragraph verbatim: v4 governs, and the run is evidence for Will's count-or-rerun question. The docstrings and START.txt say PREPARED, NOT IN FORCE. Nothing presents either run as a run under v5 in force, and the commit message says "v4 governs, evidence". The commit touches only the two run folders, 2,291 files, without `work/`.
10. **Outcome counts.** In flow `criteria.json`: 77 rows, all PASS, overall "yes", `bound_exhausted_jobs` empty.

## What I did not check

- I did not rerun either full run. I reproduced six flow and ident jobs, not all 2,107.
- I did not rerun V1(a)–(d) or recount report.json from out/. Its leaves equal v4's, and v4's were recounted in that review.
- I did not review `ident_report.py`'s code, which is unchanged from v4. I did not review the package's new status strings, which are #34's and were reviewed there.
- I did not verify the brief's statement that Will asked for unattended work, or the load figure in F4.
- I did not run `python -m pytest package/tests`, since nothing in `package/` changed.
- `work/sector_cache.json` (3 MB, untracked) stays in the worktree. I did not judge whether it should be kept.

REVIEW: pass with changes (4 findings)
records/runs/20261027-ident-test-v5/review.md

---

## Recheck of F1, and the wording of F2–F4 (tracker #45)

```text
commit rechecked: f5245e09364cad2cf94400ca8017493b9818b433 ("v5 reruns (#45): review findings F1-F4 applied ...")
scope: the F1 change to run_ident.py only (driver-F1.diff; new blob d98d3a5ecab8), plus the F2-F4 wording in both RESULTS.md
```

**Verdict: pass with changes (2 findings, wording only, no recheck needed).** F1 is fixed. F2 and F4 are fixed. F3 is fixed for dc4e889, but the new text is already stale again, because it calls f5245e0's own changes uncommitted. One new line overstates what this review did.

### F1, rechecked

- **The diff.** `git diff 976d820 f5245e0 -- run_ident.py` equals the committed `driver-F1.diff`, apart from the header lines.
  - The change adds a frozen `V5_PINS`, a `G5_TABLE` of file → (v5 pin, v4 blob) and `g5_accepted(pins)`. That function returns the three exceptions only when `pins == V5_PINS`, and only for files whose pin is that row's v5 pin.
  - `check_gate` takes an optional `pins` argument. When G5 is off, it requires exact equality and says "G5 off".
  - `check` now prints "gate: FAIL: ...".
  - The new selftests are added.
  - Nothing else changed: no criterion, seed, grid, cap, stop rule or output, and no run path other than the gate.
- **My scratch-copy re-pin, redone on the new driver.** Each case is a scratch copy with ROOT pointed at the worktree.
  - Unmodified copy: `check: OK`, `gate: OK`, exit 0.
  - worlds/flow_world.py pin set to f2e499c779e6 in `PINS` only (my original case): `gate: FAIL: gate run's pinned flow.py is 694ee7f4f492, not e95d53385ea6 (G5 off: ...)`, and the same for polar.py and worlds/flow_world.py. Exit 1.
  - flow.py pin set to 0123456789ab in `PINS` only (a copied v6 driver): gate FAIL on all three G5 files, G5 off. Exit 1.
  - Beyond the brief, I also changed both `PINS` and `V5_PINS` to f2e499c779e6 but left `G5_TABLE` alone, which ignores the "do not edit" comment. The result is `gate: FAIL: gate run's pinned worlds/flow_world.py is cb0d33e1a421, not f2e499c779e6 (G5)`, exit 1. The per-row v5 pin in the table is a second guard. Only a deliberate edit of all three constants would defeat it.
- **Selftest.** On the new driver, rerun from a scratch copy: SELFTEST PASS. That covers the original G5 cases, `g5_accepted(V5_PINS)` equal to exactly the three-file table, re-pins of worlds/flow_world.py, flow.py and regions.py each turning G5 off and failing the gate, and an in-process `check` that exits 1 with "gate: FAIL". The cache-stop cases still pass.
- **The committed run record is unaffected.**
  - The pins in the run's `run.log` RUN start line equal `V5_PINS`.
  - On both flow records (`20261025-flow-test-rerun`, `20261027-flow-test-v5`), the old driver (1eb9fc602783, the blob logged in run.log) and the new one both return gate OK, with identical 38-row lists. So the new rule gives the run's gate the same result.
  - Between dc4e889 and f5245e0 the commits change only the two RESULTS.md files, driver-F1.diff, post-review/ and run_ident.py, plus review.md (976d820). Nothing in out/, report.*, state.json.gz, run.log or the v4 records changed, and nothing in package/ or either protocol.

### F2–F4 wording

- **F2: fixed.** Both RESULTS quote W-030's scope from §0. I checked the quote against flow PROTOCOL line 20 and ident PROTOCOL line 21, and it is verbatim. Both say the quote, not the package strings, is the governing status.
- **F4: fixed.**
  - Ident wall: "at least 2,311 s ... about 2,351 s from the start stamp to the last output file". The uncounted check, selftest and comparison are named.
  - Both RESULTS drop the unrecorded "load about 20" and give the recorded loads before start, with v4's: flow 2.95 vs 2.76, ident 8.73 vs 3.43. The v4 figures match the v4 START.txt files.
  - The flow wall-time statement is correct.
  - The added section "What this rerun adds" states the closed gaps as I put them, limited to this machine and interpreter.
- **F3: fixed for dc4e889, stale again for f5245e0** (finding R1 below).

### Findings of the recheck

**R1 (low). Stale "uncommitted" again.** Both RESULTS headers say "F1–F4 applied in the worktree, uncommitted". The ident "After review" section says "Applied in the worktree, uncommitted". Both "Not done" lists say the F1 change and the review edits "are not committed". All of these are committed at f5245e0. Name the commit instead.

**R2 (low). The ident RESULTS overstates what this review rebuilt.** Its "Review" bullet says "truth, score and look jobs rebuilt bit for bit". I rebuilt truth and score jobs only: truth-D-197 and truth-G-7; score-D-197-0.01, score-G-7-0.03 and score-D-197-0.0. I rebuilt no look job. The look jobs were the v4 review's. Change it to "truth and score jobs". The flow RESULTS' description of the review is accurate.

### Not rechecked

I did not recheck anything outside the F1 change and the F2–F4 wording. In particular, I did not repeat the comparisons or the spot rebuilds. The run record is unchanged since my first pass.

REVIEW: pass with changes (2 findings)
records/runs/20261027-ident-test-v5/review.md
