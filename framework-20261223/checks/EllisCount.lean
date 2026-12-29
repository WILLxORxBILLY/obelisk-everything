import Mathlib
/-! # Must a reading count? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.
The count of a thing = (how many x, how many j), a pair of whole numbers. Firing adds counts. A reading by n's sees both numbers only up to multiples of n. n = 1: nothing. n = 2: the meaning. n = 0: everything. -/
namespace Count
/-- **1. A reading of counts that favours nobody reads by n's.** K = the counts that it cannot tell from nothing. It adds up, so K is closed under sums. It favours no start item, so K stays the same when [x, j] is written for x, or for j. Then K = all pairs whose two numbers are multiples of one n. -/
theorem by_n (K : AddSubgroup (ℤ × ℤ)) (left : ∀ a b, (a, b) ∈ K → (a, a + b) ∈ K) (right : ∀ a b, (a, b) ∈ K → (a + b, b) ∈ K) :
    ∃ n : ℤ, ∀ a b, (a, b) ∈ K ↔ n ∣ a ∧ n ∣ b := by
  have up : ∀ a, (a, 0) ∈ K ↔ (0, a) ∈ K := by
    intro a; constructor
    · intro h; have := K.sub_mem (left a 0 h) h; simpa using this
    · intro h; have := K.sub_mem (right 0 a h) h; simpa using this
  have split : ∀ a b, (a, b) ∈ K ↔ (a, 0) ∈ K ∧ (b, 0) ∈ K := by
    intro a b; constructor
    · intro h; constructor
      · have := K.sub_mem (left a b h) h; rw [up]; simpa using this
      · have := K.sub_mem (right a b h) h; simpa using this
    · rintro ⟨h1, h2⟩; have := K.add_mem h1 ((up b).mp h2); simpa using this
  obtain ⟨n, hn⟩ := Int.subgroup_cyclic (K.comap (AddMonoidHom.inl ℤ ℤ))
  refine ⟨n, fun a b => ?_⟩
  have one : ∀ a, (a, 0) ∈ K ↔ n ∣ a := by
    intro a
    have : a ∈ K.comap (AddMonoidHom.inl ℤ ℤ) ↔ (a, 0) ∈ K := by simp [AddSubgroup.mem_comap]
    rw [← this, hn, AddSubgroup.mem_closure_singleton]
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, by simp [mul_comm]⟩
    · rintro ⟨k, rfl⟩; exact ⟨k, by simp [mul_comm]⟩
  rw [split, one, one]
/-- the bracket of two counts; two things are silent in the register when it is even -/
def br (u v : ℤ × ℤ) : ℤ := u.1 * v.2 - u.2 * v.1
/-- the turn of v by u, in counts -/
def turn (u v : ℤ × ℤ) : ℤ × ℤ := (v.1 + br u v * u.1, v.2 + br u v * u.2)
/-- one port up to sign, read by n's -/
def same (n : ℤ) (p q : ℤ × ℤ) : Prop := (n ∣ p.1 - q.1 ∧ n ∣ p.2 - q.2) ∨ (n ∣ p.1 + q.1 ∧ n ∣ p.2 + q.2)
/-- **2. The register's silence stops the reading at four.** F18: if two are silent, the turn changes nothing. Silent = the bracket is even. If a reading by n's keeps to that, for x and [[x, j], j] alone, then n divides 4. -/
theorem silence_stops_at_four (n : ℤ) (keeps : same n (turn (1, 0) (1, 2)) (1, 2)) : n ∣ 4 := by
  simp only [same, turn, br] at keeps
  rcases keeps with ⟨h, _⟩ | ⟨h, _⟩
  · have : n ∣ 2 := by simpa using h
    exact this.trans (by norm_num)
  · simpa using h
