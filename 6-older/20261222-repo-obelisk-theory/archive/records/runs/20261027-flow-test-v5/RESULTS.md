# Results: the flow (motion) test on the v5 blobs, compared bit for bit with the v4 rerun (tracker #45)

```text
owner: ratchet (subagent of the "Obelisk head" session)          tracker: #45
reviewer: starscream (review.md in records/runs/20261027-ident-test-v5/, pass with changes, 4 findings; F1–F4 applied at f5245e0)
protocol: records/runs/20261024-flow-protocol/PROTOCOL.md §13 (v5, PREPARED, NOT IN FORCE; v4 governs)
compared with: records/runs/20261025-flow-test-rerun/ (the v4 rerun, tracker #28, overall "yes")
worktree: obelisk-head-handover-a8d468; HEAD 0ddb202 at the brief, 8289f61 at the run's end (other sessions' commits during
  the run; none touches a pinned file, see "Pins"); run record committed by the head at dc4e889
outcome: overall "yes", 77 of 77 criteria PASS; 0 number differences from v4 (bit for bit); text differences only in the
  two status strings §13.4 names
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

`run_protocol.py` here is the v4 rerun's driver with only what §13 requires (full diff: `driver.diff`):
- `PINS`: flow.py e95d53385ea6, polar.py d218bc27c520, worlds/flow_world.py f2e499c779e5 (§13.1); the other six unchanged.
- The docstring's version label (v5, tracker #45) and the pins comment.

Every criterion, seed, start, grid, setting, cap, timeout, queue order, stop rule and output format is the v4 driver's. The run used `--c10-clause iiprime`, as the v4 rerun did on Will's word of 2026-10-25 quoted in that run's brief ("Yes, score the tucked-cell check by the new wording: on every step, the cell moves if and only if it is uncovered."); v5 changes no criterion.

One output string is kept as the v4 driver writes it and now reads oddly: the §12.1 carry check (C0, C11-tent, C11-sector recomputed and compared with v3's JSON) prints "carried, bit-identical on v4". In this run those jobs ran on the v5 blobs and matched v3's `result`, `ok` and `error` fields; the words "on v4" are the v4 driver's fixed text, kept so the output format is unchanged.

Before the run: `check` OK; `selftest` SELFTEST PASS (`pre-run/check.txt`, `pre-run/selftest.txt`; scratch dirs under the session scratchpad).

## Pins, verified by git hash-object

The driver's CHECK line at start (`run.log` line 2) and `git hash-object` after the run (`pins-verified.txt`) agree:

| file | v5 pin | git hash-object (worktree = HEAD) |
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

Interpreter /usr/bin/python3 3.9.6 (/Library/Developer/CommandLineTools/usr/bin/python3), as v4. Other sessions committed to this worktree's branch while the run went (30 commits, 0ddb202 → 8289f61, and more afterwards); the only file under `package/` changed since 0ddb202 is `package/src/README.md`, which no job imports (`git diff --name-only 0ddb202 HEAD -- package`). No pinned file changed.

## Runtime

| | v4 rerun (2026-10-25) | v5 (this run, 2026-10-27) |
|---|---|---|
| start → end | 12:46:10 → 13:23:19 | 11:24:31 → 12:10:49 |
| wall | 2,229 s | 2,778 s (46.3 min) |
| CPU (jobs) | 10,658 s (2.96 core-h) | 12,122 s (3.37 core-h) |
| jobs | 151 DONE | 151 DONE; no TIMEOUT, SKIP, CAP or FAIL line |
| caps | 20 core-h, 8 h wall | same; not reached |

Other sessions' jobs ran on the same machine during the run (seen in a process listing at the time; not recorded in this folder). START.txt records only the load before the start: 2.95 (v4's: 2.76). This is the likely reason for the longer wall and CPU times; times are not results. The wall time runs from the start stamp until `criteria.json` is written, in the same second as "RUN end" (review F4).

## Outcome

Overall answer (§5.6): **yes**. **77 of 77 criteria PASS** (`criteria.json`, `criteria.md`). C10 scored on its first clause and (ii′). No job exhausted its step bound (`recorded/bound_exhausted_jobs` empty). Carry check: C0, C11-tent and C11-sector equal to v3's JSON.

## Comparison with v4, bit for bit

`compare_v4.py flow` (reads only; output `compare-output.txt`, exit 0). Every JSON leaf is compared exactly: floats by `float.hex`, ints and bools by value and type, strings by value. Only start/end stamps and wall/CPU times are set aside as run metadata, and their differences are still listed.

| file(s) | leaves compared | number differences | structure differences | text differences | run-metadata differences |
|---|---:|---:|---:|---:|---:|
| criteria.json | 5,091 (4,350 non-text) | **0** | 0 | 24: `law_status` | 0 |
| jobs.json | 1,216 | **0** | 0 | 0 | 607: start, end, wall, cpu of each job; cpu_done |
| out/*.json, 151 of 151 files, same names | 315,578 (287,280 non-text) | **0** | 0 | 1,488: `law_status` (768 leaves in 48 files), `activation_in_law` (720 leaves in 24 files) | 453: started, wall_self, cpu_self of each job |
| criteria.md | line by line | | | **0 differing lines** | |

The text differences are exactly the status strings §13.4 names:
- `law_status`. v4: "a declared synthetic law under test (not ruled by Will; not a truth about systems)". v5: "a declared synthetic law for test worlds only (Will, W-030, 2026-10-24); not a claim about real systems; the speed law and whether activation enters are unmade choices; activation off by default". It appears 24 times in `criteria.json`, all under `recorded/worlds/<drawing>/per_world[]/law_status` and none in a `criteria` row, and in 48 job files (the `world-*` and `read-*` jobs). Both counts match §13.4.
- `activation_in_law` (flow.py's `ACTIVATION_STATUS["ignored"]`, one of the three constants §13.1 lists; §13.4 names `activation_in_law` as one of the places the strings reach). v4: "activation carried, not used by the law (default; how activation enters motion is unspecified)". v5: "activation carried, not used by the law (the default: off unless Will says otherwise, per W-030's scope as recorded, not Will's words; whether and how activation enters motion is an unmade choice)". It appears in 24 job files (`read-*`).

No other string differs, the interpreter strings included. No criterion reads either status string.

A first run of `compare_v4.py` had a wrong path pattern for the per-job time fields, so it listed `cpu_self` and `wall_self` as number differences. Its output is kept as `compare-output-first-attempt-metadata-pattern-bug.txt`. The pattern was fixed (`\.json/(started|wall_self|cpu_self)$`) and the comparison rerun. The fix only moves those three per-job fields into the run-metadata list. They are still printed there, and no other leaf changed class.

## The gate under G5, read on this run as well

The identifiability driver's `check_gate` (v5, with G5) passes both on the v4 rerun, which is the protocol's named gate evidence (it recorded the v4 blobs, accepted under G5), and on this run, which recorded the v5 pins directly. 38 rows, all PASS (`../20261027-ident-test-v5/pre-run/gate-on-v4-and-v5-flow-records.txt`). Under §17.3 the gate evidence stays the v4 rerun; this run is not substituted for it.

## Not done or not verified

- **Review.** starscream reviewed the committed record (dc4e889) in `records/runs/20261027-ident-test-v5/review.md`: pass with changes, four findings, with the bit-for-bit claim reproduced (both comparisons rerun, byte-identical outputs; three flow jobs rebuilt bit for bit). §13.3 asks that a v5 run's driver change be "checked against this text before the run, as §2.6 says". That check was not done before this run; the review now covers it after the fact for this driver (blob d08bba882e8c). The flow driver is unchanged by the findings. F2–F4 are applied to this file at f5245e0.
- `python -m pytest package/tests` was not run: nothing in `package/` was changed.
- The run record is committed at dc4e889 (by the head). The review edits to this file are committed at f5245e0. The tracker is not written (the lead's).
- The run started from a working tree that the head was committing to; the pins were checked at start and after, but the tree was not frozen in between.

## Reproduce

```bash
cd <worktree>
/usr/bin/python3 records/runs/20261027-flow-test-v5/run_protocol.py check
/usr/bin/python3 records/runs/20261027-flow-test-v5/run_protocol.py selftest
# out/ must be empty or absent:
nohup caffeinate -i /usr/bin/python3 records/runs/20261027-flow-test-v5/run_protocol.py run --c10-clause iiprime > run-stdout.txt 2>&1 &
/usr/bin/python3 records/runs/20261027-flow-test-v5/compare_v4.py flow
```

Files: `brief.md` (the lead's brief verbatim), `START.txt`, `run.log`, `run-stdout.txt`, `jobs.json`, `out/` (151 job JSONs), `logs/`, `criteria.json`, `criteria.md`, `driver.diff`, `pre-run/`, `pins-verified.txt`, `compare_v4.py`, `compare-output.txt`, `compare-output-first-attempt-metadata-pattern-bug.txt`.
