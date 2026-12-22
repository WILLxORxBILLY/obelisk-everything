tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #33–#47, #49–#78 and #80–#90 (merged), with #3, #4, #5, #8, #9, #12 and #79 named as not merged or pending.
# Merge record 1: main 779d15c → ca300ff (2026-10-28, on Will's word W-041)

```text
by: the head ("Obelisk head 2"), from the main checkout: git -C /Users/agent/Documents/obelisk/obelisk-repo merge --ff-only ca300ff
before: main 779d15c (the 2026-10-26 landing pass); main checkout on main, no tracked changes
after: main ca300ff (= the head branch claude/obelisk-head-2-a53011 at "Head batch 10 report: complete"); 335 commits
shared clone: /Users/Shared/obelisk-claude-review/repo main fast-forwarded to ca300ff; all branches fetched
not merged: claude/3d-explorer-33b46c (#79, the explorer; its own merge on Will's word after the grid-load check)
Will's word (verbatim, W-041): "Fast-forward main to the reviewed head at ca300ff, excluding the explorer's separate
  branch. This consolidates the recorded work; it does not approve pending scientific choices, activate protocols,
  authorize spending, or select a drawing. Preserve the known test failures and unavailable checks explicitly. Keep
  per-drawing or joint pace estimation available as an alternative—the decision to defer it is the head's
  preference, not a finding that alternatives are impossible."
```

## What landed

Every tracker issue from #33 to #90 except #79, as reviewed (each with review.md and a closed recheck, or the stated reason: #52 and #53 were reviewed by the head, being an audit and advice; #90 is an audit the head closed), plus #5's reader protocol v3.7 text (its decisions D1–D7 stay with Will), #35's references (queue item 6, proceeded on the head's pick), #39's v5 protocol amendments (NOT IN FORCE; queue item 7 stays with Will), and the records W-032 to W-040. #48 is a decision of Will's with nothing to merge and stays open.

## What this merge does not do (Will's qualifications)

It consolidates the recorded work. It does not approve any pending scientific choice (queue items 6–41 remain Will's), does not put any protocol in force (#39's v5 amendments, #85's first-real-check draft, #86's look-counting amendment and #88's code stay NOT IN FORCE; nothing enters `package/`), does not authorize spending (no reader call, no corpus download), and does not select a drawing (W-031 stands; the four drawings of W-040 stay in play; the tent is a working default only). Per-drawing or joint pace estimation stays available as an alternative to the head's deferral on item 39.

## Known failures and unavailable checks, preserved as they are

Measured at ca300ff in the head's worktree before the merge:
- `.github/scripts/test_claims_register.py`: 19 known failures (a missing sibling `experiments/register` folder in worktrees and the register's "stale" check), unchanged since before this session; `test_check_all.py`: 1 known failure (the pinned-outcomes fixture test); together 20 failed, 61 passed.
- `package/tests` (excluding `repository`): 181 passed, 1 known failure (`test_installed.py`), 2 skipped.
- `check_proofs.py` and `check_docs.py`: pass (neither compiles Lean nor checks external URLs).
- `check_all.py`: lanes core-python, worlds, viewer reading/build and context-offline are unavailable on this machine (not provisioned); the register lane is in its accepted known state; no failing lane; exit 2.
- `check_research.mjs` runs only with the external node modules (`OBELISK_NODE_MODULES`) and the resolve hook; it passed at #83's commit.
- Not viewed by anyone: the explorer's published page (not merged).

## Issues closed with this merge

#5 (text landed; decisions D1–D7 still Will's: left open as "awaiting Will"), #33–#47, #49–#78, #80–#90. Left open: #48 (Will's decision), #79 (its own branch), #3, #4, #8, #9, #12 (Will's decisions and earlier scope, untouched by this merge).
