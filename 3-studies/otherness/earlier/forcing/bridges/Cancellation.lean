import Names

/-! Two tests for a proposed passage from port responses to signed records.
The reduction study supplies Names.lean and its dependencies.
The first two theorems concern literal exchanges and adding or cancelling
the same context on both sides. Repetition cancellation is a further step.
The final theorem is a separate consequence of the candidate port law.
No identification of port responses with bracket readings is assumed. -/
namespace Forcing.Reconstruction.Copies

def signedTotal (v : Bag) : ℤ := v 0 + v 1 + v 2 + v 3

/-- The parity of the total number of records survives every move. -/
theorem paired (z a b : Bag) :
    (signedTotal (a+b) + signedTotal (a-b)) % 2 = (signedTotal (z+H a) + signedTotal (z+H b)) % 2 := by
  simp [signedTotal,H]
  omega

/-- Parity distinguishes one is-record from the empty record, even though
    their doubles agree in parity. -/
theorem separated :
    2 * signedTotal isMark % 2 = 2 * signedTotal 0 % 2 ∧ signedTotal isMark % 2 ≠ signedTotal 0 % 2 := by
  decide

end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.paired
#print axioms Forcing.Reconstruction.Copies.separated
namespace Obelisk.One
/-- At a fixed pole and probe, the other anchor is recoverable. -/
theorem shared_pole {P : Type} {S : Op P} (h : Axiom S)
    {a b x y : P} (ab : a ≠ b) (ax : a ≠ x) (ay : a ≠ y) :
    s S a x b = s S a y b ↔ x = y := by
  have t := (axiom_iff S).mp h
  constructor
  · intro g
    apply ((t.contact ax ay (.inl rfl) (.inl rfl) b).mp ?_).resolve_right ab.symm
    rw [← g,t.twice]
  · rintro rfl; rfl
end Obelisk.One
#print axioms Obelisk.One.shared_pole
