# Turns the second Power.lean (5c0344f8) into the third one: perl -0pi fix_power_2.pl Power.lean
s|/-- \*\*2\. And the square does it:\*\*|/-- **1c. Without a size there is no rule at all.** If the total at a port did not grow with the port, then f 1 = 0. -/
theorem no_rule_without_size (f : ℤ → K) (weight : ℤ → ℤ → K) (silent : f 0 = 0) (same_port : ∀ n, f (-n) = f n)
    (total : ∀ a b c d, f (a * d - b * c) + f (-b * d - a * c) = weight c d) : f 1 = 0 := by
  have p := total 1 0 1 0; have q := total 1 1 1 0
  norm_num [silent, same_port] at p q
  rw [← p] at q; exact add_right_eq_self.mp q
/-- **2. And the square does it:**|;
s|(#print axioms Power\.only_the_square_by_ratios\n)|$1#print axioms Power.no_rule_without_size\n|;
