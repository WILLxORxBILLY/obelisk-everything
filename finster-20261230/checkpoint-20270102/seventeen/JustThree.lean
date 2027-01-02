import Mathlib
/-! Directions: told-apart things, each two other.  If what two of them make (`x + y`) is a direction again, there are just three. Any world, any size. -/
namespace JustThree
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- Nothing is other to `x`, to `y` and to what they make. -/
theorem no_fourth (x y v : V) (hx : b v x = 1) (hy : b v y = 1) : b v (x + y) = 0 := by rw [map_add, hx, hy]; decide
theorem just_three (se : ∀ u, b u u = 0) (W : Set V) (other : ∀ u ∈ W, ∀ v ∈ W, u ≠ v → b u v = 1) (made : ∀ u ∈ W, ∀ v ∈ W, u ≠ v → u + v ∈ W)
    (x y : V) (hx : x ∈ W) (hy : y ∈ W) (n : x ≠ y) : W = {x, y, x + y} ∧ x + y ≠ x ∧ x + y ≠ y := by
  have x0 : x ≠ 0 := by rintro rfl; have := other 0 hx y hy n; simp at this
  have y0 : y ≠ 0 := by rintro rfl; have := other x hx 0 hy n; simp at this
  refine ⟨Set.ext fun v => ⟨fun hv => ?_, ?_⟩, by simpa using y0, by simpa using x0⟩
  · by_contra h
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at h
    have e := other v hv _ (made x hx y hy n) h.2.2
    rw [no_fourth b x y v (other v hv x hx h.1) (other v hv y hy h.2.1)] at e; exact absurd e (by decide)
  · rintro (rfl | rfl | rfl); exacts [hx, hy, made x hx y hy n]
end JustThree
#print axioms JustThree.no_fourth
#print axioms JustThree.just_three
