s/\(1 \+ y\) \* \(1 \+ y\) \* \(\(1 \+ y\) \* \(1 \+ y\)\) = -4 ∧ \(1 \+ x \+ y \+ z\) \* \(1 \+ x \+ y \+ z\) \* \(1 \+ x \+ y \+ z\) = -8 := by\n.*?(?=end words)/(1 + y) * (1 + y) * ((1 + y) * (1 + y)) = -((4 : ℝ) • (1 : R)) ∧ (1 + (x + y + z)) * (1 + (x + y + z)) * (1 + (x + y + z)) = -((8 : ℝ) • (1 : R)) := by
  have a : (1 + y) * (1 + y) = (2 : ℝ) • y := by simp only [add_mul, mul_add, one_mul, mul_one, y2]; module
  have b : (1 + (x + y + z)) * (1 + (x + y + z)) = -((2 : ℝ) • (1 : R)) + (2 : ℝ) • (x + y + z) := by
    simp only [add_mul, mul_add, one_mul, mul_one, x2, y2, z2, xy, yz, zx, yx, zy, xz]; module
  constructor
  · rw [a, smul_mul_smul_comm, y2]; module
  · rw [b]; simp only [add_mul, mul_add, one_mul, mul_one, neg_mul, smul_mul_assoc, smul_add, x2, y2, z2, xy, yz, zx, yx, zy, xz]; module
/s or die 1;
