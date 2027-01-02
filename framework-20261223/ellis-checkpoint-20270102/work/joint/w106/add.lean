/-- **9. A whole round, with any number D of ways.** S: all steps together. They are made and each two other, so S S = -D and S x + x S = -2 for each step x. Stay, and that counts 1, or go any way, and each counts c. What becomes of x: a part of x, a part of every step alike, and the turns of x by the others. -/
theorem a_round_of_any_number (S x : R) (D c : ℝ) (S2 : S * S = -(D • (1 : R))) (pair : S * x + x * S = -((2 : ℝ) • (1 : R))) : (1 + c • S) * x * (1 - c • S) = (1 - D * c ^ 2) • x + (2 * c ^ 2) • S + c • (S * x - x * S) := by
  have h : S * x * S = D • x - (2 : ℝ) • S := by
    rw [eq_sub_of_add_eq pair, sub_mul, mul_assoc, S2, neg_mul, smul_mul_assoc, one_mul, mul_neg, mul_smul_comm, mul_one]; abel
  have e : (1 + c • S) * x * (1 - c • S) = x + c • (S * x) - c • (x * S) - (c * c) • (S * x * S) := by
    simp only [add_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_add]; module
  rw [e, h]; module
/-- **10. A whole round in one cell.** Three steps that close: x y = z, y z = x, z x = y. Here the turns of x are steps themselves, so they can make up for the rest. -/
theorem a_round_in_one_cell (x y z : R) (c : ℝ) (x2 : x * x = -1) (y2 : y * y = -1) (z2 : z * z = -1) (xy : x * y = z) (yz : y * z = x) (zx : z * x = y) (yx : y * x = -z) (zy : z * y = -x) (xz : x * z = -y) : (1 + c • (x + y + z)) * x * (1 - c • (x + y + z)) = (1 - c ^ 2) • x + (2 * c ^ 2 + 2 * c) • y + (2 * c ^ 2 - 2 * c) • z := by
  have S2 : (x + y + z) * (x + y + z) = -((3 : ℝ) • (1 : R)) := by
    simp only [add_mul, mul_add, x2, y2, z2, xy, yz, zx, yx, zy, xz]; module
  have pair : (x + y + z) * x + x * (x + y + z) = -((2 : ℝ) • (1 : R)) := by
    simp only [add_mul, mul_add, x2, xy, zx, yx, xz]; module
  rw [a_round_of_any_number _ x 3 c S2 pair]
  simp only [add_mul, mul_add, x2, xy, zx, yx, xz]; module
/-- **11. So each way counts once.** After the round x is one single step again, so at least two of the three shares are nothing, just if c is 0, 1 or -1. For c = 1 x has become y, and so y has become z and z has become x. -/
theorem each_way_counts_once (c : ℝ) : ((2 * c ^ 2 + 2 * c = 0 ∧ 2 * c ^ 2 - 2 * c = 0) ∨ (1 - c ^ 2 = 0 ∧ 2 * c ^ 2 - 2 * c = 0) ∨ (1 - c ^ 2 = 0 ∧ 2 * c ^ 2 + 2 * c = 0)) ↔ c = 0 ∨ c = 1 ∨ c = -1 := by
  constructor
  · rintro (⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩)
    · left; linarith
    · right; left; nlinarith
    · right; right; nlinarith
  · rintro (rfl | rfl | rfl) <;> norm_num
/-- **12. Once round is a minus.** Four such steps along y make -1 and not 1, up to size. And three whole rounds make -1 too. So who is turned round once comes back with a minus. -/
theorem once_round_is_a_minus (x y z : R) (x2 : x * x = -1) (y2 : y * y = -1) (z2 : z * z = -1) (xy : x * y = z) (yz : y * z = x) (zx : z * x = y) (yx : y * x = -z) (zy : z * y = -x) (xz : x * z = -y) : (1 + y) * (1 + y) * ((1 + y) * (1 + y)) = -4 ∧ (1 + x + y + z) * (1 + x + y + z) * (1 + x + y + z) = -8 := by
  have a : (1 + y) * (1 + y) = y + y := by rw [add_mul, mul_add, y2]; noncomm_ring
  have b : (1 + x + y + z) * (1 + x + y + z) = -2 + 2 * x + 2 * y + 2 * z := by
    simp only [add_mul, mul_add, one_mul, mul_one, x2, y2, z2, xy, yz, zx, yx, zy, xz]; noncomm_ring
  constructor
  · rw [a, add_mul, mul_add, y2]; norm_num
  · rw [b]; simp only [add_mul, mul_add, one_mul, mul_one, mul_assoc, x2, y2, z2, xy, yz, zx, yx, zy, xz]; noncomm_ring
