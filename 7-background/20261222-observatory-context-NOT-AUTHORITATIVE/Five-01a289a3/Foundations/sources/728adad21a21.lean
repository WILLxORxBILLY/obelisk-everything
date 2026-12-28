import Dichotomy

namespace Persistence.Process
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable (P : Process B)

theorem finiteLaw [Fintype V] (alt : B.IsAlt) (nd : B.Nondegenerate)
    {tol : ℝ} (tp : 0 < tol) :
    ∃ N, ∀ n ≥ N, ∀ x, x ≠ 0 → |P.w n x - 1/((Fintype.card V : ℝ)-1)| < tol := by
  classical
  let s := (Finset.univ : Finset V).erase 0
  have sum (n : ℕ) : ∑ x ∈ s, P.w n x = 1 := by
    have h := Finset.add_sum_erase Finset.univ (P.w n) (Finset.mem_univ 0)
    rw [P.silent,zero_add] at h
    have u := (P.norm n).tsum_eq
    rw [tsum_fintype] at u
    rw [u] at h
    exact h
  have pos : 0 < (s.card : ℝ) := by
    have hn : s.Nonempty := Finset.nonempty_iff_ne_empty.mpr (by
      intro h
      have a := sum 0
      rw [h,Finset.sum_empty] at a
      exact zero_ne_one a)
    exact_mod_cast Finset.card_pos.mpr hn
  have minp : 1/(s.card : ℝ) ≤ P.peak := by
    apply le_csInf
    · obtain ⟨n,h⟩ := P.peakFacts.2.1 (P.peak+1) (by linarith)
      exact ⟨_,n,h⟩
    rintro b ⟨n,h⟩
    have upper (x : V) (_ : x ∈ s) : P.w n x ≤ b := by
      have r := h {x} (by simp)
      rw [P.finiteMass,Finset.sum_singleton] at r
      exact r
    have r := Finset.sum_le_card_nsmul s (P.w n) b upper
    rw [sum,nsmul_eq_mul,mul_comm] at r
    exact (div_le_iff₀ pos).mpr r
  have hp := lt_of_lt_of_le (one_div_pos.mpr pos) minp
  have eq : P.peak = 1/(s.card : ℝ) := by
    apply le_antisymm _ minp
    by_contra! h
    obtain ⟨N,r⟩ := (P.positivePeak alt nd hp (sub_pos.mpr h)).2
    have low (x : V) (hx : x ∈ s) : 1/(s.card : ℝ) < P.w N x := by
      have z := (abs_lt.mp (r N le_rfl x (Finset.mem_erase.mp hx).1)).1
      linarith
    have nn : s.Nonempty := Finset.card_pos.mp (by exact_mod_cast pos)
    have strict := Finset.sum_lt_sum_of_nonempty nn low
    rw [sum,Finset.sum_const,nsmul_eq_mul,mul_one_div,div_self pos.ne'] at strict
    exact lt_irrefl _ strict
  have ct : ((s.card : ℝ)) + 1 = Fintype.card V := by
    exact_mod_cast Finset.card_erase_add_one (Finset.mem_univ (0:V))
  have result := (P.positivePeak alt nd hp tp).2
  rw [eq,show (s.card : ℝ) = (Fintype.card V : ℝ)-1 by linarith] at result
  exact result

#print axioms finiteLaw
end
end Persistence.Process
