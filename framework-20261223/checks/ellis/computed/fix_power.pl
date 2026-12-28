# Turns the first Power.lean (71447e36) into the second one: perl -0pi fix_power.pl Power.lean
s|/-- \*\*2\. And the square does it:\*\*|/-- **1b. The same, without the words size and weight.** Suppose only this: if one reply weighs r times as much as another when one port is asked, then it weighs r times as much when any other port is asked. (Written without division: total q w * total q' w' = total q w' * total q' w.) Then the rule is the square. -/
theorem only_the_square_by_ratios (f : ℤ → K) (silent : f 0 = 0) (same_port : ∀ n, f (-n) = f n) (some_count : f 1 ≠ 0)
    (same_ratio : ∀ a b a' b' c d c' d', (f (a * d - b * c) + f (-b * d - a * c)) * (f (a' * d' - b' * c') + f (-b' * d' - a' * c')) = (f (a * d' - b * c') + f (-b * d' - a * c')) * (f (a' * d - b' * c) + f (-b' * d - a' * c))) :
    ∀ n : ℤ, f n = (n : K) ^ 2 * f 1 := by
  refine only_the_square f (fun a b => f (a * 0 - b * 1) + f (-b * 0 - a * 1)) (fun c d => (f (1 * d - 0 * c) + f (-0 * d - 1 * c)) / f 1) silent same_port some_count fun a b c d => ?_
  have h := same_ratio a b 1 0 c d 1 0
  have e : f (1 * 0 - 0 * 1) + f (-0 * 0 - 1 * 1) = f 1 := by norm_num [silent, same_port]
  rw [e] at h
  rw [← mul_div_assoc, ← h, mul_div_assoc, div_self some_count, mul_one]
/-- **2. And the square does it:**|;
s|(#print axioms Power\.only_the_square\n)|$1#print axioms Power.only_the_square_by_ratios\n|;
