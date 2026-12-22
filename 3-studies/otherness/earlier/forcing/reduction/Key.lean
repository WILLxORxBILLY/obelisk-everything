import Shift
import ShiftAlgebra

/-! One equality characterizes one sharp detector up to scale and offset.
Constants are allowed. A nonconstant detector has a unique normalized prediction. -/
namespace Forcing.Reconstruction.Copies
noncomputable section

theorem gain {z : Bag} (nz : z ≠ 0) {w : Bag → ℝ} (h : Law z w) :
    ∃ c : ℝ, ∀ v, response w v = c * transition (antipode (realize z)) (realize v) := by
  obtain ⟨p,q,x,y,e⟩ := form (unpack h).2.1
  refine ⟨(p+q)/n (realize z),fun v => ?_⟩
  obtain ⟨a,b,d⟩ := cross_zero h e v
  have g := kernel_formula p q x y (realize z) (realize v) a b d
  rw [response,e,div_mul_eq_mul_div,eq_div_iff (norm_positive nz).ne',mul_comm]
  exact g

private theorem transition_double (u : V) (v : Bag) :
    transition u (realize (H v)) = 2*transition u (realize v) := by
  obtain ⟨_,_,e⟩ := realizes u
  rw [← e]
  exact double_score _ _ _ _ _

theorem converse {z : Bag} {w : Bag → ℝ} {c : ℝ}
    (g : ∀ v, response w v = c * transition (antipode (realize z)) (realize v)) :
    Law z w := by
  have shift (v : Bag) : response w (z+H v) =
      c * (2 * transition (antipode (realize z)) (realize v)) := by
    rw [g,add_comm,add,translated,transition_double]
  intro a b
  have p := g (a+b)
  have q := g (a-b)
  have r := shift a
  have s := shift b
  unfold response at p q r s
  rw [add] at p
  rw [sub] at q
  have identity (u v t : V) :
      transition u (Pooling.plus v t) + transition u (Pooling.minus v t) =
      2 * transition u v + 2 * transition u t := by
    simp only [transition,Pooling.plus,Pooling.minus,dot]; ring
  linear_combination p + q - r - s + c * identity (antipode (realize z)) (realize a) (realize b)

/-- Full equivalence. The label is a nonempty signed collection.
Neither a metric, a probability bound nor calibration occurs in Law. -/
theorem key {z : Bag} (nz : z ≠ 0) {w : Bag → ℝ} :
    Law z w ↔ ∃ c : ℝ, ∀ v, w v - w 0 =
      c * ‖amplitude (antipode (realize z)) v‖^2 := by
  simp only [modulus]
  exact ⟨gain nz,fun ⟨_,g⟩ => converse g⟩

theorem label_invisible {z : Bag} (nz : z ≠ 0) {w : Bag → ℝ} (h : Law z w)
    (v : Bag) : w (v+z) = w v := by
  obtain ⟨c,g⟩ := gain nz h
  have t := g (v+z)
  rw [add,translated,← g] at t
  unfold response at t
  linarith only [t]

theorem normalized {z : Bag} (nz : z ≠ 0) {w : Bag → ℝ} (h : Law z w)
    (live : ∃ v, w v ≠ w 0) {v : Bag} (hv : v ≠ 0) :
    response w v + response w (flipPair v) ≠ 0 ∧
    response w v / (response w v + response w (flipPair v)) =
      ‖ComplexForm.braket (ComplexForm.encode (antipode (normalize z)))
        (ComplexForm.encode (normalize v))‖^2 := by
  obtain ⟨c,g⟩ := gain nz h
  obtain ⟨t,ne⟩ := live
  have nc : c ≠ 0 := by
    intro zero
    have d := g t
    rw [response,zero,zero_mul] at d
    exact ne (sub_eq_zero.mp d)
  have a (s r : ℝ) (u y : V) :
      transition (antipode (Pooling.scale s u)) (Pooling.scale r y) =
        s^2 * r^2 * transition (antipode u) y := by
    simp only [transition,antipode,Pooling.scale,dot,K]; ring
  rw [g,g,flipped,← mul_add,anticomp,← ComplexForm.overlap]
  refine ⟨mul_ne_zero nc (mul_ne_zero (norm_positive nz).ne' (norm_positive hv).ne'),?_⟩
  change _ = transition (antipode (normalize z)) (normalize v)
  unfold normalize
  rw [mul_div_mul_left _ _ nc,a,inv_pow,inv_pow,Real.sq_sqrt (norm_positive nz).le,
      Real.sq_sqrt (norm_positive hv).le,div_eq_mul_inv,mul_inv]
  ring

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.key
#print axioms Forcing.Reconstruction.Copies.label_invisible
#print axioms Forcing.Reconstruction.Copies.normalized
