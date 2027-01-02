import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
open Finset
namespace Evenly
variable {S : Type*} [Fintype S] [DecidableEq S]
/-- **Counting tells nothing just when the weight is even along the acts.** -/
theorem even_iff (p : S → ℝ) (a : Equiv.Perm S) : (∀ f : S → ℝ, ∑ s, p s * f (a s) = ∑ s, p s * f s) ↔ ∀ s, p (a s) = p s := by
  constructor
  · intro h s
    have := h fun r => if r = a s then 1 else 0
    simp only [mul_ite, mul_one, mul_zero, a.injective.eq_iff, sum_ite_eq', mem_univ, if_true] at this
    exact this.symm
  · intro h f
    rw [← Equiv.sum_comp a fun s => p s * f s]
    exact sum_congr rfl fun s _ => by rw [h]
/-- so it is even on all that acts can reach from one another, in any order and number, there and back -/
theorem even_on_reach (p : S → ℝ) (Γ : Set (Equiv.Perm S)) (h : ∀ a ∈ Γ, ∀ s, p (a s) = p s) (g : Equiv.Perm S) (hg : g ∈ Subgroup.closure Γ) (s : S) : p (g s) = p s := by
  induction hg using Subgroup.closure_induction generalizing s with
  | mem a ha => exact h a ha s
  | one => rfl
  | mul a b _ _ ha hb => rw [Equiv.Perm.mul_apply, ha, hb]
  | inv a _ ha => have := ha (a⁻¹ s); rw [Equiv.Perm.apply_inv_self] at this; exact this.symm
/-- **Either or.** If some reading comes out other in the mean after an act than before it, the weight is not even: some state weighs other than the one the act makes of it -/
theorem either_or (p : S → ℝ) (a : Equiv.Perm S) (f : S → ℝ) (told : ∑ s, p s * f (a s) ≠ ∑ s, p s * f s) : ∃ s, p (a s) ≠ p s := by
  by_contra h; push_neg at h; exact told ((even_iff p a).2 h f)
/-- **What it costs in evenness.** If a reading tells for sure how many acts have happened, from none to N, whatever start came up, then some start has at least N + 1 times its even share -/
theorem uneven (p : S → ℝ) (p0 : ∀ s, 0 ≤ p s) (all : ∑ s, p s = 1) (a : Equiv.Perm S) (N : ℕ) (read : S → ℕ) (right : ∀ s, 0 < p s → ∀ n ≤ N, read ((a^[n]) s) = n) : ∃ s, ((N : ℝ) + 1) / Fintype.card S ≤ p s := by
  classical
  let A := univ.filter fun s => 0 < p s
  have room : (N + 1) * A.card ≤ Fintype.card S := by
    have inj : Set.InjOn (fun x : ℕ × S => (a^[x.1]) x.2) (range (N + 1) ×ˢ A : Finset (ℕ × S)) := by
      rintro ⟨n, s⟩ h ⟨k, r⟩ g e
      obtain ⟨h1, h2⟩ := mem_product.1 (mem_coe.1 h); obtain ⟨g1, g2⟩ := mem_product.1 (mem_coe.1 g)
      have hn := right s (mem_filter.1 h2).2 n (Nat.lt_succ_iff.1 (mem_range.1 h1))
      have hk := right r (mem_filter.1 g2).2 k (Nat.lt_succ_iff.1 (mem_range.1 g1))
      simp only at e
      have nk : n = k := by rw [← hn, ← hk, e]
      subst nk
      exact Prod.ext rfl (a.injective.iterate n e)
    have := card_le_card_of_injOn _ (fun x _ => mem_univ ((a^[x.1]) x.2)) inj
    rwa [card_product, card_range, card_univ] at this
  by_contra no
  push_neg at no
  have sumA : ∑ s ∈ A, p s = 1 := by
    rw [← all]; exact sum_subset (filter_subset _ _) fun s _ h => le_antisymm (not_lt.1 fun q => h (mem_filter.2 ⟨mem_univ _, q⟩)) (p0 s)
  have ne : A.Nonempty := by
    by_contra e; rw [not_nonempty_iff_eq_empty] at e; rw [e, sum_empty] at sumA; exact zero_ne_one sumA
  have lt := sum_lt_sum_of_nonempty ne fun s _ => no s
  rw [sumA, sum_const, nsmul_eq_mul] at lt
  have c0 : (0 : ℝ) < Fintype.card S := by
    obtain ⟨s, _⟩ := ne; exact_mod_cast Fintype.card_pos_iff.2 ⟨s⟩
  rw [← mul_div_assoc, lt_div_iff₀ c0, one_mul] at lt
  have : ((N : ℝ) + 1) * A.card ≤ Fintype.card S := by exact_mod_cast room
  linarith
end Evenly
#print axioms Evenly.even_iff
#print axioms Evenly.even_on_reach
#print axioms Evenly.either_or
#print axioms Evenly.uneven
