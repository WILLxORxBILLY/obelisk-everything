import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

set_option autoImplicit false
namespace Proposal
open Finset
variable {I S A : Type} [Fintype I]

/-- Total over all ordered samples with multiplicity. -/
def runs (step : S → I → S) (f : S → ℕ) : ℕ → S → ℕ
  | 0, s => f s
  | k+1, s => ∑ i, runs step f k (step s i)

variable (step : S → I → S) (miss rank : S → ℕ)

theorem down (decr : ∀ s i, miss (step s i) ≤ miss s) (k : ℕ) (s : S) :
    runs step miss k s ≤ Fintype.card I ^ k * miss s := by
  induction k generalizing s with
  | zero => simp [runs]
  | succ k ih =>
    rw [runs]
    apply le_trans (b := ∑ _i : I, Fintype.card I ^ k * miss s)
    · exact sum_le_sum fun i _ => (ih _).trans (Nat.mul_le_mul_left _ (decr s i))
    · simp only [sum_const, card_univ, smul_eq_mul, pow_succ]
      exact le_of_eq (by ring)

/-- Expected uncovered count after k draws is at most N times remaining rank / k. -/
theorem loss (R : ℕ) (bounded : ∀ s, rank s ≤ R)
    (decr : ∀ s i, miss (step s i) ≤ miss s)
    (charge : ∀ s, miss s + Fintype.card I * rank s ≤ ∑ i, rank (step s i))
    (k : ℕ) (s : S) :
    k * runs step miss k s + Fintype.card I ^ (k+1) * rank s ≤
      Fintype.card I ^ (k+1) * R := by
  induction k generalizing s with
  | zero => simpa using Nat.mul_le_mul_left (Fintype.card I) (bounded s)
  | succ k ih =>
    have h := sum_le_sum (s := univ) (fun i _ => ih (step s i))
    rw [sum_add_distrib, ← mul_sum, ← mul_sum, sum_const, card_univ, smul_eq_mul] at h
    have b := down step miss decr (k+1) s
    have a := Nat.mul_le_mul_left (Fintype.card I ^ (k+1)) (charge s)
    rw [runs] at b ⊢
    rw [pow_succ _ (k+1)]
    nlinarith only [h,b,a]

/-- Transfer from a bound for each sample span to one fixed test point. -/
theorem column [Fintype A] [Nonempty A] (base : ℕ) (hit : A → S → ℕ)
    (transfer : ∀ s, base ≤ Fintype.card A * miss s + Fintype.card I * ∑ a, hit a s)
    (k : ℕ) (s : S) :
    ∃ a, Fintype.card I ^ k * base ≤ Fintype.card A * runs step miss k s +
      Fintype.card I * (Fintype.card A * runs step (hit a) k s) := by
  have h : Fintype.card I ^ k * base ≤ Fintype.card A * runs step miss k s +
      Fintype.card I * ∑ a, runs step (hit a) k s := by
    induction k generalizing s with
    | zero => simpa [runs] using transfer s
    | succ k ih =>
      have g := sum_le_sum (s := univ) (fun i _ => ih (step s i))
      rw [sum_const, card_univ, smul_eq_mul, sum_add_distrib, ← mul_sum,
        ← mul_sum, sum_comm (s := (univ : Finset I)) (t := (univ : Finset A))] at g
      simpa only [runs,pow_succ',mul_assoc] using g
  obtain ⟨a,_,ha⟩ := exists_max_image univ (fun a => runs step (hit a) k s) univ_nonempty
  refine ⟨a,h.trans (Nat.add_le_add_left (Nat.mul_le_mul_left _ ?_) _)⟩
  simpa using sum_le_sum ha

section
variable {K V : Type} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
open Module
noncomputable def grow (v : I → V) (s : Submodule K V) (i : I) : Submodule K V :=
  s ⊔ Submodule.span K {v i}
open Classical in
noncomputable def unseen (v : I → V) (s : Submodule K V) : ℕ :=
  ∑ i, if v i ∈ s then 0 else 1

theorem spanLoss (v : I → V) (k : ℕ) (s : Submodule K V) :
    k * runs (grow v) (unseen v) k s + Fintype.card I ^ (k+1) * finrank K s ≤
      Fintype.card I ^ (k+1) * finrank K V := by
  classical
  apply loss (grow v) (unseen v) (fun p => finrank K p) _ (fun p => p.finrank_le)
  · intro p i
    unfold unseen
    apply sum_le_sum
    intro j _
    have sub : p ≤ grow v p i := le_sup_left
    split_ifs with a b c
    · exact le_rfl
    · decide
    · exact (a (sub c)).elim
    · exact le_rfl
  · intro p
    unfold unseen
    have e : Fintype.card I * finrank K p = ∑ _i : I, finrank K p := by simp
    rw [e, ← sum_add_distrib]
    apply sum_le_sum
    intro i _
    have sub : p ≤ grow v p i := le_sup_left
    split_ifs with hi
    · simpa using Submodule.finrank_mono sub
    · have ne : ¬grow v p i ≤ p := by
        intro h
        apply hi
        apply h
        exact (show Submodule.span K {v i} ≤ grow v p i from le_sup_right)
          (Submodule.subset_span (by simp))
      simpa [Nat.add_comm] using Nat.succ_le_of_lt
        (Submodule.finrank_lt_finrank_of_lt (lt_of_le_not_ge sub ne))
end
#print axioms down
#print axioms loss
#print axioms column
#print axioms spanLoss
end Proposal
