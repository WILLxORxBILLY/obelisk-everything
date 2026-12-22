import Horizon
noncomputable section
open Polynomial
namespace TP
variable {κ : Type} [Fintype κ] [DecidableEq κ] {n : ℕ}
def rest (v : κ → ℂ) (k : κ) := ∏ j ∈ Finset.univ.erase k, (X - C (v j))
lemma restMul (v : κ → ℂ) (k : κ) :
    rest v k * (X - C (v k)) = ∏ j, (X - C (v j)) :=
  Finset.prod_erase_mul _ _ (Finset.mem_univ k)
lemma restEval (v : κ → ℂ) (size : Fintype.card κ = n+1) (k l) :
    (∑ i ∈ Finset.range (n+1), v k ^ (n-i) * (rest v l).coeff (n-i)) =
    (rest v l).eval (v k) := by
  have e : (rest v l).natDegree = n := by
    unfold rest
    rw [natDegree_prod_of_monic _ _ (fun i _ => monic_X_sub_C _)]
    simp [Finset.card_erase_of_mem,size]
  rw [eval_eq_sum_range,e,← Finset.sum_range_reflect]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mem_range] at hi
  rw [show n+1-1-i = n-i by omega,show n-(n-i) = i by omega,mul_comm]
def coeffs (n : ℕ) (v : κ → ℂ) (i : ℕ) := (∏ j, (X - C (v j))).coeff (n-i)
def syn (n : ℕ) (v : κ → ℂ) : ℕ → κ → ℂ
| 0,_ => 1
| i+1,k => syn n v i k * v k + coeffs n v i
lemma syn_eq (v : κ → ℂ) (size : Fintype.card κ = n+1) (k i) (h : i ≤ n) :
    syn n v i k = (rest v k).coeff (n-i) := by
  induction i with
  | zero =>
    have e : (rest v k).natDegree = n := by
      unfold rest
      rw [natDegree_prod_of_monic _ _ (fun i _ => monic_X_sub_C _)]
      simp [Finset.card_erase_of_mem,size]
    have m : (rest v k).Monic := monic_prod_X_sub_C v _
    rw [syn,Nat.sub_zero,← e,m.coeff_natDegree]
  | succ i ih =>
    rw [syn,ih (by omega),coeffs,← restMul v k,
        show n-i = (n-(i+1))+1 by omega,coeff_mul_X_sub_C]
    ring
def data (v : κ → ℂ) (size : Fintype.card κ = n+1) (inj : Function.Injective v) :
    Sharp.FilterData κ n where
  val := v
  b := syn n v
  c := coeffs n v
  start _ := rfl
  recur _ _ := rfl
  off k l h := by
    apply Eq.trans _ (show (rest v l).eval (v k) = 0 by
      rw [rest,eval_prod]
      exact Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨h,Finset.mem_univ _⟩) (by simp))
    rw [← restEval v size]
    apply Finset.sum_congr rfl
    intro i hi
    rw [syn_eq v size _ _ (Nat.le_of_lt_succ (Finset.mem_range.mp hi))]
  diag k := by
    have e : (rest v k).eval (v k) ≠ 0 := by
      rw [rest,eval_prod]
      apply Finset.prod_ne_zero_iff.mpr
      intro j h
      simp [sub_ne_zero.mpr (show v k ≠ v j from fun t => (Finset.mem_erase.mp h).1 (inj t).symm)]
    rw [← restEval v size] at e
    convert e using 1
    apply Finset.sum_congr rfl
    intro i hi
    rw [syn_eq v size _ _ (Nat.le_of_lt_succ (Finset.mem_range.mp hi))]
