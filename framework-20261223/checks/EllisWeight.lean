import Mathlib
/-! # Must each reply have one weight? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.
A port or a reply = a pair of whole numbers. The bracket of (a, b) and (c, d) is a d - b c. The opposite of (a, b) is (-b, a). A joint reply = four whole numbers m11 m12 m21 m22: how often each letter of side A comes with each letter of side B. f = the rule that says how much a bracket counts. K = any field. -/
namespace Weight
variable {K : Type*} [Field K]
/-- the bracket of the joint reply with the port (a, b) on side A and the port (c, d) on side B, one after the other -/
def joint (m11 m12 m21 m22 a b c d : ℤ) : ℤ := c * (-b * m12 + a * m22) - d * (-b * m11 + a * m21)
/-- what side B counts at its port (c, d), when side A asks at (a, b): both answers of A together -/
def atB (f : ℤ → K) (m11 m12 m21 m22 a b c d : ℤ) : K := f (joint m11 m12 m21 m22 a b c d) + f (joint m11 m12 m21 m22 (-b) a c d)
/-- the parallelogram law gives the square (as in `Power.lean`) -/
theorem from_parallelogram (f : ℤ → K) (zero : f 0 = 0) (even : ∀ n, f (-n) = f n) (law : ∀ a b, f (a + b) + f (a - b) = 2 * (f a + f b)) : ∀ n : ℤ, f n = (n : K) ^ 2 * f 1 := by
  have nat : ∀ n : ℕ, f n = (n : K) ^ 2 * f 1 ∧ f (n + 1) = ((n : K) + 1) ^ 2 * f 1 := by
    intro n; induction n with
    | zero => constructor
              · simp [zero]
              · simp
    | succ n ih =>
      refine ⟨by push_cast; exact ih.2, ?_⟩
      have h := law (n + 1) 1
      rw [show ((n : ℤ) + 1 - 1) = n by ring, ih.1, ih.2] at h
      have e : f ((n : ℤ) + 1 + 1) = 2 * (((n : K) + 1) ^ 2 * f 1 + f 1) - (n : K) ^ 2 * f 1 := by rw [← h]; ring
      push_cast; rw [e]; ring
  intro n
  rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
  · exact_mod_cast (nat m).1
  · rw [even, (nat m).1]; push_cast; ring
/-- **1. No message, so squares.** Take the joint reply 1 0 1 1: x with x, j with x, j with j. Side B has one port, x, and its opposite. Suppose the shares that B sees do not depend on the port that A asks: count at x with A at p, times count at the opposite with A at x, is the same with the two swapped. Then f is the square. -/
theorem no_message_forces_the_square (f : ℤ → K) (silent : f 0 = 0) (same_port : ∀ n, f (-n) = f n) (some_count : f 1 ≠ 0)
    (no_message : ∀ a b, atB f 1 0 1 1 a b 1 0 * atB f 1 0 1 1 1 0 0 1 = atB f 1 0 1 1 1 0 1 0 * atB f 1 0 1 1 a b 0 1) : ∀ n : ℤ, f n = (n : K) ^ 2 * f 1 := by
  refine from_parallelogram f silent same_port fun a b => ?_
  have h := no_message a b
  simp only [atB, joint] at h
  rw [show (1 : ℤ) * (-b * 0 + a * 1) - 0 * (-b * 1 + a * 1) = a by ring, show (1 : ℤ) * (-a * 0 + -b * 1) - 0 * (-a * 1 + -b * 1) = -b by ring,
    show (0 : ℤ) * (-0 * 0 + 1 * 1) - 1 * (-0 * 1 + 1 * 1) = -1 by ring, show (0 : ℤ) * (-1 * 0 + -0 * 1) - 1 * (-1 * 1 + -0 * 1) = 1 by ring,
    show (1 : ℤ) * (-0 * 0 + 1 * 1) - 0 * (-0 * 1 + 1 * 1) = 1 by ring, show (1 : ℤ) * (-1 * 0 + -0 * 1) - 0 * (-1 * 1 + -0 * 1) = 0 by ring,
    show (0 : ℤ) * (-b * 0 + a * 1) - 1 * (-b * 1 + a * 1) = -(a - b) by ring, show (0 : ℤ) * (-a * 0 + -b * 1) - 1 * (-a * 1 + -b * 1) = a + b by ring,
    same_port, same_port, same_port, silent, add_zero] at h
  apply mul_left_cancel₀ some_count
  linear_combination -h
