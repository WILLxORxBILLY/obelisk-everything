# Brief: the identifiability measurement, design A, second attempt under protocol v4 (tracker #29)

```text
owner: ratchet          reviewer: starscream          tracker: #29 (refs #27, #22, #28)
protocol: records/runs/20261024-ident-protocol/PROTOCOL.md, version 4 (main 20830bb)
previous attempt: records/runs/20261025-ident-test/ (protocol v3; STOPPED at F1 after 157 s; kept as is)
```

## Will's words (verbatim)

2026-10-24, to the identifiability scope's first question ("Do you want that measured, at most two hours of computer time, or is the arithmetic enough for now?"):

> "yes i want that measured"

## Why a second attempt

- The v3 attempt (`records/runs/20261025-ident-test/RESULTS.md`, starscream review pass with changes) stopped at the noise-free check F1, before any blurred trial was scored.
- The route arm's frozen arc-length target cut the true route short where far cells turn sharply near the floor: 34 of 10,800 bounds, at grid starts 4, 9 and 19.
- Everything else passed: pins, gate, grid, V1(a)–(d), and F1(ii) with 0 errors in 8,088 separated checks.
- The protocol's owner issued v4 (§16, reviewed in `review-v4.md`). Its route arm follows each route past the end record until the route recedes. `lik.py` is changed and re-pinned (c94086e7cf8a). Every threshold, σ value, draw, seed, key, horizon, other arm, the tie rule, S1 and the wall cap are unchanged.

## The lead's brief (quoted)

> Identifiability protocol v4 (20830bb on claude/ident-protocol-ed677a, starscream pass with changes applied) is being fast-forwarded onto main now: the clock-free route arm follows each route past the end record so a turning path at the floor is not cut short, and lik.py is changed and re-pinned; thresholds, σ set, draws, horizon, the 2 h wall cap and CPU reporting are unchanged. Run #29 again under v4 into a new folder records/runs/20261025-ident-test-v4/ (keep the v3 STOPPED record as is): rebase onto main, brief.md citing Will's words and the v3 stop, driver updated to v4's pins and lik.py (nothing else), smoke checks, starscream check of the changed lines, then run in the background under the 2 h wall cap (the v3 attempt's 157 s count against Will's two hours; note the total in RESULTS), message me one line at start, then RESULTS.md, starscream results review with errata, commits, #29 to "in review", report with anything for Will in plain words.

## The driver

`run_ident.py` and `ident_report.py` here are the v3 attempt's, unchanged except for:
- `lik.py`'s pin, to c94086e7cf8a;
- the wall cap, now 2 h − 157 s = 7043 s, because the v3 attempt's 157 s count against Will's two hours;
- the version labels in their docstrings.

The package pins are unchanged (regions 6fff659ebe70, flow 694ee7f4f492, polar 18dc8c661cb8). The gate evidence is unchanged (`records/runs/20261025-flow-test-rerun/criteria.json`; every listed row PASS, re-read by `check`).

## Disclosure

The v3 attempt formed decisions only at σ = 0 (F1). v4's `route_check.py` (by the protocol owner) recomputed the route statistics on the stopped run's noise-free records. Neither formed a decision on a blurred record of the run's starts with the run's keys.

## Boundaries

Nothing is adopted. The result is a property of the declared synthetic system, this decision rule and this blur model (PROTOCOL §1). It is not about real systems or which drawing is right.
