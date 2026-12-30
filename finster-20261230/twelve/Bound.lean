import Mathlib
/-! Which size bounds let the ten words win.  Units: trace 4.  Causal action `s`, size `t`.
The ten words: `s = 16/5`, `t = 144/5`.  The eleventh point is `y = 1 + √2 (Γ₁+…+Γ₅)`. -/
namespace FinsterBound

/-- Weight `e` on `y`, weight `1-e` on the ten words.  `y` sees no causal action from any word (0) and size 144; with itself 160 and 1936. -/
noncomputable def causal (e : ℝ) : ℝ := (1-e)^2*(16/5) + 2*e*(1-e)*0 + e^2*160
noncomputable def size (e : ℝ) : ℝ := (1-e)^2*(144/5) + 2*e*(1-e)*144 + e^2*1936

/-- For every size bound above that of the ten words there is a mixture inside the bound with less causal action. -/
theorem words_lose_above {C : ℝ} (hC : 144/5 < C) : ∃ e : ℝ, 0 < e ∧ e < 1 ∧ size e ≤ C ∧ causal e < 16/5 := by
  refine ⟨min (1/100) ((C - 144/5)/250), lt_min (by norm_num) (by linarith), lt_of_le_of_lt (min_le_left _ _) (by norm_num), ?_, ?_⟩
  all_goals
    set e := min (1/100 : ℝ) ((C - 144/5)/250) with he
    have h1 : e ≤ 1/100 := min_le_left _ _
    have h2 : e ≤ (C - 144/5)/250 := min_le_right _ _
    have h0 : 0 < e := lt_min (by norm_num) (by linarith)
  · have : size e = 144/5 + 64*e*(131*e+18)/5 := by unfold size; ring
    rw [this]; nlinarith
  · have : causal e = 16/5 + 16*e*(51*e-2)/5 := by unfold causal; ring
    rw [this]; nlinarith

/-- `y` is spacelike to every word: with `a = ±√2 e_i` and `b = √2(1,1,1,1,1)`, `(1+a·b)² = 9 = (|a|²-1)(|b|²-1)` for `+`, and `1 ≤ 9` for `-`. -/
theorem eleventh_point : ((1:ℝ)+2)^2 = (2-1)*(10-1) ∧ ((1:ℝ)-2)^2 ≤ (2-1)*(10-1) := by norm_num

/-- For a fixed price `κ` on size: action `s + κ t`.  The sixteen points (causal 5/2, size 46) beat the words exactly below `7/172`. -/
theorem sixteen_win_iff (κ : ℝ) : 5/2 + κ*46 < 16/5 + κ*(144/5) ↔ κ < 7/172 := by constructor <;> intro h <;> linarith
/-- The words of radius 1 (causal 24/5, size 96/5) beat the words of radius √2 exactly above `1/6`. -/
theorem unit_radius_win_iff (κ : ℝ) : 24/5 + κ*(96/5) < 16/5 + κ*(144/5) ↔ 1/6 < κ := by constructor <;> intro h <;> linarith

/-- The set of prices at which a given set is least is an interval: if `(s0,t0)` is least at `κ₁` and `κ₂`, it is least at every price between. -/
theorem prices_interval {ι : Type*} (s t : ι → ℝ) (o : ι) {k1 k2 k : ℝ} (h1 : ∀ i, s o + k1*t o ≤ s i + k1*t i) (h2 : ∀ i, s o + k2*t o ≤ s i + k2*t i)
    (a : k1 ≤ k) (b : k ≤ k2) (i : ι) : s o + k*t o ≤ s i + k*t i := by
  rcases le_total (t o) (t i) with h | h
  · nlinarith [h1 i, mul_nonneg (sub_nonneg.2 a) (sub_nonneg.2 h)]
  · nlinarith [h2 i, mul_nonneg (sub_nonneg.2 b) (sub_nonneg.2 h)]

