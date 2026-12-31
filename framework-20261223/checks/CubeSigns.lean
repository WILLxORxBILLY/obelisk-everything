import Mathlib.Tactic
/-! Whole numbers, eight things linked as the corners of a cube (corner i to corner j if one binary digit differs). Signs: twelve links, an odd number of pluses on every loop of four. -/
namespace CubeSigns
/-- the form: 2 on itself, the sign on each link -/
def form (x0 x1 x2 x3 x4 x5 x6 x7 : ℤ) : ℤ := 2 * x0 ^ 2 + 2 * x1 ^ 2 + 2 * x2 ^ 2 + 2 * x3 ^ 2 + 2 * x4 ^ 2 + 2 * x5 ^ 2 + 2 * x6 ^ 2 + 2 * x7 ^ 2 + 2 * (-1) * x0 * x1 + 2 * (-1) * x0 * x2 + 2 * (-1) * x0 * x4 + 2 * (1) * x1 * x3 + 2 * (1) * x1 * x5 + 2 * (-1) * x2 * x3 + 2 * (1) * x2 * x6 + 2 * (-1) * x3 * x7 + 2 * (-1) * x4 * x5 + 2 * (-1) * x4 * x6 + 2 * (1) * x5 * x7 + 2 * (-1) * x6 * x7
/-- twice the form is a sum of eight squares -/
theorem squares (x0 x1 x2 x3 x4 x5 x6 x7 : ℤ) : 2 * form x0 x1 x2 x3 x4 x5 x6 x7 = ((1) * x0 + (-1) * x1 + (-1) * x2 + (-1) * x4) ^ 2 + ((-1) * x0 + (1) * x1 + (1) * x3 + (1) * x5) ^ 2 + ((-1) * x0 + (1) * x2 + (-1) * x3 + (1) * x6) ^ 2 + ((1) * x1 + (-1) * x2 + (1) * x3 + (-1) * x7) ^ 2 + ((-1) * x0 + (1) * x4 + (-1) * x5 + (-1) * x6) ^ 2 + ((1) * x1 + (-1) * x4 + (1) * x5 + (1) * x7) ^ 2 + ((1) * x2 + (-1) * x4 + (1) * x6 + (-1) * x7) ^ 2 + ((-1) * x3 + (1) * x5 + (-1) * x6 + (1) * x7) ^ 2 := by unfold form; ring
theorem small (y r : ℤ) (r0 : 0 ≤ r) (h : 2 * 2 = y ^ 2 + r) : -2 ≤ y ∧ y ≤ 2 := by constructor <;> nlinarith
theorem eight (y0 y1 y2 y3 y4 y5 y6 y7 : ℤ) (h : 2 * 2 = y0 ^ 2 + y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2 + y5 ^ 2 + y6 ^ 2 + y7 ^ 2) :
    (-2 ≤ y0 ∧ y0 ≤ 2) ∧ (-2 ≤ y1 ∧ y1 ≤ 2) ∧ (-2 ≤ y2 ∧ y2 ≤ 2) ∧ (-2 ≤ y3 ∧ y3 ≤ 2) ∧ (-2 ≤ y4 ∧ y4 ≤ 2) ∧ (-2 ≤ y5 ∧ y5 ≤ 2) ∧ (-2 ≤ y6 ∧ y6 ≤ 2) ∧ (-2 ≤ y7 ∧ y7 ≤ 2) :=
  ⟨small y0 (y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2 + y5 ^ 2 + y6 ^ 2 + y7 ^ 2) (by positivity) (by rw [h]; ring),
   small y1 (y0 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2 + y5 ^ 2 + y6 ^ 2 + y7 ^ 2) (by positivity) (by rw [h]; ring),
   small y2 (y0 ^ 2 + y1 ^ 2 + y3 ^ 2 + y4 ^ 2 + y5 ^ 2 + y6 ^ 2 + y7 ^ 2) (by positivity) (by rw [h]; ring),
   small y3 (y0 ^ 2 + y1 ^ 2 + y2 ^ 2 + y4 ^ 2 + y5 ^ 2 + y6 ^ 2 + y7 ^ 2) (by positivity) (by rw [h]; ring),
   small y4 (y0 ^ 2 + y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y5 ^ 2 + y6 ^ 2 + y7 ^ 2) (by positivity) (by rw [h]; ring),
   small y5 (y0 ^ 2 + y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2 + y6 ^ 2 + y7 ^ 2) (by positivity) (by rw [h]; ring),
   small y6 (y0 ^ 2 + y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2 + y5 ^ 2 + y7 ^ 2) (by positivity) (by rw [h]; ring),
   small y7 (y0 ^ 2 + y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2 + y5 ^ 2 + y6 ^ 2) (by positivity) (by rw [h]; ring)⟩
