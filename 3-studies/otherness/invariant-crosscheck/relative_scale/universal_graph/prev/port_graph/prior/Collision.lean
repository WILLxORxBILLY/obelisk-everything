import Mathlib.Algebra.Ring.CharZero
import Mathlib.Tactic.NoncommRing

namespace Obelisk.Collision
variable {D : Type} [Ring D] [NoZeroDivisors D] [CharZero D]

/-- Exactly the algebraic obstruction to uniqueness of the pair of roots. -/
theorem roots_iff :
    (∀ x y : D, x*x = y*y → x = y ∨ x = -y) ↔
    (∀ u v : D, u*v + v*u = 0 → u = 0 ∨ v = 0) := by
  constructor
  · intro h u v huv
    have e : (u+v)*(u+v) = (u-v)*(u-v) := by
      calc
        _ = (u-v)*(u-v) + (u*v+v*u) + (u*v+v*u) := by noncomm_ring
        _ = _ := by rw [huv,add_zero,add_zero]
    rcases h _ _ e with r|r
    · right
      apply add_self_eq_zero.mp
      rw [show v + v = (u+v)-(u-v) by noncomm_ring,r,sub_self]
    · left
      apply add_self_eq_zero.mp
      rw [show u + u = (u+v)+(u-v) by noncomm_ring,r,neg_add_cancel]
  · intro h x y e
    have k : (x-y)*(x+y) + (x+y)*(x-y) = 0 := by
      calc
        _ = (x*x-y*y)+(x*x-y*y) := by noncomm_ring
        _ = 0 := by rw [e,sub_self,add_zero]
    rcases h _ _ k with r|r
    · exact .inl (sub_eq_zero.mp r)
    · exact .inr (eq_neg_of_add_eq_zero_left r)

end Obelisk.Collision
#print axioms Obelisk.Collision.roots_iff
