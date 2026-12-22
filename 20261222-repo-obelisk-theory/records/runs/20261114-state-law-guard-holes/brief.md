# Brief: close the known holes in the State Law formula guard (tracker #220)

Agent-written by ratchet from the lead's brief, 2026-11-14. Owner: ratchet. Reviewer: not the owner (starscream, if the lead asks).

**Question.** `.github/scripts/check_state_law.py` compares every State Law formula in the companion documents with the
approved text (`theory/CURRENT-POSITION.md`) for the same left-hand side. On `main` (`5b0c7141`) it reports 27 formulas
compared, 0 differing. The review at `records/runs/20261114-carrier-reconciliation/review.md` (finding 5, and the notes on
the guard) and the builder's report list formulas it does not see or cannot compare. Close them.

**Holes.**
- a. Lean-style definitions with juxtaposed arguments and type annotations (RULES D7, D8; SIGNATURE Σ-F18, F20, F21).
- b. `theory/formalization/ONTOLOGY.json` (prose and formula fields) is not read.
- c. Reversed equations (the quantity on the right).
- d. Other spellings of the same quantity (Unicode and ASCII, subscripts, `L_3`, `L₃`, "L3 :=", "V equals", words for the
  operators), and formulas in tables, code spans, LaTeX `$...$` and diagram labels.
- Any further hole found by trying.

**Scope.** Check configuration only; adopts nothing. Edit only `.github/scripts/check_state_law.py`,
`.github/scripts/test_check_state_law.py` and this run folder. No document is edited: a hole that can only be closed by
a document change is reported with its line. No push.

**Deliver.** For each hole: a planted wrong formula that the guard on main misses, the fix, the same plant failing, and a
passing case in the same form; formulas compared before and after, per file; every newly seen formula equal to the
approved text's or listed as a real difference; no hand-kept count or hash; plain messages.
