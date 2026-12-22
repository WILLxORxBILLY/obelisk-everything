# Brief: the interface closure problem

**tracker #226** (continued). Agent-written, 2026-11-14, by the worker session in worktree
`.claude/worktrees/obelisk-breakthrough-ff14e7` (branch `claude/obelisk-breakthrough-ff14e7`), on
Will's second pasted mission of 2026-11-14, "THE INTERFACE CLOSURE PROBLEM — CROSSING WITHOUT
LOSING PREDICTIVE SUFFICIENCY" (a paste; its text is not his typed wording). It opens with
"Continue tracker #226. Do not restart, repeat the existing classification, or expand
indiscriminately into more candidate laws." This session is a worker, not the head. It merges
nothing to `main` and edits no theory text, no rule file, no claims list and no existing Lean
module.

Checked numbers show the arithmetic is right; they do not show that any model here is Will's
theory. Everything here is candidate mathematics about stated encodings. Nothing is adopted, no
law is chosen, no boundary law is said to be nature's, and nothing gives a meaning to any word
of his.

## The one question

The first part of tracker #226 (`records/runs/20261114-surface-state/`, commit `1611b39e`)
classified when the records' readings of the surface are states. Two of its results are the
starting point:

- with a separate tally for each half of the whole board, no amount gets from one half to the
  other (S15, with its Lemma B);
- with the two halves lumped, amounts cross, but the count no longer tells the halves apart
  (S13, S14).

**Can real exchange across the boundary and a law of its own for the observer coexist, without
the observer knowing everything on both sides? If so, what is the least the observer must keep;
if not, how fast must what it keeps grow with the number of bands n?**

The mission asks for one of two outcomes: (A) a conserving two-sided model with exchange that is
not zero and an exact, much smaller state, with conditions that are necessary and sufficient; or
(B) a sharp impossibility result within a natural class of interactions, with the least
augmentation that repairs it. It asks that the assumptions causing the obstruction be named
precisely, and that what follows from conservation, from the observation map and from separately
assumed dynamics be kept apart.

## Scope and boundaries

- One extension of the earlier class, and no more: besides the records' links (one cast point
  moves one band), transitions in which both cast points move one band at once (paired
  transitions), which include a direct exchange across the surface row. The earlier class is
  treated as an instrument, not as fundamental.
- Requirements taken from the mission: the total is kept; rates read as rates are not negative;
  the two sectors act on each other both ways and not at rate zero; the observation loses
  information; it obeys a law of its own, possibly after a least augmentation; the two sides are
  not assumed identical or mirror images.
- The tool is the operator condition already established (the observation's kernel is carried
  into itself by the law). Exact finite algebra, proofs for general n and smallest examples are
  preferred to sweeps.
- The trivial answer (keep the whole pattern) is excluded.
- One investigator; at most one independent mathematical adversary.
- No install, download or outside service. Python is the repository's own virtual environment
  (numpy and scipy only), exact claims in rational arithmetic. Lean, if used, is compiled
  standalone against the main checkout's prebuilt library, as in the first part; no module is
  added to the tree (tracker #221, #222).
- Nothing is said about which boundary law holds, and the approved text is not edited.

## Inputs (read)

- `records/runs/20261114-surface-state/` at `1611b39e`: `STATEMENTS.md` (S13 to S16),
  `MATHEMATICAL_DERIVATION.md` (Lemma 0; section 5.3, Lemma B and Theorem 12; section 6),
  `VERIFICATION/` (`exact.py`, `probe_two_sides.py`, `check_sides_apart.py`), `review.md`.
- `theory/CURRENT-POSITION.md` (the approved text; item 4, the mirror, "gives the inside no
  meaning"); `theory/APPROVALS.jsonl` W-090.

## Deliverables (this folder)

- `STATEMENTS.md`: the statements alone, with every definition, for a reviewer to attack.
- `DERIVATION.md`: assumptions and proofs.
- `RESULTS.md`: the decisive result in plain words; the smallest example and counterexample; the
  least-state result; what follows from what; where it stops.
- `VERIFICATION/`: exact checks with planted errors; any Lean file.
- `REMAINING_OBSTRUCTION.md`: what is still in the way, stated without interpretation.
- `review.md`, `reviews/`: the adversary's report and what was done about each finding.

## Done when

Each statement has a written proof and an exact check that fails on a planted error; one
independent adversary has tried to break the statements and the findings are acted on; the work
is committed on the branch. Merging to `main` is the head's, on Will's word.