/-- **2. And the square sends no message,** for every joint reply and all ports. -/
theorem the_square_sends_none (m11 m12 m21 m22 a b a' b' c d : ℤ) :
    atB (fun n : ℤ => (n : ℚ) ^ 2) m11 m12 m21 m22 a b c d * atB (fun n : ℤ => (n : ℚ) ^ 2) m11 m12 m21 m22 a' b' (-d) c =
    atB (fun n : ℤ => (n : ℚ) ^ 2) m11 m12 m21 m22 a' b' c d * atB (fun n : ℤ => (n : ℚ) ^ 2) m11 m12 m21 m22 a b (-d) c := by
  simp only [atB, joint]; push_cast; ring
/-- **3. The equal joint reply does not show it:** x with x and j with j. There every rule gives B the same count at a port and at its opposite. -/
theorem the_equal_reply_is_silent (f : ℤ → K) (same_port : ∀ n, f (-n) = f n) (a b c d : ℤ) : atB f 1 0 0 1 a b c d = atB f 1 0 0 1 a b (-d) c := by
  simp only [atB, joint]
  rw [show (-d) * (-b * 0 + a * 1) - c * (-b * 1 + a * 0) = -(c * (-a * 0 + -b * 1) - d * (-a * 1 + -b * 0)) by ring,
    show (-d) * (-a * 0 + -b * 1) - c * (-a * 1 + -b * 0) = c * (-b * 0 + a * 1) - d * (-b * 1 + a * 0) by ring, same_port, add_comm]
/-- **4. The message that other rules send.** The share of B at x, when A asks at x and when A asks at y = (1, 1). Plain count: 1/3 and 1/2. Cubes: 1/3 and 1/5. Squares: 1/3 and 1/3. -/
def share (f : ℤ → ℚ) (a b : ℤ) : ℚ := atB f 1 0 1 1 a b 1 0 / (atB f 1 0 1 1 a b 1 0 + atB f 1 0 1 1 a b 0 1)
theorem the_message : share (fun n => |(n : ℚ)|) 1 0 = 1 / 3 ∧ share (fun n => |(n : ℚ)|) 1 1 = 1 / 2 ∧
    share (fun n => |(n : ℚ)| ^ 3) 1 0 = 1 / 3 ∧ share (fun n => |(n : ℚ)| ^ 3) 1 1 = 1 / 5 ∧ share (fun n => (n : ℚ) ^ 2) 1 0 = 1 / 3 ∧ share (fun n => (n : ℚ) ^ 2) 1 1 = 1 / 3 := by
  norm_num [share, atB, joint, abs_of_pos, abs_of_neg]
/-- **5. A catch.** Squares send no message by asking. But let side A put [x, j] for its x in the joint reply itself. Then x with x and j with j becomes 1 0 1 1, and the share of B at x goes from 1/2 to 1/3. So firing on one side must not change the joint reply (step 83: a firing adds an item and changes none). -/
def shareOf (m11 m12 m21 m22 : ℤ) : ℚ := atB (fun n : ℤ => (n : ℚ) ^ 2) m11 m12 m21 m22 1 0 1 0 / (atB (fun n : ℤ => (n : ℚ) ^ 2) m11 m12 m21 m22 1 0 1 0 + atB (fun n : ℤ => (n : ℚ) ^ 2) m11 m12 m21 m22 1 0 0 1)
theorem changing_the_reply_sends_one : shareOf 1 0 0 1 = 1 / 2 ∧ shareOf 1 0 1 1 = 1 / 3 := by norm_num [shareOf, atB, joint]
/-! ## Which port is the opposite of which. S = (a, b; c, d) sends a port p to its opposite, and goes along with fusion. -/
/-- **6. If the opposite of the opposite is p itself, some port is its own opposite.** -/
theorem plus_one_fails (S : ℤ × ℤ →+ ℤ × ℤ) (h : ∀ p, S (S p) = p) : ∃ p, p ≠ 0 ∧ (S p = p ∨ S p = -p) := by
  by_cases w : S (1, 0) + (1, 0) = 0
  · exact ⟨(1, 0), by simp, Or.inr (eq_neg_of_add_eq_zero_left w)⟩
  · exact ⟨S (1, 0) + (1, 0), w, Or.inl (by rw [map_add, h, add_comm])⟩
/-- if S S = -1 for S = (a, b; c, d), then d = -a, and a a + b c = -1 -/
theorem minus_one_form (a b c d : ℤ) (h1 : a * a + b * c = -1) (h2 : a * b + b * d = 0) : d = -a := by
  have hb : b ≠ 0 := by rintro rfl; nlinarith [mul_self_nonneg a]
  have : b * (a + d) = 0 := by linarith
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h hb
  · linarith
