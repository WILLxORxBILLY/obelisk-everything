import Obelisk
import Mathlib.Tactic
open Finset
noncomputable section
namespace ActualPrefix
variable {I : Type} [Fintype I]
theorem momentLogConvex (a b : I → ℝ) :
    (∑ i, a i*b i)^2 ≤ (∑ i, a i^2)*(∑ i, b i^2) :=
  sum_mul_sq_le_sq_mul_sq univ a b
theorem ratioMonotone {a b c : ℝ} (ha : 0 < a) (hb : 0 < b)
    (h : b^2 ≤ a*c) : b/a ≤ c/b := by
  apply (div_le_div_iff₀ ha hb).2
  nlinarith
theorem rootSandwich {q top factor : ℝ} 
    (low : factor*top ≤ q) (high : q ≤ top) :
    |q-top| ≤ (1-factor)*top := by
  rw [abs_of_nonpos (sub_nonpos.mpr high)]
  nlinarith
theorem collision (read target : Bool → ℕ) (same : read true = read false)
    (different : target true ≠ target false) :
    ¬ ∃ f : {y // ∃ x, read x = y} → ℕ, ∀ x, f ⟨read x,x,rfl⟩=target x := by
  intro h
  exact different ((Obelisk.recovery_iff_constant_on_fibres read target).mp h true false same)
end ActualPrefix
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ActualPrefix.momentLogConvex
#print axioms ActualPrefix.ratioMonotone
#print axioms ActualPrefix.rootSandwich
#print axioms ActualPrefix.collision
