# Brief: the cost of the interface at finite accuracy

**tracker #226** (third part). Agent-written, 2026-11-14, by the worker session in worktree
`.claude/worktrees/obelisk-breakthrough-ff14e7` (branch `claude/obelisk-breakthrough-ff14e7`), on
Will's third pasted mission of 2026-11-14 (a paste; its text is not his typed wording). It opens
"Tracker #226: the new exact interface-closure bounds are valuable. Before extending them, conduct
a focused prior-art audit against lumpability, observability rank, Krylov subspaces, minimal
realization, and conservative network transport." This session is a worker, not the head. It
merges nothing to `main` and edits no theory text, no rule file, no claims list and no existing
Lean module.

Checked numbers show the arithmetic is right; they do not show that any model here is Will's
theory. Everything here is candidate mathematics about the records' encoding (amounts on the cells
of the whole board, whose second half is the mirror image of the places; the approved text says
that mirror "gives the inside no meaning"). Nothing is adopted, no law is chosen, and nothing says
which boundary law holds. The mission says: "Preserve all approved physical meanings. This is a
mathematical investigation, not permission to choose the boundary's constitutive law."

## What the mission asks, in order

1. **A prior-art audit first**, against five literatures: lumpability, observability rank, Krylov
   subspaces, minimal realization, conservative network transport. The second part
   (`records/runs/20261114-interface-closure/`, commit `4fc117b5`) made no literature search and
   said so. This audit is the mission's word for one. Queries carry generic mathematical terms
   only: no name of the project, of Will, or of any file.
2. **One new question.** The exact cost found in the second part grows linearly with the number
   of bands (2n − 1 numbers with single moves, about n with paired moves). *Does it remain large
   when prediction is required only to finite accuracy over a fixed horizon?*
   - Use the generators of the second part (laws the same all along the surface; the level laws
     with paired moves; the exact paired examples). No generic diffusion unless it follows from
     those laws.
   - Construct the finite-horizon observability operator; calculate or bound its singular values;
     say whether its approximate rank is bounded independently of the number of bands, and whether
     paired moves change the rate of compression.
   - Compare three things and keep them apart: exact closure; prediction to finite accuracy; the
     least a dynamically reusable state must carry. A precomputed encoding of the output
     trajectory is not an autonomous state.
   - One theorem: either the exact cost becomes practically negligible under stated assumptions,
     or the interface keeps an obstruction that does not vanish.
3. **Audit the corrected paired-move examples** of the second part before the sharp bounds are
   treated as final.
4. "One problem. One proof. One adversarial review. Distinguish classical realization theory from
   any genuinely new interface-specific result."

## Scope and boundaries

- One problem (item 2), one main theorem with its proof, one independent adversarial review at
  the end. The prior-art audit and the audit of the paired examples are separate deliverables,
  not reviews of the new theorem.
- No install and no download of software. Reading the literature is allowed by the mission; pages
  are read, nothing is uploaded, and nothing about the project is sent out. Python is the
  repository's own virtual environment (numpy, scipy). Exact claims in rational arithmetic where
  the claim is exact; singular values and trajectories in floating point, said so each time.
- What "finite accuracy" means is stated before any number is computed: which patterns, which
  error, which horizon. The answers differ with those choices and the differences are reported,
  not hidden.
- Nothing is said about which boundary law holds. Where an answer depends on the law, the
  dependence is the result.

## Inputs (read)

- `records/runs/20261114-interface-closure/` at `4fc117b5`: `STATEMENTS.md` (I1 to I9),
  `DERIVATION.md`, `REMAINING_OBSTRUCTION.md`, `review.md`, `VERIFICATION/` (`board.py`, `laws.py`,
  `check_minimal_state.py`, `paired_depth_examples.py`, `InterfaceClosureLemmas.lean`).
- `theory/CURRENT-POSITION.md` (item 4, the mirror).

## Deliverables (this folder)

- `PRIOR_ART.md`, with the scouts' notes in `prior_art/`: for each statement of the second part,
  what is classical, what is a known technique applied, and what was not found.
- `PAIRED_AUDIT.md` and `VERIFICATION/audit_paired.py`: an independent recomputation of the paired
  examples and of what the sharp bound rests on.
- `STATEMENTS.md`, `DERIVATION.md`: the definitions, the theorem and its proof.
- `RESULTS.md`: the answer in plain words, with the comparison of the three notions.
- `VERIFICATION/`: the computations (singular values, ranks, reduced states) and checks.
- `review.md`, `reviews/`: the one adversarial review and what was done about it.

## Done when

The prior-art audit is written with its sources checked; the paired examples are recomputed by
code that shares nothing with the second part's; the theorem has a written proof and numerical
checks that can fail; one independent adversary has tried to break it and its findings are acted
on; the work is committed on the branch. Merging to `main` is the head's, on Will's word.
