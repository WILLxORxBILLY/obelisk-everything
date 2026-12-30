import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

set_option autoImplicit false
namespace Proposal.Shield

variable {J : Type}

/-- The guessed colour is none, all others have reserved replies. -/
def sound (src : Option J) (aux : Option Bool) (reply : Sum Bool J) : Prop :=
  (∀ j, src = some j → reply ≠ .inr j) ∧
  (src = none → ∀ b, aux = some b → reply ≠ .inl b)

theorem reserved {src : Option J} {aux : Option Bool} {j : J}
    (h : sound src aux (.inr j)) : src ≠ some j :=
  fun he => h.1 j he rfl

theorem simulated {b c : Bool}
    (h : sound (none : Option J) (some c) (.inl b)) : (!b) = c := by
  have z : b ≠ c := fun e => h.2 rfl c rfl (by rw [e])
  cases b <;> cases c <;> simp_all

/-- Undefined inner questions can take either bit in the guessed world. -/
theorem illegal (b : Bool) : sound (none : Option J) none (.inl b) := by
  simp [sound]

/-- Loss from two independent attempts per sampler. Counts are integers. -/
theorem amplify (n f : ℕ) (hf : 2*f ≤ n) : 3*(n*n) ≤ 4*(n*n - f*f) := by
  have h : 4*(f*f) ≤ n*n := by nlinarith [Nat.mul_le_mul hf hf]
  omega

theorem joint (n a p b : ℕ) (ha : 3*n ≤ 4*a) (hb : 3*p ≤ 4*b) :
    n*p ≤ 2*(a*b) := by
  nlinarith [Nat.mul_le_mul ha hb]

/-- A solver that always finds a live seed in the guessed world may fail elsewhere. -/
theorem finish {X : Type} (src : Option J) (ok : X → Bool)
    (x : X) (guess : src = none → ok x = true)
    (failed : ok x = false) : src ≠ none := by
  intro h
  have := guess h
  simp_all

/- Lifted lists, one per private world. -/
open Finset
theorem unionBound {C W : Type} [DecidableEq C] [Fintype W] (lists : W → Finset C)
    (t : ℕ) (cap : ∀ i, (lists i).card ≤ t)
    (alphabet : Finset C) (large : Fintype.card W * t < alphabet.card) :
    ∃ c ∈ alphabet, ∀ i, c ∉ lists i := by
  have h : (univ.biUnion lists).card < alphabet.card := by
    apply lt_of_le_of_lt card_biUnion_le
    apply lt_of_le_of_lt (sum_le_sum (fun i _ => cap i))
    simpa using large
  obtain ⟨c,hc,hout⟩ := not_subset.mp (show ¬alphabet ⊆ univ.biUnion lists from fun s => (Nat.not_le_of_lt h) (card_le_card s))
  exact ⟨c,hc,fun i hi => hout (mem_biUnion.mpr ⟨i,mem_univ i,hi⟩)⟩

/-- Support of a tensor coefficient surviving all cylinder tests. -/
theorem degree {t d : ℕ} (cost : Fin t → ℕ) (kernel : Fin t → Prop)
    (price : ∀ i, kernel i → d ≤ cost i) (all : ∀ i, kernel i) :
    t*d ≤ ∑ i, cost i := by
  simpa using sum_le_sum (s := univ) (fun i _ => price i (all i))

#print axioms reserved
#print axioms simulated
#print axioms illegal
#print axioms amplify
#print axioms joint
#print axioms finish
#print axioms unionBound
#print axioms degree
end Proposal.Shield
