import Reconstruct

/-! Pair balance on an additive abelian group. No additivity or
surjectivity of H is required. The response can have any offset. -/
namespace Forcing.Reconstruction
noncomputable section

variable {α : Type*} [AddCommGroup α] {H : α → α}
  (hz : H 0 = 0) {w : α → ℝ}
  (h : ∀ x y, w (x+y) + w (x-y) = w (H x) + w (H y))

include hz h

theorem balance_pool (x y : α) :
    w (x+y) + w (x-y) = 2*w x + 2*w y - 2*w 0 := by
  have g (v : α) : w (H v) = 2*w v - w 0 := by
    have r := h v 0
    rw [add_zero,sub_zero,hz] at r
    linarith only [r]
  rw [h,g x,g y]; ring

theorem balance_bilinear (x y z : α) :
    w (x+y+z) - w (x+y) - w z + w 0 =
      (w (x+z) - w x - w z + w 0) + (w (y+z) - w y - w z + w 0) := by
  let B (v : α) := w (v+z) - w v - w z + w 0
  have zero : B 0 = 0 := by unfold B; rw [zero_add]; ring
  have jensen (u v : α) : B (u+v) + B (u-v) = 2*B u := by
    have a := balance_pool hz h (u+z) v
    rw [add_right_comm u z v, show u+z-v = u-v+z by
      rw [sub_eq_add_neg, sub_eq_add_neg, add_right_comm]] at a
    unfold B
    linarith only [a,balance_pool hz h u v]
  have odd := jensen 0 (x-y)
  rw [zero_add,zero_sub,neg_sub,zero] at odd
  have back := jensen y x
  rw [add_comm y x] at back
  change B (x+y) = B x + B y
  linarith only [jensen x y,back,odd]

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.balance_pool
#print axioms Forcing.Reconstruction.balance_bilinear
