import Mathlib
/-! Can a record mark one of the four ways as time? `h` the thing, `r` its record, `h + r` : they agree. All three are sure. -/
open Finset
namespace Twin
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
def T (a x : V) : V := x + b a x • a

/-- **Each way from "they agree" has a twin.** Just one of the thing and the record is other to the way `x`. The turn by that one changes
`x` into another way, other to `x`, and leaves the thing, the record and every comparison as they are. So nothing that is sure tells the two apart. -/
theorem twin (sy : ∀ u v, b u v = b v u) (se : ∀ u, b u u = 0) (h r x : V) (sil : b h r = 0) (way : b (h + r) x = 1) :
    ∃ a, (a = h ∨ a = r) ∧ T b a x ≠ x ∧ b (h + r) (T b a x) = 1 ∧ b x (T b a x) = 1 ∧ T b a h = h ∧ T b a r = r ∧
      ∀ u v, b (T b a u) (T b a v) = b u v := by
  have two : ∀ z : ZMod 2, z + z = 0 := by decide
  have hr : b r h = 0 := by rw [sy, sil]
  have keep : ∀ a u v, b (T b a u) (T b a v) = b u v := by
    intro a u v; unfold T; simp only [map_add, LinearMap.add_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, se, mul_zero, add_zero]
    rw [sy u a]; have : b a v * b a u + b a u * b a v = 0 := by rw [mul_comm]; exact two _
    linear_combination this
  have main : ∀ a, (a = h ∨ a = r) → b a x = 1 → T b a x ≠ x ∧ b (h + r) (T b a x) = 1 ∧ b x (T b a x) = 1 ∧ T b a h = h ∧ T b a r = r := by
    intro a ha hx
    have ah : b a h = 0 := by rcases ha with rfl | rfl; exact se _; exact hr
    have ar : b a r = 0 := by rcases ha with rfl | rfl; exact sil; exact se _
    have ne : a ≠ 0 := by rintro rfl; rw [map_zero] at hx; simp at hx
    unfold T; rw [hx, one_smul, ah, ar, zero_smul, add_zero, add_zero]
    refine ⟨fun e => ne (by simpa using e), ?_, ?_, rfl, rfl⟩
    · rw [map_add, way, map_add, LinearMap.add_apply, sy h a, sy r a, ah, ar]; decide
    · rw [map_add, se, sy x a, hx]; decide
  have s : b h x + b r x = 1 := by rw [← LinearMap.add_apply, ← map_add]; exact way
  have c : b h x = 1 ∨ b r x = 1 := by revert s; generalize b h x = y; generalize b r x = z; revert y z; decide
  rcases c with c | c
  · obtain ⟨p1, p2, p3, p4, p5⟩ := main h (Or.inl rfl) c; exact ⟨h, Or.inl rfl, p1, p2, p3, p4, p5, keep h⟩
  · obtain ⟨p1, p2, p3, p4, p5⟩ := main r (Or.inr rfl) c; exact ⟨r, Or.inr rfl, p1, p2, p3, p4, p5, keep r⟩

/-- **But one time can still come, as all four together.** A table of the ways 1, 2 (other to the thing) and 3, 4 (other to the record), kept by the
two exchanges, each single way lightlike: `d` within the first two, `f` within the last two, `e` across. If `0 < d`, `0 < f` and `d f < 4 e²`,
some step has a positive square, and the steps square to it are of the other kind: one time and three of space. Here in squares: -/
def sq (d f e : ℝ) (x : Fin 4 → ℝ) : ℝ := 2 * d * x 0 * x 1 + 2 * f * x 2 * x 3 + 2 * e * (x 0 + x 1) * (x 2 + x 3)

theorem in_squares (d f e : ℝ) (hd : 0 < d) (x : Fin 4 → ℝ) :
    sq d f e x = d / 2 * (x 0 + x 1 + 2 * e / d * (x 2 + x 3)) ^ 2 - (4 * e ^ 2 - d * f) / (2 * d) * (x 2 + x 3) ^ 2
      - d / 2 * (x 0 - x 1) ^ 2 - f / 2 * (x 2 - x 3) ^ 2 := by
  unfold sq; field_simp; ring
end Twin
#print axioms Twin.twin
#print axioms Twin.in_squares
