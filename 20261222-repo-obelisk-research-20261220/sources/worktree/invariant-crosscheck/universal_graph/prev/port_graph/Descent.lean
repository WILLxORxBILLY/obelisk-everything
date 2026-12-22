import Probe
import Mathlib.Data.Rat.Lemmas

namespace Anonymous

theorem no_chain (R : ℚ → Prop)
    (step : ∀ j, R j → ∃ k, R k ∧ j = (k-2)^2)
    (omitValues : ∀ j, R j → j ≠ 0 ∧ j ≠ 1 ∧ j ≠ 4)
    (j : ℚ) (hj : R j) : False := by
  obtain ⟨k,hk,eq⟩ := step j hj
  exact no_chain R step omitValues k hk
termination_by (j.den,j.num.natAbs)
decreasing_by
  have den : j.den = k.den^2 := by rw [eq,Rat.den_pow,Rat.sub_ofNat_den]
  by_cases h : k.den = 1
  · have dj : j.den = 1 := by rw [den,h]; norm_num
    have ki := (Rat.den_eq_one_iff k).mp h
    have ji := (Rat.den_eq_one_iff j).mp dj
    have kp : 0 ≤ k := by
      obtain ⟨w,_,rfl⟩ := step k hk
      exact sq_nonneg _
    have kn : 0 ≤ k.num := by exact_mod_cast (ki.symm ▸ kp : (0:ℚ) ≤ (k.num:ℚ))
    have ee : j.num = (k.num-2)^2 := by
      apply (Int.cast_injective (α := ℚ))
      push_cast
      rw [ji,ki,eq]
    have n0 : k.num ≠ 0 := fun r => (omitValues k hk).1 (by rw [← ki,r]; norm_num)
    have n1 : k.num ≠ 1 := fun r => (omitValues k hk).2.1 (by rw [← ki,r]; norm_num)
    have n2 : k.num ≠ 2 := fun r => (omitValues j hj).1 (by rw [eq,← ki,r]; norm_num)
    have n3 : k.num ≠ 3 := fun r => (omitValues j hj).2.1 (by rw [eq,← ki,r]; norm_num)
    have n4 : k.num ≠ 4 := fun r => (omitValues k hk).2.2 (by rw [← ki,r]; norm_num)
    have big : 5 ≤ k.num := by omega
    have lt : k.num < j.num := by nlinarith
    rw [h,dj]
    exact Prod.Lex.right _ (by omega)
  · have kp := k.den_pos
    have gt : 2 ≤ k.den := by omega
    exact Prod.Lex.left _ _ (by nlinarith)
end Anonymous
-- AUDIT
#print axioms Anonymous.no_chain
