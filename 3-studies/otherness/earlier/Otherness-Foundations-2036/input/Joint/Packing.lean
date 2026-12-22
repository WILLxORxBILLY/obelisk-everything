import Outlet
/-! A packing simplification for the exact report outlet. The operator
reduction to orthogonal one- and two-dimensional blocks is a written proof.
This file establishes the population bound and the capacity calculation. -/
namespace Removal
variable {I : Type} [Fintype I]
open scoped Classical
set_option autoImplicit false

theorem half_bound (r : I) :
    2 * Fintype.card {s : I → Bool // charge s = 0} ≤ 2^(Fintype.card I) := by
  let g : Bool × {s : I → Bool // charge s = 0} → (I → Bool) :=
    fun p i => if i = r then p.1 else p.2.val i
  have inj : Function.Injective g := by
    rintro ⟨a,s,hs⟩ ⟨b,t,ht⟩ h
    have same (i : I) (hi : i ≠ r) : s i = t i := by
      simpa [g,hi] using congrFun h i
    have e : (∑ i ∈ Finset.univ.erase r,sign (s i)) =
             (∑ i ∈ Finset.univ.erase r,sign (t i)) :=
      Finset.sum_congr rfl (fun i hi => congrArg sign (same i (Finset.mem_erase.mp hi).1))
    have eq : sign (s r) = sign (t r) := by
      unfold charge at hs ht
      rw [← Finset.add_sum_erase Finset.univ _ (Finset.mem_univ r)] at hs ht
      omega
    refine Prod.ext (by simpa [g] using congrFun h r) (Subtype.ext ?_)
    change s = t
    funext i
    by_cases hr : i = r
    · subst i
      exact (by decide +kernel : ∀ a b, sign a = sign b → a = b) _ _ eq
    · exact same i hr
  simpa [Fintype.card_prod,Fintype.card_fun] using Fintype.card_le_of_injective g inj

theorem blocks (m d N b : ℕ) (bound : 4*b ≤ N) :
    (N ≤ m*d ∧ b ≤ m*(d/2)) ↔ (N ≤ m*d ∧ (b = 0 ∨ 2 ≤ d)) := by
  constructor
  · rintro ⟨cap,h⟩
    refine ⟨cap,?_⟩
    by_cases hc : 2 ≤ d
    · exact Or.inr hc
    · rw [show d/2 = 0 by omega,Nat.mul_zero] at h
      omega
  · rintro ⟨cap, h|h⟩
    · exact ⟨cap,by omega⟩
    · have e : d ≤ 3 * (d/2) := by omega
      have z : m*d ≤ 3*(m*(d/2)) := by
        calc
          _ ≤ m*(3*(d/2)) := Nat.mul_le_mul_left _ e
          _ = _ := by ring
      exact ⟨cap,by omega⟩

theorem report_packing (r : I) (m d b : ℕ)
    (measured : Fintype.card {s : I → Bool // charge s = 0} = 2*b) :
    (2^(Fintype.card I) ≤ m*d ∧ b ≤ m*(d/2)) ↔
    (2^(Fintype.card I) ≤ m*d ∧ (b = 0 ∨ 2 ≤ d)) := by
  apply blocks m d _ _
  have h := half_bound r
  rw [measured] at h
  omega
end Removal
#print axioms Removal.half_bound
#print axioms Removal.report_packing
