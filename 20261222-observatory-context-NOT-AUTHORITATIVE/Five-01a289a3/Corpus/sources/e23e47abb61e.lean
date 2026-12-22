import Lean
open Lean.Grind
set_option autoImplicit false
namespace SignedReturn
open AddCommMonoid AddCommGroup
variable {V : Type} [AddCommGroup V]

def twiceP (A : V → V) (u : V) := u + A u

theorem square (A : V → V) (lin : ∀ u v, A (u+v) = A u + A v)
    (inv : ∀ u, A (A u) = u) (u : V) :
    twiceP A (twiceP A u) = twiceP A u + twiceP A u := by
  unfold twiceP
  rw [lin,inv]
  rw [add_comm (A u) u]

/-- No division, complex numbers, choice of basis or common weight. -/
theorem half (A H : V → V) (lin : ∀ u v, A (u+v) = A u + A v)
    (inv : ∀ u, A (A u) = u) (anti : ∀ u, A (H u) = -H (A u)) (u : V) :
    twiceP A (twiceP H (twiceP A u)) = twiceP A u + twiceP A u := by
  have fixed : A (twiceP A u) = twiceP A u := by
    unfold twiceP
    rw [lin,inv]
    exact add_comm _ _
  change (twiceP A u + H (twiceP A u)) + A (twiceP A u + H (twiceP A u)) = _
  rw [lin,anti,fixed]
  rw [add_assoc,add_left_comm (H (twiceP A u)),add_neg_cancel,add_zero]

#print axioms square
#print axioms half
end SignedReturn
