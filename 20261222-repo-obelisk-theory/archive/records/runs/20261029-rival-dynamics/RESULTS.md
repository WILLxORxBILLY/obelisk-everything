# Rival-dynamics loop: results (tracker #99; protocol tracker #98)

```text
tracker:   #99 (build and run; owner ratchet, reviewer starscream). Protocol: PROTOCOL.md v3, tracker #98.
base:      head branch claude/obelisk-head-2-a53011 at 74dc8d6 (PROTOCOL v3 in force for the build).
status:    BUILD DONE, NOT RUN. The protocol's run has not been started. It is in force only after
           starscream checks and pins the driver and modules (§12 "Driver review") and the head says so.
           Nothing here is committed: the head commits.
  [status correction 2026-10-29, tracker #104: the run was done on 2026-10-29 (04:15:57 to 05:35:25, outcome INCOMPLETE by the frozen definition), outputs committed at 93d472e; it is reported in "## Run" below; review.md holds the review of the run.]
```

## Build

### What was built

All of it is pure Python on the standard library. No pinned package file was changed, and nothing else in `package/` was touched (`worlds/__init__.py` is unchanged).

| file | what | blob (git) | sha256 |
|---|---|---|---|
| `package/src/obelisk/worlds/rivals.py` | §12 module: `rival_start`, `interacting`, `interacting_keys`, `hk_world`, `null_world`, `reversed_world` (plus `reversed_run`, `reversed_velocity`), `ours_world`, `shuffle_order`, `blur`, `project_for_reading`, the §3–§5 constants, `STATUS` | `75492ae640a5` | `fd37c98579fb729ae90b7dd85f2398a320a6e39e3c8b86ab730f1263d5415060` |
| `package/src/obelisk/worlds/rival_scoring.py` | §12 module: `record_gaps`, `still_windows`, `observables_motion`, `observables_reading`, `excess`, `offset`, `bootstrap_interval`, `n_guide`, `indicator_power`, `verdict`, `aggregate` (headline strings of §8.2 verbatim), `scorer_fault`; also `score_cell`, `score_offset`, the F1–F4/F6 checks and the T1–T12 tables (K4) | `9983a28fa4e8` | `e0635d468c105a033bef0c9314e06c1574fbcd501b0f80632c4ab6bd1cc37ef7` |
| `package/tests/test_rivals.py` | 26 tests | `bec942ec9b2a` | `674e64be264a32eb892fcf3a2be900283d06200df160fe740899184d687fff77` |
| `package/tests/test_rival_scoring.py` | 28 tests | `2240c0b65466` | `bd9b81f5d6a02723116fdbe8202a799caac51184dfa03c2981fcf2f83c02489e` |
| `records/runs/20261029-rival-dynamics/run_rivals.py` | driver: `check`, `pins`, `selftest`, `pilot`, `run`, `run --dry`, `report` | `d1eb26293491` | `818193314b583c046fa9fc7376d4e06193653db51deba8510f4a18ac023bc61d` |
| `records/runs/20261029-rival-dynamics/rivals_report.py` | J7: deterministic scoring from `out/` and `state.json.gz` into `report.json` and `report.md` | `30e9d3e23fa9` | `ab6e6b5cdd89bc8b1e437833b15dbfb5dbbdbca023b7704191c2e3be27992117` |

How the driver implements §10:

- Each job is a forked process with `RLIMIT_CPU` set to the job's CPU limit (§10.3). A job killed by SIGXCPU is INCOMPLETE and is never rerun.
- Six jobs run at once.
- Caps run from the start of P: no job starts after 150 min, running jobs are killed at 165 min, and J7 ends by 180 min (v3.2 §18.6; v3 had 100, 110 and 120 min).
- The fixed order is P → ladder → J0 (a barrier) → J1, J2, J6, J3, J4, J5 → J7.
- A FAIL of any F-check, V0, V2, N1, N2, K3, K4, C1, rule 0 or the module-scope check stops the run.
- When a stratum has dropped starts, every cell is scored twice more with the dropped units imputed both ways (§10.3).
- The whole-scope module listing (§3.5) runs at the end of J0 and after the last job.

`run` and `pilot` refuse to start unless `pins.txt` has a `REVIEWED` line, an `IN-FORCE` line and a matching `NEW` pin for each of the four new files. In real mode the driver also refuses to overwrite an existing `state.json.gz` or `report.json`.

`pins.txt` has not been written. `run_rivals.py pins` wrote a candidate, `build/pins-candidate.txt`. It holds the `NEW` blobs above and the interacting-start lists for every D3 stratum, computed from the keys alone. Starscream copies or corrects it into `pins.txt`.

### Tests (run on this worktree, 2026-10-29)

- **Full suite**, with the brief's command `PYTHONPATH=$PWD/package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider --ignore=package/tests/repository` (Python 3.14.8): **1 failed, 235 passed, 2 skipped, 38 subtests passed**. The failure is the known one, `test_installed.py::InstalledWindowTests::test_console_example_writes_a_synthetic_reading`. Log: `build/pytest-full-final.txt`.
  - Before the build the same command gave 1 failed, 181 passed, 2 skipped (my run at 02:41).
  - The run before the dry-run fixes is kept in `build/pytest-full.txt` (1 failed, 234 passed).
- **The 54 new tests under the run interpreter** `/usr/bin/python3` 3.9.6 (via `_load.py`): OK. Log: `build/unittest-py39.txt`.
- **Driver `selftest`: PASS. `check`: PASS.** Log: `build/driver-selftest-and-check.txt`. The selftest covers:
  - a tampered pin is caught, and a wrong `NEW` pin is caught;
  - a CPU-hog job is killed at its 1 s CPU limit and marked INCOMPLETE;
  - the start and kill caps (scaled down) are enforced;
  - an F-check FAIL stops the run and starts nothing more;
  - K4 (T1–T12) and K3 pass;
  - `v1_evaluate` scores only the pairs that were run;
  - the ladder formula reproduces §10.4's expected 76.0 → 72.6 (L1) → 69.6 (L2) from §10.2's block figures.

The §12 test list is covered:

