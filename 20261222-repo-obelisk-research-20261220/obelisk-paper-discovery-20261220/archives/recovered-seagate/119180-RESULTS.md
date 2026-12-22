# Results: the identifiability test on the v5 blobs, compared bit for bit with the v4 run (tracker #45)

```text
owner: ratchet (subagent of the "Obelisk head" session)          tracker: #45
reviewer: starscream (review.md in records/runs/20261027-ident-test-v5/, pass with changes, 4 findings; F1–F4 applied at f5245e0; recheck of F1: pass with changes, 2 wording findings, applied here)
protocol: records/runs/20261024-ident-protocol/PROTOCOL.md §17 (v5, PREPARED, NOT IN FORCE; v4 governs)
compared with: records/runs/20261025-ident-test-v4/ (tracker #29, COMPLETE)
worktree: obelisk-head-handover-a8d468; HEAD 0ddb202 at the brief, 8901a76 after the run (other sessions' commits; none
  touches a pinned file); run record committed by the head at dc4e889
outcome: COMPLETE; gate passed under G5; cache hash equal (G5 did not lapse); 0 number differences from v4 (bit for bit)
```

## Status of this run

v4 governs; v5 is not in force until Will's word. Will has asked for unattended work, so this run is evidence for his open question "count the earlier results as still holding on the bit-for-bit record, or rerun the motion test first", not a run under a version in force.

## The governing status: W-030's scope (protocol §0, quoted as §13.4 / §17.4 require)

Will, 2026-10-24, W-030, verbatim "okay agreed", to "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?". The recorded scope, quoted from §0:

> Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk').

The package's new status strings (below) paraphrase this; this quote, not the strings, is the governing status.

## What this rerun adds (the reviewer's point, review.md)

