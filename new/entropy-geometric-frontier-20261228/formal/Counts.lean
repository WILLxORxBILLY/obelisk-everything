import Sharp

/-!
Equal occurrence weights and a frozen parent. Let u ≥ v be coprime counts.
A child with absolute bias (u-v)/(u+v) has the reduced count ratio u:v or v:u.
An empty slot in a two-column table denotes an absent label.
-/
set_option autoImplicit false
namespace EntropyFrontier

def Polar (u v A B : ℕ) : Prop := v*A = u*B ∨ v*B = u*A

variable {u v A B : ℕ}

theorem polarBias (hp : 0 < u) (h : v ≤ u) (hAB : 0 < A+B) :
    |((A : ℝ) - B) / (A+B)| = ((u : ℝ) - v) / (u+v) ↔ Polar u v A B := by
  have ht : 0 < (A : ℝ) + B := by exact_mod_cast hAB
  have hu : 0 < (u : ℝ) + v := by exact_mod_cast (show 0 < u+v by omega)
  have hd : (v : ℝ) ≤ u := by exact_mod_cast h
  unfold Polar
  rw [abs_div, abs_of_pos ht, div_eq_div_iff ht.ne' hu.ne']
  rcases le_or_gt (B : ℝ) A with hab | hab
  · rw [abs_of_nonneg (sub_nonneg.mpr hab)]
    constructor
    · intro he
      left
      have : (v : ℝ)*A = u*(B : ℝ) := by linarith
      exact_mod_cast this
    · rintro (he | he)
      · have : (v : ℝ)*A = u*(B : ℝ) := by exact_mod_cast he
        linarith
      · have : (v : ℝ)*B = u*(A : ℝ) := by exact_mod_cast he
        nlinarith [mul_nonneg (sub_nonneg.mpr hd) ht.le,
          mul_nonneg (sub_nonneg.mpr hab) hu.le]
  · rw [abs_of_neg (sub_neg.mpr hab)]
    constructor
    · intro he
      right
      have : (v : ℝ)*B = u*(A : ℝ) := by linarith
      exact_mod_cast this
    · rintro (he | he)
      · have : (v : ℝ)*A = u*(B : ℝ) := by exact_mod_cast he
        nlinarith [mul_nonneg (sub_nonneg.mpr hd) ht.le,
          mul_nonneg (sub_nonneg.mpr hab.le) hu.le]
      · have : (v : ℝ)*B = u*(A : ℝ) := by exact_mod_cast he
        linarith

private theorem factorCounts (hp : 0 < u) (hg : u.Coprime v) (he : v*A = u*B) :
    ∃ m, A = u*m ∧ B = v*m := by
  obtain ⟨m, hm⟩ := hg.dvd_of_dvd_mul_left (show u ∣ v*A from ⟨B, he⟩)
  refine ⟨m, hm, Nat.eq_of_mul_eq_mul_left hp ?_⟩
  rw [← he, hm]
  ring

/-- The lattice obstruction is both necessary and sufficient. Any number of
child slots can be consolidated into two sign slots. -/
theorem integerSplit (hp : 0 < u) (hg : u.Coprime v) :
    (∃ (J : Type) (_ : Fintype J) (a b : J → ℕ), A = ∑ j, a j ∧ B = ∑ j, b j ∧
      ∀ j, Polar u v (a j) (b j)) ↔
    ∃ m n : ℕ, A = u*m + v*n ∧ B = v*m + u*n := by
  constructor
  · rintro ⟨J, inst, a, b, ha, hb, h⟩
    have hs : ∀ j, ∃ m n : ℕ, a j = u*m + v*n ∧ b j = v*m + u*n := by
      intro j
      rcases h j with he | he
      · obtain ⟨m, hm, hm'⟩ := factorCounts hp hg he
        exact ⟨m, 0, by simp [hm], by simp [hm']⟩
      · obtain ⟨n, hn, hn'⟩ := factorCounts hp hg he
        exact ⟨0, n, by simp [hn'], by simp [hn]⟩
    choose m n hm hn using hs
    refine ⟨∑ j, m j, ∑ j, n j, ?_, ?_⟩
    · simp_rw [ha, hm, Finset.sum_add_distrib, ← Finset.mul_sum]
    · simp_rw [hb, hn, Finset.sum_add_distrib, ← Finset.mul_sum]
  · rintro ⟨m, n, ha, hb⟩
    refine ⟨Bool, inferInstance, fun j => if j then u*m else v*n,
      fun j => if j then v*m else u*n, by simpa [Fintype.sum_bool] using ha,
      by simpa [Fintype.sum_bool] using hb, ?_⟩
    intro j
    cases j
    · right; simp only [Bool.false_eq_true, ite_false]; ring
    · left; simp only [ite_true]; ring

/-- When u>v, the total count and signed excess fix both slot multiplicities. -/
theorem uniqueCounts {m n i j : ℕ} (h : v < u)
    (hp : u*m + v*n = u*i + v*j) (hn : v*m + u*n = v*i + u*j) :
    m = i ∧ n = j := by
  have ht : 0 < u^2 - v^2 := Nat.sub_pos_of_lt (by nlinarith)
  constructor
  · apply Nat.eq_of_mul_eq_mul_left ht
    rw [Nat.sub_mul, Nat.sub_mul]
    have he : u^2*m + v^2*i = u^2*i + v^2*m := by
      linarith [congrArg (fun x => u*x) hp, congrArg (fun x => v*x) hn]
    omega
  · apply Nat.eq_of_mul_eq_mul_left ht
    rw [Nat.sub_mul, Nat.sub_mul]
    have he : u^2*n + v^2*j = u^2*j + v^2*n := by
      linarith [congrArg (fun x => u*x) hn, congrArg (fun x => v*x) hp]
    omega

#print axioms polarBias
#print axioms integerSplit
#print axioms uniqueCounts
end EntropyFrontier
