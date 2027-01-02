import Std
/-! Rational bounds, with all probabilities denominator-cleared. The physical
premises and the Choi domination argument are in TWICE.md. -/
namespace Twice

-- Symmetric line response R/16, complex exterior response W, purity S.
theorem real (n r w s : Nat) (h : r ≤ s) (e : 2*w+s=n) :
    18*(8*r+16*w) ≤ 144*n := by omega

-- Each summand after multiplying Kramers orthogonality by probabilities.
theorem kramers (n a b : Nat) (h : a+b ≤ n) :
    4*a*b ≤ n*(a+b) := by
  have hp := Nat.mul_le_mul_right (a+b) h
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm b a] at hp
  rw [Nat.mul_assoc]
  by_cases hab : a ≤ b
  · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hab
    have g : 2 * (a * (a+c)) ≤ a*a+(a+c)*(a+c) := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_add c, Nat.mul_comm c a]
      omega
    omega
  · have hh : b ≤ a := by omega
    obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le hh
    have g : 2*((b+c)*b) ≤ (b+c)*(b+c)+b*b := by
      rw [Nat.add_mul, Nat.add_mul, Nat.mul_add b, Nat.mul_add c, Nat.mul_comm c b]
      omega
    omega

theorem spectrum (n p s w : Nat) (trace : n ≤ 16*s)
    (formula : 30*w + 16*s = 15*n + 16*p) :
    30*w ≤ 14*n + 16*p := by omega

theorem pure (n p s : Nat) (trace : n ≤ 16*s)
    (upper : p ≤ n) (perfect : 30*n + 16*s = 15*n + 16*p) :
    p=n ∧ 16*s=n := by omega

theorem pareto (a b c t : Nat) (e : 16 * a = t)
    (h : 16 * b = t + 8 * (c - t)) (l : t ≤ c) :
    7*a + b = c/2 := by omega

#print axioms real
#print axioms kramers
#print axioms spectrum
#print axioms pure
#print axioms pareto
end Twice
