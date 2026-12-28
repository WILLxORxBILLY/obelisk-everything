# Results review: rerun of the flow test under protocol v4 (tracker #28, stage 2)

```text
reviewer: starscream          owner: ratchet          tracker: #28
reviewed: RESULTS.md at 5ad3990, with out/*.json, criteria.json/.md, jobs.json, run.log, START.txt, brief.md,
          run_protocol.py (blob fbbb6fd41eac, unchanged since driver-review.md), against PROTOCOL.md v4 (main ee902c3)
verdict:  PASS WITH CHANGES. The numbers, the criteria table and the overall answer "yes" reproduce. F1-F4 are
          wording errata in RESULTS.md that the owner must apply. F5-F6 are notes for the lead.
```

The run is what the record says it is. It used the v4 pins and `--c10-clause iiprime`. Will's word for (ii′) was committed in `brief.md` before the start. No threshold, grid, seed, setting, cap or timeout moved. All 151 jobs are DONE with `ok` true, no error and `bound_exhausted` 0. Seven jobs I reran reproduce bit for bit. My own script recomputes every count I tried, and every one matches `criteria.md`. The overall answer "yes" follows from §5.6 and §12.1. The gaps are in what RESULTS says about the evidence. The worst one (F1): "on starts not used in development" no longer holds for a rerun whose every start was run in v3, and some of whose outcomes were measured again on the fixed code before the rerun began.

## Findings, ranked (errata for the owner)

**F1 (medium; must change). "On starts not used in development" is inherited from v3 and is not true of this rerun, and the list of repeats is incomplete.** Every start in this rerun was already run in v3 on the old package, and its outcome was seen. The #28 fix was developed against those v3 failures (C10 tent and sweep, R5 sector entries, C12 start 1 tent). Some v4-code outcomes were also measured before the rerun started:
- **C12 start 1, tent.** fix2/RESULTS.md ran it to completion on the fixed code: 161 s, 172 steps, landed t = 2.4057, 40° → 32.83°. My fix review reran it too (138.5 s, same end state). RESULTS presents this as what happened here ("What v3 failed", second bullet) and does not mark it as a repeat.
- **Every lone-cell job, C2–C9.** fix2's `lone_compare` reran them on the new code (pre-errata blobs), with differences of at most 1.8e-10 in landing height and no status change. C0 and C11 tent and sector were recomputed there as well. The carry check labels the last two correctly.
- **C10 sector**, which is already disclosed.

What the evidence supports is this: the fixed package meets the frozen criteria on the frozen starts. That is a confirmation run, not a prediction on starts whose outcome was unknown. The v4 code produced its first outcomes here only for the worlds and their readings, C10 tent and sweep, C11 sweep and eleven of the twelve C12 runs. Even those were seen on the old code in v3. *Change:* in "Answer", replace "on starts not used in development" with wording that says this. In "What this is and is not", extend the repeats line to name C12 start 1 tent and C2–C9 (fix2), and say that every start was run in v3.

**F2 (low-medium; must change). The C10 bullet under "What v3 failed" reads as if the defect behaviour went away. Part of the change is the new scoring.** "C10 (v3: FAIL under tent and sweep). PASS under all three drawings" is correct under (ii′). But under v2's clause, tent and sweep still FAIL in v4, as they did in v3: p moves before it is uncovered at a step start, with release lags −3 and −2. What the fix removed is p moving while covered in the driving configuration. The PASS for tent and sweep comes from that fix plus the restated criterion that Will agreed to. The table and the paragraph below it say so, but the bullet does not. Put one sentence in the bullet, and a matching clause in "Answer", so that a reader of only the top of the file does not take "C10 PASS" to mean that v2's within-one-step release now holds.

**F3 (low; must change). The tent C10 account leaves out that p was also covered at the start of step 58.** RESULTS says "At step 53 p was still covered at the step's start." The rows give this:

| step | t | covered at start | covered in driving config | moved |
|---|---|---|---|---|
| 53 | 0.9018 | yes | no | yes |
| 56 | 0.9522 | no | yes | no |
| 57 | 0.9669 | no | no | yes |
| 58 | 0.9815 | **yes** | no | yes |

