import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Real.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Topology.Instances.Real
import Mathlib.Tactic
/-! # Even weight, and "it has happened". Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 278)
S: states. p s: how often s is there, or how likely. a: an act that can be undone. A reading f is any number read off a state; its mean over many looks is the sum of p s x f s.
1. `even_iff`: no reading changes its mean by the act just when p is the same for each state and the one the act makes of it. `even_on_reach`: then p is even on all that acts reach from one another. 2. `either_or`: so if some reading tells, in the mean, that an act has happened, the weight is not even. 3. `uneven`: to tell for sure how many acts, up to N, some start must have N + 1 times its even share at least. 4. `a_beginning_weighs_nothing`: where nothing is undone and some states are no after (what is made stays), a weight that acts leave as it is gives nothing to every start and to all that comes of it. 5. `never_forgets`: finitely many states, an act that can be undone: a weight that comes ever nearer to some weight was that weight from the start. -/
set_option linter.unusedSectionVars false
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
/-- states without end, an act that never makes one state of two; p stays as it is: each state weighs what the one it came from weighed, and one that came from none weighs nothing -/
theorem a_beginning_weighs_nothing {T : Type*} (a : T → T) (p : T → ℝ) (from_one : ∀ s, p (a s) = p s) (from_none : ∀ s, (∀ r, a r ≠ s) → p s = 0) (s : T) (start : ∀ r, a r ≠ s) (n : ℕ) : p (a^[n] s) = 0 := by
  induction n with
  | zero => exact from_none s start
  | succ n h => rw [Function.iterate_succ_apply', from_one, h]
/-- **A law that can be undone never forgets.** If by doing the act again and again the weight of each state comes ever nearer to q, it was q from the start -/
theorem never_forgets (p q : S → ℝ) (a : Equiv.Perm S) (h : ∀ s, Filter.Tendsto (fun n : ℕ => p ((a ^ n) s)) Filter.atTop (nhds (q s))) : p = q := by
  funext s
  have pos : 0 < orderOf a := orderOf_pos a
  have back : (fun k : ℕ => p ((a ^ (orderOf a * k)) s)) = fun _ => p s := by
    funext k; rw [pow_mul, pow_orderOf_eq_one, one_pow, Equiv.Perm.one_apply]
  have far : Filter.Tendsto (fun k : ℕ => orderOf a * k) Filter.atTop Filter.atTop := Filter.tendsto_id.const_mul_atTop' pos
  have := (h s).comp far
  exact tendsto_nhds_unique (tendsto_const_nhds.congr fun k => (congrFun back k).symm) this
/-- The Ellis session's `even_if_alike` (`checks/EllisMeasure.lean`) with the total put in: among all weights that add up to 1 only p stays under the law T, and T can not tell the things apart; then p is even. (There "only p stays" is asked among all functions. A law that only moves weight about leaves 0 as it is, so there p would be 0: `without_total`.) -/
theorem even_end (T : (S → ℝ) → S → ℝ) (p : S → ℝ) (one : ∑ s, p s = 1) (stay : T p = p) (only : ∀ q : S → ℝ, ∑ s, q s = 1 → T q = q → q = p) (Γ : Set (Equiv.Perm S)) (alike : ∀ g ∈ Γ, ∀ q : S → ℝ, T (q ∘ g) = T q ∘ g) (all : ∀ x y, ∃ g ∈ Γ, g x = y) (x y : S) : p x = p y := by
  obtain ⟨g, hg, e⟩ := all x y
  have h := congrFun (only (p ∘ g) (by rw [← one]; exact Equiv.sum_comp g p) (by rw [alike g hg, stay])) x
  rw [Function.comp_apply, e] at h; exact h.symm
theorem without_total {X : Type*} (T : (X → ℝ) → X → ℝ) (p : X → ℝ) (only : ∀ q, T q = q → q = p) (moves_only : T 0 = 0) : p = 0 := (only 0 moves_only).symm
end Evenly
#print axioms Evenly.even_iff
#print axioms Evenly.even_on_reach
#print axioms Evenly.either_or
#print axioms Evenly.uneven
#print axioms Evenly.a_beginning_weighs_nothing
#print axioms Evenly.never_forgets
#print axioms Evenly.even_end
#print axioms Evenly.without_total
