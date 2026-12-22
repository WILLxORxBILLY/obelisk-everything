import Obelisk
import Mathlib.Tactic
open Finset
noncomputable section
namespace PrefixBlock
variable {I : Type} [Fintype I]
theorem endpointIdentity (p n : ℝ) :
    (p+n)^2-(p-n)^2=4*p*n := by ring
theorem aggregateIdentity (p n : I → ℝ) :
    (∑ i, (p i+n i)^2)-(∑ i, (p i-n i)^2)=4*∑ i, p i*n i := by
  rw [← sum_sub_distrib, mul_sum]
  apply sum_congr rfl
  intro i _
  ring
theorem cancellation (p n : I → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hn : ∀ i, 0 ≤ n i) :
    ∑ i, (p i-n i)^2 ≤ ∑ i, (p i+n i)^2 := by
  have h : 0 ≤ 4*∑ i, p i*n i := by
    apply mul_nonneg (by norm_num)
    exact sum_nonneg fun i _ => mul_nonneg (hp i) (hn i)
  linarith [aggregateIdentity p n]
theorem fractionGain {signed unsigned overlap : ℝ}
    (hu : unsigned ≠ 0)
    (identity : unsigned-signed=4*overlap) :
    signed/unsigned=1-4*overlap/unsigned := by
  field_simp
  linarith
theorem compositeBound {a b c : ℝ} 
    (x : a ≤ b) (y : b ≤ c) : a ≤ c := x.trans y
theorem collision (read target : Bool → ℕ) (same : read true = read false)
    (different : target true ≠ target false) :
    ¬ ∃ f : {y // ∃ x, read x = y} → ℕ, ∀ x, f ⟨read x,x,rfl⟩=target x := by
  intro h
  exact different ((Obelisk.recovery_iff_constant_on_fibres read target).mp h true false same)
theorem blockProduct (s c u : I → ℝ) (h : ∀ i, s i = c i * u i) :
    (∏ i, s i) = (∏ i, c i) * (∏ i, u i) := by
  simp_rw [h]
  exact Finset.prod_mul_distrib

end PrefixBlock
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PrefixBlock.endpointIdentity
#print axioms PrefixBlock.aggregateIdentity
#print axioms PrefixBlock.cancellation
#print axioms PrefixBlock.fractionGain
#print axioms PrefixBlock.compositeBound
#print axioms PrefixBlock.collision

#print axioms PrefixBlock.blockProduct
