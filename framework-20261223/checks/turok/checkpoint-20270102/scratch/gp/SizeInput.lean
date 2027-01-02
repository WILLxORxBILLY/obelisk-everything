import CellCarry
/-! # Size on whole numbers: four places force the Gaussian form; two do not. And the cone is two probabilities. -/
namespace GhostParity

/-- **Four places force the quadratic, on whole numbers, with no continuity.** If a weight read place by place depends
only on the squared length of four whole numbers, its logarithm is `a·m² + b`. -/
theorem four_places (φ : ℤ → ℝ)
    (H : ∀ a b c d a' b' c' d' : ℤ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = a' ^ 2 + b' ^ 2 + c' ^ 2 + d' ^ 2 →
      φ a + φ b + φ c + φ d = φ a' + φ b' + φ c' + φ d') :
    ∀ m : ℤ, φ m = (φ 1 - φ 0) * (m : ℝ) ^ 2 + φ 0 := by
  have hev : ∀ m, φ (-m) = φ m := fun m => by have := H (-m) 0 0 0 m 0 0 0 (by ring); linarith
  -- (m+1, m-1, 0, 0) and (m, m, 1, 1) have the same length
  have hrec : ∀ m : ℤ, φ (m + 1) + φ (m - 1) = 2 * φ m + 2 * φ 1 - 2 * φ 0 := by
    intro m; have := H (m + 1) (m - 1) 0 0 m m 1 1 (by ring); linarith
  have hnat : ∀ n : ℕ, φ n = (φ 1 - φ 0) * ((n : ℤ) : ℝ) ^ 2 + φ 0 ∧
      φ ((n : ℤ) + 1) = (φ 1 - φ 0) * (((n : ℤ) + 1 : ℤ) : ℝ) ^ 2 + φ 0 := by
    intro n; induction n with
    | zero => constructor <;> simp
    | succ k ih =>
      obtain ⟨h0, h1⟩ := ih
      refine ⟨by push_cast at h1 ⊢; linarith, ?_⟩
      have r := hrec ((k : ℤ) + 1)
      rw [show (k : ℤ) + 1 - 1 = k by ring] at r
      push_cast at h0 h1 r ⊢
      linear_combination r + 2 * h1 - h0
  intro m
  rcases le_total 0 m with hm | hm
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hm; exact (hnat n).1
  · obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.2 hm)
    have := (hnat n).1
    rw [show m = -(n : ℤ) by omega, hev]; rw [this]; push_cast; ring

/-- the digit weight: is `n` odd -/
def oddW (n : ℤ) : ℤ := n % 2

theorem sq_mod_four (x : ℤ) : x ^ 2 % 4 = x % 2 := by
  have h4 : x ^ 2 % 4 = (x % 4) * (x % 4) % 4 := by rw [pow_two, Int.mul_emod]
  have h2 : x % 2 = (x % 4) % 2 := (Int.emod_emod_of_dvd x (by norm_num : (2 : ℤ) ∣ 4)).symm
  have lo : 0 ≤ x % 4 := Int.emod_nonneg x (by norm_num)
  have hi : x % 4 < 4 := Int.emod_lt_of_pos x (by norm_num)
  rw [h4, h2]
  generalize x % 4 = r at lo hi ⊢
  interval_cases r <;> norm_num

/-- **Two places do not force it.** "Is `n` odd" depends only on the squared length of two whole numbers ... -/
theorem two_places_odd (x y x' y' : ℤ) (h : x ^ 2 + y ^ 2 = x' ^ 2 + y' ^ 2) :
    oddW x + oddW y = oddW x' + oddW y' := by
  have key : ∀ u v : ℤ, oddW u + oddW v = (u ^ 2 + v ^ 2) % 4 := by
    intro u v
    have hu := Int.emod_two_eq_zero_or_one u; have hv := Int.emod_two_eq_zero_or_one v
    rw [Int.add_emod, sq_mod_four, sq_mod_four]; unfold oddW
    rcases hu with hu | hu <;> rcases hv with hv | hv <;> rw [hu, hv] <;> norm_num
  rw [key, key, h]

/-- ... but it is not of the form `a·n² + b`. -/
theorem odd_not_quadratic : ¬ ∃ a b : ℤ, ∀ n : ℤ, oddW n = a * n ^ 2 + b := by
  rintro ⟨a, b, h⟩
  have h0 := h 0; have h1 := h 1; have h2 := h 2
  simp [oddW] at h0 h1 h2; omega

/-- **Two rows of whole-number counts give every rational point of the record's cone.** For whole numbers `A > 0, B, D`
with `AD ≥ B²`, the rows `a = (A, 0, …, 0)` and `b = (B, 1, …, 1)` with `AD − B²` further places have pooled counts
`(Σa², Σab, Σb²) = A·(A, B, D)`. -/
theorem two_rows (A B D : ℤ) : (A * A + 0, A * B + 0, B * B + (A * D - B ^ 2) * 1) = (A * A, A * B, A * D) := by
  simp only [Prod.mk.injEq]; refine ⟨by ring, by ring, by ring⟩

/-- **The cone is two probabilities.** With `t > 0`, put `p = (t + z)/(2t)` and `q = (t + x)/(2t)`, the chances of yes for
two tests. The point is in the cone exactly when `(2p − 1)² + (2q − 1)² ≤ 1`. -/
theorem cone_two_probabilities {t x z : ℝ} (ht : 0 < t) :
    x ^ 2 + z ^ 2 ≤ t ^ 2 ↔ (2 * ((t + z) / (2 * t)) - 1) ^ 2 + (2 * ((t + x) / (2 * t)) - 1) ^ 2 ≤ 1 := by
  have e1 : 2 * ((t + z) / (2 * t)) - 1 = z / t := by field_simp; ring
  have e2 : 2 * ((t + x) / (2 * t)) - 1 = x / t := by field_simp; ring
  rw [e1, e2, div_pow, div_pow, ← add_div, div_le_one (by positivity), add_comm]
end GhostParity
#print axioms GhostParity.four_places
#print axioms GhostParity.two_places_odd
#print axioms GhostParity.odd_not_quadratic
#print axioms GhostParity.cone_two_probabilities
