# Brief: run the frozen protocol for the first synthetic test of the declared "shrink fastest" law (tracker #26)

```text
owner: ratchet (worker session, worktree flow-test-run-f86d00, branch claude/flow-test-run-f86d00)
reviewer: starscream          tracker: #26          base: main 5fe2714
lead: "Obelisk main takeover" (worktree status-check-406531)
protocol: records/runs/20261024-flow-protocol/PROTOCOL.md, version 2 (frozen; tracker #24)
```

## Will's approval (verbatim, 2026-10-24)

> "Yes, run the protocol's test as described: about 2.5 to 4 hours on this machine, hard stop at 8 hours."

The protocol's §7 governs the budget: expected 9–17 core-hours, 5 worker processes, hard cap 20 core-hours of CPU and 8 hours of wall time, per-job timeouts as listed (world 2 h, pair 1.5 h, step-level check 1 h, reading 30 min, every other job 30 min). Exceeding the cap needs Will's word again, so the driver enforces it.

## The lead's brief (quoted)

> You are the `ratchet` agent (Obelisk software builder; read `.claude/agents/ratchet.md` and act in that role). Deliverable: execute the frozen protocol `records/runs/20261024-flow-protocol/PROTOCOL.md` exactly as written, in a new run folder `records/runs/20261024-flow-test/` following `records/runs/README.md`.
>
> Steps, in order:
> 1. Tracker issue first (see background).
> 2. Read PROTOCOL.md in full, including §5 criteria, §7 budget and stop rules, §9 smoke checks and §10 errata. Write `brief.md` quoting Will's approval verbatim and this brief.
> 3. Write the driver `run_protocol.py` in the run folder: it checks the pinned blob ids and interpreter and refuses to start on any mismatch; runs every job the protocol lists, under all three drawings as the protocol assigns them, with 5 worker processes, the per-job timeouts, and the hard caps (20 core-hours CPU, 8 hours wall) enforced by killing running jobs and starting no more; writes one JSON per job plus a log with wall and CPU time per job; never modifies the package; records a job that raises as FAIL and a job stopped by timeout or cap as INCOMPLETE; and computes every criterion's PASS / FAIL / INCOMPLETE per drawing and stratum exactly by the protocol's thresholds, with no threshold changed. Run the protocol's smoke checks (seconds) to confirm it wires up.
> 4. BEFORE running: run the `starscream` agent (Agent tool; if the harness has no `starscream` type, use the text of `.claude/agents/starscream.md` as the prompt) to check the driver against the protocol clause by clause: every criterion implemented as frozen, every setting as declared, the caps enforced, no package change, and a deliberately bad input (a wrong blob id, a job that raises) handled as the protocol says. Write its verdict to `driver-review.md`; fix what it requires; do not start the run until it passes.
> 5. Run the driver in the background (it will take hours; use a background command and keep the session alive, checking the log at long intervals rather than polling). Record start time. If arkenOS load makes jobs time out, record them INCOMPLETE as the protocol says; do not raise any cap.
> 6. When it finishes or hits a cap: write `RESULTS.md` with the criteria table (PASS / FAIL / INCOMPLETE per drawing and stratum), the numbers beside the protocol's predictions, wall and CPU totals against the budget, every failure and incomplete with its diagnosis per §1's attribution rule, and the stale `LAW_STATUS` string noted as §2.6 requires. State plainly whether the overall answer is yes, no, or "not established", by the protocol's own definition. Nothing is adopted; it is simulation success and reading fidelity on a declared synthetic system, not evidence about real systems or any drawing.
> 7. Run the `starscream` agent again to review the results: it must rerun at least two jobs itself and reproduce their numbers, check the criteria table against the JSONs, and check that no threshold moved. Write `review.md`; apply its errata; record what changed.
> 8. Commit on your branch with clear messages […]; keep the driver, the outputs and the results in separate commits. Do not merge. Set the tracker issue to "in review". Report back: branch and tip, the overall answer and the criteria table in brief, wall and CPU time against the budget, every FAIL or INCOMPLETE with its diagnosis, the two starscream verdicts, and anything that needs Will in plain words.

Background given with it: the software under test is the package on main (`package/src/obelisk/`), pinned by git blob id in PROTOCOL §2.6, interpreter `/usr/bin/python3`, standard library only, modules loaded without the package `__init__`. The package may not be modified; if it raises on a job, that job fails and is recorded. The machine (10 cores) is shared with arkenOS. Workers do not merge to `main`, and do not edit `CLAUDE.md`, `theory/`, `package/` or `.claude/agents/`.

## Boundaries

Nothing in this run is adopted. A pass is simulation success plus semantic fidelity of the reading pipeline on a declared synthetic system (W-030 scope, quoted in PROTOCOL §0); it is not empirical validation, not evidence about real systems, and not evidence for or against any drawing, H1, the speed law or activation.
