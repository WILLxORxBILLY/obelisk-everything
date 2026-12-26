import CarryBound
/-! # A supply of cells: each cell lets the carry go one binary digit further -/
namespace GhostParity

/-- the grouping defect of the record's rule for words of `m` cells (numbers mod `2ᵐ`) -/
def cellDefect (m : ℕ) (z1 x2 z2 x3 : ℤ) : ℤ :=
  2 * z1 * x2 + 2 * ((z1 + z2) % 2 ^ m) * x3 - 2 * z2 * x3 - 2 * z1 * ((x2 + x3) % 2 ^ m)

/-- **With `m` cells the phase may be counted mod `2ᵐ⁺¹`.** -/
theorem cell_consistent (m : ℕ) (z1 x2 z2 x3 : ℤ) : (2 : ℤ) ^ (m + 1) ∣ cellDefect m z1 x2 z2 x3 := by
  refine ⟨z1 * ((x2 + x3) / 2 ^ m) - ((z1 + z2) / 2 ^ m) * x3, ?_⟩
  unfold cellDefect
  rw [Int.emod_def, Int.emod_def, pow_succ]; ring

/-- **Not mod `2ᵐ⁺²`.** For `Z`-part `1` against `X`-parts `2ᵐ - 1` and `1`, the defect is exactly `2ᵐ⁺¹`. -/
theorem cell_sharp (m : ℕ) (hm : 1 ≤ m) : cellDefect m 1 (2 ^ m - 1) 0 1 = 2 ^ (m + 1) := by
  have h2 : (2 : ℤ) ≤ 2 ^ m := by
    calc (2 : ℤ) = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ m := pow_le_pow_right₀ (by norm_num) hm
  have e1 : (1 + 0 : ℤ) % 2 ^ m = 1 := by rw [add_zero]; exact Int.emod_eq_of_lt (by norm_num) (by linarith)
  have e2 : (2 ^ m - 1 + 1 : ℤ) % 2 ^ m = 0 := by rw [sub_add_cancel]; exact Int.emod_self
  unfold cellDefect; rw [e1, e2, pow_succ]; ring

theorem cell_not_more (m : ℕ) (hm : 1 ≤ m) : ¬ (2 : ℤ) ^ (m + 2) ∣ cellDefect m 1 (2 ^ m - 1) 0 1 := by
  rw [cell_sharp m hm]; intro h
  have hp : (0 : ℤ) < 2 ^ (m + 1) := by positivity
  have := Int.le_of_dvd hp h
  have : (2 : ℤ) ^ (m + 2) = 2 * 2 ^ (m + 1) := by rw [pow_succ]; ring
  linarith

/-- **Adding a cell never breaks what was there.** The carry `2zu`, counted mod `2ᵐ⁺¹`, depends only on `z` and `u`
mod `2ᵐ`. So dropping the last cell keeps the rule, and the cells form one consistent tower. -/
theorem cell_tower (m : ℕ) (z u : ℤ) : (2 : ℤ) ^ (m + 1) ∣ 2 * z * u - 2 * (z % 2 ^ m) * (u % 2 ^ m) := by
  refine ⟨z * (u / 2 ^ m) + (z / 2 ^ m) * (u % 2 ^ m), ?_⟩
  rw [Int.emod_def z, Int.emod_def u, pow_succ]; ring
end GhostParity
#print axioms GhostParity.cell_consistent
#print axioms GhostParity.cell_not_more
#print axioms GhostParity.cell_tower
