import Mathlib
namespace FinsterRoot
noncomputable def poly (s z r : ℝ) := 3*r^4 - s*r^3 + z

theorem shifted (s z x : ℝ) :
    poly s z (s/4+x) = z-s^4/256 + 3*s^2*x^2/8 + 2*s*x^3 + 3*x^4 := by
  unfold poly; ring

theorem increasing {s z a b : ℝ} (hs : 0 ≤ s) (ha : s/4 ≤ a) (hab : a ≤ b) :
    poly s z a ≤ poly s z b := by
  have x : 0 ≤ a-s/4 := by linarith
  have y : a-s/4 ≤ b-s/4 := by linarith
  calc
    _ = poly s z (s/4+(a-s/4)) := by ring_nf
    _ ≤ poly s z (s/4+(b-s/4)) := by rw [shifted,shifted]; gcongr
    _ = _ := by ring_nf

theorem strictRootAbove {s z a : ℝ} (hs : 0 < s) (hz : 0 ≤ z)
    (ha : s/4 ≤ a) (neg : poly s z a < 0) :
    ∃ r : ℝ, a < r ∧ r ≤ s/3 ∧ poly s z r = 0 := by
  have top : 0 ≤ poly s z (s/3) := by unfold poly; linarith
  have le : a ≤ s/3 := by
    by_contra! h
    have t : poly s z (s/3) ≤ poly s z a := increasing hs.le (by linarith) h.le
    linarith
  have cont : Continuous (poly s z) := by unfold poly; fun_prop
  obtain ⟨r, h, e⟩ := intermediate_value_Icc le cont.continuousOn (show (0:ℝ) ∈
      Set.Icc (poly s z a) (poly s z (s/3)) from ⟨neg.le,top⟩)
  exact ⟨r, lt_of_le_of_ne h.1 (by rintro rfl; linarith), h.2, e⟩

theorem fastCase :
    ∃ r : ℝ, 281474977865983/2251799813685248 < r ∧ r ≤ (1/2)/3 ∧
    poly (1/2) (9007199254740991/36893488147419103232) r = 0 := by
  apply strictRootAbove <;> norm_num [poly]

theorem strictCase :
    ∃ r : ℝ, 4362862144919033/18014398509481984 + 7/10^10 < r ∧ r ≤ (31/32)/3 ∧
    poly (31/32) (7932984984338431/2305843009213693952) r = 0 := by
  apply strictRootAbove <;> norm_num [poly]
#print axioms fastCase
#print axioms strictCase
end FinsterRoot
