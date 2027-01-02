import Mathlib
/-! Five things each two other are five corners. `w` is the sure one, 1..4 are open. `e i` is the way from `w` to corner `i`.
Square of each way to `w`: `α`. Square of each link between open corners: `β`. So `e i · e j = α - β/2`. -/
namespace OneTime
noncomputable def sq (α β a b c d : ℝ) : ℝ := α * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) + 2 * (α - β / 2) * (a * b + a * c + a * d + b * c + b * d + c * d)

/-- a way to a corner has square α, a link between two open corners β -/
theorem lengths (α β : ℝ) : sq α β 1 0 0 0 = α ∧ sq α β 0 0 0 1 = α ∧ sq α β 1 (-1) 0 0 = β ∧ sq α β 0 1 0 (-1) = β := by
  unfold sq; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- **The sum of the four ways, and the three pairings of the open corners, are four axes at right angles.** -/
theorem in_axes (α β t x y z : ℝ) :
    sq α β (t + x + y + z) (t + x - y - z) (t - x + y - z) (t - x - y + z) = (16 * α - 6 * β) * t ^ 2 + 2 * β * (x ^ 2 + y ^ 2 + z ^ 2) := by
  unfold sq; ring

theorem all_steps (a b c d : ℝ) : ∃ t x y z, a = t + x + y + z ∧ b = t + x - y - z ∧ c = t - x + y - z ∧ d = t - x - y + z :=
  ⟨(a + b + c + d) / 4, (a + b - c - d) / 4, (a - b + c - d) / 4, (a - b - c + d) / 4, by ring, by ring, by ring, by ring⟩

/-- one time and three of space, exactly when `β (8 α - 3 β) < 0`; all links alike (α = β) never; each way to `w` lightlike (α = 0) always -/
theorem one_time_iff (α β : ℝ) : (16 * α - 6 * β) * (2 * β) < 0 ↔ β * (8 * α - 3 * β) < 0 := by
  constructor <;> intro h <;> nlinarith
theorem alike_never (β : ℝ) : ¬ β * (8 * β - 3 * β) < 0 := by nlinarith [sq_nonneg β]
theorem lightlike_always (β : ℝ) (h : β ≠ 0) : β * (8 * 0 - 3 * β) < 0 := by nlinarith [sq_pos_of_ne_zero h]

variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)

/-- the three pairings as words: silent to `w`, silent to J (the sum of all five), each two other; and the two halves of a pairing differ by what is kept -/
theorem three_words (se : ∀ u, b u u = 0) (w : V) (v : Fin 4 → V) (ow : ∀ i, b (v i) w = 1) (o : ∀ i j, i ≠ j → b (v i) (v j) = 1) (J : V)
    (hJ : w + v 0 + v 1 + v 2 + v 3 = J) :
    (b (v 0 + v 1) w = 0 ∧ b (v 0 + v 2) w = 0 ∧ b (v 0 + v 3) w = 0) ∧
    (b (v 0 + v 1) (v 0 + v 2) = 1 ∧ b (v 0 + v 1) (v 0 + v 3) = 1 ∧ b (v 0 + v 2) (v 0 + v 3) = 1) ∧
    (b (v 0 + v 1) J = 0 ∧ b (v 0 + v 2) J = 0 ∧ b (v 0 + v 3) J = 0) ∧ (v 0 + v 1) + (v 2 + v 3) = J + w := by
  have tw : ∀ x : V, x + x = 0 := fun x => by rw [← two_smul (ZMod 2) x, show (2 : ZMod 2) = 0 by decide, zero_smul]
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [map_add, LinearMap.add_apply, ow]; decide
  · simp only [map_add, LinearMap.add_apply, se, o 0 2 (by decide), o 1 0 (by decide), o 1 2 (by decide), o 0 3 (by decide), o 1 3 (by decide), o 2 0 (by decide), o 2 3 (by decide)]; decide
  · subst hJ; simp only [map_add, LinearMap.add_apply, ow, se, o 0 1 (by decide), o 0 2 (by decide), o 0 3 (by decide), o 1 0 (by decide), o 1 2 (by decide), o 1 3 (by decide), o 2 0 (by decide), o 2 1 (by decide), o 2 3 (by decide), o 3 0 (by decide), o 3 1 (by decide), o 3 2 (by decide)]; decide
  · subst hJ; have := tw w; calc _ = (v 0 + v 1 + v 2 + v 3) + 0 := by abel
      _ = _ := by rw [← this]; abel

/-- **Two records that can both be sure mark the same corner**, so they agree on the time of that cell. -/
theorem same_corner (F S : Set V) (five : ∀ u ∈ F, ∀ v ∈ F, u ≠ v → b u v = 1) (sure : ∀ u ∈ S, ∀ v ∈ S, b u v = 0) (w w' : V)
    (h : w ∈ F ∧ w ∈ S) (h' : w' ∈ F ∧ w' ∈ S) : w = w' := by
  by_contra n; have := five w h.1 w' h'.1 n; rw [sure w h.2 w' h'.2] at this; exact absurd this (by decide)
end OneTime
#print axioms OneTime.in_axes
#print axioms OneTime.all_steps
#print axioms OneTime.one_time_iff
#print axioms OneTime.lightlike_always
#print axioms OneTime.three_words
#print axioms OneTime.same_corner
