import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic
/-! # What do turns do on a net? Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 170)
A meaning on a net is a set of places (step 156: a kind is two places, its ends); two meanings add up to the places that are in just one of them, and they are other when they share an odd number.
The register's turn (F18): m turned by a is m + a if they are other, and m if not. A start item joins two places i and j.
1. `turn_is_swap`: the turn by the item i-j puts i in the place of j and j in the place of i, in every meaning, on every net.
On a row let the items turn in two sets by turns: first those that begin at an even place, then those that begin at an odd one, and so on. Items of one set touch no common place, so they are silent to
each other, and their order does not matter.
2. `travels`: then every place moves on by one place at each beat, for ever: the even ones to the right, the odd ones to the left. `one_speed`.
3. `whole` and `stretches`: a thing whose two ends are both even or both odd travels as it is; one with an even and an odd end grows or shrinks by two at each beat.
4. `wave`: any marks on the places obey F (t + 2) x + F t x = F (t + 1) (x - 1) + F (t + 1) (x + 1): the change of the change with the beats is the change of the change along the row.
   That is the law of a wave with one speed. It has the minus that no count can have (step 160).
5. `turned_back`: an item that misses its beat turns back what it should have moved.
6. `one_item_each`: on every net, items that turn at one beat must be silent to each other, for otherwise their order matters. Then each place is touched by one of them at most. So nothing goes
   further than one link at a beat. -/
namespace TurnsTravel
/-! ## 1. The turn by an item is a swap of its two places -/
section Swap
variable {V : Type*} [DecidableEq V]
def other (m a : Finset V) : Prop := (m ∩ a).card % 2 = 1
instance (m a : Finset V) : Decidable (other m a) := by unfold other; infer_instance
/-- the register's turn -/
def turn (m a : Finset V) : Finset V := if other m a then symmDiff m a else m
theorem turn_is_swap (m : Finset V) {i j : V} (ne : i ≠ j) : turn m {i, j} = m.map (Equiv.swap i j).toEmbedding := by
  have mem : ∀ x, x ∈ m.map (Equiv.swap i j).toEmbedding ↔ Equiv.swap i j x ∈ m := fun x => by
    simp only [Finset.mem_map, Equiv.coe_toEmbedding]
    constructor
    · rintro ⟨y, hy, rfl⟩; rwa [Equiv.swap_apply_self]
    · intro h; exact ⟨_, h, Equiv.swap_apply_self i j x⟩
  by_cases hi : i ∈ m <;> by_cases hj : j ∈ m
  · have e : m ∩ {i, j} = {i, j} := Finset.inter_eq_right.2 (by intro x hx; simp only [Finset.mem_insert, Finset.mem_singleton] at hx; rcases hx with rfl | rfl <;> assumption)
    have o : ¬ other m {i, j} := by unfold other; rw [e, Finset.card_pair ne]; decide
    ext x; rw [turn, if_neg o, mem]
    by_cases h1 : x = i
    · subst h1; simp [Equiv.swap_apply_left, hi, hj]
    · by_cases h2 : x = j
      · subst h2; simp [Equiv.swap_apply_right, hi, hj]
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
  · have e : m ∩ {i, j} = {i} := by ext x; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton]; constructor
                                    · rintro ⟨h, rfl | rfl⟩; exacts [rfl, absurd h hj]
                                    · rintro rfl; exact ⟨hi, Or.inl rfl⟩
    have o : other m {i, j} := by unfold other; rw [e, Finset.card_singleton]
    ext x; rw [turn, if_pos o, mem, Finset.mem_symmDiff]; simp only [Finset.mem_insert, Finset.mem_singleton]
    by_cases h1 : x = i
    · subst h1; simp [Equiv.swap_apply_left, hi, hj]
    · by_cases h2 : x = j
      · subst h2; simp [Equiv.swap_apply_right, hi, hj]
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]; simp [h1, h2]
  · have e : m ∩ {i, j} = {j} := by ext x; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton]; constructor
                                    · rintro ⟨h, rfl | rfl⟩; exacts [absurd h hi, rfl]
                                    · rintro rfl; exact ⟨hj, Or.inr rfl⟩
    have o : other m {i, j} := by unfold other; rw [e, Finset.card_singleton]
    ext x; rw [turn, if_pos o, mem, Finset.mem_symmDiff]; simp only [Finset.mem_insert, Finset.mem_singleton]
    by_cases h1 : x = i
    · subst h1; simp [Equiv.swap_apply_left, hi, hj]
    · by_cases h2 : x = j
      · subst h2; simp [Equiv.swap_apply_right, hi, hj]
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]; simp [h1, h2]
  · have e : m ∩ {i, j} = ∅ := by ext x; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton, Finset.not_mem_empty, iff_false]; rintro ⟨h, rfl | rfl⟩; exacts [hi h, hj h]
    have o : ¬ other m {i, j} := by unfold other; rw [e, Finset.card_empty]; decide
    ext x; rw [turn, if_neg o, mem]
    by_cases h1 : x = i
    · subst h1; simp [Equiv.swap_apply_left, hi, hj]
    · by_cases h2 : x = j
      · subst h2; simp [Equiv.swap_apply_right, hi, hj]
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
end Swap
/-! ## 2. The row, in two sets by turns -/
/-- at beat t the items (p, p + 1) turn for which p - t is even. So a place x goes to x + 1 if x - t is even, and to x - 1 if not. -/
def beat (t : ℕ) (x : ℤ) : ℤ := if (x - t) % 2 = 0 then x + 1 else x - 1
/-- that is what the swaps of those items do: x and its partner change places, and every other item of the set leaves x alone -/
theorem beat_is_swap (t : ℕ) (p x : ℤ) (hp : (p - t) % 2 = 0) (hx : x = p ∨ x = p + 1) : beat t x = Equiv.swap p (p + 1) x := by
  rcases hx with rfl | rfl
  · rw [Equiv.swap_apply_left, beat, if_pos hp]
  · rw [Equiv.swap_apply_right, beat, if_neg (by omega)]; ring