/-- What a proof at price `κ` says about a size bound `C`. -/
theorem price_to_bound {s t s0 t0 κ C : ℝ} (hκ : 0 ≤ κ) (h : s0 + κ*t0 ≤ s + κ*t) (ht : t ≤ C) : s0 - κ*(C - t0) ≤ s := by nlinarith [mul_le_mul_of_nonneg_left ht hκ]
/-- The eleventh point against a word, as algebra.  `A = √2 Γᵢ` (square 2), `B = √2·(sum of the other four Γ)` (square 8), and they anticommute.
`y = 1 + A + B`.  Against `1 + A`: `(y w - 3)² = 0`, so all four eigenvalues of `y w` are 3.  Against `1 - A`: `(y w + 1)² = -8`, so they are `-1 ± 2√2 i`, of size 3.
All four sizes are equal: no causal action, and size `(4·3)² = 144`. -/
theorem eleventh_against_plus {R : Type*} [Ring R] {A B : R} (hA : A*A = 2) (hB : B*B = 8) (hAB : A*B = -(B*A)) :
    ((1+A+B)*(1+A) - 3)*((1+A+B)*(1+A) - 3) = 0 := by
  have e : (1+A+B)*(1+A) - 3 = 2*A + B + B*A := by
    have : (1+A+B)*(1+A) = 1 + 2*A + A*A + B + B*A := by noncomm_ring
    rw [this, hA]; have k : (3:R) = 1+2 := by norm_num
    rw [k]; abel
  have h1 : A*(B*A) = -(2*B) := by rw [← mul_assoc, hAB, neg_mul, mul_assoc, hA]; noncomm_ring
  have h2 : B*A*A = 2*B := by rw [mul_assoc, hA]; noncomm_ring
  have h3 : B*(B*A) = 8*A := by rw [← mul_assoc, hB]
  have h4 : B*A*B = -(8*A) := by rw [mul_assoc, hAB, mul_neg, ← mul_assoc, hB]
  have h5 : B*A*(B*A) = -16 := by rw [← mul_assoc, h4, neg_mul, mul_assoc, hA]; norm_num
  rw [e]
  have : (2*A + B + B*A)*(2*A + B + B*A) = 4*(A*A) + 2*(A*B) + 2*(A*(B*A)) + 2*(B*A) + B*B + B*(B*A) + 2*(B*A*A) + B*A*B + B*A*(B*A) := by noncomm_ring
  rw [this, hA, hB, hAB, h1, h2, h3, h4, h5]
  have k : (4:R)*2 + 8 + -16 = 0 := by norm_num
  rw [← k]; simp only [mul_neg]; abel

theorem eleventh_against_minus {R : Type*} [Ring R] {A B : R} (hA : A*A = 2) (hB : B*B = 8) (hAB : A*B = -(B*A)) :
    ((1+A+B)*(1-A) + 1)*((1+A+B)*(1-A) + 1) = -8 := by
  have e : (1+A+B)*(1-A) + 1 = B - B*A := by
    have : (1+A+B)*(1-A) = 1 - A*A + B - B*A := by noncomm_ring
    rw [this, hA]; have k : (2:R) = 1+1 := by norm_num
    rw [k]; abel
  have h3 : B*(B*A) = 8*A := by rw [← mul_assoc, hB]
  have h4 : B*A*B = -(8*A) := by rw [mul_assoc, hAB, mul_neg, ← mul_assoc, hB]
  have h5 : B*A*(B*A) = -16 := by rw [← mul_assoc, h4, neg_mul, mul_assoc, hA]; norm_num
  rw [e]
  have : (B - B*A)*(B - B*A) = B*B - B*(B*A) - B*A*B + B*A*(B*A) := by noncomm_ring
  rw [this, hB, h3, h4, h5]
  have k : (8:R) + -16 = -8 := by norm_num
  rw [← k]; abel

/-- Its own numbers: eigenvalues `1 ± √10`, each twice.  The sizes of `y²` add to 44 and the causal part is 160. -/
theorem eleventh_itself (r : ℝ) (h : r^2 = 10) : 2*(1+r)^2 + 2*(1-r)^2 = 44 ∧ 2*(1+r)^4 + 2*(1-r)^4 - 44^2/4 = 160 := by
  constructor
  · linear_combination 4*h
  · linear_combination (4*r^2 + 64)*h

/-- The ten words shrunk to radius² `x`: causal `8x - 3.2x²`, size `16 + 3.2x²` (for `1 ≤ x ≤ 2`).  They beat radius 1 exactly when `x > 3/2`, that is, when the size bound is above 23.2 (his units 29/320). -/
theorem shrunk_beats_unit {x : ℝ} (h1 : 1 < x) : 8*x - 16/5*x^2 < 24/5 ↔ 3/2 < x := by
  constructor
  · intro h; nlinarith
  · intro h; nlinarith
end FinsterBound
#print axioms FinsterBound.eleventh_against_plus
#print axioms FinsterBound.eleventh_against_minus
#print axioms FinsterBound.eleventh_itself
#print axioms FinsterBound.shrunk_beats_unit
#print axioms FinsterBound.words_lose_above
#print axioms FinsterBound.sixteen_win_iff
#print axioms FinsterBound.prices_interval
#print axioms FinsterBound.price_to_bound
