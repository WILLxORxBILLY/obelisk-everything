import ObeliskV6.Analysis.Games.ParityWyner
open ObeliskV6.Analysis.Games.ParityWyner
namespace ParityAudit
noncomputable section
def reflect {t : ℝ} (k : Cand t) : Cand (-t) where
  V := k.V
  θ := k.θ
  z := fun i => -(k.z i)
  θ_nonneg := k.θ_nonneg
  θ_sum := k.θ_sum
  z_le := fun i => by simpa using k.z_le i
  mean := by simp only [mul_neg, Finset.sum_neg_distrib, k.mean]

theorem reflection_le (n : ℕ) (t : ℝ) (h : |t| ≤ 1) : env n (-t) ≤ env n t := by
  have : Nonempty (Cand t) := ⟨point t h⟩
  refine le_ciInf fun k => ?_
  have he : value n (reflect k) = value n k := by
    simp only [value, reflect, g, abs_neg]
    rfl
  rw [← he]
  exact ciInf_le (value_bdd n (-t)) (reflect k)

theorem symmetric {n : ℕ} (hn : 0 < n) {t : ℝ} (h : |t| ≤ 1) :
    wyner n (-t) = wyner n t := by
  have h' : |-t| ≤ 1 := by simpa using h
  have he := le_antisymm (reflection_le n t h) (by simpa using reflection_le n (-t) h')
  rw [wyner_eq hn h', wyner_eq hn h, fN_neg, he]

theorem endpoints {n : ℕ} (hn : 0 < n) :
    wyner n (-1) = (n - 1) * Real.log 2 ∧ wyner n 0 = 0 := by
  constructor
  · rw [symmetric hn (by simp), wyner_one hn]
  · rw [wyner_eq hn (by simp), fN_zero, sub_zero]
    have : Nonempty (Cand 0) := ⟨point 0 (by simp)⟩
    exact le_antisymm ((env_le_g n (lam := 0) (by simp)).trans_eq (g_zero hn))
      (le_ciInf fun c => value_nonneg n c)
#print axioms symmetric
#print axioms endpoints
end
end ParityAudit
