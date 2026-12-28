import Mathlib
/-! # Why squares. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
A port (a, b) and a reply (c, d) are pairs of whole numbers. Their bracket is a d - b c. The opposite of the port (a, b) is (-b, a) (step 78). f = the rule that says how much a bracket counts. K = any field, such as the rationals or the reals. No lists of cases. -/
namespace Power
variable {K : Type*} [Field K]
/-- a rule with the parallelogram law is the square -/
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
/-- **1. Only the square.** Let f be any rule such that
(silent) a bracket of 0 counts 0,
(same port) (a, b) and (-a, -b) are one port, so f does not see a sign,
(one weight) a port and its opposite share each reply between them, and how much the reply weighs does not depend on the port that is asked: the two counts add up to size (port) times weight (reply).
Then f n = n * n * f 1. -/
theorem only_the_square (f : ℤ → K) (size weight : ℤ → ℤ → K) (silent : f 0 = 0) (same_port : ∀ n, f (-n) = f n) (some_count : f 1 ≠ 0)
    (one_weight : ∀ a b c d, f (a * d - b * c) + f (-b * d - a * c) = size a b * weight c d) : ∀ n : ℤ, f n = (n : K) ^ 2 * f 1 := by
  have w0 : ∀ a b, f a + f b = size a b * weight 1 0 := by
    intro a b; have := one_weight a b 1 0
    rw [show a * 0 - b * 1 = -b by ring, show -b * 0 - a * 1 = -a by ring, same_port, same_port] at this; rw [← this]; ring
  have w1 : ∀ a b, f (a - b) + f (a + b) = size a b * weight 1 1 := by
    intro a b; have := one_weight a b 1 1
    rw [show a * 1 - b * 1 = a - b by ring, show -b * 1 - a * 1 = -(a + b) by ring, same_port] at this; exact this
  have a0 := w0 1 0; have a1 := w1 1 0
  rw [silent, add_zero] at a0
  rw [show (1 : ℤ) - 0 = 1 by ring, show (1 : ℤ) + 0 = 1 by ring] at a1
  have s : size 1 0 ≠ 0 := fun h => some_count (by rw [a0, h, zero_mul])
  have t : weight 1 1 = 2 * weight 1 0 := by
    apply mul_left_cancel₀ s; rw [← a1, a0]; ring
  refine from_parallelogram f silent same_port fun a b => ?_
  rw [add_comm, w1, t, w0]; ring
/-- **1b. The same, without the words size and weight.** Suppose only this: if one reply weighs r times as much as another when one port is asked, then it weighs r times as much when any other port is asked. (Written without division: total q w * total q' w' = total q w' * total q' w.) Then the rule is the square. -/
theorem only_the_square_by_ratios (f : ℤ → K) (silent : f 0 = 0) (same_port : ∀ n, f (-n) = f n) (some_count : f 1 ≠ 0)
    (same_ratio : ∀ a b a' b' c d c' d', (f (a * d - b * c) + f (-b * d - a * c)) * (f (a' * d' - b' * c') + f (-b' * d' - a' * c')) = (f (a * d' - b * c') + f (-b * d' - a * c')) * (f (a' * d - b' * c) + f (-b' * d - a' * c))) :
    ∀ n : ℤ, f n = (n : K) ^ 2 * f 1 := by
  refine only_the_square f (fun a b => f (a * 0 - b * 1) + f (-b * 0 - a * 1)) (fun c d => (f (1 * d - 0 * c) + f (-0 * d - 1 * c)) / f 1) silent same_port some_count fun a b c d => ?_
  have h := same_ratio a b 1 0 c d 1 0
  have e : f (1 * 0 - 0 * 1) + f (-0 * 0 - 1 * 1) = f 1 := by norm_num [silent, same_port]
  rw [e] at h
  rw [← mul_div_assoc, ← h, mul_div_assoc, div_self some_count, mul_one]
/-- **1c. Without a size there is no rule at all.** If the total at a port did not grow with the port, then f 1 = 0. -/
theorem no_rule_without_size (f : ℤ → K) (weight : ℤ → ℤ → K) (silent : f 0 = 0) (same_port : ∀ n, f (-n) = f n)
    (total : ∀ a b c d, f (a * d - b * c) + f (-b * d - a * c) = weight c d) : f 1 = 0 := by
  have p := total 1 0 1 0; have q := total 1 1 1 0
  norm_num [silent, same_port] at p q
  rw [← p] at q; exact add_right_eq_self.mp q
/-- **2. And the square does it:** size and weight are the sums of the two squares. -/
theorem the_square_does (a b c d : ℤ) : (a * d - b * c) ^ 2 + (-b * d - a * c) ^ 2 = (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) := by ring
/-- **3. No other power.** If the size of the bracket to the power k keeps one weight, then k = 2. -/
theorem no_other_power (k : ℕ) (hk : k ≠ 0) (size weight : ℤ → ℤ → ℚ) (one_weight : ∀ a b c d : ℤ, |((a * d - b * c : ℤ) : ℚ)| ^ k + |((-b * d - a * c : ℤ) : ℚ)| ^ k = size a b * weight c d) : k = 2 := by
  have h := only_the_square (K := ℚ) (fun n => |(n : ℚ)| ^ k) size weight (by simp [hk]) (fun n => by simp) (by simp) one_weight 2
  norm_num at h
  have h4 : (2 : ℕ) ^ k = 2 ^ 2 := by exact_mod_cast h
  exact Nat.pow_right_injective le_rfl h4
/-- **4. What goes wrong with the plain count.** With f n = |n|, take the replies (1, 0) and (1, 1). Asked at the port (1, 0), the second weighs twice as much as the first. Asked at (1, 1), both weigh the same. -/
theorem plain_count_fails : (|(1 * 0 - 0 * 1 : ℤ)| + |(-0 * 0 - 1 * 1 : ℤ)| = 1 ∧ |(1 * 1 - 0 * 1 : ℤ)| + |(-0 * 1 - 1 * 1 : ℤ)| = 2) ∧
    (|(1 * 0 - 1 * 1 : ℤ)| + |(-1 * 0 - 1 * 1 : ℤ)| = 2 ∧ |(1 * 1 - 1 * 1 : ℤ)| + |(-1 * 1 - 1 * 1 : ℤ)| = 2) := by norm_num
/-- **5. By twos the square is the comparison itself.** -/
theorem by_twos (n : ℤ) : (n ^ 2 - n) % 2 = 0 := by
  rcases Int.emod_two_eq_zero_or_one n with h | h <;> · rw [Int.sub_emod, pow_two, Int.mul_emod, h]; norm_num
end Power
#print axioms Power.only_the_square
#print axioms Power.only_the_square_by_ratios
#print axioms Power.no_rule_without_size
#print axioms Power.no_other_power
#print axioms Power.plain_count_fails
#print axioms Power.by_twos
