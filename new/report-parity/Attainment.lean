import Sharp

/-!
Attainment for a fixed finite covered bank. All probability statements use
one law on sites for every parity. The law need not have full support.
-/
namespace ReportParity
open CriticalCover Finset
variable {I W : Type} [Fintype I] [DecidableEq I] [Fintype W]
variable (m : I → W → Bool) (p : W → ℝ)

/-- Flipping one selected coordinate pairs opposite character values. -/
theorem sum_nonblank (s : Finset I) (hs : s ≠ ∅) :
    ∑ v ∈ (univ : Finset (I → Bool)).erase (blank I), chi v s = -1 := by
  obtain ⟨j,hj⟩ := Finset.nonempty_iff_ne_empty.mpr hs
  let flip : (I → Bool) → I → Bool := fun v i => if i = j then !(v i) else v i
  have invol : Function.Involutive flip := by
    intro v
    funext i
    by_cases hi : i = j <;> simp [flip,hi]
  have neg (v : I → Bool) : chi (flip v) s = -chi v s := by
    unfold chi
    rw [← Finset.prod_erase_mul _ _ hj, ← Finset.prod_erase_mul _ (fun i => if v i then (-1:ℝ) else 1) hj]
    have e : (∏ i ∈ s.erase j, if flip v i then (-1:ℝ) else 1) =
        ∏ i ∈ s.erase j, if v i then (-1:ℝ) else 1 := by
      apply prod_congr rfl
      intro i hi
      simp only [flip, ite_eq_right (mem_erase.mp hi).1]
    rw [e]
    cases h : v j <;> simp [flip,h]
  have all : (∑ v, chi v s) = 0 := by
    have eq : (∑ v, chi (flip v) s) = ∑ v, chi v s :=
      Equiv.sum_comp (Function.Involutive.toPerm flip invol) (fun v => chi v s)
    simp_rw [neg, Finset.sum_neg_distrib] at eq
    linarith
  rw [← sum_erase_add _ _ (mem_univ (blank I)),
      show chi (blank I) s = 1 by simp [chi, blank]] at all
  exact eq_neg_of_add_eq_zero_left all

omit [DecidableEq I] [Fintype W] in
theorem denominator_pos [Nonempty W] (h : Covers m) :
    0 < (2:ℝ)^Fintype.card I - 1 := by
  obtain ⟨w⟩ := ‹Nonempty W›
  obtain ⟨j,_⟩ := pivot (h w)
  have : Nonempty I := ⟨j⟩
  exact sub_pos.mpr (one_lt_pow₀ (by norm_num) Fintype.card_pos.ne')

/-- A common nonnegative law meeting the bias threshold exists exactly
when every nonblank report occurs. The construction puts equal weight on
one representative of each such report. -/
theorem attainment [Nonempty W] (h : Covers m) :
    (∀ v : I → Bool, v ≠ blank I → ∃ w, col m w = v) ↔
    ∃ p : W → ℝ, (∀ w, 0 ≤ p w) ∧ (∑ w, p w) = 1 ∧
      ∀ s : Finset I, s ≠ ∅ → -1 / ((2:ℝ)^Fintype.card I - 1) ≤ bias m p s := by
  classical
  let V := (univ : Finset (I → Bool)).erase (blank I)
  let D := (2:ℝ)^Fintype.card I - 1
  have pos : 0 < D := denominator_pos m h
  constructor
  · intro full
    have chooseRep : ∀ v, ∃ w, v ≠ blank I → col m w = v := by
      intro v
      by_cases hv : v = blank I
      · exact ⟨Classical.arbitrary W, fun hn => (hn hv).elim⟩
      obtain ⟨w, hw⟩ := full v hv
      exact ⟨w, fun _ => hw⟩
    choose pick rep using chooseRep
    let law : W → ℝ := fun w => ∑ v ∈ V, if pick v = w then 1 / D else 0
    refine ⟨law, ?_, ?_, ?_⟩
    · intro w
      exact sum_nonneg (fun v _ => by split <;> positivity)
    · have size : (V.card:ℝ) = D := by
        simp only [V, card_erase_of_mem (mem_univ _), card_univ,
          Fintype.card_fun, Fintype.card_bool]
        rw [Nat.cast_sub (Nat.one_le_pow _ _ (by decide))]
        simp [D]
      unfold law
      rw [sum_comm]
      simp only [Finset.sum_ite_eq, mem_univ, ite_true, Finset.sum_const, nsmul_eq_mul, size]
      field_simp
    · intro s hs
      apply le_of_eq
      change -1 / D = ∑ w, (∑ v ∈ V, if pick v = w then 1 / D else 0) * sign m s w
      simp_rw [sum_mul]
      rw [sum_comm, ← show (∑ v ∈ V, chi v s) = -1 from sum_nonblank s hs, Finset.sum_div]
      apply sum_congr rfl
      intro v hv
      have eq : sign m s (pick v) = chi v s := by
        change chi (col m (pick v)) s = _
        rw [rep v (mem_erase.mp hv).1]
      simp [ite_mul,eq,div_eq_mul_inv,mul_comm]
  · rintro ⟨p, _, hp, bound⟩ v hv
    have mass : reportMass m p v = 1 / D := (sharp m p h hp bound).2 v hv
    by_contra absent
    have zero : reportMass m p v = 0 :=
      sum_eq_zero fun w _ => ite_eq_right fun he => absent ⟨w,he⟩
    exact (one_div_pos.mpr pos).ne (zero.symm.trans mass)

#print axioms sum_nonblank
#print axioms attainment
end ReportParity
