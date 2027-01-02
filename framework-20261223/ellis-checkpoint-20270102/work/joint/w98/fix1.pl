s/by abel, tw, tw, tw\]; simp\n/by abel, tw, tw, tw]; simp [tw]\n/g;
s/= t - r := by field_simp; linarith\n/= t - r := by\n      rw [show -x \/ r * x + -y \/ r * y + -z \/ r * z = -(x ^ 2 + y ^ 2 + z ^ 2) \/ r by ring, ← r2, show -r ^ 2 \/ r = -r by rw [neg_div, pow_two, mul_div_assoc, div_self r0.ne', mul_one]]; ring\n/ or die 1;
