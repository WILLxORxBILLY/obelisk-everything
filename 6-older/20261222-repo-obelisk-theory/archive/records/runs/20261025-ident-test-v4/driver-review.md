# Driver review: ident run v4 (tracker #29, second attempt)

Reviewer: starscream. Reviewed on the branch `claude/flow-test-run-f86d00` at edb3f71. Scope: only the lines changed from the v3 driver (reviewed in `records/runs/20261025-ident-test/driver-review.md`), plus lik.py's v4 change as the driver uses it.

**Verdict: pass.** The run may start as briefed. There is one advisory note about the wall-time count. It does not block the run.

## Findings

1. **The diff is exactly what the brief says (confirmed).** `run_ident.py` changes in three places: the docstring, the `SIDE_PINS` entry for lik.py (28d99db2b2fc → c94086e7cf8a), and `WALL_CAP = 2*3600 − 157` (157 s is kept as the named constant `V3_ATTEMPT_WALL`). `ident_report.py` changes in one docstring line. The pins match PROTOCOL v4 §13 (line 371) and §16. I recomputed the git blob hashes in the worktree: lik.py c94086e7cf8a, build_cache.py 9f6ead3aa121, `_load.py` c7c55fb3b956. `git diff 3a53aa4 edb3f71 -- package/` is empty, so the package blobs are unchanged.

2. **The lik.py v4 change leaves the driver's interface alone (confirmed).** `git diff 3a53aa4 20830bb -- lik.py` touches only three things: the body and docstring of `route_distance`, a new module constant `ROUTE_MAX_STEPS`, and one docstring line in `score_windows`. The driver uses these lik names: `DRAWINGS`, `Model`, `SectorCache`, `_MEMO`, `bound_exhausted`, `decide`, `exact_grad`, `onto_domain`, `predict_end`, `predict_landing`, `score_landing`, `score_windows`, `to_rh`, `to_xyz`. None of them changed in signature or output. The driver never calls `route_distance` directly; it reaches it only through `score_windows`, which still returns a float per arm. Adversarial check on the new loop: could it run forever? `flow` returns status `"arc"` only after it has appended at least one step, so `steps` grows on every pass, and the loop is also bounded by `ROUTE_MAX_STEPS`. It cannot hang. Whether the stopping rule is scientifically right was reviewed in `review-v4.md` and is not re-judged here.

3. **The reduced wall cap is acceptable against §9.4 (confirmed).** §9.4 caps one run at 2 h of wall time. A cap of 7043 s is stricter, and it implements the lead's instruction that the v3 attempt's time counts against Will's two hours. One thing to note: §16 says the wall cap is "unchanged", and the brief says so too in its "Why a second attempt" list. The protocol's cap is indeed unchanged; this run applies a stricter one on top. The brief's driver section states 7043 s correctly, so nothing needs fixing before the run.

4. **Advisory: the 157 s undercounts the v3 attempt's computer time by a few seconds, and leaves out the startup and side work (standing check on startup accounting).** `t_start` is set when `Run` is built. That is after the imports, the pin and gate checks, and the out/ check, and before the closing state dump and `report.write`. In my MINI run the whole process took 79.4 s but the driver logged 74.5 s, so about 5 s fell outside the clock. In the v3 log, the time from `RUN start` (14:23:58) to the closing CPU line (14:26:36) is already 158 s, before startup is added. The v3 attempt therefore used about 160–165 s of wall time, not 157. Separately, the diagnostic and verification computations (`diag_f1.py`, `route_check.py`, the v4 pilot) also used computer time and are not counted. That is the lead's reading of "two hours" to make, not the driver's. RESULTS.md should state the total as "≥ 157 s driver wall (process wall slightly more) + this run", and mention the uncounted side computations, instead of a single exact figure. A few seconds against a 2 h cap is immaterial, since the estimate is about 29 min.

## What I ran

- `diff` of both driver files against the v3 copies; `git hash-object` on the three side files; `git diff 3a53aa4 edb3f71 -- package/` (empty); `git diff 3a53aa4 20830bb -- lik.py`; a grep for every `lik.` name the driver uses.
- `/usr/bin/python3 records/runs/20261025-ident-test-v4/run_ident.py check` → `check: OK`, `gate: OK`.
- `... selftest` → `SELFTEST PASS`. It refused a wrong package pin, a wrong lik.py pin and a failed gate row. It showed the S1 counts as 26 and ≤152 / ≥819, caught the F3 leaks, and enforced the pool timeout and wall cap.
- One MINI run (`OBELISK_IDENT_MINI=1`, scratch dir outside the repo, dev seeds 7000–7002, mini27 keys): COMPLETE, driver wall 74.5 s, process 79.4 s. Results: V1(a) 200/200 nodes equal; V1(b)–(d) within bounds; F1 passed (336 bounds, 223 separated, 0 violations); phases J1–J7 ran. The worktree is unchanged apart from the untracked `records/runs/20261025-ident-test/work/`, which was there before I started.

## Not checked

- I did not run the real run and did not use the run's keys. The MINI starts are default-range and shallow, so they barely reach the new floor-following branch of `route_distance`.
- I did not re-review the scientific merit of the v4 route rule (that is `review-v4.md`) or the parts of the driver unchanged since the v3 driver review.
- I did not check the brief's other prose beyond the wall-cap statement.
