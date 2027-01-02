/- Is "every flat placement is at rest" no more than no names? Lean 4.15.0, core only.
1. `kept_force_is_zero`: a force at a point that the turn through that point keeps (f = -f) is zero. So the regular placement of a net whose
   symmetry turns each point round is at rest under any law that singles out nothing (Curie).
2. `names_free_but_moves`: a law that treats both ends of a chain of three points alike (springs of one rest length, read by lengths)
   goes with the mirror of the chain, and still a placement on the line (flat: a line is never bent) is not at rest. So no names does
   not give "every flat placement is at rest"; the placements of one net are not related by renamings. -/
theorem kept_force_is_zero (f : Int) (kept : f = -f) : f = 0 := by omega
/-- the force on the middle point of a chain p0 - p1 - p2 of two springs of rest length L -/
def mid (L p0 p1 p2 : Int) : Int := ((p2 - p1) - L) - ((p1 - p0) - L)
theorem names_free_but_moves :
    (∀ L p0 p1 p2 : Int, mid L (-p2) (-p1) (-p0) = - mid L p0 p1 p2) ∧ mid 2 0 2 4 = 0 ∧ mid 2 0 3 4 ≠ 0 := by
  refine ⟨fun L p0 p1 p2 => by simp only [mid]; omega, by decide, by decide⟩
#print axioms kept_force_is_zero
#print axioms names_free_but_moves
