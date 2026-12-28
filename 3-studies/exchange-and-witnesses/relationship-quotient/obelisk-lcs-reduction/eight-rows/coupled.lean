import Obelisk
namespace ThreeFamily
-- The three incidence constraints on a triangle force a common bit.
theorem coupled_triangle (a b c : Bool) (hab : a = b) (hac : a = c) : b = c := by
  exact hab.symm.trans hac
-- With one edge prescribed, every completion is uniquely determined.
theorem triangle_completion_unique (a b c x y z : Bool)
    (h : a = b ∧ a = c) (h' : x = y ∧ x = z) (same : a = x) :
    a = x ∧ b = y ∧ c = z := by
  rcases h with ⟨hab,hac⟩
  rcases h' with ⟨hxy,hxz⟩
  exact ⟨same,hab.symm.trans (same.trans hxy),hac.symm.trans (same.trans hxz)⟩
#print axioms coupled_triangle
#print axioms triangle_completion_unique
#print axioms Obelisk.recovery_iff_constant_on_fibres
end ThreeFamily
