import Obelisk
import Mathlib.Tactic
open Finset
noncomputable section
namespace BlockTransfer
variable {I : Type} [Fintype I]
theorem no_uniform_contraction {L x c : ℝ}
    (hp : 0 < x) (eigen : L*x = x) (bound : L*x ≤ c*x) :
    1 ≤ c := by nlinarith
theorem moment_lower (w x : I → ℝ) (j : I) (n : ℕ)
    (hw : ∀ i, 0 ≤ w i) (hx : ∀ i, 0 ≤ x i)
    (peak : x j = 1) :
    w j ≤ ∑ i, w i * x i ^ n := by
  have h := single_le_sum (f := fun i => w i*x i^n)
    (fun i _ => mul_nonneg (hw i) (pow_nonneg (hx i) n)) (mem_univ j)
  simpa [peak] using h
theorem block_identity (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (h : a*d = c*b) : a/b = c/d := by
  apply (div_eq_div_iff hb.ne' hd.ne').2
  exact h
theorem recovery_collision (f g : Bool → ℕ)
    (hf : f true = f false) (hg : g true ≠ g false) :
    ¬ ∃ d : {y // ∃ x, f x = y} → ℕ, ∀ x, d ⟨f x,x,rfl⟩ = g x := by
  intro h
  exact hg ((Obelisk.recovery_iff_constant_on_fibres f g).mp h true false hf)
end BlockTransfer
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms BlockTransfer.no_uniform_contraction
#print axioms BlockTransfer.moment_lower
#print axioms BlockTransfer.block_identity
#print axioms BlockTransfer.recovery_collision
