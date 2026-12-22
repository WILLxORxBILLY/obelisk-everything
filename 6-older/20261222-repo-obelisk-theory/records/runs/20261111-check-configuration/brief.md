# Brief: check configuration (tracker #149)

Agent-written 2026-11-11 by the Claude Code session `e13cf057`, acting as lead for the bookkeeping fixes on Will's click "Yes, this one" (ledger `dec-20261111-e13cf057-lead-for-bookkeeping-click`). Owner: ratchet. Reviewer: starscream. Nothing here adopts anything; a passing check adopts nothing.

## The question

Three checks fail for reasons that are configuration, not content. Fix the configuration so that what still fails is a real failure with a named cause.

## Scope (rows of `records/runs/20261111-order-and-watch/RECONCILIATION.md`)

1. **Row 1.** `node .github/scripts/check_research.mjs` fails with 10 link errors, and the documentation link lane of `python3 .github/scripts/check_all.py` (`check_docs.py`) reports 26 missing targets, in seven run-folder files that are saved copies of text written for a theory file and keep theory-relative links. The seven: `records/runs/20261110-angle-test-out/{FINAL-APPEND-BLOCK.md,LINE-TABLE.md,SUPERSEDED-ADDITIONS.md}`, `records/runs/20261110-fixed-cells/SUPERSEDED-ADDITIONS.md`, `records/runs/20261111-cell-pixel-expression/{CURRENT-POSITION.PROPOSED.md,LINE-TABLE.md,SUPERSEDED-ADDITIONS.md}`. Run records are immutable: do not edit them. Make both checks handle these files by a declared list (each entry naming the file and the folder its links are relative to), so that a link in them is resolved against the theory folder it was written for and still fails if the target is missing there. Do not exclude by name pattern.
2. **Row 51.** The render-guard test (`test_research.mjs`, test 6, "only the listed refresh blocks may carry theory values") fails because its allow-list lacks `tc032Refresh`, `tc034Refresh`, `tc036Refresh`, `tc037Refresh`. Add each name only after reading the block and confirming it is a genuine refresh of the same kind as those already listed; say what you checked for each.
3. **Row 3, configuration part only.** `check_all.py`'s core-python lane reports UNAVAILABLE because the system Python is 3.9. If `package/.venv/bin/python3` exists and satisfies the lane, point the lane at it; if it does not exist, change nothing and say so. No installs, no downloads.

## Boundaries

- Do not touch the claims register, `claims_register.py`, its tests or its pins (rows 4 to 6 wait on Will, tracker #48). Do not run `claims_register.py build`.
- Do not touch `check_proofs.py`, `theory/`, `CLAUDE.md`, `AGENTS.md`, `.claude/agents/`, or any run record other than your own run folder.
- No commit, no push, no install, no download. Never set `OBELISK_FETCH_CACHE`.
- Whether `check_all.py` or `make check` is the gate, and when it must run, is Will's; do not write a rule.
- Other sessions share this checkout. Edit only the check scripts and their tests named above.

## Deliverable

In `records/runs/20261111-check-configuration/`: `RESULTS.md` (findings first; before and after for each check, with the commands and their output saved as logs; each remaining failure of `check_all.py` named with its cause and whose it is; what was not run), and any test you add beside the script it tests. Cite tracker #149. End your report with one status line.
