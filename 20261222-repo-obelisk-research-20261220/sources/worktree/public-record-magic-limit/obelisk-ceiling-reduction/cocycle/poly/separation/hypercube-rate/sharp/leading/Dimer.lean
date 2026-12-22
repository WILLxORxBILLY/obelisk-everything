import Threshold
open Filter Topology
noncomputable section
namespace Cube
/-- There are n+2 directions, two of which meet the designated pair. -/
def strength (n : ℕ) := 1 / (2*((n:ℝ)+1)^2)
def gain (n : ℕ) :=
  (Real.sqrt (1-strength n ^ 2))^n * (1+strength n / ((n:ℝ)+1))

theorem twoSiteRatio (n : ℕ) (s t d : ℝ) (h : s^2 = ((n:ℝ)+1)*t^2) :
    2*(1+d)*s^2 + n*(s^2-d*t^2) =
      ((n:ℝ)+2)*s^2*(1+d/((n:ℝ)+1)) := by
  rw [h]
  field_simp
  ring

lemma strengthRange (n : ℕ) : 0 < strength n ∧ strength n ≤ 1/2 := by
  unfold strength
  refine ⟨by positivity,?_⟩
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
  nlinarith [Nat.cast_nonneg (α := ℝ) n]

lemma cosBounds (n : ℕ) :
    1 - n * strength n ^ 2 ≤ (Real.sqrt (1-strength n ^ 2))^n ∧
    (Real.sqrt (1-strength n ^ 2))^n ≤ 1 := by
  obtain ⟨p,l⟩ := strengthRange n
  have h : 0 ≤ 1 - strength n ^ 2 := by nlinarith
  have s := Real.sq_sqrt h
  have t := Real.sqrt_nonneg (1-strength n ^ 2)
  have a : Real.sqrt (1-strength n ^ 2) ≤ 1 := by nlinarith [sq_nonneg (strength n)]
  refine ⟨?_,pow_le_one₀ t a⟩
  have b := one_add_mul_le_pow (show -2 ≤ -(strength n ^ 2) by linarith) n
  rw [← sub_eq_add_neg,mul_neg,← sub_eq_add_neg] at b
  exact b.trans (pow_le_pow_left₀ h (by nlinarith) n)

theorem gainWindow (n : ℕ) :
    1 < gain n ∧ gain n ≤ 1 + 1/((n:ℝ)+1) := by
  obtain ⟨a,b⟩ := cosBounds n
  obtain ⟨p,l⟩ := strengthRange n
  have z : 0 < 1 + strength n / ((n:ℝ)+1) := by positivity
  unfold gain
  constructor
  · refine lt_of_lt_of_le ?_ (mul_le_mul_of_nonneg_right a z.le)
    unfold strength
    field_simp
    ring_nf
    nlinarith [Nat.cast_nonneg (α := ℝ) n,show (0:ℝ) ≤ (n:ℝ)^3 by positivity]
  · exact le_trans (mul_le_of_le_one_left z.le b) (add_le_add_right
      (div_le_div_of_nonneg_right (by linarith : strength n ≤ 1) (by positivity)) _)

theorem gainLimit : Tendsto gain atTop (𝓝 1) := by
  have e : Tendsto (fun n : ℕ => (n:ℝ)+1) atTop atTop :=
    tendsto_atTop_mono (fun n => by simp) tendsto_natCast_atTop_atTop
  have t : Tendsto (fun n : ℕ => 1 + 1/((n:ℝ)+1)) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x := (1:ℝ))).add (e.const_div_atTop 1)
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds t
    (fun n => (gainWindow n).1.le) (fun n => (gainWindow n).2)

#print axioms twoSiteRatio
#print axioms strengthRange
#print axioms cosBounds
#print axioms gainWindow
#print axioms gainLimit
end Cube
