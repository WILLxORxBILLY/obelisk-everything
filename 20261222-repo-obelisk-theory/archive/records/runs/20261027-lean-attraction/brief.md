# Brief (tracker #72)

```text
tracker: #72      owner: alpha-trion      reviewer: (named by the lead; not the owner)
worktree: /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468 (HEAD after a42fd89)
run folder: records/runs/20261027-lean-attraction/
```

Brief as received from the lead (summary of its binding parts; the full text is in the head's
session):

- Do not commit; do not write the tracker. Write only: a new module
  `theory/proofs/lean/Obelisk/Attraction.lean`, `check/AttractionAxioms.lean`, the registration
  (`claim-map.json` and `CLAIM-MAP.md` with identical summaries; `claims-bindings.json` unapproved;
  a `reproduce.sh` step; the covered-module list in `.github/scripts/check_proofs.py`, and the
  test's list if it pins the 18), and this run folder. Existing statements unchanged. Other agents
  write `records/runs/20261027-shared-bias/` and `records/runs/20261027-mixed-populations/`.
- After registering: `python3 -I .github/scripts/check_proofs.py` PASS;
  `python3 -I -m unittest discover -s .github/scripts -p test_check_proofs.py` OK;
  `python3 -I -m unittest discover -s .github/scripts -p test_claims_register.py` (a new claim-map
  id changes the count to 58 and the rebuild fingerprint; do not edit that test; report the new
  values for the head).
- The result: #30 (`records/runs/20261026-attraction-map/`), "two cells never push apart" under
  W-030's declared rule (each cell moves to shrink the drawn region fastest; speed law gradient),
  proved in prose after one formula fix. Find the exact statement, its hypotheses and the formula
  it rests on. (1) State it in the existing encodings (`shadowOf`, `Sec`, `sweep`; the pair's drawn
  volume as a function of the two positions; the pull as the negative gradient if a differentiable
  form exists in Lean, else a difference quotient or the monotonicity statement that carries the
  same content; say which and why). (2) Prove what the existing facts allow: first the apart
  corollary from `Wedges.lean` (no pull toward the other cell while the wedges are apart), then the
  overlapping case. (3) Record precisely what remains prose and why.
- Kernel axioms only; no sorry. RESULTS.md §1 in plain words (what "never push apart" means with a
  picture; what is checked by Lean and what is not; nothing adopted; W-030's recorded scope quoted).
  Cite tracker #72. End with `STATUS: <state>, <paths>, <what was not run>`.