So p was re-covered at the start of step 58 and moved because the midpoint uncovered it. *Change:* write "at steps 53 and 58 p was covered at the step's start". (ii′) still holds on every step. The release lag, −3, is unaffected.

**F4 (low; must change). The budget attribution is partly wrong.** "The difference is mostly the C12 start-1 tent job … and the tent volumes near the floor." The second half is not supported. From the two run.logs, v3's 17 240 CPU-s against v4's 10 658 comes from:
- C12-1-tent: 5393 s (timeout) → 158 s;
- C12-1-sweep: 1696 s → 174 s;
- step-C12-1-sweep: 312 s → 16 s.

The tent world jobs cost slightly more in v4 (1640 → 1741 CPU-s), and so did their readings. *Change:* attribute the saving to the C12 start-1 tent and sweep runs and the sweep's step check. These are the equal-height pair that the fix's near-point hit test addresses.

**F5 (note, for the lead). Provenance of Will's word for (ii′).** The only record is the lead's relay, quoted in `brief.md`. It was committed at 344e1aa, 12:43:44, before the start at 12:46:10 (START.txt and run.log). That satisfies §12.2's authority rule as written ("quoted in the rerun's brief"). It is still not in `theory/APPROVALS.jsonl` on main or on the takeover branch. As driver-review F6 said, Will's words ("on every step, the cell moves if and only if it is uncovered") do not say which configuration decides coverage. (ii′) says the driving one. Reading the two as the same was the lead's call. Recording the approval is the lead's job.

**F6 (note). `criteria.md` asserts "(Will's word recorded before the rerun)" whenever the clause is `iiprime`.** The driver prints this text; it does not check it. It is true here (see F5), but it comes from the clause flag, not from evidence. No change is needed for this run.

## What I reran and reproduced

`run_protocol.py check`: OK. I reran these jobs with `/usr/bin/python3 … job <ID> --out <scratch>`. Each `result` is identical to `out/<ID>.json`, both as parsed values and as sorted JSON text, with `ok` true and no error:
- C10-tent and C10-sector: C10 under two drawings, including the (ii′) rows and the replay;
- step-C10-tent, run on my rerun's C10-tent;
- C12-1-tent: 142.5 s, 172 steps, landed at t = 2.406;
- C11-tent, a carry job;
- world-101-sector, then read-101-sector on my rerun's world: a world and a reading.

