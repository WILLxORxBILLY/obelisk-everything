# Brief: pin the Boundary-Cone Dynamics package and test its main claim once (tracker #194)

Agent-written 2026-11-12 by the Claude Code session `58aa4fb9` (a worker session Will opened that day; not lead), which is also the owner of this run. Nothing here is adopted.

**On whose word.** Will, to that session, answering "Pin the package untouched and run the one test of its main claim?": "Yes, pin and test" (also the label of the reply button offered; typed or clicked is not shown by the session's transcript). Ledger row `dec-20261112-58aa4fb9-pin-and-test`.

**Question.** The package's headline (its Part 3, sections 2.3, 2.4 and 2.6) is that an opposing cast, by itself, with no budget and no directed term, produces a lasting cycle. Is that so in the package's own model, away from the single setting and the single step size at which the package ran it?

**Why this question and not another.** The working agreement's duty: before building on a premise, run the cheapest test that could show it wrong and tell Will the result before the next step. Everything else the package offers about opposition (deadlock, erosion, the three tests that tell mechanisms apart) is of interest whether or not it cycles. The cycle is the one claim that, if it failed, would change what is worth taking in. In the package it rests on one run on its 64-patch cone (opposer return 1.4, erosion 12, start "built", period 0.55); its own one-patch runs without a budget only deadlocked or died down, and its one-patch cycle used a budget of 0.3.

**Scope.**
1. Pin: byte copies of the eleven files, with hashes and a provenance note, at `research/handoffs/boundary-cone-dynamics-20261112/`.
2. `patch_scan.py`: the one-patch model written out from the package's equations and checked against the package's code; a scan over the opposer's return and the erosion gain, with no budget and with budget 0.3, from two starts, by an adaptive stiff solver at tight tolerances to T = 200, comparing the swing in two late windows; and the package's own fixed-step method at its step and at a quarter of it on the cells found to cycle.
3. `cone_rerun.py`: the package's own cone code, imported unchanged, on the claimed run as delivered, at half and a quarter of the step, over three times the horizon, at nearby settings, and from the package's other starts.

**Boundaries.** The pinned files are not edited. Nothing is fitted and no data is opened. Not in scope: sorting the package claim by claim against C-040 to C-075; any formal record or Lean; theory text, approvals, claims; check configuration; rotation and the direction of the loop; the fourth report's "closed law" (v3), which is a different and larger model; any commit.

**Inputs.** `research/handoffs/boundary-cone-dynamics-20261112/obelisk_testbed_v2.py` (sha256 in that folder's `CHECKSUMS.sha256`), read in full before it was imported: NumPy and SciPy only, no file, network or process calls. Python: `package/.venv/bin/python` (3.12.16, NumPy 2.5.4, SciPy 1.18.1), run with `-I`. The package reports Python 3.13 on the MacBook.

**Deliverable.** `RESULTS.md` here: what the test establishes, what it does not, how to reproduce. Reviewer: starscream, not yet run.
