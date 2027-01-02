s{end Corner\n}{section minus
variable {R : Type*} [Ring R] [Algebra ℝ R]
/-- **13. The pairings as made things.** Made things square to -1, and two that are other change places with a minus. w is the sure corner, a, b, u are open, each two other. Then the pairings a b and a u square to -1 too, they change places with a minus, and w changes places with a b without one. -/
theorem pairings (w a b u : R) (a2 : a * a = -1) (b2 : b * b = -1) (u2 : u * u = -1) (wa : w * a = -(a * w)) (wb : w * b = -(b * w)) (ab : b * a = -(a * b)) (au : u * a = -(a * u)) (bu : u * b = -(b * u)) : (a * b) * (a * b) = -1 ∧ (a * u) * (a * u) = -1 ∧ w * (a * b) = (a * b) * w ∧ (a * u) * (a * b) = -((a * b) * (a * u)) := by
  have sq : ∀ p q : R, p * p = -1 → q * q = -1 → q * p = -(p * q) → (p * q) * (p * q) = -1 := fun p q hp hq h => by
    rw [show (p * q) * (p * q) = p * (q * p) * q by noncomm_ring, h, show p * -(p * q) * q = -((p * p) * (q * q)) by noncomm_ring, hp, hq]; noncomm_ring
  refine ⟨sq a b a2 b2 ab, sq a u a2 u2 au, ?_, ?_⟩
  · rw [← mul_assoc, wa, show -(a * w) * b = -(a * (w * b)) by noncomm_ring, wb]; noncomm_ring
  · rw [show a * u * (a * b) = a * (u * a) * b by noncomm_ring, au, show a * -(a * u) * b = -((a * a) * (u * b)) by noncomm_ring, bu, show a * b * (a * u) = a * (b * a) * u by noncomm_ring, ab, show a * -(a * b) * u = -((a * a) * (b * u)) by noncomm_ring]; noncomm_ring
/-- **14. The sure corner has the minus.** w squares to -1, as all made things do, and changes places freely with the three pairings x, y, z, which square to -1 and change places with a minus. Then t w + X times t w - X is -(t² - x² - y² - z²): one against three. With the plain 1 in the place of w it is t² + x² + y² + z²: no time. So the minus is there because the sure corner is made. -/
theorem sure_has_the_minus (w a b c : R) (w2 : w * w = -1) (a2 : a * a = -1) (b2 : b * b = -1) (c2 : c * c = -1) (ab : b * a = -(a * b)) (ac : c * a = -(a * c)) (bc : c * b = -(b * c)) (wa : w * a = a * w) (wb : w * b = b * w) (wc : w * c = c * w) (t x y z : ℝ) : (t • w + (x • a + y • b + z • c)) * (t • w - (x • a + y • b + z • c)) = (-(t ^ 2 - x ^ 2 - y ^ 2 - z ^ 2)) • (1 : R) ∧ (t • (1 : R) + (x • a + y • b + z • c)) * (t • (1 : R) - (x • a + y • b + z • c)) = (t ^ 2 + x ^ 2 + y ^ 2 + z ^ 2) • (1 : R) := by
  constructor
  · simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, w2, a2, b2, c2, ab, ac, bc, wa, wb, wc]; module
  · simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, a2, b2, c2, ab, ac, bc, mul_one, one_mul]; module
end minus
end Corner
} or die 1;
$_ .= "#print axioms Corner.pairings\n#print axioms Corner.sure_has_the_minus\n";
