# Brief (tracker #51)

```text
tracker: #51      owner: alpha-trion      reviewer: (named by the lead; not the owner)
worktree: /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468 (HEAD 8b77aa7)
run folder: records/runs/20261027-lean-heredity/
```

Brief as received from the lead (summary of its binding parts; the full text is in the head's
session):

- Do not commit; do not write the tracker. Write only: a new module
  `theory/proofs/lean/Obelisk/Heredity.lean`, a new `theory/proofs/lean/check/HeredityAxioms.lean`,
  the import line in `theory/proofs/lean/Obelisk.lean` if that is how modules are registered
  (check 7708f8a), and this run folder (brief.md, RESULTS.md, build logs). Do not change any
  statement in WeekFacts.lean or NeverRaisesInstances.lean. Do not touch the claim map or
  claims-bindings (the head registers after review, #42 pattern). Other agents work in this worktree.
- The fact: `package/src/obelisk/regions.py`, module docstring "Covered cells": `essential` drops any
  cell lying in another cell's region because "all three drawings are hereditary: the tent because a
  convex hull containing p contains conv(K ∪ {p}); the sweep, #17 F1; the sector, because p's fan lies
  in o's fan and s_p ≤ s_o". Prove for the tent (`shadowOf`) and the sector (`Sec`):
  1. `shadowOf_hereditary` and `shadowOf_cone`;
  2. `Sec_hereditary` and `Sec_cone`, under whatever slab/domain hypotheses are needed (witness and
     restricted statement if heredity fails outside the domain);
  3. for each drawing W, `unionRule W (insert p' Y) ⊆ unionRule W (insert p Y)` whenever p' ∈ W p (a
     covered cell adds nothing), and the volume corollary if one line;
  4. optional, only if one-cell closed-form volumes exist as Lean statements: the tent's and the
     sweep's one-cell gap strictly increasing along a ray from A (the W-021 criterion); otherwise
     "not attempted: no Lean closed form" and the paper argument in four lines.
- Rules: build with `lake build`; `lake env lean check/HeredityAxioms.lean`; only propext,
  Classical.choice, Quot.sound; no sorry, admit or axiom. Save both logs here. RESULTS.md: plain-words
  §1, each fact with Lean name and status, hypotheses, relation to the package's `essential` (tolerance
  `tol = 1e-10` and snapping are not in Lean). Cite tracker #51 in every file.
