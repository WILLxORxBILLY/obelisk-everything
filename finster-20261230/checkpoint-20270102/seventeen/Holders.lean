import Mathlib
/-! `s` and `s'` are sure, so silent to each other. `s = p + a`: group A holds way `p` of the cell. `s' = p' + a'`: group B holds `p'`. The cell, A and B are silent to each other. -/
namespace Holders
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **Two groups apart can not hold two ways that are other to each other.** So the whole space of a cell is held once at most, and two that share a cell share one and the same way. -/
theorem held_once (sy : ∀ u v, b u v = b v u) (p p' a a' : V) (pa' : b p a' = 0) (p'a : b p' a = 0) (aa' : b a a' = 0) (sure : b (p + a) (p' + a') = 0) : b p p' = 0 := by
  simp only [map_add, LinearMap.add_apply, pa', aa', sy a p', p'a, add_zero] at sure; exact sure
/-- The ways are held with their comparing: what holds them compares as they do. -/
theorem same_comparing (sy : ∀ u v, b u v = b v u) (p p' a a' : V) (pa' : b p a' = 0) (p'a : b p' a = 0) (sure : b (p + a) (p' + a') = 0) : b a a' = b p p' := by
  simp only [map_add, LinearMap.add_apply, pa', sy a p', p'a, add_zero, zero_add] at sure; revert sure; generalize b a a' = x; generalize b p p' = y; revert x y; decide
end Holders
#print axioms Holders.held_once
#print axioms Holders.same_comparing
