import Reconstruct

/-!
On an abelian group, a rectangle identity for displacements paired by
a surjective additive transformation already kills all third differences.
No sign, size, continuity or measurability condition on the answers is used.
-/
namespace Forcing.Reconstruction
noncomputable section

variable {α : Type*} [AddCommGroup α]

def stepDiff (u : α) (w : α → ℝ) (x : α) : ℝ := w (x+u) - w x

private theorem commute_diff (u v : α) (w : α → ℝ) :
    stepDiff u (stepDiff v w) = stepDiff v (stepDiff u w) := by
  funext x
  rw [show stepDiff u (stepDiff v w) x = w (x+u+v) - w (x+u) - (w (x+v) - w x) from rfl,
      add_right_comm x u v]
  unfold stepDiff
  ring

private theorem neg_diff (u : α) (w : α → ℝ) :
    stepDiff u (-w) = -stepDiff u w := by
  funext x
  simp only [stepDiff,Pi.neg_apply]; ring

variable {H : α → α} (ha : ∀ x y, H (x+y) = H x + H y)
  (onto : Function.Surjective H) {w : α → ℝ}
  (h : ∀ x y, w (x+y+H y) + w x = w (x+y) + w (x+H y))

include ha h
/-- Expand the rectangle of side u+v along the two summands. -/
theorem polar_diff (u v : α) :
    stepDiff u (stepDiff (H v) w) = -stepDiff v (stepDiff (H u) w) := by
  funext x
  have a := h x (u+v)
  have b := h (x+v+H v) u
  have c := h (x+u) v
  have d := h (x+H u) v
  have e := h x v
  rw [ha] at a
  simp only [stepDiff,Pi.neg_apply,add_comm,add_left_comm] at a b c d e ⊢
  linarith only [a,b,c,d,e]

include onto
/-- Moving H around three commuting differences reverses the sign three times. -/
theorem third_difference_zero (x y z : α) :
    stepDiff x (stepDiff y (stepDiff z w)) = 0 := by
  obtain ⟨u,rfl⟩ := onto z
  have t : stepDiff x (stepDiff y (stepDiff (H u) w)) =
      -stepDiff x (stepDiff y (stepDiff (H u) w)) := by
    conv_lhs =>
      rw [polar_diff ha h y u,neg_diff,commute_diff x u,polar_diff ha h x y,
        neg_diff,neg_neg,commute_diff u y,polar_diff ha h u x,neg_diff,commute_diff y x]
  funext p
  have r := congrFun t p
  simp only [Pi.neg_apply] at r
  exact eq_zero_of_neg_eq r.symm

theorem general_difference (x y : α) :
    w (x+y) + w (x-y) = 2*w x + w y + w (-y) - 2*w 0 := by
  have g := congrFun (third_difference_zero ha onto h x y (-y)) 0
  simp only [stepDiff,Pi.zero_apply,zero_add,add_neg_cancel,add_neg_cancel_right] at g
  rw [sub_eq_add_neg]
  linarith only [g]

/-- The cross term is separately additive, without a divisibility hypothesis. -/
theorem general_bilinear (x y z : α) :
    w (x+y+z) - w (x+y) - w z + w 0 =
      (w (x+z) - w x - w z + w 0) + (w (y+z) - w y - w z + w 0) := by
  have g := congrFun (third_difference_zero ha onto h x y z) 0
  simp only [stepDiff,Pi.zero_apply,zero_add] at g
  linarith only [g]

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.third_difference_zero
#print axioms Forcing.Reconstruction.general_difference
#print axioms Forcing.Reconstruction.general_bilinear
