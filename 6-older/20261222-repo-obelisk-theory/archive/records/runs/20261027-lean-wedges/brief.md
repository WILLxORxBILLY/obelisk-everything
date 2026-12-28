# Brief (tracker #66)

```text
tracker: #66      owner: alpha-trion      reviewer: (named by the lead; not the owner)
worktree: /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468 (HEAD after a8c5aa0)
run folder: records/runs/20261027-lean-wedges/
```

Brief as received from the lead (summary of its binding parts; the full text is in the head's
session):

- Do not commit; do not write the tracker. Write only: a new module
  `theory/proofs/lean/Obelisk/Wedges.lean`, `check/WedgesAxioms.lean`, the registration
  (`theory/proofs/claim-map.json` and `CLAIM-MAP.md` with identical summaries,
  `theory/claims-bindings.json` unapproved, a `theory/proofs/reproduce.sh` step) as #51 and #59 did,
  and this run folder. Existing statements unchanged. Another alpha-trion instance writes
  `records/runs/20261027-drawing-evidence/` only.
- After registering, run `python3 -I .github/scripts/check_proofs.py` and
  `python3 -I -m unittest discover -s .github/scripts -p test_claims_register.py`. A new claim id
  changes the rebuild fingerprint, so the snapshot tests are expected to need a re-pin: do not edit
  the test; report the new count and hashes for the head.
- The fact: `package/src/obelisk/regions.py` `wedge_half_width(p) = arccos(1/R)`, R the cell's axis
  distance over the cone's section radius at its height: "every drawing's region outside K lies
  within this azimuth of the cell's". `components` groups cells by overlapping wedges and
  `drawing_rule` adds the groups' gaps because the groups' regions are disjoint outside K. #56's
  proposed loneness rule (`records/runs/20261027-neighbour-map/PROPOSED-RULE.md` step 1) uses wedge
  clearance as its exact test.
- Prove, in the existing encodings (`shadowOf`, `Sec`, `sweep`, `cone`, `slab`, `unionRule`):
  (1) for each drawing, every point of W(p) outside the closed cone has azimuth within
  arccos(1/R_p) of p's (say which condition was chosen and why it is the package's);
  (2) hence, if the wedges are disjoint, W(p) ∩ W(q) ⊆ cone;
  (3) hence the drawn volume for {p, q} is the sum of the two one-cell drawn volumes minus the
  cone's, for each drawing; extend to finite families with pairwise disjoint wedges if cheap.
  Record anything that fails with a witness. Kernel axioms only; no sorry.
- RESULTS.md §1 in plain words: what "wedge" means; what the theorem licenses for the package's sum
  and for the loneness rule's exact test; what it does not (motion during a window, tolerances).
  Cite tracker #66 everywhere. End with `STATUS: <state>, <paths>, <what was not run>`.