`evaluate` on a copy of `out/` and `jobs.json` in scratch regenerates `criteria.json` and `criteria.md` identically, with overall "yes". (Running `evaluate` on the run folder's own `out/` would overwrite the tracked criteria files, so I did not.)

I recomputed the criteria with my own script (`scratchpad/res-review/scripts/indep.py`, `indep2.py`). It defines "moved" from the stored configurations, not from the package's planted sign; the two agree on every window. Interacting strata come from `regions.components` on unlanded cells. ε is computed from the brackets.

| criterion | tent | sector | sweep | matches `criteria.md` |
|---|---|---|---|---|
| C1 interacting | 319/0 | 444/0 | 388/0 | yes |
| C1 lone-only | 1206/0 | 1204/0 | 1297/0 | yes |
| C10, first clause + (ii′) + replay + horizon | PASS | PASS | PASS | yes |
| C12 (a), (b), (c) | 4/0 each | 4/0 each | 4/0 each | yes |
| R5 (gaps 720 + l3/v 1344) | 2064/0 | 2064/0 | 2064/0 | yes |
| C13 | 112/0 | 226/0 | 112/0 | yes |
| R2 | 172/0 | 296/0 | 144/0 | yes |
| R4 / R4b | 96/0, 48/0 | 96/0, 48/0 | 96/0, 48/0 | yes |
| C0, C2, C5 ratios, C8, C9 | pass | pass | pass | yes |
| C6 / C7(a) | 162/162 within C6 bounds; 54/54 and 54/54; 21 rim-under-all starts | | | yes |

R1: I counted only the resolved-window checks (172/296/144). The driver's 176/308/150 also include the below-resolution guard, so the counts agree.

Coverage, recomputed: interacting windows 32/41/16, still windows 136/70/149, resolved windows 86/148/72, interacting steps 287/403/372. The largest window rise is 0.0, from still windows, so no window rises above 0. The largest step rise is −4.4e-15. In every resolved window the non-driving drawings also fell: 86/86, 148/148, 72/72. Every world has `intervals_run` 30 and both guards ok.

C10, recomputed from the rows, with `p_moved` checked against the trajectory:
- tent: 60 steps, 0 Euler steps, 2 shortened. Moves at 53, 57, 58. First uncovered at a start: step 56. Lag −3. Stall 1, longest 1. v2's clause FAIL.
- sector: 127 steps, first move 51, first uncovered 50, t = 0.234. Lag +1. Stall 29, longest 6. v2's clause PASS. This matches the disclosed replay exactly.
- sweep: 139 steps, first move 49, first uncovered 51, t = 0.177. Lag −2. Stall 35, longest 6. v2's clause FAIL.
- All three: 0 (ii′) violations, 0 first-clause violations, replay bit for bit.

RESULTS reports honestly that the written §12.2 expectation for the tent ("p is expected never to move") was not met.

**Carry check.** I compared `result`, `ok` and `error` of C0, C11-tent and C11-sector with v3's `out/`: all equal. C11-sweep differs from v3, as expected, so it was correctly rerun as an affected job.

**Coincident coverage.** Pairs with both cells off the surface: none. Pairs with exactly one landed cell: none, in every world, C10 and C12 run. Landed–landed pairs: 63–204 per world, 1 per C12 run, 0 per C10 run. These match RESULTS.

**Pins and settings.** No file under `package/` or the protocol changed between ee902c3 and 5ad3990. The driver blob fbbb6fd41eac is unchanged since the driver re-check (04f8cb5), and run.log records the same blob. run.log line 1: "C10 second clause scored: iiprime". `jobs.json` has `c10_clause: iiprime`, 5 workers, caps 72 000 s CPU and 28 800 s wall. The constants, timeouts and grids are identical to v3's driver, and to PROTOCOL §2–§7.

**Budget.** 151 END lines, all DONE. Per-job CPU sums to 10 657 s (2.96 core-hours). This is child rusage, so it includes interpreter start and package load. Wall 2229 s; no cap reached. The longest jobs are as stated: world-104-tent 531 s, read-103-sweep 386 s, C10-sweep 256 s, C12-1-sweep 174 s.

**Adversarial case.** On a scratch copy of `out/` I made two changes. I moved one float in C11-tent's result by 1 ulp, and the carry check then reports "differs from v3: v4 result used". I added 5e-12 to one reading's `end_gap`, and R5 sweep FAILs (3 violations), so the overall answer becomes "no".

**Claims.** Nothing beyond the measurement is claimed. "Nothing is adopted" holds. Simulation success and reading fidelity are kept apart from empirical validation, and no claim is made about real systems or about which drawing is right. C10 is labelled as an implementation-consistency check, and the LAW_STATUS string is reported as stale, with W-030's scope quoted. F1 and F2 are the exceptions.

## What I did not check

- I did not rerun C10-sweep, any tent or sweep world, any C12 run other than start 1 tent, or the lone, C8 and C9 jobs. Those were recomputed from their JSON only.
- C3, C4, C7(b)–(d), C11's scoring and the C11-sweep coverage: I took them from `criteria.md`.
- The §5.5 reports: window splits, interior shares, routes, clusters.
- The correctness of `regions.covered`, which C10 uses as its oracle by design, and of the #28 fix itself, beyond my earlier fix review.
- That the lead's relay matches what Will actually said. I have only the relay.
- I computed no motion from frozen starts other than the seven driver jobs listed above.

Scratch: `/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-flow-test-run-f86d00/650e5314-4adb-4ba2-8987-5976323edf64/scratchpad/res-review/` (`out/` rerun jobs, `ev/` evaluate copy, `adv/` doctored copy, `scripts/`).
