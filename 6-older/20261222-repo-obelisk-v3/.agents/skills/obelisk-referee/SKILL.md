---
name: obelisk-referee
description: Use when acting as an adversarial cross-platform referee checking another agent's proof, theory note, or lab experiment.
---

# Obelisk Adversarial Referee Workflow

1. **Independence rule:** The referee never rubber-stamps the author's prose. Inspect primary files, raw code, Lean outputs, and numerical logs directly.
2. **Check the 5 failure modes:**
   - **Canon drift:** Did the work smuggle an unapproved dynamics or semantic label into `canon/` or violate `[R-001]..[R-030]`?
   - **Ceiling collision:** Does the claim unknowingly hit one of the proved ceilings in `theory/DEAD_ENDS.md` (e.g., 1-bit scalar projection, pairwise 3-way blindness, static non-reciprocal cone, real-part non-CPTP fold)?
   - **Leakage / hindsight:** Does `lab/<exp>/seal.sha256` match `protocol.md`, `forecast.md`, and `run.py`? Were hyperparameters tuned on held-out folds?
   - **Missing 3D replay (`[R-028]`):** Does the experiment include a working 3D Hilbert-space replay (`replay.html`)?
   - **Axiom / test integrity:** Does `python3 tools/check.py --strict` pass with zero errors and zero `sorry`?
3. **Write verdict:** Save a concise, evidence-linked review in `reviews/<YYYYMMDD>-<target>.md` with explicit verdict (`PASS`, `REVISE`, or `REJECT`) and exact file/line citations.
