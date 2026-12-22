# Brief: the identifiability measurement, design A (tracker #29)

```text
owner: ratchet (worker session, worktree flow-test-run-f86d00, branch claude/flow-test-run-f86d00)
reviewer: starscream          tracker: #29 (refs #27, #22, #28)
protocol: records/runs/20261024-ident-protocol/PROTOCOL.md, version 3 (main 3a53aa4)
lead: "Obelisk main takeover"
```

## Will's words (verbatim)

2026-10-24, to the identifiability scope's first question ("Do you want that measured, at most two hours of computer time, or is the arithmetic enough for now?"; SCOPE §6, PROTOCOL §0):

> "yes i want that measured"

The two hours bound this run as wall time; PROTOCOL v3 §9.4 enforces a 2 h wall cap. The lead, as budget owner on Will's approval, dropped the protocol owner's added 2 core-hour CPU cap as an enforced cap on 2026-10-25 (quoted in PROTOCOL §9.4). CPU is measured and reported.

## The lead's brief (quoted)

> Identifiability protocol v3 (3a53aa4 on claude/ident-protocol-ed677a) is being fast-forwarded onto main now: it pins the #28 package (regions 6fff659ebe70, flow 694ee7f4f492, polar 18dc8c661cb8), updates and re-pins lik.py (it now copies the new integrator with the per-step move bound), names the v4 rerun as the gate evidence, keeps the 2 h wall cap enforced and reports CPU (about 1.85 core-h measured) without a CPU kill cap; reproduction checks and predictions unchanged. Proceed with #29 as briefed: rebase onto main, brief.md (Will's words, gate evidence, this re-pin), driver to v3, smoke checks, starscream driver check, run in the background within the 2 h wall cap into records/runs/20261025-ident-test/, message me one line when it starts, then RESULTS.md, starscream results review with errata, commits, #29 to "in review", report with anything for Will in plain words.

The earlier brief (2026-10-25) also asked for: confusion matrices per blur, stratum and pair; the windows needed for 5% error; the stop-rule outcome; budget against caps.

## The re-pin (PROTOCOL v3, §15)

- **Package blobs (§2.5):** regions.py 6fff659ebe70, flow.py 694ee7f4f492, polar.py 18dc8c661cb8; window.py, normalize.py, cells.py, geometry.py, worlds/flow_world.py and worlds/reading.py unchanged.
- **Decision-side pins (§13):** lik.py 28d99db2b2fc (its integrator copy now includes the per-step move bound of flow.py 694ee7f4f492), build_cache.py 9f6ead3aa121, records/runs/20261023-flow-tent-default/_load.py c7c55fb3b956.
- v2's pins were pre-#28; the run was held until this re-pin (tracker #29, 2026-10-25).

## Gate evidence (PROTOCOL §10)

Source: records/runs/20261025-flow-test-rerun/ (tracker #28; the flow protocol v4 rerun, overall answer yes), read from its `criteria.json`. Its `run.log` CHECK line records the §2.5 package blobs. The driver's `check` re-reads both at start. Rows:

| criterion | stratum | verdict |
|---|---|---|
| C0 | tent | PASS |
| C0 | sector | PASS |
| C0 | sweep | PASS |
| C1 | tent/lone-only | PASS |
| C1 | sector/lone-only | PASS |
| C1 | sweep/lone-only | PASS |
| C2 | tent | PASS |
| C2 | sector | PASS |
| C2 | sweep | PASS |
| C3 | tent | PASS |
| C3 | sector | PASS |
| C3 | sweep | PASS |
| C4 | tent | PASS |
| C4 | sector | PASS |
| C4 | sweep | PASS |
| C5 | tent | PASS |
| C5 | sector | PASS |
| C5 | sweep | PASS |
| C6 | tent | PASS |
| C6 | sector | PASS |
| C6 | sweep | PASS |
| C7(b) | tent | PASS |
| C7(b) | sector | PASS |
| C7(b) | sweep | PASS |
| C7(c) | tent | PASS |
| C7(c) | sector | PASS |
| C7(c) | sweep | PASS |
| C7(d) | tent | PASS |
| C7(d) | sector | PASS |
| C7(d) | sweep | PASS |
| C8 | tent | PASS |
| C8 | sector | PASS |
| C8 | sweep | PASS |
| C9 | tent | PASS |
| C9 | sector | PASS |
| C9 | sweep | PASS |
| C7(a) | sector >= tent | PASS |
| C7(a) | tent >= sweep | PASS |

## Folder and driver

- **Folder:** the protocol names the driver `run_ident.py` in "records/runs/<date>-ident-run/". The lead named the folder `records/runs/20261025-ident-test/`, which is used.
- **Report module:** `ident_report.py` writes the tables. It is not called `report.py` because `lik.py` puts records/runs/20261023-flow-tent-default, which has its own `report.py`, on the import path.

## Boundaries

- Nothing is adopted.
- The result is a property of the declared synthetic system, the stated decision rule and this blur model (PROTOCOL §1). It is not about real systems or which drawing is right.
- Will's open questions 2–5 are not answered here (PROTOCOL §11).