theorem others_leave_alone (p x : ℤ) (h1 : x ≠ p) (h2 : x ≠ p + 1) : Equiv.swap p (p + 1) x = x := Equiv.swap_apply_of_ne_of_ne h1 h2
/-- where the mark that begins at p is after t beats -/
def pos (p : ℤ) : ℕ → ℤ
  | 0 => p
  | t + 1 => beat t (pos p t)
/-- **2. Everything travels.** -/
theorem travels (p : ℤ) (t : ℕ) : pos p t = if p % 2 = 0 then p + t else p - t := by
  induction t with
  | zero => simp [pos]
  | succ t ih =>
    show beat t (pos p t) = _; rw [ih]; unfold beat
    split_ifs with h1 h2 h2 <;> push_cast <;> omega
theorem one_speed (p : ℤ) (t : ℕ) : |pos p t - p| = t := by
  rw [travels]; split_ifs
  · rw [add_sub_cancel_left, abs_of_nonneg (Int.ofNat_nonneg t)]
  · rw [sub_sub_cancel_left, abs_neg, abs_of_nonneg (Int.ofNat_nonneg t)]
/-- **3.** a thing with two even or two odd ends keeps its length -/
theorem whole (p q : ℤ) (h : p % 2 = q % 2) (t : ℕ) : pos q t - pos p t = q - p := by
  rw [travels, travels]; split_ifs <;> omega
theorem stretches (p q : ℤ) (hp : p % 2 = 1) (hq : q % 2 = 0) (t : ℕ) : pos q t - pos p t = q - p + 2 * t := by
  rw [travels, travels, if_pos hq, if_neg (by omega)]; ring
/-! ## 4. The wave -/
/-- marks on the places: what is at x after a beat is what was at the place that x comes from. A beat done twice is nothing, so that place is beat t x. -/
def marks (f : ℤ → ℝ) : ℕ → ℤ → ℝ
  | 0 => f
  | t + 1 => fun x => marks f t (beat t x)
theorem beat_beat (t : ℕ) (x : ℤ) : beat t (beat t x) = x := by unfold beat; split_ifs <;> omega
/-- **4.** the law of a wave, exactly, for any marks -/
theorem wave (f : ℤ → ℝ) (t : ℕ) (x : ℤ) : marks f (t + 2) x + marks f t x = marks f (t + 1) (x - 1) + marks f (t + 1) (x + 1) := by
  show marks f t (beat t (beat (t + 1) x)) + marks f t x = marks f t (beat t (x - 1)) + marks f t (beat t (x + 1))
  by_cases h : (x - t) % 2 = 0
  · have a : beat (t + 1) x = x - 1 := by unfold beat; rw [if_neg (by push_cast; omega)]
    have b : beat t (x + 1) = x := by unfold beat; rw [if_neg (by omega)]; ring
    rw [a, b]
  · have a : beat (t + 1) x = x + 1 := by unfold beat; rw [if_pos (by push_cast; omega)]
    have b : beat t (x - 1) = x := by unfold beat; rw [if_pos (by omega)]; ring
    rw [a, b, add_comm]
/-- **5. Turned back.** If the item that should move x at beat t misses it, x stays, and at the next beat it goes the other way. -/
theorem turned_back (t : ℕ) (x : ℤ) : beat (t + 1) x - x = -(beat t x - x) := by
  unfold beat; split_ifs <;> push_cast at * <;> omega
/-- **6. No more than one link at a beat, on every net.** Two items that have the place i and are silent to each other are one and the same. -/
theorem one_item_each {V : Type*} [DecidableEq V] {i j k : V} (hj : i ≠ j) (hk : i ≠ k) (silent : ¬ other ({i, j} : Finset V) {i, k}) : j = k := by
  by_contra ne; apply silent; unfold other
  have : ({i, j} : Finset V) ∩ {i, k} = {i} := by
    ext x; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton]
    constructor
    · rintro ⟨a, b⟩
      rcases a with a | a
      · exact a
      · rcases b with b | b
        · exact b
        · exact absurd (a.symm.trans b) ne
    · rintro rfl; exact ⟨Or.inl rfl, Or.inl rfl⟩
  rw [this, Finset.card_singleton]
end TurnsTravel
#print axioms TurnsTravel.turn_is_swap
#print axioms TurnsTravel.travels
#print axioms TurnsTravel.wave
#print axioms TurnsTravel.turned_back
#print axioms TurnsTravel.one_item_each
