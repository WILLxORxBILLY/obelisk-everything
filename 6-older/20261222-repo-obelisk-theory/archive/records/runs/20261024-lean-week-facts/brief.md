# Brief (copied by the owner from the lead's dispatch, 2026-10-24; tracker #23)

From the lead session "Obelisk main takeover" to an alpha-trion worker session:

Deliverable: short Lean statements, with proofs where elementary and `sorry`-free, beside the
existing candidate-rule development, for the facts this week's packets proved in prose, so that
Will's pictures rest on checked statements. None is adopted; mark each as a candidate-rule fact in
its docstring. Take the corrected wording from `records/runs/20261023-research-packet-review/review.md`.

1. #19 T1: per-cell region star-shaped about A under tent, sector and sweep, hence the union with
   the cone; the reach formulation if natural, otherwise star-shapedness alone.
2. #17 F1: the point straight below a cell (within the slab) lies in its sweep, the sweep is
   hereditary, so lowering a cell never enlarges the sweep union. Only the ⇐ half of F4; the
   converse must not be stated as a theorem.
3. #18 T2(c): the sector is the largest region within the cell's fan of directions AND within its
   own distance from A (both conditions; review F1).
4. #18 T3, near half: for a cell nearer A than √2, K ∪ Sec(p) is not convex (or the tent is not in
   the sector); `shadowOf_subset_Sec` covers the far half.
5. #19 T3: the Lorentzian pairing equals the adopted pairing with one argument reflected; the
   carved region is the mirror image; volume equality as a corollary if the machinery is present.
6. #17 F2: the sign of the tent's one-cell derivative in depth, only if the one-cell closed form
   exists in Lean; otherwise a stated conjecture in a comment.

Not to be formalized: the dynamics packet #20 (W-030 is a declared synthetic law for test worlds,
not theory). Method: new file beside CellRules.lean, added to the build; axiom check on every new
theorem (only propext, Classical.choice, Quot.sound); no sorry/admit/axiom; weaken no existing
statement; unprovable items stated as `-- conjectured, not proved` outside the build. Run record
here; starscream review; separate commits for Lean and record; do not merge; tracker to "in review".
