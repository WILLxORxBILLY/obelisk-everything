import BitMaxwell
/-! # The record's carry rule: bits force the bound mod 4; no bound forces whole-number words -/
namespace GhostParity

/-- The record's rule for signed words on one place, `i^p X^x Z^z`, with the phase counted mod `k`:
`(p, x, z) · (q, u, w) = (p + q + 2⟨z,u⟩, x + u, z + w)`, the words added as bits. -/
def wordMul (k : ℕ) (a b : ZMod k × ZMod 2 × ZMod 2) : ZMod k × ZMod 2 × ZMod 2 :=
  (a.1 + b.1 + 2 * ((a.2.2.val * b.2.1.val : ℕ) : ZMod k), a.2.1 + b.2.1, a.2.2 + b.2.2)

/-- **Mod 4 the rule is consistent.** -/
theorem word_assoc_mod4 : ∀ a b c : ZMod 4 × ZMod 2 × ZMod 2,
    wordMul 4 (wordMul 4 a b) c = wordMul 4 a (wordMul 4 b c) := by decide

/-- Mod 2 the rule is also consistent, but it loses the sign: `2⟨z,u⟩` is `0`, so `XZ = ZX`. The record's sign law
(`XZ = -ZX`, CHAIN step 8) needs the carry to be seen, so mod 2 is too small. -/
theorem word_assoc_mod2 : ∀ a b c : ZMod 2 × ZMod 2 × ZMod 2,
    wordMul 2 (wordMul 2 a b) c = wordMul 2 a (wordMul 2 b c) := by decide
theorem sign_lost_mod2 : (2 : ZMod 2) = 0 ∧ (2 : ZMod 4) ≠ 0 := by decide

/-- **Mod 8 it is not.** -/
theorem word_not_assoc_mod8 : ¬ ∀ a b c : ZMod 8 × ZMod 2 × ZMod 2,
    wordMul 8 (wordMul 8 a b) c = wordMul 8 a (wordMul 8 b c) := by decide

/-- **Why, for any bound.** With bits `a ⊕ b = a + b - 2ab`, the two ways of grouping differ by `4·z₁·x₃·(x₂ - z₂)`.
That is zero mod 4 and is `4` for the words `Z`, `X`, `X`. -/
theorem carry_defect (z1 x2 z2 x3 : ℤ) :
    (2 * z1 * x2 + 2 * (z1 + z2 - 2 * z1 * z2) * x3) - (2 * z2 * x3 + 2 * z1 * (x2 + x3 - 2 * x2 * x3)) =
      4 * z1 * x3 * (x2 - z2) := by ring

theorem defect_ZXX : 4 * (1 : ℤ) * 1 * (1 - 0) = 4 := by norm_num

/-- So a carry counted mod `2ᵏ` with `k ≥ 3`, or with no bound, is inconsistent for bit words. -/
theorem four_ne_zero_pow {k : ℕ} (hk : 3 ≤ k) : (4 : ZMod (2 ^ k)) ≠ 0 := by
  intro h
  have h8 : (8 : ℕ) ∣ 2 ^ k := by
    calc (8 : ℕ) = 2 ^ 3 := by norm_num
      _ ∣ 2 ^ k := pow_dvd_pow 2 hk
  have : ((4 : ℕ) : ZMod (2 ^ k)) = 0 := by exact_mod_cast h
  rw [ZMod.natCast_eq_zero_iff] at this
  have := Nat.le_of_dvd (by norm_num) this
  have h8' : 8 ≤ 2 ^ k := Nat.le_of_dvd (by positivity) h8
  omega

/-- **With whole-number words, no bound is needed.** The same rule with `x, z` whole numbers is consistent in `ℤ`. -/
def wholeMul (a b : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (a.1 + b.1 + 2 * a.2.2 * b.2.1, a.2.1 + b.2.1, a.2.2 + b.2.2)
theorem whole_assoc (a b c : ℤ × ℤ × ℤ) : wholeMul (wholeMul a b) c = wholeMul a (wholeMul b c) := by
  simp only [wholeMul, Prod.mk.injEq]; refine ⟨by ring, by ring, by ring⟩
end GhostParity
#print axioms GhostParity.word_assoc_mod4
#print axioms GhostParity.word_not_assoc_mod8
#print axioms GhostParity.four_ne_zero_pow
#print axioms GhostParity.whole_assoc
