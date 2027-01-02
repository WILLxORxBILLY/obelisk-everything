# Brief: own-target pilot (tracker #55)

```text
tracker: #55        owner: quintus-prime        reviewer: starscream (named in the issue; never the owner)
from: the head (session "Obelisk head"), 2026-10-27
worktree: .claude/worktrees/obelisk-head-handover-a8d468 (HEAD 7df024a when the brief was received)
rules: do not commit; do not write the tracker; write only inside records/runs/20261027-own-target-pilot/.
  Do not edit records/runs/20261027-real-motion-scope/ (#43, reviewed, awaiting merge) or
  records/runs/20261027-pairwise-reader/ (#50). Other agents work in this worktree.
```

The brief as received (lightly reflowed, wording kept):

tracker #55. Read CLAUDE.md first. You are quintus-prime. Do not commit; do not write the tracker; write only inside records/runs/20261027-own-target-pilot/ (create it). Do not edit anything in records/runs/20261027-real-motion-scope/ (#43, reviewed, awaiting merge) or records/runs/20261027-pairwise-reader/ (another instance of you is working there on #50). Other agents are working in this worktree.

**Context.** The real-motion scope (records/runs/20261027-real-motion-scope/SCOPE.md, §4 checks W, M, G1, G2; §5.3 adversary table rows 11–13; pilots v3 and v4: timescale_check_v3.py / _v4.py with predictions-v3.md / -v4.md and their outputs) tested its guards against stationary looks and straight drifts (constant speed, slowing, two-segment, bending). The adviser (#53, records/runs/20261027-meaning-lenses/ADVICE.md §1, §8 item 1, §9) points out the case the lenses find most likely in real writers: a stand that settles on a target of its own short of the surface, approaching a writer-specific departure d* > 0 and slowing to a stop there. That case has not been run. The adviser's unrun prediction: it passes the checks and its direction picks a drawing, like the slowing drifts.

**Task.**
1. Copy timescale_check_v4.py's machinery into `own_target_pilot.py` in your folder (import or copy; do not modify the original). Add an own-target adversary with at least two approach shapes: (a) exponential approach to d* along the stand's start-to-target line (step ∝ remaining distance, factor 0.6 per look as the reviewer's slowing drift used), target chosen per stand with d* drawn from a declared range (say 0.1–0.5 in departure units, in the direction the rule would move under the tent); (b) the rule's own motion (W-030, speed law gradient) but stopped at d*, i.e. the stand follows the true drawing's route and halts when departure reaches d*. Same starts, blur levels (0.01, 0.03), looks (3 and 6 dated looks → 2 and 5 windows), batch sizes and seeds convention as v4; the same checks W, M, G1, G2 and the same choice rule, unchanged. Report, per setting: how many batches name a drawing, which drawing, and the per-cell pass rates of each check; and for shape (b), whether the named drawing is the true one (it may be: the route is the true drawing's up to the stop).
2. The near-surface timing signature (#53 item 3): a table of step size per unit rule-time against departure, from the package's own lone-cell routes under both speed laws (`gradient`, `gradient_x_departure`), under each drawing, at three starts; just the numbers and a one-paragraph description of the signature a real look sequence would have to show to favour "lands" over "only approaches". No claim about real writers.
3. **Predictions first.** Write `predictions.md` (what you expect per setting in numbers; the counter-results), then STOP and report to the head with the paths; the head commits predictions.md and the script in their own commit and tells you to run; your script prints `git rev-parse HEAD` and the sha256 of predictions.md at start. Budget ≤ 30 minutes compute on ≤ 4 workers.
4. After the run: RESULTS.md: §1 plain words (no labels: say "a writer settling on a target of his own short of the surface"), tables, what it establishes and does not (synthetic; W-030's recorded scope quoted word for word from theory/APPROVALS.jsonl; nothing adopted), a drafted result-wording line for SCOPE §3.3 / row 12 (drafted here, not applied to SCOPE.md), what was not run. Cite tracker #55 in every file. End with `STATUS: <state>, <paths>, <what was not run>`.
