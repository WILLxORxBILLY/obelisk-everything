# Main integration, 2026-10-22: every Claude branch onto main

```text
run: 20261022-main-integration
owner: Fable session cranky-wright-746521 (branch claude/cranky-wright-746521), on Will's instruction
  "just work from main ... i just want everything to be integrated so arkenos can pick up work when it
  is working and claude can respectively."
sequence: main fast-forwarded by Will to 84d151e (claude/cell-rulings-integration-e7ee06); then on this
  branch, 26e7948 merges claude/fervent-allen-e4b067 and 89ce97d merges claude/obelisk-work-01a70d;
  main is to be fast-forwarded to 89ce97d by Will (the shared checkout is not written by Claude sessions).
untouched: the arkenOS task branch under ~/Library/Application Support/arkenOS/worktrees (its one commit
  holds files under .arkenos/, which main ignores); the untracked theory/DECISIONS-20261022.md in worktree
  repo-work-741609 (pre-ruling approvals list; to be withdrawn by its owner; replacement at
  records/runs/20261022-cell-integration/DECISIONS-FOR-WILL-lean-items.md).
```

## Merge 1: claude/fervent-allen-e4b067 (lead session, dfca4be)

Brought in: `.claude/agents/*` (six agents), `records/runs/20261022-height-measurement/REPORT.md`,
`records/runs/20261022-lean-local-setup/RESULTS.md`, `records/runs/20261022-ratification-reader/{PROTOCOL,brief,review}.md`.
One conflict: `records/runs/20261022-what-occupies/FINDINGS.md` (add/add). Resolved with main's copy, which
carries §11 (sector rule); the lead's copy predates it. `CLAUDE.md`, `records/runs/README.md`, `DECISIONS.md`
and `review.md` were identical on both sides.

## Merge 2: claude/obelisk-work-01a70d (repo-work, 45d41b0)

Brought in: `.github/scripts/claims_register.py` (RULES claims carry an end line; CL-121 span 59–67),
`test_claims_register.py`, RULES.md E6 and TRACE.md pointing at TC-012 instead of the absent SECTION2-DRAFT.md,
CL-181 retired, CL-209 added. One conflict: `theory/CLAIMS.jsonl` (three hunks). Resolved row by row: main's
TC-020 rows kept (statuses, `tc_note`s, successor approvals W-016–W-029), repo-work's edits applied on top
(CL-121 carriers, CL-181 note and status, CL-209 row). A first pass had copied repo-work's unchanged
`approved` status onto CL-006, CL-101, CL-119, CL-120; corrected back to main's `retired` before commit.
The merged register script requires a binding for every claim-map id; `theory/claims-bindings.json` now binds
`cells` as proof-and-registration-only (no adoption asserted).

## Checks after the merges

- `python3 .github/scripts/claims_register.py check`: exactly the baseline diagnostics (two missing sibling
  indexes under `../experiments/register/`, and "CLAIMS.jsonl is stale"). `build` not run (never in a partial checkout).
- `python3 .github/scripts/check_proofs.py`: PASS.
- `python3 .github/scripts/test_claims_register.py`: 25 tests, 19 not passing. The same suite gives 18 errors at
  d5e4ccc (main before today) and at the repo-work branch, and 19 at 84d151e: every error is in `setUp`,
  copying a record tree (`RECORD_TREES`) that this checkout does not contain. Pre-existing environment gap, not
  a merge effect. Not fixed here.
- Lean not rebuilt after the merges: neither merged branch touches `theory/proofs/lean/`.
- Package tests still unavailable (no pytest on this account; see 20261022-cell-integration/RESULTS.md).