- F3's chatter band, on a constructed chatter sequence and on a constructed genuine rise, plus the reversed mirror and the bounded-confidence pair;
- the F5 cases;
- §3.3 consequences 1–3;
- the reversed law raises a lone cell's gap and makes it climb, under all three drawings;
- null reflection and the null key stream;
- every key stream: start, null, shuffle, blur (including `|mlook|X`) and boot;
- the interacting-start counts of §4.2, all 14 reproduced exactly (for example ε 0.3, n 2: keys up to 298 for 60 starts);
- T1–T12, K3, and N1 on a constructed same-index fault (E = −F < 0, caught by rule 0);
- E = (p_X − p_Y)², exact on an enumerated binary case and on a three-valued case;
- `ours_world` equals `generate_flow_world` bit for bit (V0's comparison) on a disjoint-wedge pair.

### Dry run (wiring evidence; not a result)

`run_rivals.py run --dry` started 03:04:14 and ended at 33.0 min wall. It used 4,341 job CPU-seconds, with load 2.3–3.9 on the shared machine.

- **Keys:** every key used the prefix `dry98` (starts, blur, shuffle, boot, pilot, V1's P3, V2), so no start of §4 and no frozen V1 or V2 key was touched.
- **Counts:** ours 2 starts, reversed 1, and per R dynamic n2 4, n3 2+2, n5 1+1, n6 1+1. Every stratum is under 10 clusters, so every verdict is capped.
- **V1:** only the keyed pairs ran, dry P3 under D1 and dry P4 = P3 under D2. The frozen pairs P1 and P2 were not run.
- **Location:** everything is in **`dry-run-scratch/`** (`run.log`, `state.json.gz`, `out/`, `pilot/`, `report.json`, `report.md`). Nothing was written to the run folder's `out/`, `pins.txt`, `state.json.gz` or `report.*`.
- **Code version:** the dry run used the build before the three fixes below (`run_rivals.py` 17150330d749, `rivals_report.py` 6ebcd065629d, `rival_scoring.py` 53e893c95c83; `rivals.py` is unchanged).

The run went through every phase and stopped at C1:

1. **P.** 18 pilot jobs ran, then the ladder decision.
2. **J0.**
   - F5, K3 and K4 passed; V0 passed (ours_world equals generate_flow_world under all three drawings).
   - V2 passed: largest tent/sweep quadrature difference 3.1e-5; sign check on 10 dry windows.
   - Module scope passed.
3. **Queue.**
   - J1 6/6, J2 24/24, J3 3/3, J4 6/6 and J5 6/6 jobs were DONE.
   - J6 ran: N1 gave E = 0 exactly in every cell. N2's share of intervals with the upper end below 0 was 0.056 (motion) and 0.033 (reading); the share with the lower end above 0 was 0.093 and 0.022. No cell was DIFFER.
   - In every stored job, F1, F2, F3, F4, F6 and F7 had 0 failures. F3 counted 2 contact-chatter rises under D1, F1 used its chatter exception twice, `bound_exhausted` was 0, and no job hit the step limit (F9).
   - C1 ours: share 0.3, which equals the key share (9 of 30).
   - **C1 reversed: share 0.8, outside [0.25, 0.75]. The run STOPPED, as the frozen rule says it must.** With one dry reversed start, the share is that start's permutation (4 ascents in 5). The measured share equalled the key share exactly in both dynamics, as §2.3 says.
4. **J7.** It ran on the stopped state and withheld every verdict.

Three bugs were found and fixed after the dry run. They are why the blobs above differ from the dry run's.

1. **`v1_evaluate` counted pairs that were not run as "missing".** In the dry run this stripped every motion observable. It now scores only the pairs run, and the selftest covers it.
2. **`aggregate` reported "Convention at this precision" when every cell was capped.** That is vacuous: rules 2–5 had nothing to apply to. It now reports `HEADLINE_NONE`, "No verdict-bearing, uncapped cell at this precision (no headline)", and there is a test for it.
3. **The report headlined a C1 stop as "STOPPED (scorer fault)".** It now names the actual stop. The dry run's `report.json` and `report.md` were remade with the fixed `rivals_report.py`, without simulation (`run_rivals.py report dry-run-scratch`). The original files are overwritten; their headline was the wrong "STOPPED (scorer fault)" in all four slots.

To exercise the verdict path of J7, I made `dry-run-scratch-rescore/`, a labelled exercise:

- It is a copy of the dry run's `out/` with V1 re-evaluated by the fixed function and the C1 stop lifted. `state.json.gz` carries a `rescore_note` saying so.
- Re-scoring took 1.8 s and produced 2,604 cells, 1,200 of them primary. All primary cells are INCONCLUSIVE or SMALL, because every cell is capped.
- All four headlines are `HEADLINE_NONE`, with the capped cells reported beside them.
- Log: `dry-run-scratch-rescore/rescore-stdout.txt`.
- *Status correction (2026-10-29, tracker #104):* that log is now `dry-run-scratch-rescore/rescore-stdout-v3-build.txt` (renamed when the v3.1 re-scoring was kept beside it).

I quote no between-drawing number from the dry worlds. There are a handful of starts, and they are wiring only.

### Findings for the head (from the dry run and the keys; each needs a decision before the run)

1. **The reversed law is much costlier than §10.2 assumes, and V1's P4 reference may not fit J0's CPU limit.**
   - At step 0.02, reversed jobs took tent 70–120 CPU-s, sweep 241–371 and sector 4–18. §10.2 assumes an average of about 84 s per job.
   - At the 0.0025 reference, dry P4 under the tent took 772 CPU-s, and **under the sweep it was killed at the 1,200 CPU-s J0 limit**.
   - The cause: cells climb to the ceiling, where the gap's pull is large, so steps are short.
   - If the real P4 does the same, P4's observables cannot be validated.
2. **V1's pass rule spans both dynamics.** Read literally, "an observable passes if it does so on every pair and drawing where it is defined" means one D2-only miss strips M1, M2, M4 and M5 from **ours** too.
   - In the dry run, M3 was the only verdict-bearing observable left. The causes were the P4 sweep kill and **M7 failing on dry P4 under the tent**: one cell reached the ceiling at record 5 at step 0.02, but never at 0.0025.
   - I implemented the literal reading. The head should say whether the pass is per observable (literal) or per observable and dynamic.
3. **The ladder rests on the pilot's few starts, and J0's cost is unmeasured.**
   - Each of the dry pilot's three ours worlds cost 0.1 CPU-s: both cells landed at once. J1's ours jobs cost 10–14 s (sector), 183–213 s (tent) and 205–325 s (sweep), against §10.2's figure of about 170 s for tent and sweep.
   - The dry projection was therefore 46.4 min with no step applied. That is unrepresentative.
   - BUILD READING: J0, J6 and J7 enter the formula at §10.2's frozen 55, 5 and 25 CPU-min. Finding 1 suggests J0 is larger.
   - The real pilot uses two ours starts on `rival98-pilot` keys.
4. **C1 is decided by the keys.** The measured share equals the key-fixed share whenever every window moves and is resolved, so C1's stop band tests the keys, not the reader.
   - For the real plan (keys only, as the selftest computes): ours 62/120 = 0.517 (0.488 at L4's 16 starts); reversed 22/50 = 0.44.
   - Both are inside the band, so C1 will not stop the real run unless windows go still.
5. **A protocol text slip, not a decision.** §2.9 says "40 of 60 with n = 3" among "the first 60 F1 starts". The 40 is pooled over F1 and F2 (30 + 30). F1 alone gives 34 of 60. Starscream's v1 table (40/60, 8/24, 0/8; 1/60) reproduces exactly when pooled.

### Build readings (choices the protocol leaves open, each stated where it is made; for the reviewer and the head to pin or reject)

Numerical, affecting frozen quantities (the head's word asked):

- **M5's r̄.** It is the mean of the two cells' axis distances in the look; a comparison of two looks uses the mean of their r̄; V1's τ_M5 uses the reference's r̄. The other reading is the axis distance of the pair's mean place.
- **M1 and M2.** A cell's displacement is the Euclidean distance in (x, y, h). At σ > 0 an exact tie goes to c1.
- **V2's unspecified configurations.**
  - Blur key: `rival98-V2-blur|{fam}|{n}|{j}`.
  - Near-apex pair j: c1 at h 0.999, azimuth 0°; c2 at h 0.98, azimuth 10 + 10j°; both at departure 0.05 + 0.1125j.
  - Ceiling configuration j: azimuths 0, 10(j+1), 20(j+1)°; departures 0.05+0.1j, 0.15+0.1j, 0.3+0.05j.
  - The 200 sign windows: two σ = 0.01 blurs of the start from `rival98-V2|sign|{j}` (F1, n 3). At least 199 of 200 must be equal per drawing.
- **R3's pairing order** in strata that pool families: F1 keys in order, then F2 keys. At n = 6 (5 + 5) one pair crosses families.
- **The ladder's J0, J6 and J7 terms** (finding 3). Cost kinds are per (dynamic, drawing) for M and per (dynamic, n) for R.
- **V1 pass pooling** (finding 2). A V1 job that is incomplete or hit the step limit counts as missing, so the observable is not validated.
- **C1's stop** applies to D1 and to D2 separately, at σ = 0, on moving and resolved shuffled windows.

Software and report:

- **Shuffle redraw:** a fresh [0..5] is shuffled again from the same generator.
- **Bootstrap:** C draws of `rng.randrange(C)` per resample, with clusters in first-appearance order. μ's interval uses the same key string as the cell's E, so the resample is the same.
- **Variance:** N_guide's V and V_μ are sample variances (n − 1).
- **Rule 1's cluster count** counts only clusters with at least one unit.
- **Imputed units per dropped world:** R1 5, R2 10, R4 4; an R3 pair and an M start 1 each; M7 2.
- **The unresolved rule** at σ = 0 makes all of a stratum's reading cells INCOMPLETE, R3 included. No imputation is applied to the many-look verdict.
- **The rule 0 denominator** is every primary cell of the family at that σ.
- **N2's shares** are taken over σ > 0 cells.
- **F6** uses S4's scale, the reading drawing's record-0 gap. The sign does not depend on the scale.
- **S1 units** are windows where none of the three drawing worlds is still (or, at σ = 0, unresolved).
- **S5's bootstrap key** is `rival98-boot|S5|{stratum}|{X}|{σ!r}`.
- **S8's thresholds:** height 2√2σ, departure 4σ, distance 4σ; τ = 0.05 × s.d. at σ = 0.01.
- **K3's construction:** 12 synthetic still pair worlds on `rival98-K3` keys.
- **The nulls' data** are computed inside each D4 n = 2, 3 job. J6 is the parent's scoring of them once J2 is complete. The μ draws are computed inside each M job, as §10.3 says ("all of a world's σ values and draws are computed inside its job").
- **Queue order within an R block:** by position in the stratum list, then n, family, and the dynamic order D3a, D3b, D4.
- **A job that raises** is a software fault, and the run is STOPPED.
- **A family with no uncapped verdict-bearing cell** gets `HEADLINE_NONE`.
- **The sector grid** (`20261027-ident-test-v5/work/sector_cache.json`) is not used. PROTOCOL v3 runs `obelisk.flow` unmodified, and nothing in §3 or §12 calls for the grid.

### What is unverified

- **The protocol's run:** not started. P, J0 on the frozen pairs P1–P4 and the frozen V2 keys, and J1–J7 on `rival98` keys have not run.
- **V1 on P1 and P2:** never run by me; only starscream's earlier figures exist.
- **Timing:** the real-run budget is unmeasured. The dry run's timing comes from a handful of starts on a shared machine.
- **J7 at full scale:** run only on dry-sized data (1.8 s). With full counts it does about 2,500 or more bootstrapped cells, estimated at a few minutes.
- **The imputation path** with real dropped starts was exercised only by a unit test.
- **The cap path** was exercised only by the scaled-down selftest.
- **The S-reports** (S1–S9) are computed but not checked against an independent implementation.
- **The §11 plain sentences** in `report.json` are drafts filled from the protocol's templates. RESULTS after the run writes the final ones.

### How the reviewer can pin it

1. `cd records/runs/20261029-rival-dynamics && /usr/bin/python3 run_rivals.py check`. This checks the §3.5 package pins, the loader, the interpreter and the module scope, and lists the `NEW` blobs.
2. `/usr/bin/python3 run_rivals.py selftest`. It writes nothing to the run folder.
3. `/usr/bin/python3 run_rivals.py pins`, then compare `build/pins-candidate.txt`, its `NEW` blobs and its interacting lists, with the table above. Copy it to `pins.txt`, correcting it if needed, and add `REVIEWED <who> <date> <text>`. The head adds `IN-FORCE <text>`.
4. The tests: `PYTHONPATH=$PWD/package/src ~/.venvs/obelisk/bin/python -m pytest package/tests/test_rivals.py package/tests/test_rival_scoring.py -q -p no:cacheprovider`, and the full suite as above.
5. Optional, about 30 min of wall time: `/usr/bin/python3 run_rivals.py run --dry`. It rebuilds `dry-run-scratch/` and reproduces the wiring evidence on `dry98` keys. Expect the same C1 stop.
6. The run itself, only after both lines are in `pins.txt`: `/usr/bin/python3 run_rivals.py run`. It appends `LADDER` after P and `V1-BEARING` after J0 to `pins.txt`.

### v3.1 and v3.2 patch (tracker #99; the head's rulings, PROTOCOL.md §18, commits 8d2ca59 and b951214)

The build above was committed at e4bb694. This patch implements §18's rulings 1–3. Rulings 4 (the build readings stand) and 5 (the §2.9 erratum) need no code. As before, nothing was run except the tests, `check`, `selftest`, `pins` and a re-scoring of the labelled dry copy; there was no simulation, and neither the real pilot nor the 30-minute dry run was rerun. `pins.txt` was not written, and nothing is committed.

**What changed** (the two package modules and both test files are unchanged: `rivals.py` 75492ae640a5, `rival_scoring.py` 9983a28fa4e8):

| file | blob (git) | sha256 | change |
|---|---|---|---|
| `records/runs/20261029-rival-dynamics/run_rivals.py` | `ae9b22eb162f` | `c78376759a56cd94a34426d8007a3f4f3568cf2c7b1971c95ebc997297f36720` | §18.1, §18.2, §18.3 |
| `records/runs/20261029-rival-dynamics/rivals_report.py` | `2e0c134d8cc2` | `c703253b87283baf737121e5d6b3ae7ac12fc9b6c50f8a13a087c52ab3a856b6` | §18.1 |
| `records/runs/20261029-rival-dynamics/build/pins-candidate.txt` | regenerated | — | new `NEW` blobs for the two files above; interacting lists unchanged |

1. **V1 per observable and per dynamic (§18.1).**
   - `v1_evaluate` now returns `by_dynamic`: `D1` comes from P1–P3 at 0.005 and `D2` from P4 at 0.02, each with its `bearing` and `not_validated` lists.
   - A V1 job that is incomplete or hit the step limit counts as missing for its own dynamic only.
   - At the end of J0 the driver appends two lines to `pins.txt`, `V1-BEARING D1 … NOT-VALIDATED …` and `V1-BEARING D2 …`.
   - `rivals_report.py` sets an M cell's verdict-bearing status from its own dynamic's list.
   - Reading note: ruling 2's words "under that drawing" are implemented through ruling 1's rule that an observable must pass "under every drawing". So a P4 reference killed under one drawing removes the D2 observables it would validate from D2's list as a whole, not from one drawing pair's cells.
2. **The P4 reference limit (§18.2).** The three `J0-V1-P4-{X}-ref` jobs get 2,400 CPU-s; every other J0 job keeps 1,200. A killed job is INCOMPLETE and never stops the run (it never did; only F/V0/V2/N/K/C1/rule 0/scope FAILs stop).
3. **The ladder (§18.3).**
   - J0 enters the formula at 120 CPU-min; J6 and J7 stay at 5 and 25.
   - Each cost kind uses the larger of the pilot mean and §10.2's per-job figure: ours 116.7 s (140/72 min), reversed 84 s (42/30), R at n = 2 and 3 5.33 s (32/360), n = 5 25.8 s (31/72), n = 6 36 s (18/30).
   - A kind the pilot did not measure still means the run does not start.
   - `ladder_decision` records the floored means and the block terms it used.

**Tests (2026-10-29, this worktree).**

- New test files: 54 passed under `~/.venvs/obelisk/bin/python` (3.14.8), and 54 OK under `/usr/bin/python3` 3.9.6. Log: `build/v3.1-new-tests.txt`.
- Full suite, with the brief's command: **1 failed (the known `test_installed.py` failure), 235 passed, 2 skipped, 38 subtests passed**. Log: `build/v3.1-pytest-full.txt`.
- **`selftest` PASS; `check` PASS** (the package pins, loader, interpreter and module scope; the four `NEW` files are unpinned as expected). Log: `build/v3.1-driver-selftest-and-check.txt`.
- New selftest cases:
  - a killed P4 reference strips D2's list and leaves D1's whole;
  - P3 alone gives D1 the list M1–M5 and D2 nothing;
  - the floors raise a low pilot mean and keep a high one;
  - the ladder check now expects the v3.1 numbers below.
- The 30-minute dry run was not rerun. The changed paths are covered as follows:
  - the V1 split and the floors by the selftest;
  - the P4 job limit by inspection, using the same `Job` path as every other limit;
  - the report's per-dynamic status by re-scoring `dry-run-scratch-rescore/`. That re-scoring ran in 1.8 s with no simulation; `rescore-stdout-v3.1.txt` is its log, and the v3 build's files are kept beside it as `*-v3-build.*`.

  The re-scoring gives:
  - D1 bears M1–M5 on dry P3.
  - D2 bears nothing on dry P4 (under v3 its sweep reference was killed at 1,200 CPU-s, and its tent M7 failed).
  - The report marks ours/n2 cells verdict-bearing and reversed/n2 cells not.
  - All four headlines remain "no headline", because every dry stratum is under 10 clusters.

**Recomputed ladder expectation (§10.4 as amended by §18.3).**

Fed §10.2's own block figures as pilot means, the formula projects:

| step | none | L1 | L2 | L3 | L4 | L5 | L6 |
|---|---|---|---|---|---|---|---|
| projected wall (min) | 88.3 | 84.9 | 82.0 | 80.5 | 71.6 | 70.1 | 62.1 |

**All six steps apply.** The run would start with ours at 16 starts, **no reversed law** (the D2 motion stratum and the three reversed-records strata are dropped), R n = 2 at 30, n = 3 at 15 + 15, n = 5 at 6 + 6, and no n = 6. The selftest checks exactly these numbers.

The protocol's earlier expectation (L1 and L2 only, about 69.6 min) no longer holds.

Two sensitivity checks, not frozen, from the dry run's costs:

- With the dry pilot's means, floored: 94.7 → 62.8 min after L6. The run starts with the same counts.
- With ours at the dry J1 job costs (tent about 198 CPU-s, sweep about 265, sector 12, floored to 116.7) and the dry pilot's other means: 112.1 → **74.4 min after L6**. Over 70, so **the run would not start** and the protocol returns to the head (§10.4, §18.3).

So whether the run starts depends on what the real pilot's two ours starts cost.

**v3.2 (§18 ruling 6, commit b951214; tracker #99).**

The budget is three hours of wall. Caps from the start of P are now 150 min (no new job), 165 min (kill) and 180 min (J7 ends); the ladder threshold is 105 min. The selftest's ladder expectation changed with them; its cap check is scaled down and encodes no constant. Nothing else changed, so `VERSION` still reads "v3.1". `run_rivals.py` is now blob `766a9b1525fd`, sha256 `ce32549080169a6452e6b54078d9d811cc31171d25907379bbaa4dce4702eba3`. `selftest` and `check` both PASS (log: `build/v3.2-driver-selftest-and-check.txt`), and `build/pins-candidate.txt` was regenerated. Nothing was run or committed.

New ladder expectation:

| pilot means | projection before any cut | steps that apply | result |
|---|---|---|---|
| §10.2's figures | 88.3 min | none | full counts |
| dry pilot (floored) | 94.7 min | none | full counts |
| ours at the dry J1 job costs (tent about 198 CPU-s, sweep about 265, sector 12 floored to 116.7) | 112.1 min | L1 108.7, L2 105.7, L3 103.5 | ours 24, reversed 10, R n2 60, n3 15 + 15, n5 6 + 6, no n6; starts |

The last row differs from §18.6's "about 96 minutes ... so none". The real pilot decides.


### Driver-review fixes (tracker #99; starscream at e2440b0, review.md "Driver review (#99, §12)"; PROTOCOL §18.7)

**Build only.** Nothing was simulated, and neither the real pilot, the run nor the dry run was rerun. `pins.txt` was not written, and nothing is committed. `rivals.py` and `test_rivals.py` are unchanged.

**B1 (blocking).** This replaces the rejected build reading "rule 1's cluster count counts only clusters with at least one unit" in its headline use.

- **`score_cell`** takes `planned_clusters`, the stratum's clusters in the plan after the ladder. It sets `capped` from that number, never from the survivors. The verdict-level cap of rules 2 and 3 stays on the survivors.
- **`aggregate`'s `_capped`** never sets aside an INCOMPLETE cell, so a cell that lost starts, coverage or resolution always counts toward "Not settled".
- **`rivals_report.py`** passes the planned counts: `len(worlds)` in the plan for R1, R2 and R4, `// 2` for R3, and the frozen starts for M. In this run the only cells capped by design are R3 at reversed-records/X and at n = 6.
- **K4's T4** now goes through the real counting path. null/n6 (10 planned worlds) loses one start, and its R1, R2 and R4 cells at σ 0.1 and 0.01 are scored by `score_cell` from the 9 survivors, with the lost world imputed both ways. The table requires "Not settled" and every scored cell INCOMPLETE. The rejected survivor rule, swapped back in, makes T4 fail with "Convention at this precision", so the table now separates the two rules.
- **New tests in `test_rival_scoring.py`**, all through `score_cell` and `aggregate`:
  - (i) a 10-start stratum with one start dropped: "Not settled";
  - (ii) a stratum with nothing finished: "Not settled";
  - a cell capped by design (R3, 5 planned pairs) still stays aside.

**m1–m5.**

- **m1.** `VERSION`, the docstrings, the caps text (150/165/180), the NOT STARTED message (now the 105-minute threshold), the report title, the pins-candidate header and RESULTS' §10 line now say v3.2.
- **m2.** A NEW pin must be exactly 12 hex characters. The selftest checks that a 1-character pin is refused and correct 12-character pins pass.
- **m3.** F7 is reported as "holds by construction" in each job's F7 entry, in the report's check summary and here. It is not a measured check, because the three readings come from one record list.
- **m4.** `pilot` alone in real mode writes into `pilot-only/` and refuses to overwrite a previous pilot there. It never writes the run folder's `state.json.gz`, so `run` is not blocked.
- **m5.** `report.json`'s draft sentences now follow §11's frozen wording:
  - the motion-differ "would not mean" sentence, and the extra sentence at a tenth;
  - the reading-differ "clearest case" sentence with "would not select a drawing";
  - "It does not mean the choice is a convention";
  - the many-look sentence with μ and N_looks;
  - the full convention sentence ("... only that this precision cannot tell them apart under these rules");
  - the STOPPED and INCOMPLETE sentences, and the "never meant" paragraph.

  Rules are named in plain words, never by stratum label. Every branch was exercised on constructed cells; the output is in `build/driver-review-plain-sentences.txt`.

**Blobs** (the full list of NEW pins is in `build/pins-candidate.txt`, regenerated):

| file | blob (git) | sha256 |
|---|---|---|
| `package/src/obelisk/worlds/rival_scoring.py` | `12164f9b8888` | `8d5d2735452726351a514fe54768f77cc21f266a6ed053ccfe8bcd30c3b05b83` |
| `package/tests/test_rival_scoring.py` | `dc3e29fac55f` | `f134451067a34c7947775a0fbe27b4173798fa80dcd70e92a0d6f084a87bc178` |
| `records/runs/20261029-rival-dynamics/run_rivals.py` | `846731a018b8` | `0f6c083f5629728c6e4f42300e6c185c698832b8e7c16d021b9ca65acdc7e4c7` |
| `records/runs/20261029-rival-dynamics/rivals_report.py` | `0078946c22f5` | `627b972a5dd04929c4a16076ac9a4d32d54bd03e21f2a9f731b3456df5ddd844` |
| `package/src/obelisk/worlds/rivals.py` (unchanged) | `75492ae640a5` | `fd37c98579fb729ae90b7dd85f2398a320a6e39e3c8b86ab730f1263d5415060` |

**Tests (2026-10-29, this worktree).**

- New test files: 57 passed under `~/.venvs/obelisk/bin/python` 3.14.8, and 57 OK under `/usr/bin/python3` 3.9.6. Log: `build/driver-review-new-tests.txt`.
- Full suite, with the brief's command: **1 failed (the known `test_installed.py` failure), 238 passed, 2 skipped, 38 subtests passed**. Log: `build/driver-review-pytest-full.txt`.
- **`selftest` PASS** (including K4 with the new T4 and the 12-character pin cases). **`check` PASS** (the NEW files unpinned, as expected). Log: `build/driver-review-selftest-and-check.txt`.
- The report path with the planned counts was exercised by re-scoring `dry-run-scratch-rescore/` in 1.8 s with no simulation. The log is `rescore-stdout-driver-review.txt`; the v3.1 outputs are kept as `report-v3.1.*`. Every dry stratum is capped by design, because its planned counts are under 10, so all four headlines remain "no headline", as before.

## Run (tracker #99; PROTOCOL v3.2)

```text
run:      started by the head 2026-10-29 04:15:57, ended 05:35:25 (4,767 s = 79.5 min wall); driver and modules
          at 0c4ebd3 as pinned (pins.txt REVIEWED by starscream, IN-FORCE by the head); outputs committed at 93d472e.
outcome:  INCOMPLETE by the frozen definition. One of 24 ours starts (k020) was dropped when its sweep job hit
          the 1,200 CPU-s limit. Every check passed. Rule 0 found no scorer fault. No cap was reached.
sources:  every number below is from run.log, state.json.gz, pilot/pilot.json, pins.txt and report.json. No
          simulation was run for this section, and rivals_report.py was not rerun. The final §11 sentences
          below replace the driver's drafts in report.json, which stays unchanged.
```

**What this is and is not.** Every rule here is made up and labelled ours: our shrink-fastest rule (W-030's scope: a declared synthetic law for test worlds only), its reverse, bounded confidence under a mapping we chose, and a null drift. Nothing here is about real systems.

**Nothing selects a drawing.** W-051 (Will: "Favored only") says a result that favours one drawing is recorded only as "favoured on this evidence", and the choice stays Will's. This run favours no drawing. It finds that the drawings differ, in both directions and under different rules, and no test of this kind can say which drawing is right. The tent stays the working default (W-031).

### The four headlines, in plain words (§11; final sentences)

All four headlines read **"The drawings differ observably at this precision"** (§8.2 rule 1). None of the cells that carry them depends on the dropped start (see "Coverage and imputation").

**The reading-at-a-tenth headline needs a qualifier** (starscream's review with recount, finding 1). It rests entirely on 10 worlds of the reversed rule, those driven by the slid cone (sweep). In all 10, the reversed rule has pushed at least one cell up against the 0.999 height limit the software sets by record 2 of 0–5. Once a cell sits there, the tent's and the slid cone's change per stretch is almost constant. Without the reversed rule, reading at a tenth would be **"Not settled at this precision"**, with no differing cell. This run does not show a reading difference at a tenth without that limit. The other three headlines would still read "differ" without the reversed rule (10, 3 and 27 cells).

**Motion, at a hundredth.** If cells really moved by our made-up rule, the drawings would make them settle in visibly different places when positions are known to a hundredth of the cone's height. For example, how high a pair of cells settles differs between the own-distance drawing (the sector) and the slid cone (the sweep). Pairs settle lower under the slid cone by about 0.09 of the cone's height on average, and the excess disagreement is 0.87 [0.74, 0.97]. A test of this kind would need about 2 cases to see it, as a rough guide. It would not mean our rule describes anything real, or that a drawing is right.

**Motion, at a tenth.** The same, at a tenth of the cone's height: how high a pair settles still differs between the sector and the sweep (excess 0.12 [0.07, 0.17]; about 14 cases as a rough guide), and also between the tent and the sector (0.08 [0.05, 0.11]). An instrument at a language reader's precision could in principle tell the drawings apart by watching motion, still only under our rule. It would not mean our rule describes anything real, or that a drawing is right.

**Reading, at a hundredth.** Even when the cells move in exactly the same way, the drawings sometimes give opposite answers to "did the region shrink?" from the same records. The clearest case is a cell near the surface rising toward the top point while staying the same distance from the surface: the sector says the region shrank, the tent and the sweep say it grew. So the choice changes the reported answer:

- **Under the null drift**, in 32 of every 100 stretches for pairs of cells, the own-distance drawing (sector) against the slid cone (sweep), read without blur. That difference is still seen at a hundredth: an excess of 0.19 [0.14, 0.23] above what two looks at one drawing disagree by.
- **Under bounded confidence**, the three drawings gave the same answer to "did the region shrink?" in every stretch. They differ at a hundredth on another question, "which of two separate worlds shrank more?", in five cells for pairs of cells (excess 0.13–0.27):
  - the own-distance drawing against the slid cone, under threshold 0.3 (over the first stretch);
  - the tent and the slid cone, each against the own-distance drawing, under threshold 0.7 (over the first stretch and over the whole run).
- **Under the reversed rule**, the drawings differ at a hundredth on "which of two stretches shrank more?", in four cells (excess 0.08–0.63): the tent and the slid cone, each against the own-distance drawing, in the worlds the reversed rule drove with the tent and in those it drove with the slid cone.
- **Under our rule**, the three drawings gave the same answer to "did the region shrink?" in every stretch of the 23 of 24 worlds that finished. The run cannot settle it for our rule: every such cell is INCOMPLETE because it depends on the dropped start k020.

So 22 of the 31 cells carrying this headline are the drift's. The other 9 are the five bounded-confidence cells and the four reversed-rule cells above.

No test of this kind can say which answer is right. It would not select a drawing, and the rate holds only for the made-up rules and the mapping used.

**Reading, at a tenth.** Even when the cells move in exactly the same way, the drawings sometimes give opposite answers from the same records. At a tenth this is seen for one question only, "which of two stretches shrank more?", and only under the reversed rule in worlds it drove with the slid cone. Read without blur, the sector orders such pairs of stretches against the tent in 72 of every 100 pairs and against the sweep in 67. At a tenth the excess is 0.12 [0.07, 0.18] and 0.13 [0.07, 0.19]. "Did the region shrink?" itself is not settled at a tenth.

The difference appears only in worlds where the reversed rule had pushed cells up against the height limit the software sets (0.999 of the way to the top point, reached by record 2 in all 10 worlds). There, the tent's and the slid cone's change per stretch is almost constant, so the comparison ranks stretches before and after cells pile up at a simulation boundary. This run does not show the difference without that limit: without the reversed rule, reading at a tenth would be "Not settled".

No test of this kind can say which answer is right. It would not select a drawing, and the rate holds only for the made-up rules and the mapping used.

This headline is the thinnest of the four. It rests on two cells of a 10-world stratum, and every one of those worlds runs against the software's height limit.

**Why the reading rates are not given as B (starscream's m7).** The rates above are the noise-free share of stretches (or pairs) where the answers differ, which is B at σ = 0. At a tenth or a hundredth they are given as the excess E, because B there includes the blur's own floor.

**The "Not settled" bound.** No headline is "Not settled", so the m7 rule that its bound must exclude cells capped by design is not used here.

**INCOMPLETE.** Part of the run was cut by its CPU-time limit: one start of our made-up rule (start 20, whose run under the slid cone hit the 1,200 CPU-second limit). That start leaves every precision, every observable and both families, as §10.3 requires. The answers for the rest stand; that start gives none.

**Never meant by any outcome:** that a drawing is selected or right; that our rule, bounded confidence or the drift describe anything real; anything about the fin (not built); that the region must hold every cell (all three built drawings do by construction); anything about real systems. Differences between rules are properties of made-up rules and a mapping we chose.

### The driver's "incomplete" sentence is wrong about one part

The draft in `report.json` says: "Part of the run was cut by its time limit: bounded confidence (threshold 0.3), our made-up rule, …". **Coverage is right; the sentence is wrong about bounded confidence.**

- **Only one start was cut:** ours k020, at the per-job CPU limit (`J1-ours-F1-n2-k020-sweep`, INCOMPLETE "CPU limit" at 4,505.7 s). Every bounded-confidence world completed: J2 360/360, J4 36/36.
- **Why the cells are INCOMPLETE.** Of the 158 INCOMPLETE primary cells, 143 are in ours/n2 and ours-records/X and depend on the dropped start. The other 15 are hk0.3/n5 at σ = 0 only.
- **What hk0.3/n5 is.** Those 15 cells are INCOMPLETE by §5.2's unresolved-windows rule, not by any time limit. 17 of its 60 moving windows (28%, over the 10% limit) change the gap by less than 1e-6 under at least one drawing. Reading the stored outputs: 16 of the 17 change by exactly zero, because the cells that moved were covered by another cell's region under that drawing. 8 are zero under all three drawings, 4 under the tent and the sweep, and 4 under the sweep alone. All 17 are in four worlds (F1 k002, k006; F2 k003, k004).
- **The fault is in the drafting.** The draft sentence lists every stratum with an INCOMPLETE cell under one cut-by-time wording. The INCOMPLETE verdicts themselves are correct. The final sentence above is the right one.

### The ladder (§10.4 as amended by §18.3 and §18.6)

| cost kind | pilot CPU-s (each run) | pilot mean | used (floored at §10.2) |
|---|---|---|---|
| ours tent | 163.4, 209.5 | 186.4 | 186.4 |
| ours sector | 11.6, 10.7 | 11.2 | **116.7** |
| ours sweep | 171.8, 225.6 | 198.7 | 198.7 |
| reversed tent | 99.2 | 99.2 | 99.2 |
| reversed sector | 15.5 | 15.5 | **84.0** |
| reversed sweep | 302.7 | 302.7 | 302.7 |
| R n2 (hk0.3, hk0.7, null) | 2.7, 2.7, 3.0 | — | **5.3** each |
| R n3 | 8.7, 7.5, 9.2 | — | 8.7, 7.5, 9.2 |
| R n5 | 25.0, 25.5, 25.2 | — | **25.8** each |
| R n6 | 10.4, 7.8, 13.4 | — | **36.0** each |

Projection: 109.0 min with no step, 105.6 after L1, **102.7 after L2**, which is under 105. **Steps applied: L1 (the n = 6 strata dropped) and L2 (n = 5 from 12 + 12 to 6 + 6).** pins.txt carries `LADDER L1,L2 projected 102.7 min`.

Run counts: ours 24, reversed 10, R n2 60, n3 30 + 30, n5 6 + 6.

### Budget used against the projection

The run took **79.5 min of wall against the 102.7 projected**, with no cap reached (start cap 150, kill 165, J7 by 180).

| phase | wall | CPU (min) |
|---|---|---|
| P | 0 → 5.5 min | 22.5 |
| J0 | 5.5 → 32.5 min | 98.1 |
| J1–J5 queue (J6 in the parent at 63.2 min, 13.3 CPU-s) | 32.5 → 79.2 min | J1 146.8, J2 23.2, J3 60.1, J4 7.6 |
| J7 | 15.7 s | — |

Total job CPU was 358.4 min, against the formula's implied 489 (102.7 = 1.1 × Σ / 5.8 + 10). Most of the margin is the floors: ours sector jobs averaged 7.2 CPU-s against the 116.7 floor, and R jobs were cheap.

**M1, the barrier.** J0's slowest job, the P4 reference under the sweep (1,120.8 CPU-s, within §18.2's 2,400), ended J0 at 32.5 min. J0 spent 98.1 CPU-min, about 16 min if spread over 6 workers, but took 27.0 min of wall. So the barrier cost about 11 min beyond J0's share. The formula's J0 term of 120 CPU-min, about 22.8 min of wall, still covered it with the rest of the margin.

The longest single jobs were `J1-ours-k003-sweep` at 1,122 CPU-s (under the 1,200 limit) and the dropped `k020-sweep` at the limit.

### Coverage and imputation (§10.3)

- **ours/n2:** 23 of 24 starts complete (95.8% ≥ 90%). k020 was dropped from every σ, observable and family; its tent and sector jobs finished but are not used.
- **reversed/n2:** 10 of 10. **Every R stratum:** complete.
- **ours-records/X:** 23 of 24 worlds each. Still windows were 3 of 115 (tent), 0 (sector) and 17 (sweep).

**143 primary cells depend on the dropped start**, so they are INCOMPLETE ("depends on dropped starts"): 18 in ours/n2 and 125 in ours-records/X. By observable: R1 31, R2 30, R4 27, R3b 22, R3a 15, M2 7, M1 4, M5 4, M4 3.

How their verdicts move under the two imputations (base → all disagreeing / all agreeing):

| verdicts | cells |
|---|---|
| AGREE → INCONCLUSIVE / AGREE | 108 |
| UNINFORMATIVE → INCONCLUSIVE / UNINFORMATIVE | 20 |
| UNINFORMATIVE → INCONCLUSIVE / AGREE | 5 |
| INCONCLUSIVE → DIFFER / INCONCLUSIVE | 3 |
| SMALL → DIFFER / SMALL | 3 |
| INCONCLUSIVE → SMALL / INCONCLUSIVE | 2 |
| AGREE → SMALL / AGREE | 2 |

The ours/n2 cells at the headline precisions that depend on it:

- at a hundredth: M1 tent–sweep, M2 tent–sector, M2 tent–sweep;
- at a tenth: M1 for all three pairs, M2 tent–sweep and sector–sweep, M4 tent–sector and tent–sweep, M5 for all three pairs.

**No headline depends on k020.** Every named DIFFER cell kept its verdict under both imputations. Imputing all-disagreeing would only add six DIFFER cells to a headline that already reads "differ"; imputing all-agreeing changes no headline. Of the 97 primary cells in these four strata that kept their verdict, 31 are DIFFER, 6 SMALL and 60 INCONCLUSIVE.

### V1 (§9.2, per dynamic as §18.1)

- **D1 (ours) at step 0.005 against 0.0025, pairs P1–P3, every drawing: M1–M5 all pass.** M1 and M2 were not tested on the symmetric P1. The largest differences were:
  - M3: 2.7e-4 (P1 sweep), tolerance 5e-4;
  - M4: 4.7e-4 (P1 sweep), tolerance 7.1e-4;
  - M5: 4.5e-5 rad (P1 sector);
  - M1 and M2 equal everywhere, including the P3 tent M2 "tie" both ways.
- **D2 (reversed) at step 0.02, pair P4: M1, M2, M4 and M5 pass** (largest M4 difference 6.1e-4, sector). **M7 fails under the tent:** at step 0.02 the cells reach the ceiling at records 3 and 4, at the reference one never does and the other at 4. M7 passes under the sector (never, never) and the sweep (1, 1).
  - So **M7 is "not validated at this step" and bears no verdict.** Its cells are reported only.
  - pins.txt: `V1-BEARING D1 M1,M2,M3,M4,M5`, `V1-BEARING D2 M1,M2,M4,M5 NOT-VALIDATED M7`.

The full 60-row table is `V1_table` in report.json and `report.md` §V1.

### Checks (§9; every one passed)

- **F1:** 89 worlds, 0 failures; the chatter exception was used in 16 windows.
- **F2:** 36 worlds, 0 failures.
- **F3:** 245 worlds, 0 failures. Contact-chatter rises counted under ours: 16 in all D1 worlds, 3 among J1's own; 0 under reversed. `bound_exhausted` 0.
- **F4 and F6:** 521 worlds, 0 failures each.
- **F7:** holds by construction (the three readings come from one record list); 396 worlds.
- **F8:** 0 failures. **F9:** no world hit the step limit.
- **V0** passed under all three drawings.
- **V2:** largest tent/sweep quadrature difference 3.07e-5 (tolerance 1e-4); signs 200 of 200 equal for both the tent and the sweep.
- **F5:** passed; the interacting lists equal pins.txt.
- **K3:** E = 1 at σ 0; DIFFER at 0.01 (E 0.967 [0.942, 0.992]). **K4:** T1–T12 all as required.
- **Module scope:** clean after J0 and after the last job.
- **Rule 0:** no fault. Its largest share was 1 of 225 reading cells at σ 0.1.

**C1, measured beside the key shares** (§2.3, §18 finding 4):

| | measured share (moving, resolved windows) | key-fixed share |
|---|---|---|
| ours | 176/343 = **0.513** | 62/120 = **0.517** (24 starts) |
| reversed | 66/150 = **0.44** | 22/50 = **0.44** |

Both are inside [0.25, 0.75]. The driver's ours count of 176/343 includes the two finished worlds (tent and sector) of the dropped start k020, and it excludes 12 still shuffled windows (10 sweep, 2 tent). Without k020 the count is **172/333 = 0.5165**, against the key share **0.5167**. The band passes either way. The protocol does not say whether checks use a dropped start's finished worlds; the frozen driver used them. Under reversed, 66/150 = 0.44 equals the key share 22/50.

**N1 and N2 (S6).**

- N1: 192 null cells, E = 0 exactly in every one.
- N2, upper end below 0: motion 0 of 54, reading 2 of 90 (2.2%).
- N2, lower end above 0: motion 1 of 54 (1.9%), reading 0 of 90. No cell was DIFFER.

So the measured false-alarm share of the "differ" rule on the null is 1.9% for motion and 0 for reading.

### The headline cells, with the capped cells beside them

**Motion at a hundredth (16 cells, none capped):**

- ours: M1 tent–sector and sector–sweep; M3 all three pairs; M4 all three pairs; M5 tent–sector and sector–sweep;
- reversed: M4 all three pairs; M5 all three pairs.

| ours cell | E | interval | N_guide | μ (many looks) |
|---|---|---|---|---|
| M3 tent–sector | 0.865 | [0.730, 0.963] | 2 | −0.066 |
| M3 tent–sweep | 0.420 | [0.257, 0.589] | 10 | +0.025 |
| M3 sector–sweep | 0.872 | [0.739, 0.965] | 2 | +0.091 |
| M4 tent–sector | 0.780 | — | 2 | — |
| M4 tent–sweep | 0.261 | — | 20 | — |
| M4 sector–sweep | 0.837 | — | 2 | — |
| M5 tent–sector | 0.076 | — | 24 | — |
| M5 sector–sweep | 0.067 | — | 26 | — |
| M1 tent–sector | 0.130 | — | 25 | — |
| M1 sector–sweep | 0.222 | — | 25 | — |

Reversed: M4 E 0.905–0.96; M5 E 0.74–0.80.

**Motion at a tenth (11 cells, none capped):**

- ours: M3 tent–sector (E 0.076 [0.046, 0.109], N_guide 11); M3 sector–sweep (0.117 [0.070, 0.174], 14); M4 sector–sweep (0.067 [0.041, 0.098], 12);
- reversed: M1 tent–sweep and sector–sweep; M2 sector–sweep; M4 all three pairs; M5 tent–sweep and sector–sweep.
- The many-look offset at a tenth is OFFSET for every ours M3 and M4 cell. M3 tent–sweep is SMALL one look at a time (0.028 [0.004, 0.061]) with μ 0.020 [0.004, 0.038] and about 297 looks needed.

**Reading at a hundredth (31 cells; 36 capped cells beside it, all INCONCLUSIVE):**

- bounded confidence: R3a hk0.3/n2 sector–sweep; R3a and R3b hk0.7/n2 tent–sector and sector–sweep;
- null drift, n2: R1, R2 and R4 tent–sector and sector–sweep; R3a and R3b sector–sweep;
- null drift, n3: R1, R2, R3a, R3b and R4 tent–sector and sector–sweep;
- null drift, n5: R1 and R4 sector–sweep; R2 tent–sector and sector–sweep;
- reversed: R2 in reversed-records/tent and reversed-records/sweep, tent–sector and sector–sweep.
- Beside it, capped by design: R3a and R3b at hk0.3/n5, hk0.7/n5 and null/n5 (6 planned pairs after L2), and at reversed-records/tent, /sector and /sweep (5 planned pairs).

**Reading at a tenth (2 cells; the same 36 capped cells beside it):** R2 reversed-records/sweep/n2, tent–sector and sector–sweep. Their F is 0.445 and 0.425, above 0.8c, but rule 2 (DIFFER) comes before the UNINFORMATIVE rule.

Observable statuses (§8.2) at a tenth:

- motion: M1–M5 all DIFFERS;
- reading: R2 DIFFERS; R1, R3a, R3b and R4 UNSETTLED.

### Secondary reports (S1–S9)

- **S1, the self-read sign.** Under ours, each drawing reads the planted "shrank" sign in its own world in 100% of windows at σ 0, 99.5/99.5/92.9% (tent/sector/sweep) at a hundredth, and 69/66/71% at a tenth. Under reversed: 100% at σ 0 and at a hundredth, 81/85/89% at a tenth. The self-read E between drawings is at most 0.031 (INCONCLUSIVE or AGREE).
- **S2, shuffled time.**
  - Under bounded confidence, every shuffled R1, R2 and R4 E is at most 0.007, equal to the unshuffled values.
  - Under the drift, the shuffled E stays close to the unshuffled values: for R1 the sector pairs are within 0.083 (largest null/n5 sector–sweep, 0.367 → 0.283).
  - Under ours-records, shuffled R1 E is 0.
  - Shuffled self-read planted share: ours 0.505 (σ 0) against a key share of 0.517; reversed 0.44 = key.
- **S3, same-draw disagreement.** For example, R1 null/n2 at a tenth: B 0.548/0.557/0.562, F 0.542/0.557/0.548, B_same 0.148/0.073/0.212 (tent–sector/tent–sweep/sector–sweep). At a hundredth: B_same 0.247/0.078/0.315.
- **S4, L3 values** (median of the moving windows at σ 0, per reading drawing): null/n2 −0.012/0.011/−0.002 (sector/sweep/tent); hk0.3/n2 about 0.026–0.030; ours-records/tent 0.147/0.142/0.151; reversed-records/sweep −0.81/−0.68/−0.52. Full summaries are in report.json `S4`.
- **S5, the drift's mean change** at σ 0, per n (sector/sweep/tent):
  - n2: −0.00095 / +0.00141 / +0.00035; shrinking share 0.483 / 0.510 / 0.493;
  - n3: −0.0023 / −0.0051 / −0.0023;
  - n5: +0.0015 / −0.0067 / −0.0018.
  - Every interval covers 0.
- **S7, the three-way pattern of R1 at σ 0.** Under the drift the disagreeing stretches split as:
  - n2: 100 stretches; "tent = sweep ≠ sector" 71, "tent = sector ≠ sweep" 25, "sector = sweep ≠ tent" 4;
  - n3: 92 stretches; 60 / 31 / 1;
  - n5: 22 stretches; 12 / 10 / 0.
  - Pooled: 143 of 214 = 0.668 are "tent = sweep ≠ sector". Under ours-records and bounded confidence: 0 disagreeing stretches.
- **S8, per-cell end values under ours** (chatter-limited, §2.10):

  | quantity | σ 0 E (tent–sector / tent–sweep / sector–sweep) | at a hundredth | at a tenth | μ |
  |---|---|---|---|---|
  | height | 0.935 / 0.891 / 0.935 | 0.71 / 0.31 / 0.74 | 0.02 / 0.00 / 0.06 | −0.066 / +0.025 / +0.091 |
  | departure | 0.935 / 0.609 / 0.935 | — | — | −0.074 / +0.023 / +0.097 |
  | pair distance | 0.913 / 0.957 / 1.0 | 0.27 / 0.06 / 0.30 | — | — |

- **S9, the order and the window counts.**
  - The noise-free end-height order sweep < tent < sector holds for 43 of 46 cells (0.935).
  - Still windows: ours-records/sweep 17, tent 3; none elsewhere.
  - Unresolved windows: hk0.3/n3 6 of 300, hk0.3/n5 17 of 60; none elsewhere.
  - R1, R2 and R4 on all windows equal the moving-window figures wherever nothing is still (for example R1 null/n2: 0.25 / 0.097 / 0.32).
- **§15.2(b), the selection of D3 starts** (median departure of the cells, selected against passed-over): hk0.3 F1 n2 0.494 (120 cells) against 0.427 (476); F1 n3 0.441 against 0.399; F2 n3 0.345 against 0.396; F1 n5 0.426 against 0.497. At hk0.7 almost nothing was passed over. No systematic shift.

### predictions98.md, row by row

How I scored:

- A row whose test uses only E values is scored on E, even where the cell is INCOMPLETE, unless the dropped start could change the answer. Then it is **not scoreable**.
- A row that needs a verdict of an INCOMPLETE cell, of an observable not validated by V1, or of a stratum the ladder cut is **not scoreable** for that part.
- Rows that name n = 6 are scored on the n run (2, 3, 5).

| row | result | the numbers |
|---|---|---|
| PM1 | **borne out** | M3 σ 0: E = 1.0 for all three pairs |
| PM2 | **borne out** | S9 share 0.935 ≥ 0.80 |
| PM3 | **borne out** | M3 at a hundredth, all DIFFER; sector–sweep 0.872 ≥ tent–sector 0.865 and tent–sweep 0.420, and ≥ 0.4 |
| PM4 | **failed** | tent–sweep: E 0.028, μ excludes 0, N_looks 297 (all as predicted); sector–sweep: E 0.117, μ excludes 0, but N_looks 18 < 20; tent–sector DIFFER (E 0.076), predicted not DIFFER |
| PM6 | **not scoreable** | M1 σ 0: E 0.348 / 0.043 / 0.391, none in [0.05, 0.30]; imputing k020 as disagreeing moves tent–sweep to 0.083, inside the range, so the outcome depends on the dropped start (corrected after review) |
| PM7 | **not scoreable** | M1 at a tenth: all three INCOMPLETE (depend on k020); before imputation all three UNINFORMATIVE |
| PM8 | **borne out** | M4 at a hundredth, tent–sweep E 0.261 in [0.1, 0.7] |
| PM9 | **failed** | M5 at a hundredth: tent–sector DIFFER (0.076) and sector–sweep DIFFER (0.067); tent–sweep INCONCLUSIVE |
| PM10 | **borne out** | reversed M4 at a hundredth: all three DIFFER (0.905, 0.96, 0.95) |
| PM13 | **not scoreable** | M7 not validated under D2 (V1 fail under the tent); reported values: sector pairs E 0.5 and 0.8 |
| PM14 | **failed** | M1–M5 bearing under D1, and M1, M2, M4, M5 under D2; M7 not validated |
| motion headline, a hundredth: "differ" | **borne out** | "The drawings differ observably at this precision" |
| motion headline, a tenth: "Not settled" | **failed** | "differ" (ours M3 and M4 cells, and reversed) |
| σ\* for M3 sector–sweep = 0.03 | **failed** | DIFFER at every σ including 0.1, so σ\* = 0.1 |
| PR1 | **failed** | drift R1 σ 0: n2 0.097 / 0.25 / 0.32 and n3 0.107 / 0.203 / 0.303, all as predicted; n5 tent–sweep 0.167 > 0.12; n6 not run |
| PR2 | **borne out** | pooled "tent = sweep ≠ sector" 143/214 = 0.668 ≥ 0.65 |
| PR3 | **failed** | at a hundredth over σ 0, n2: tent–sector 0.117/0.25 = 0.47, sector–sweep 0.187/0.32 = 0.58 (both under 0.6); n3: 0.54, 0.55 |
| PR4 | **failed** | drift R1, R2, R4 at a tenth: 16 of 27 UNINFORMATIVE, 11 INCONCLUSIVE |
| PR5 | **failed** | bounded confidence R1 σ 0: E = 0 for every pair in every stratum, so the sector pairs are not in [0.01, 0.15]; the tent–sweep part holds |
| PR6 | **borne out** | no D3 R1 cell DIFFER at a tenth; tent–sweep UNINFORMATIVE in all 6 D3 strata run (the 2 n = 6 strata were cut) |
| PR7 | **not scoreable** | ours-records R1 σ 0: E = 0 in all three driving strata and 0 disagreeing windows; imputing k020 as disagreeing would give 0.042 to 0.049 across the three, inside [0.02, 0.20], so the outcome depends on the dropped start |
| PR8 | **borne out** | R2 σ 0: E ≤ 0.007 in every bounded-confidence stratum and 0 in ours-records (at most 0.056 under either imputation, in ours-records/sweep; threshold 0.10) |
| PR9 | **failed** | drift R2 σ 0 sector pairs: n2 0.202 / 0.307 and n3 0.198 / 0.29 in range; n5 sector–sweep 0.367 > 0.35 |
| PR10 | **failed** | R3b σ 0: the sector pairs are DIFFER in range (for example hk0.3/n2 0.133, 0.167); but tent–sweep exceeds 0.10 at null/n2 0.20, null/n3 0.133, hk0.7/n5 and null/n5 0.167 |
| PR11 | **failed** | drift R4 σ 0 sector pairs: n2 0.404 and 0.454 > 0.40; n3 0.358 and 0.479; n5 0.333 and 0.479 |
| PR12 | **borne out** | shuffled R1 sector pairs within ±0.10 of unshuffled in every rival stratum (largest change 0.083) |
| reading headline, a hundredth: "differ" | **borne out** | "The drawings differ observably at this precision" |
| reading headline, a tenth: "Not settled" | **failed** | "differ", through R2 under reversed-records/sweep (not through R3b across bounded-confidence worlds, as the alternative guessed) |
| σ\* for R1 drift sector pairs = 0.03 at n2 | **failed** | sector–sweep σ\* = 0.03; tent–sector σ\* = 0.01 |
| PC1 | **borne out** | every check passed, rule 0 not triggered |
| PC2 | **borne out** | 3 counted rises in J1's own worlds; no F3 FAIL |
| PC3 | **borne out** | V2 largest difference 3.07e-5 ≤ 5e-5; 200/200 signs |
| PC5 | **borne out** | N2 shares 0 / 1.9% (motion), 2.2% / 0 (reading), all ≤ 5% |
| PC6 | **failed** | drift mean change at σ 0 not < 0 under every drawing (n2 sweep +0.0014, tent +0.0004); every interval covers 0; shrinking share 0.43–0.53 |
| PC7 | **borne out** | steps applied {L1, L2}. The threshold was 105 min (v3.2), not the 70 the row was written for. |
| PC8 | **failed** | outcome INCOMPLETE, not COMPLETE; the wall time of 79.5 min is under 110 |

**Tally: of 36 rows, 16 borne out, 16 failed, 4 not scoreable** (PM6, PM7, PM13, PR7; PM6 corrected after review). PR1, PR6 and PR9 name n = 6, which was cut; they are scored on n = 2, 3 and 5.

**What the misses say about the reasoning, not the theory:**

- The drawings part more and survive more blur than predicted, in both families.
- Under bounded confidence, and in the 23 finished worlds of our rule, the three drawings never read the sign of a stretch differently; for our rule the cells are INCOMPLETE. The predictions expected a few percent. Under bounded confidence they do differ on "which of two separate worlds shrank more?".
- The drift's disagreements are larger at n = 5 than at n = 2 or 3.

### Changes after review (starscream, review with recount at 6c2e960; review.md; tracker #99)

Starscream's independent scorer reproduced all 1,008 primary cells and all four headlines exactly. Findings 1–5 are applied to this file only; no code, output or pin changed.

1. **The reading-at-a-tenth headline** is qualified at the headline and in its §11 sentence. It rests entirely on the 10 reversed-rule worlds driven by the slid cone, where a cell is against the 0.999 height limit by record 2. Without the reversed rule it would be "Not settled".
2. **"Agreed in every stretch" is corrected.** The 9 of the 31 hundredth-headline cells that differ under bounded confidence (five, on which of two separate worlds shrank more) and under the reversed rule (four, on which of two stretches shrank more) are named. Our rule's agreement is stated for the 23 finished worlds, and its cells are INCOMPLETE because of k020. Plain drawing names are given beside the package names.
3. **C1.** 176/343 includes k020's two finished worlds and excludes 12 still windows. Without them the count is 172/333 = 0.5165, against the key's 0.5167.
4. **PM6** is not scoreable (imputing k020 as disagreeing gives 0.083, inside the row's range). The tally is now 16 borne out, 16 failed, 4 not scoreable.
5. **Numbers:** PR8 at most 0.056 (was "≤ 0.042"); PR7 0.042 to 0.049 (was "about 0.043"); S2 and PR12 0.083 (was 0.084).

Finding 9 (context, no change): under our rule each drawing defines its own made-up law of motion. That the end places differ without blur follows from the equations; what the run measured is the size of the difference (about 0.07–0.09 of the cone's height) and how much blur it survives. The direction was written down before the run (PM1–PM3) and S9 bears it out (43 of 46 cells).

### For a next version (review findings 6–8; not applied, no frozen rule changed)

- **The zero-change rule.** §5.2's unresolved-windows rule caught exact zeros, not unresolved numbers: 16 of hk0.3/n5's 17 unresolved windows change by exactly 0 under some drawing, which made the stratum's 15 reading cells INCOMPLETE at σ = 0. A next version should score an exact zero as 0 and keep the 1e-6 rule for nonzero changes below resolution. Starscream did not verify the covered-cell explanation given above.
- **Run cost.**
  - The ours sweep jobs have a slow tail: k003 at 1,122 CPU-s (94% of the limit), k006 at 881, and k020 killed.
  - The floors over-projected: ours sector at 116.7 s against 7.2 measured gave 102.7 min projected against 79.5 actual, about 23 min more. That cut the n = 6 strata and half of n = 5 on a budget that could have carried them.
  - A next version should floor per kind against measured dry-run costs, and raise the ours-sweep limit or class each start's cost in advance.
  - M1's barrier, about 11 min, is confirmed.
- **No check ties a stored gap to its drawing label.** Swapping the sector and sweep gaps in one stored drift world passes every check, leaves the headlines unchanged and changes 8 cells silently. This run is protected only by starscream's independent regeneration (keys, dynamics, blur, and gaps for 20 worlds). A next version's J7 should recompute a keyed sample of gaps from the stored records.

### What was not run

- **The n = 6 strata (all three dynamics) were not run, by L1.** n = 5 ran at 6 + 6 instead of 12 + 12, by L2, so its R3 cells were capped (6 pairs).
- **The fin** was not built (§14).
- **M7 under the reversed law** is not validated at step 0.02, so its cells are reported only.
- **Ours start k020** was dropped at the CPU limit and not rerun (§10.3).
- **No** prediction, threshold or estimand was changed after the run, and no simulation was made for this section.

### Files

- Run outputs, committed by the head at 93d472e and unchanged: `out/`, `pilot/`, `run.log`, `run-stdout.txt`, `state.json.gz`, `report.json`, `report.md`, `pins.txt`.
- This section is the only file changed for it.