/-- **3. And by fours it always holds:** for all u and v that are not both even in their two numbers. -/
theorem by_fours_keeps_it : ∀ u v : ZMod 4 × ZMod 4, (2 * u.1 ≠ 0 ∨ 2 * u.2 ≠ 0) → (2 * v.1 ≠ 0 ∨ 2 * v.2 ≠ 0) → 2 * (u.1 * v.2 - u.2 * v.1) = 0 →
    (v.1 + (u.1 * v.2 - u.2 * v.1) * u.1, v.2 + (u.1 * v.2 - u.2 * v.1) * u.2) = v ∨ (v.1 + (u.1 * v.2 - u.2 * v.1) * u.1, v.2 + (u.1 * v.2 - u.2 * v.1) * u.2) = -v := by decide
/-! ## The sign is the count by fours. Signed meanings of a bare pair: (minus?, x?, j?), with x x = j j = -1 and j x = - x j. -/
abbrev Q := Bool × Bool × Bool
def mul (a b : Q) : Q := (xor (xor a.1 b.1) (xor (a.2.2 && b.2.1) (xor (a.2.1 && b.2.1) (a.2.2 && b.2.2))), xor a.2.1 b.2.1, xor a.2.2 b.2.2)
def oth (a b : Q) : Bool := xor (a.2.1 && b.2.2) (a.2.2 && b.2.1)
/-- plus: x = (1, 0), j = (0, 1), x j = (1, 1). Minus: (1, 2), (2, 1), (1, 3). -/
def four (a : Q) : ZMod 4 × ZMod 4 := match a with
  | (false, true, false) => (1, 0) | (false, false, true) => (0, 1) | (false, true, true) => (1, 1)
  | (true, true, false) => (1, 2) | (true, false, true) => (2, 1) | (true, true, true) => (1, 3) | _ => (0, 0)
/-- the turn of v by u, read by fours -/
def turn4 (u v : ZMod 4 × ZMod 4) : ZMod 4 × ZMod 4 := (v.1 + (u.1 * v.2 - u.2 * v.1) * u.1, v.2 + (u.1 * v.2 - u.2 * v.1) * u.2)
/-- **4. The sign is the count by fours.** For any two signed meanings that are other, the turn in counts, read by fours and up to sign, is the product of the two words. And the six are six. -/
theorem sign_is_by_fours : (∀ a b : Q, oth a b = true → four (mul a b) = turn4 (four a) (four b) ∨ four (mul a b) = -turn4 (four a) (four b)) ∧
    (∀ a b : Q, (a.2.1 || a.2.2) = true → (b.2.1 || b.2.2) = true → (four a = four b ∨ four a = -four b) → a = b) := by
  constructor
  · rintro ⟨a1, a2, a3⟩ ⟨b1, b2, b3⟩; revert a1 a2 a3 b1 b2 b3; decide
  · rintro ⟨a1, a2, a3⟩ ⟨b1, b2, b3⟩; revert a1 a2 a3 b1 b2 b3; decide
/-- **5. Nothing in between.** A rule that sends no message is the square (`Weight.no_message_forces_the_square`). Read by n's, with n > 0, it would have to give n the count of 0. Then it counts nothing at all. -/
theorem nothing_in_between {K : Type*} [Field K] [CharZero K] (f : ℤ → K) (n : ℤ) (hn : n ≠ 0) (square : ∀ k : ℤ, f k = (k : K) ^ 2 * f 1) (by_ns : f n = f 0) : ∀ k, f k = 0 := by
  have h : (n : K) ^ 2 * f 1 = 0 := by rw [← square n, by_ns, square 0]; simp
  have : f 1 = 0 := by
    rcases mul_eq_zero.mp h with h | h
    · exact absurd (pow_eq_zero_iff (two_ne_zero) |>.mp h) (by exact_mod_cast hn)
    · exact h
  intro k; rw [square k, this, mul_zero]
end Count
#print axioms Count.by_n
#print axioms Count.silence_stops_at_four
#print axioms Count.by_fours_keeps_it
#print axioms Count.sign_is_by_fours
#print axioms Count.nothing_in_between
