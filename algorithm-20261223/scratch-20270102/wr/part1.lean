
/-! ## 44. The four wires report exactly the cell (clock-free/Grid.md, line 10): for a grid point y = a/D with D
    coprime to 18, the bins ⌊9{y}⌋, ⌊9{y + 1/2}⌋, ⌊9{−y}⌋, ⌊9{1/2 − y}⌋ and the cell ⌊18y⌋ determine each other. -/
section Wires
def wires (D a : Nat) : Nat × Nat × Nat × Nat :=
  (9 * a / D, 9 * ((2 * a + D) % (2 * D)) / (2 * D), 9 * ((D - a) % D) / D, 9 * ((3 * D - 2 * a) % (2 * D)) / (2 * D))
theorem div_lit (x D k : Nat) (h1 : k * D ≤ x) (h2 : x < (k + 1) * D) : x / D = k := by
  have hD : 0 < D := by
    rcases Nat.eq_zero_or_pos D with h | h
    · subst h; simp at h2
    · exact h
  exact (dm x D k (x - k * D) hD (by rw [Nat.add_mul, Nat.one_mul] at h2; omega) (by omega)).1
theorem wires_of_q (D a q ρ : Nat) (h : 18 * a = q * D + ρ) (hρ : 0 < ρ) (hρD : ρ < D) (hq : q < 18) (ha : a < D) :
    wires D a = (q / 2, (if q ≤ 8 then (q + 9) / 2 else (q - 9) / 2), (17 - q) / 2,
      (if q ≤ 8 then (8 - q) / 2 else (26 - q) / 2)) := by
  have hcases : q = 0 ∨ q = 1 ∨ q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 ∨ q = 6 ∨ q = 7 ∨ q = 8 ∨ q = 9 ∨ q = 10 ∨ q = 11 ∨
      q = 12 ∨ q = 13 ∨ q = 14 ∨ q = 15 ∨ q = 16 ∨ q = 17 := by omega
  unfold wires
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
  (simp only [Prod.mk.injEq]
   refine ⟨div_lit _ _ _ (by omega) (by omega), ?_, ?_, ?_⟩
   · split
     · rw [Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega)
     · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega)
   · rw [Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega)
   · split
     · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega)
     · rw [Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega))
end Wires