/-- the bracket of a port with its opposite, for S = (a, b; c, -a) -/
def own (a b c p q : ℤ) : ℤ := c * p ^ 2 - 2 * a * p * q - b * q ^ 2
/-- **7. So it is minus p, and then there is a port whose bracket with its opposite is one.** -/
theorem a_first_port : ∀ (n : ℕ) (a b c : ℤ), c.natAbs ≤ n → a ^ 2 + b * c = -1 → ∃ p q, own a b c p q = 1 ∨ own a b c p q = -1 := by
  intro n; induction n with
  | zero => intro a b c h e; have : c = 0 := by omega
            subst this; nlinarith [sq_nonneg a]
  | succ n ih =>
    intro a b c h e
    by_cases one : c.natAbs ≤ 1
    · have : c = 0 ∨ c = 1 ∨ c = -1 := by omega
      rcases this with rfl | rfl | rfl
      · nlinarith [sq_nonneg a]
      · exact ⟨1, 0, Or.inl (by simp [own])⟩
      · exact ⟨1, 0, Or.inr (by simp [own])⟩
    · -- bring a below half of c, then swap the two sides
      have hc : c ≠ 0 := by rintro rfl; simp at one
      obtain ⟨k, hk⟩ : ∃ k, (2 * (a - k * c)) ^ 2 ≤ c ^ 2 := by
        refine ⟨round ((a : ℚ) / c), ?_⟩
        have r := abs_sub_round ((a : ℚ) / c)
        have c0 : (c : ℚ) ≠ 0 := by exact_mod_cast hc
        have : |2 * ((a : ℚ) - round ((a : ℚ) / c) * c)| ≤ |(c : ℚ)| := by
          have e2 : 2 * ((a : ℚ) - round ((a : ℚ) / c) * c) = 2 * c * ((a : ℚ) / c - round ((a : ℚ) / c)) := by field_simp; ring
          rw [e2, abs_mul, abs_mul]; have := abs_nonneg (c : ℚ); norm_num; nlinarith
        have := sq_le_sq' (by linarith [abs_nonneg (2 * ((a : ℚ) - round ((a : ℚ) / c) * c)), neg_abs_le (c : ℚ)]) this
        rw [sq_abs, sq_abs] at this; exact_mod_cast this
      set a' := a - k * c with ha
      set b' := b + 2 * a * k - k ^ 2 * c with hb
      have e' : a' ^ 2 + b' * c = -1 := by rw [ha, hb]; linear_combination e
      have c2 : 4 ≤ c ^ 2 := by have : 2 ≤ |c| := by rw [Int.abs_eq_natAbs]; omega
                                nlinarith [sq_abs c]
      have small : b' ^ 2 < c ^ 2 := by
        have : (b' * c) ^ 2 = (a' ^ 2 + 1) ^ 2 := by rw [show b' * c = -(a' ^ 2 + 1) by linarith]; ring
        have a4 : 4 * a' ^ 2 ≤ c ^ 2 := by nlinarith
        by_contra ge; push_neg at ge
        have : c ^ 2 * c ^ 2 ≤ (a' ^ 2 + 1) ^ 2 := by rw [← this, mul_pow]; exact mul_le_mul_of_nonneg_right ge (sq_nonneg c)
        nlinarith [sq_nonneg a']
      have lt : (-b').natAbs ≤ n := by
        have := Int.natAbs_lt_natAbs_of_nonneg_of_lt (sq_nonneg b') small
        rw [Int.natAbs_pow, Int.natAbs_pow] at this
        have := lt_of_pow_lt_pow_left₀ 2 (Nat.zero_le _) this
        rw [Int.natAbs_neg]; omega
      obtain ⟨P, Q, h1⟩ := ih a' (-c) (-b') lt (by linarith)
      refine ⟨Q + k * P, P, ?_⟩
      have same : own a b c (Q + k * P) P = own a' (-c) (-b') P Q := by simp only [own, ha, hb]; ring
      rw [same]; exact h1
end Weight
#print axioms Weight.no_message_forces_the_square
#print axioms Weight.the_square_sends_none
#print axioms Weight.the_equal_reply_is_silent
#print axioms Weight.the_message
#print axioms Weight.plus_one_fails
#print axioms Weight.a_first_port
#print axioms Weight.changing_the_reply_sends_one
#print axioms Weight.minus_one_form
