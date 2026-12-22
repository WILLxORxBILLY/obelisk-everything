# Brief: does the error floor belong to the plug-in rule or to the data? (tracker #49)

```text
owner: ratchet (subagent of the "Obelisk head" session)          tracker: #49
worktree: obelisk-head-handover-a8d468 (HEAD 8b77aa7 when briefed; package at the v5 blobs)
inputs: records/runs/20261025-ident-test-v4/ (#29), records/runs/20261024-ident-protocol/ (PROTOCOL.md, lik.py),
        records/runs/20261027-ident-test-v5/work/sector_cache.json (uncommitted; hash-object 5ec09901ab51...)
writes only: records/runs/20261027-rule-floor/
```

## The head's brief (quoted verbatim)

> tracker #49. Read CLAUDE.md first. You are ratchet. Worktree: /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468 (HEAD 8b77aa7). Do not commit; do not write the tracker; do not touch any file outside your run folder records/runs/20261027-rule-floor/ (create it). Do not use `git add`. Other agents are writing in this worktree at the same time.
>
> **The question.** #29's identifiability result (records/runs/20261025-ident-test-v4/RESULTS.md, "k_look" table in §E2; protocol records/runs/20261024-ident-protocol/PROTOCOL.md) shows that with the plug-in rule, independent looks at the same start stop helping: at blur 0.03 the three-way error is 31.6% at k = 1 and still 14.5% at k = 100; at 0.1 it is 33% at k = 100. Protocol §5.5 item 1 says the plug-in rule takes the noisy start as exact, so the effective end noise is about σ²(I + J Jᵀ) with J the flow map's Jacobian over Δt, and the comparison is biased toward the hypothesis with the more contracting flow. Hypothesis (the head's): the floor belongs to the rule, not to the data. If so, a reader with blur near 0.03 (the present reader's rounding, #43) is not hopeless given enough looks or enough stands.
>
> **Build (in your run folder, standard library + the existing modules only).**
> 1. Reuse records/runs/20261024-ident-protocol/lik.py (Model, flow, predict_end, score_windows) and the package via its `_load` import at the v5 pins (the working tree at HEAD; print the blob ids of flow.py, polar.py, regions.py, worlds/flow_world.py as #29's driver does). Sector cache: records/runs/20261027-ident-test-v5/work/sector_cache.json (uncommitted copy; its git hash-object must be 5ec09901ab5199ccddd8946c2c515a40c839dfb9; print and check it; stop if it differs).
> 2. Three decision rules on one window (R0 noisy start, R1 noisy end, interval Δt = 0.25 as #29):
>    - plug-in (as #29's clock arm): s_X = |R1 − P_X(R0)|².
>    - linearised errors-in-variables: e = R1 − P_X(R0); J_X = ∂P_X/∂start at R0 by central differences in (r, h) (azimuth is conserved for lone cells, so work in (r, h) like lik.py); Σ_X = σ²(I + J_X J_Xᵀ); s_X = eᵀ Σ_X⁻¹ e + log det Σ_X. Decide argmin.
>    - Monte-Carlo marginal likelihood (reference, on a subset): p(R0, R1 | X) ≈ (1/M) Σ_m N(R1; P_X(s_m), σ²I) with s_m ~ N(R0, σ²I), M = 200, common random numbers across X; project samples onto the domain as lik.onto_domain does. Decide argmax.
> 3. Design A (looks at the same start): the 19 informative G starts of #29 (read them from records/runs/20261025-ident-test-v4/report.json or report.md; say where you got them), each of the three drawings as truth, blur σ ∈ {0.01, 0.03, 0.05, 0.1}, 400 draws per (start, truth, σ) (fewer if the budget forces it; say so), k ∈ {1, 2, 4, 8, 16, 32, 64, 100} by grouping consecutive draws as #29 did (sum the per-draw scores for plug-in and linearised; sum log marginals for MC). MC only at k = 1 and on at most 4 starts × 3 truths × 2 σ (0.03 and 0.1). Report pooled error with exact Clopper–Pearson 95% intervals.
> 4. Design B (pooling across stands): N independent stands, one window each, starts drawn from #29's D start distribution (protocol §6; reuse its sampler if it is in pilot.py / run_ident.py, else reimplement and say so), truth fixed per trial, N ∈ {1, 3, 10, 30, 100}, σ as above, 300 trials per (truth, σ, N) or fewer with the reason; rules plug-in and linearised; pooled score = sum over stands. Report error vs N.
> 5. Generation: use the package's `obelisk.flow.run` through the worlds module the same way #29's driver does (records/runs/20261025-ident-test-v4/run_ident.py; copy the minimal generating path, do not import the driver's gate logic), with your own seeds (state them). Blur: isotropic Gaussian on every record as #29.
>
> **Predictions first (binding lesson of this project).** Before any run, write `predictions.md` stating, for each design, rule and σ, what you expect in numbers (error at k = 1 and k = 100; error at N = 1 and N = 100), plus the two counter-results that would refute the hypothesis (for example: the linearised rule's floor is no lower; or the MC reference agrees with plug-in). Then STOP and report to the head with the path; the head commits predictions.md and the script in their own commit and tells you to run. Only then run. Your script prints `git rev-parse HEAD` and the sha256 of predictions.md at start.
>
> **Budget.** At most 90 minutes of compute on at most 5 workers (multiprocessing); the machine is shared; print progress. Cut draws before cutting designs, and record every cut.
>
> **Deliverable.** `records/runs/20261027-rule-floor/`: brief.md (this brief), predictions.md, rule_floor.py, output logs, results.json, RESULTS.md. RESULTS.md: §1 in plain words (no labels like k_look, σ, EIV in §1: say "blur", "looks", "the rule that takes the noisy start as exact", "the rule that allows for the start's own blur"); then the tables; what this establishes and what it does not (synthetic system only; quote W-030's recorded scope from theory/APPROVALS.jsonl word for word; the bar W-032 is Will's ruling and is not changed by this; no claim about real text; the linearised rule is not the protocol's rule and changes nothing in #29's record); what was not run; runtime accounting including startup. Cite tracker #49 in every file. End your report with one status line: `STATUS: <state>, <paths>, <what was not run>`.

## Boundaries

Nothing is adopted. Results are simulation on a declared synthetic system (W-030 scope). The rules tested here other than the plug-in rule are not the protocol's rules; nothing in #29's record or in PROTOCOL.md changes. Nothing in `package/`, in any other run folder or in either protocol is written.
