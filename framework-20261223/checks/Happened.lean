import Mathlib.Data.Fintype.Card
import Mathlib.Data.Set.Card
import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # When is "it has happened" a fact? Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 274)
S: states, records and all. F: what one act, or one beat, makes of a state. A: the states that may be there. A reading looks at the state and at nothing else.
1. `tells_nothing`, `undone_tells_nothing`: if each state that may be there is also one an act leads to, a reading that says yes after every act says yes always; so for every law that can be undone on finitely many states. 2. `tells_iff`: just when no start is reached from a start by one to N acts, some reading says no at every start and yes after them. 3. `room`: to tell how many acts, up to N, there must be N + 1 times as many states as starts. `up_to_a_round`: a state that comes back after p acts can not count to p. 4. `one_look`: all states alike likely, one look comes out alike for any two laws and any numbers of acts. 5. `kept_counts`: if each act puts in one new thing that stays, the things tell the acts. -/
open Finset
namespace Happened
variable {S : Type*}
/-- **If each state that may be there is also one that an act leads to, no reading says that an act has happened.** One that says yes after every act says yes always -/
theorem tells_nothing (F : S → S) (A : Set S) (after : ∀ s ∈ A, ∃ r ∈ A, F r = s) (T : S → Prop) (yes : ∀ r ∈ A, T (F r)) : ∀ s ∈ A, T s := fun s hs => by
  obtain ⟨r, hr, e⟩ := after s hs
  exact e ▸ yes r hr
/-- **So it is for every law that can be undone, on finitely many states** -/
theorem undone_tells_nothing (F : S → S) (A : Set S) (fin : A.Finite) (one : Set.InjOn F A) (stays : Set.MapsTo F A A) (T : S → Prop) (yes : ∀ r ∈ A, T (F r)) : ∀ s ∈ A, T s := by
  refine tells_nothing F A (fun s hs => ?_) T yes
  have e : F '' A = A := Set.eq_of_subset_of_ncard_le stays.image_subset (Set.ncard_image_of_injOn one).ge fin
  rw [← e] at hs; exact hs
/-- **Exactly when.** There is a reading that says no at every start and yes after any number of acts from one to N, just when no start is reached from a start by so many acts -/
theorem tells_iff (F : S → S) (A : Set S) (N : ℕ) : (∃ T : S → Prop, (∀ s ∈ A, ¬T s) ∧ ∀ s ∈ A, ∀ n, 1 ≤ n → n ≤ N → T (F^[n] s)) ↔ ∀ s ∈ A, ∀ n, 1 ≤ n → n ≤ N → F^[n] s ∉ A := by
  constructor
  · rintro ⟨T, no, yes⟩ s hs n h1 hN h
    exact no _ h (yes s hs n h1 hN)
  · intro h
    exact ⟨fun s => s ∉ A, fun s hs => not_not.2 hs, fun s hs n h1 hN => h s hs n h1 hN⟩
/-- **What it costs to count.** A law that can be undone. If a reading tells for every start how many acts have happened, from none to N, then there are at least N + 1 times as many states as starts -/
theorem room [Fintype S] [DecidableEq S] (F : S → S) (one : Function.Injective F) (A : Finset S) (N : ℕ) (read : S → ℕ) (right : ∀ n ≤ N, ∀ s ∈ A, read (F^[n] s) = n) : (N + 1) * A.card ≤ Fintype.card S := by
  have inj : Set.InjOn (fun p : ℕ × S => F^[p.1] p.2) (range (N + 1) ×ˢ A : Finset (ℕ × S)) := by
    rintro ⟨n, s⟩ h ⟨k, r⟩ g e
    obtain ⟨h1, h2⟩ := mem_product.1 (mem_coe.1 h); obtain ⟨g1, g2⟩ := mem_product.1 (mem_coe.1 g)
    have hn := right n (Nat.lt_succ_iff.1 (mem_range.1 h1)) s h2
    have hk := right k (Nat.lt_succ_iff.1 (mem_range.1 g1)) r g2
    simp only at e
    have nk : n = k := by rw [← hn, ← hk, e]
    subst nk
    exact Prod.ext rfl (one.iterate n e)
  have := card_le_card_of_injOn _ (fun p _ => mem_univ (F^[p.1] p.2)) inj
  rwa [card_product, card_range, card_univ] at this
/-- a state that comes back after p acts: nobody can count to p by it -/
theorem up_to_a_round (F : S → S) (s : S) (p : ℕ) (hp : 1 ≤ p) (back : F^[p] s = s) (read : S → ℕ) : ¬∀ n ≤ p, read (F^[n] s) = n := fun h => by
  have h0 := h 0 (Nat.zero_le _); have h1 := h p le_rfl
  rw [back] at h1; rw [Function.iterate_zero, id] at h0; omega
/-- **One look at an even crowd tells nothing of the law.** All states alike likely: whatever is read, it comes out alike in the mean after any number of acts of any law that can be undone, and after none -/
theorem one_look [Fintype S] (F G : S ≃ S) (n k : ℕ) (read : S → ℝ) : ∑ s, read (F^[n] s) = ∑ s, read (G^[k] s) := by
  have h (H : S ≃ S) (j : ℕ) : ∑ s, read (H^[j] s) = ∑ s, read s := by
    induction j with
    | zero => rfl
    | succ j ih => rw [← ih]; exact Equiv.sum_comp H fun s => read (H^[j] s)
  rw [h, h]
/-- **If what is made stays, the act is its own record.** Each act puts in one new thing: then the number of things tells how many acts have happened -/
theorem kept_counts {T : Type*} (state : ℕ → Finset T) (adds : ∀ n, (state (n + 1)).card = (state n).card + 1) (n : ℕ) : (state n).card - (state 0).card = n := by
  have : ∀ n, (state n).card = (state 0).card + n := fun n => by
    induction n with
    | zero => rfl
    | succ n h => rw [adds, h]; ring
  rw [this]; omega
end Happened
#print axioms Happened.tells_nothing
#print axioms Happened.undone_tells_nothing
#print axioms Happened.tells_iff
#print axioms Happened.room
#print axioms Happened.up_to_a_round
#print axioms Happened.one_look
#print axioms Happened.kept_counts
