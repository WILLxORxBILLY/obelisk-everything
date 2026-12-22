# Brief (tracker #59)

```text
tracker: #59      owner: alpha-trion      reviewer: (named by the lead; not the owner)
worktree: /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468 (HEAD after a4c5e2b)
run folder: records/runs/20261027-lean-admissibility/
```

Brief as received from the lead (summary of its binding parts; the full text is in the head's
session):

- Do not commit; do not write the tracker. Write only: a new module
  `theory/proofs/lean/Obelisk/CellAdmissibility.lean` (or additions that change no existing
  statement), its `check/` axioms file, the registration in `theory/proofs/claim-map.json` and
  `CLAIM-MAP.md` (identical summaries), `theory/claims-bindings.json` (unapproved), a
  `theory/proofs/reproduce.sh` step, and this run folder. Statements in WeekFacts.lean,
  NeverRaisesInstances.lean, Heredity.lean and CellRules.lean unchanged. Other agents work in this
  worktree; check `git status` before and after.
- Problem (#52 item 13, `records/runs/20261027-assumption-audit/AUDIT.md`): NeverRaisesInstances.lean
  quantifies admissible cells over the slab, which includes cone points and off-axis points at
  height 1; the theory's cell domain is outside the cone and height < 1 (W-016, W-020). The
  claim-map summary of never-raises-instances says "in any configuration".
- Task: (1) state the cell domain as a set `cellDom` (outside the closed cone, 0 ≤ h < 1, inside the
  slab) and prove the cell-domain version of each never-raises / contains-targets /
  neighbour-separates result that quantifies over the slab, by restriction where it applies, with
  the refutation witnesses checked to lie in `cellDom`, or by re-proof; record each as proved /
  follows by restriction / witness in cellDom / not attempted. (2) Fix the claim-map wording
  identically in both files; add claim `cell-admissibility` registered as #51 did (status proved;
  bindings unapproved; reproduce.sh step; cross-reference from never-raises-instances). (3) `lake
  build` the module, axioms check, `python3 -I .github/scripts/check_proofs.py` PASS,
  `python3 -I .github/scripts/claims_register.py check` (never build; "stale" expected).
  RESULTS.md §1 in plain words. Cite tracker #59 everywhere.