The result was predicted before the run: §13.2 and §17.2 argue by construction that no number can move, so this is a check of that argument, not a finding about the law. It does close two gaps the protocols listed. Flow §13.2 said "the driver itself was not rerun on the v5 blobs"; it now has been, in full, for both protocols. Ident §17.2 listed "the sector generating side at D seeds 20–199" as "not exercised by any check"; the ident rerun recomputes every truth job, all 200 D seeds under all three drawings, and matches v4 bit for bit. Both on this machine and interpreter (the same as v4's).

## What changed in the driver

`run_ident.py` here is the v4 run's driver with only what §17 requires (full diff: `driver.diff`):
- **Pins.** `PINS` take the v5 list (§17.1): flow.py e95d53385ea6, polar.py d218bc27c520, worlds/flow_world.py f2e499c779e5. The other six package pins and the three side pins (lik.py c94086e7cf8a, build_cache.py 9f6ead3aa121, _load.py c7c55fb3b956) are unchanged.
- **G5 in `check_gate`'s blob comparison** (§17.3). The recorded blobs are read from the gate run's `run.log` CHECK line. Each of the nine must equal the v5 pin, except that for exactly the three files in `G5_ACCEPT` the v4 blob in the table is also accepted: flow.py 694ee7f4f492, polar.py 18dc8c661cb8, worlds/flow_world.py cb0d33e1a421. Nothing else in the gate changed: the row check, the gate directory (`records/runs/20261025-flow-test-rerun/`) and the row list are as before.
- **The cache-hash stop** (§17.3). After J0's grid build, the driver logs the cache's full `git hash-object` and checks it against `CACHE_BLOB` = 5ec09901ab5199ccddd8946c2c515a40c839dfb9. On any other value it stops with "G5 lapsed", before V1(a) and before any scoring job.
- **Selftests** (§17.3). A recorded polar.py 2cfb7bebe382 gives a gate failure. So does a recorded flow.py at 000000000000 or 2cfb7bebe382, a recorded worlds/flow_world.py at another id, and a recorded regions.py at another id. Each of the three v5 ids recorded directly passes. `check_cache` stops on a file of another hash. An end-to-end run whose J0 produces a cache of another hash ends STOPPED with "G5 lapsed", writes no out/ file and starts no phase.
- **Labels.** The docstring's version label (v5, tracker #45).

`ident_report.py` is byte-identical to v4's (blob c5bb32d8bd04, logged in `run.log`). Every criterion, check, threshold, seed, grid, σ value, draw and look count, key, arm, tie rule, horizon, stop rule (S1 and its counts), worker count (5), timeout and output format is v4's. So is the wall cap: 7,043 s, which v4's driver set as 2 h less the v3 attempt's 157 s.

Before the run: `check` OK and gate OK (`pre-run/check.txt`); `selftest` SELFTEST PASS (`pre-run/selftest.txt`).

## After review: G5 bound to the v5 pins in code (review F1)

The review found that `G5_ACCEPT` kept only the v4 blob for each file, and `check_gate` accepted it whatever `PINS` said. A copied driver with re-pinned files could therefore accept the v4 record through v5, which §17.3 forbids ("Bound to v5, no chaining"). Applied at f5245e0 (`driver-F1.diff`, against the committed driver at dc4e889); rechecked by starscream in `review.md` (gate prints FAIL on a changed pin; run record unaffected):
- **The frozen v5 set.** `V5_PINS` is a frozen constant holding the nine v5 ids.
- **The G5 table.** `G5_TABLE` holds the table as §17.3 freezes it: file → (v5 pin, accepted v4 blob).
- **When G5 applies.** `g5_accepted(pins)` gives the v4 exceptions only if the pins are exactly `V5_PINS`, and only for a file whose pin is that table row's v5 pin. Otherwise G5 is off, and the gate requires every recorded blob to equal the pin. The failure message then says "G5 off: the driver's pins are not the v5 set".
- **`check` output.** `check` now prints "gate: FAIL: ..." when the gate fails. Before, it printed only the reasons. With a changed pin, the gate line now fails as well as the package line.
- **Selftests.** With the v5 pins, G5 gives exactly the three-file table. With one pin changed, G5 is off and the gate fails on the real record: worlds/flow_world.py to f2e499c779e6 (the reviewer's case), flow.py to another id, or regions.py to another id. Each of the three G5 files is named in the failure. An in-process `check` with worlds/flow_world.py re-pinned exits 1 and prints "gate: FAIL". All earlier selftests are unchanged and still pass: SELFTEST PASS (`post-review/selftest.txt`). `check`: OK and gate OK (`post-review/check.txt`). The gate on both flow records: OK, 38 rows PASS (`post-review/gate-on-v4-and-v5-flow-records.txt`).
- **The committed run record is unaffected.** The run used the driver at blob 1eb9fc602783 (logged in `run.log`, committed at dc4e889). Its PINS were exactly the v5 set, so the new code gives that run's gate the same result, as the post-review gate check shows. `out/`, `report.json`, `report.md`, `state.json.gz` and `run.log` are not touched. The driver now in the folder has blob d98d3a5ecab8. It was not used for any run and needs a recheck of the F1 change only.

## Pins, verified by git hash-object

The driver's RUN start line (`run.log` line 2) logged the v5 pins. `git hash-object` after the run (`pins-verified.txt`) gives the same ids, for both the worktree and HEAD:

| file | v5 pin | git hash-object |
|---|---|---|
| regions.py | 6fff659ebe70 | 6fff659ebe704bba39d8c3894413a87f3fdc4867 |
| flow.py | e95d53385ea6 | e95d53385ea6eb571e0125c9be2942e166bf2432 |
| polar.py | d218bc27c520 | d218bc27c52077b4583e5d2f60982eb0e2dce29e |
| window.py | 7b034de22895 | 7b034de228954e7768bf9c74eb58bffdd20256b2 |
| normalize.py | df955819509d | df955819509dd80711b00b49a77d4f6997767c16 |
| cells.py | d38ca69ad3b9 | d38ca69ad3b97061ff13a48ad431b359b4fdc794 |
| geometry.py | bfa15e79a747 | bfa15e79a74705b54721d3e7c8393cfcbe3d05da |
| worlds/flow_world.py | f2e499c779e5 | f2e499c779e52bb0fc5468ef9b4da5a608c118cf |
| worlds/reading.py | 47b0e0d817c6 | 47b0e0d817c6cfa18a2467e6608e3d886393781e |
| ident-protocol/lik.py | c94086e7cf8a | c94086e7cf8a2196a26cf44cfcc3c88862ce0fd0 |
| ident-protocol/build_cache.py | 9f6ead3aa121 | 9f6ead3aa121443dcc2a9e3576a7a5d65ae6691d |
| flow-tent-default/_load.py | c7c55fb3b956 | c7c55fb3b956792e51e3cbd7e2a3cfd1c32e5fab |

The interpreter was /usr/bin/python3 3.9.6, as in v4. `obelisk.flow` resolved to this worktree's package (`check`). Since 0ddb202 the only change under `package/` is `package/src/README.md`, which no job imports.

## Gate outcome

**Passed, under G5.** `run.log` line 1 quotes the gate rows: all 38 listed flow-protocol rows PASS, read from `records/runs/20261025-flow-test-rerun/criteria.json`. That gate evidence ran on the v4 blobs (its `run.log` CHECK line records flow.py 694ee7f4f492, polar.py 18dc8c661cb8 and worlds/flow_world.py cb0d33e1a421). Rule G5 accepts those three, and only those. Its other six recorded blobs equal the v5 pins.

The same `check_gate` also passes on this session's flow run on the v5 blobs (`records/runs/20261027-flow-test-v5/`, 77/77 PASS, no number difference from v4), which recorded the v5 pins directly (`pre-run/gate-on-v4-and-v5-flow-records.txt`). That run is not substituted for the named gate evidence. §17.3 keeps the v4 rerun as the gate evidence.

## Cache hash

`run.log`: "J0 cache git hash-object 5ec09901ab5199ccddd8946c2c515a40c839dfb9; required 5ec09901ab5199ccddd8946c2c515a40c839dfb9: equal". **G5 did not lapse.** The grid had 75,438 nodes, 42,159 needing quadrature, and took 66.8 s wall. The brief allowed reusing a cache, but the v4 run folder in this worktree has none: its `work/` was not committed. The driver also always builds the cache in J0, and that build is what the detector checks. So the cache was built, not reused. As a further check, the built `work/sector_cache.json` is byte-identical (`cmp`) to the v4 run's cache, which still sits in the `flow-test-run-f86d00` worktree (read only, hash 5ec09901ab51…). `work/` (3 MB) should not be committed, following v4's practice.

## Runtime

| | v4 run (2026-10-25) | v5 (this run, 2026-10-27) |
|---|---|---|
| start → end | 15:28:33 → 15:54:24 | 12:11:35 → 12:50:08 |
| wall | 1,550 s on the driver's clock, plus about 40 s of report writing (v4's RESULTS) | at least 2,311 s (the driver's clock, which stops before the report write); about 2,351 s from the start stamp to the last output file (`report.md`, 12:50:46); under the 7,043 s cap |
| CPU (parent + reaped children) | 2.05 core-h | 1.90 core-h |
| jobs | 1,956 DONE | 1,956 DONE, 0 FAIL, 0 INCOMPLETE |

Other sessions' jobs ran on the same machine during the run (seen in a process listing at the time; not recorded in this folder). START.txt records only the load before the start: 8.73 (v4's: 3.43). This is the likely reason for the longer wall time. Not counted in either figure: the pre-run `check` and `selftest`, and the comparison (review F4). The lower CPU is consistent with #34's faster series, but it was not measured under controlled conditions. Times are not results.

## Outcome

**COMPLETE.** V1(a) 200/200, and V1(b)–(d) pass with the same worst values as v4. F1 passes (10,800 bounds, 8,088 separated). S1 does not stop (σ 0.003: 6 errors in 14,400; σ 0.01: 275). F2 found no failures. The headline table in `report.md` is identical to v4's, digit for digit.

## Comparison with v4, bit for bit

`compare_v4.py ident` reads both records and writes nothing (output in `compare-output.txt`, exit 0).
- **Leaves.** Every JSON leaf is compared exactly: floats by `float.hex`, ints and bools by value and type, strings by value.
- **Trial ids.** In each `out/` job file, each trial is re-keyed by the parent's map to (truth, draw) before comparing. The trial ids are SHA-256 of a random per-run salt, so they always differ between runs.
- **Run metadata.** Only wall and CPU times, the longest-job walls and the salt are set aside, and their differences are still listed.

| file(s) | leaves compared | number differences | structure differences | text differences | run-metadata differences |
|---|---:|---:|---:|---:|---:|
| report.json | 26,376 (25,973 non-text) | **0** | 0 | 0 | 18: outcome wall, cpu.*, job_wall_max.* |
| state.json.gz | 31,378 (24,480 non-text) | **0** | 0 | 0 | 3,926: per-job wall and cpu, cpu totals, worker cpu, salt |
| out/*.json.gz: 1,956 of 1,956 files, same names | 21,110,661 (10,951,599 non-text) | **0** | 0 | 0 | 0 |
| report.md | line by line | | | 2 lines, both times: line 3 (wall 1550 → 2311 s, CPU 2.05 → 1.90 core-h) and line 401 (longest job wall per kind) | |

The identifiability outputs carry no status string (§17.4), and none differs. Every decision, score, truth record, check value, count, rate and interval is the same double or integer as v4's.

## Not done or not verified

- **Review.** starscream reviewed the committed record (dc4e889) in `review.md` here: pass with changes, four findings, with the bit-for-bit claim reproduced (the comparison rerun with a byte-identical output; truth and score jobs rebuilt bit for bit; the grid rebuilt to the same hash; the cache stop exercised on a real grid). §17.3 asks that the v5 driver changes be "checked against this text by the driver review before any v5 run". That was not done before this run; the review now covers it after the fact for the driver as run (blob 1eb9fc602783). The F1 change below was rechecked (review.md, second pass): pass with changes, two wording findings, applied in this file.
- `python -m pytest package/tests` was not run: nothing in `package/` was changed.
- The run record is committed at dc4e889 (by the head). The F1 driver change and the review edits are committed at f5245e0; the recheck's wording fixes follow in a later commit. The tracker is not written (the lead's).
- The working tree was not frozen during the run; other sessions committed to the branch. The pins were checked at the start (driver) and after (`pins-verified.txt`).

## Reproduce

```bash
cd <worktree>
/usr/bin/python3 records/runs/20261027-ident-test-v5/run_ident.py check
/usr/bin/python3 records/runs/20261027-ident-test-v5/run_ident.py selftest
# out/ must be empty or absent:
nohup caffeinate -i /usr/bin/python3 records/runs/20261027-ident-test-v5/run_ident.py run > run-stdout.txt 2>&1 &
/usr/bin/python3 records/runs/20261027-ident-test-v5/compare_v4.py ident
```

Files: `brief.md` (the lead's brief verbatim), `START.txt`, `run.log`, `run-stdout.txt`, `state.json.gz`, `out/` (1,956 job files), `report.json`, `report.md`, `driver.diff` (the driver as run, and ident_report.py, against v4; the latter empty), `driver-F1.diff` (the post-review change against the committed driver), `review.md` (starscream), `pre-run/`, `post-review/`, `pins-verified.txt`, `compare_v4.py`, `compare-output.txt`, `work/sector_cache.json` (not for commit).