theorem four (a b c d x : ℤ) (s t u v : ℤ) (hs : s = 1 ∨ s = -1) (ht : t = 1 ∨ t = -1) (hu : u = 1 ∨ u = -1) (hv : v = 1 ∨ v = -1) (ha : -2 ≤ a ∧ a ≤ 2) (hb : -2 ≤ b ∧ b ≤ 2) (hc : -2 ≤ c ∧ c ≤ 2) (hd : -2 ≤ d ∧ d ≤ 2)
    (e : 2 * x = s * a + t * b + u * c + v * d) : -4 ≤ x ∧ x ≤ 4 := by
  rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;> rcases hu with rfl | rfl <;> rcases hv with rfl | rfl <;> omega
/-- **It comes back.** Turns keep the form, and the items have form 2. A whole-number sum with form 2 has no part beyond 4: so there are finitely many. -/
theorem bounded (x0 x1 x2 x3 x4 x5 x6 x7 : ℤ) (h : form x0 x1 x2 x3 x4 x5 x6 x7 = 2) : (-4 ≤ x0 ∧ x0 ≤ 4) ∧ (-4 ≤ x1 ∧ x1 ≤ 4) ∧ (-4 ≤ x2 ∧ x2 ≤ 4) ∧ (-4 ≤ x3 ∧ x3 ≤ 4) ∧ (-4 ≤ x4 ∧ x4 ≤ 4) ∧ (-4 ≤ x5 ∧ x5 ≤ 4) ∧ (-4 ≤ x6 ∧ x6 ≤ 4) ∧ (-4 ≤ x7 ∧ x7 ≤ 4) := by
  have q := squares x0 x1 x2 x3 x4 x5 x6 x7; rw [h] at q
  obtain ⟨b0, b1, b2, b3, b4, b5, b6, b7⟩ := eight _ _ _ _ _ _ _ _ q
  exact ⟨four _ _ _ _ x0 (-1) (-1) (-1) (-1) (by decide) (by decide) (by decide) (by decide) b0 b1 b2 b4 (by ring),
    four _ _ _ _ x1 (-1) (-1) (1) (1) (by decide) (by decide) (by decide) (by decide) b0 b1 b3 b5 (by ring),
    four _ _ _ _ x2 (-1) (-1) (-1) (1) (by decide) (by decide) (by decide) (by decide) b0 b2 b3 b6 (by ring),
    four _ _ _ _ x3 (1) (-1) (-1) (-1) (by decide) (by decide) (by decide) (by decide) b1 b2 b3 b7 (by ring),
    four _ _ _ _ x4 (-1) (-1) (-1) (-1) (by decide) (by decide) (by decide) (by decide) b0 b4 b5 b6 (by ring),
    four _ _ _ _ x5 (1) (-1) (-1) (1) (by decide) (by decide) (by decide) (by decide) b1 b4 b5 b7 (by ring),
    four _ _ _ _ x6 (1) (-1) (-1) (-1) (by decide) (by decide) (by decide) (by decide) b2 b4 b6 b7 (by ring),
    four _ _ _ _ x7 (-1) (1) (-1) (-1) (by decide) (by decide) (by decide) (by decide) b3 b5 b6 b7 (by ring)⟩
/-- **With minus on all twelve it does not:** the sum of all eight has form 2·8 − 2·12 = −8, below nothing. -/
theorem all_minus : ∃ x : Fin 8 → ℤ, (2 * ∑ i, x i ^ 2) - 2 * (x 0 * x 1 + x 0 * x 2 + x 0 * x 4 + x 1 * x 3 + x 1 * x 5 + x 2 * x 3 + x 2 * x 6 + x 3 * x 7 + x 4 * x 5 + x 4 * x 6 + x 5 * x 7 + x 6 * x 7) = -8 := ⟨fun _ => 1, by simp [Fin.sum_univ_eight]⟩
end CubeSigns
#print axioms CubeSigns.squares
#print axioms CubeSigns.bounded
#print axioms CubeSigns.all_minus
