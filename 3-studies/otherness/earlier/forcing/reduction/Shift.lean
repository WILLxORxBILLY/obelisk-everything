import Single

namespace Forcing.Reconstruction.Copies
noncomputable section
open Pooling

/-- The shift is the detector label. It need not be assumed dark. -/
def Law (z : Bag) (w : Bag → ℝ) : Prop :=
  ∀ a b, w (a+b) + w (a-b) = w (z+H a) + w (z+H b)

theorem reversed (v : Bag) : H (-v) = -H v := by
  funext i; fin_cases i <;> simp [H] <;> ring

theorem square (v : Bag) : H (H v) = -(v+v) := by
  funext i; fin_cases i <;> simp [H] <;> ring

theorem unpack {z : Bag} {w : Bag → ℝ} (h : Law z w) :
    w z = w 0 ∧ Balance w ∧ ∀ v, w (z + H v) = w (H v) := by
  have d := h 0 0
  rw [hz,add_zero,sub_zero,add_zero] at d
  have dark : w z = w 0 := by linarith only [d]
  have shift (v : Bag) : w (z+H v) = 2*w v - w 0 := by
    have e := h v 0
    rw [hz,add_zero,sub_zero,add_zero,dark] at e
    linarith
  have pool (a b : Bag) : w (a+b) + w (a-b) = 2*w a + 2*w b - 2*w 0 := by
    rw [h,shift,shift]; ring
  have even (v : Bag) : w (-v) = w v := by
    have e := pool 0 v
    rw [zero_add,zero_sub] at e
    linarith
  have fixed (v : Bag) : w (z+H v) = w (H v) := by
    have t := pool z (H v)
    rw [sub_eq_add_neg,← reversed,shift,shift,even,dark] at t
    rw [shift]
    linarith
  refine ⟨dark,?_,fixed⟩
  intro a b
  rw [h,fixed,fixed]

theorem cross_zero {z : Bag} {w : Bag → ℝ} (h : Law z w) {p q x y : ℝ}
    (e : ∀ v, w v - w 0 = score (obs p q x y) (realize v)) (v : Bag) :
    score (obs p q x y) (realize z) = 0 ∧
    dot (obs p q x y (realize z)) (realize v) = 0 ∧
    dot (obs p q x y (K (realize z))) (realize v) = 0 := by
  obtain ⟨d,_,fix⟩ := unpack h
  have zero : score (obs p q x y) (realize z) = 0 := by rw [← e,d,sub_self]
  have nul (r : Bag) : dot (obs p q x y (realize z)) (realize (H r)) = 0 := by
    have g := e (z+H r)
    rw [fix,add,e] at g
    have t := polar (sym_obs p q x y) (realize z) (realize (H r))
    change score _ (plus _ _) = _ at t
    linarith only [zero,t,g]
  refine ⟨zero,?_,?_⟩
  · have t := nul (H v)
    rw [square,← zero_sub,sub,add] at t
    have g : realize 0 = origin := by simp [realize,align,origin]
    rw [g] at t
    simp only [plus,minus,origin,dot] at t ⊢
    linarith
  · have t := nul v
    rw [scaled_K] at t
    have eq (a b : V) : dot (obs p q x y a) (scale (2*k) (K b)) =
        -(2*k)*dot (obs p q x y (K a)) b := by
      simp only [dot,K,obs,scale]; ring
    rw [eq] at t
    exact (mul_eq_zero.mp t).resolve_left (by nlinarith [kk])

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.unpack
#print axioms Forcing.Reconstruction.Copies.cross_zero
