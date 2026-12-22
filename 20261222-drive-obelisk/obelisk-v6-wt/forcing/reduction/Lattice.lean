import Differences

/-! Surjectivity is unnecessary for cross terms on the image. A single
difference along the image of H suffices to kill any third difference. -/
namespace Forcing.Reconstruction
noncomputable section

variable {α : Type*} [AddCommGroup α] {H : α → α}
  (ha : ∀ x y, H (x+y) = H x + H y) {w : α → ℝ}
  (h : ∀ x y, w (x+y+H y) + w x = w (x+y) + w (x+H y))

include ha h
theorem image_third_zero (x y z : α) :
    stepDiff x (stepDiff y (stepDiff (H z) w)) = 0 := by
  funext p
  have cycle (a b c : α) :=
    congrFun (congrArg (stepDiff a) (polar_diff ha h b c)) p
  have r := cycle x y z
  have s := cycle z x y
  have t := cycle y z x
  simp only [stepDiff,Pi.neg_apply,Pi.zero_apply,add_comm,add_left_comm] at r s t ⊢
  linarith only [r,s,t]

theorem one_image_bilinear (x y z : α) :
    w (x+y+H z) - w (x+y) - w (H z) + w 0 =
      (w (x+H z) - w x - w (H z) + w 0) + (w (y+H z) - w y - w (H z) + w 0) := by
  have d := congrFun (image_third_zero ha h x y z) 0
  simp only [stepDiff,Pi.zero_apply,zero_add] at d
  linarith only [d]

theorem lattice_bilinear (x y z : α) :
    w (H (x+y+z)) - w (H (x+y)) - w (H z) + w (H 0) =
      (w (H (x+z)) - w (H x) - w (H z) + w (H 0)) +
      (w (H (y+z)) - w (H y) - w (H z) + w (H 0)) := by
  have zero : H 0 = 0 := by
    have h0 := ha 0 0
    rw [zero_add] at h0
    exact add_left_cancel ((h0.symm).trans (add_zero _).symm)
  simpa only [ha,zero] using one_image_bilinear ha h (H x) (H y) z

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.image_third_zero
#print axioms Forcing.Reconstruction.one_image_bilinear
#print axioms Forcing.Reconstruction.lattice_bilinear
