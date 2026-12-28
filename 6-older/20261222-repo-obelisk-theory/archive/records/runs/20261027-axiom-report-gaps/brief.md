# Brief: close the axiom-report gaps in added reports (tracker #71)

Owner: alpha-trion. From the head session, 2026-10-27. Base: worktree `obelisk-head-handover-a8d468`,
HEAD `fca92de` at dispatch. No commit by the owner; no tracker writes.

Source: tracker #70, `records/runs/20261027-check-proofs-axioms/RESULTS.md` and `review.md`.
`check_proofs.py` pins 21 axiom-report gaps: 12 in the hash-locked Interior report (left alone), 8 in
added reports, one cross-module line.

1. Add `#print axioms` lines for Aperture `apertureA`; CircleSegment `segA`, `baseCap`,
   `volume_baseCap`; Lipschitz `relDepPlace`, `F`, `L`; RelDeparture `segA_eq_aOf` to their modules'
   check files (namespaced names confirmed against the claim map and the sources).
2. The line `Obelisk.volume_room` in `check/ConsequencesAxioms.lean` belongs to Geometry. Apply the
   rule that every line names a declaration of its own module: move it to Geometry's check file if
   one exists, else drop it and say what coverage `volume_room` then has.
3. Build what is needed, run `lake env lean check/<X>Axioms.lean` for each changed file; every line
   must name only `propext`, `Classical.choice`, `Quot.sound`. Save outputs here.
4. Remove the nine entries from `check_proofs.py`'s exception list and from
   `test_check_proofs.py`'s pinned list, update the asserted count, run `check_proofs.py` (PASS)
   and the test suite (OK). Confirm with `git diff --stat` that only the listed files changed.

Write scope: the five check files (and `check/GeometryAxioms.lean` only if it exists),
`.github/scripts/check_proofs.py` (exception list only), `.github/scripts/test_check_proofs.py`
(pinned list only), this folder. No Lean statement or proof changes; no claim-map change.
