# Turns Expand.lean (fe800dbd) into the next one: perl -0pi fix_expand_lean.pl Expand.lean
s{(/-- \*\*5\. Coarse cells cannot be small\.\*\*)}{/-- **4b. No closed net with matter can rest, whatever its shape.** E = the edges, P = the places, l = any lengths, c = the paces of the clocks at the places, m = the matter there. An edge counts at the mean pace of its two ends. The gaps do not change if all lengths are made longer by one factor (angles are ratios). If the store is at rest under one factor for all clocks and under one factor for all lengths, there is no matter. -/
theorem no_rest_at_all {E P : Type*} [Fintype E] [Fintype P] (k : ℝ) (l : E → ℝ) (gaps : (E → ℝ) → E → ℝ) (ends : E → P × P) (c m : P → ℝ)
    (ratios : ∀ s : ℝ, 0 < s → gaps (fun e => s * l e) = gaps l)
    (V : (P → ℝ) → (E → ℝ) → ℝ) (hV : ∀ c l, V c l = -k * ∑ e, (c (ends e).1 + c (ends e).2) / 2 * l e * gaps l e + ∑ p, m p * c p)
    (clocks : V (fun p => (1 + 1 / 2) * c p) l = V (fun p => (1 - 1 / 2) * c p) l) (lengths : V c (fun e => (1 + 1 / 2) * l e) = V c (fun e => (1 - 1 / 2) * l e)) : ∑ p, m p * c p = 0 := by
  have a : ∀ s : ℝ, V (fun p => s * c p) l = s * (-k * ∑ e, (c (ends e).1 + c (ends e).2) / 2 * l e * gaps l e + ∑ p, m p * c p) := by
    intro s; rw [hV, mul_add]; congr 1
    · rw [mul_sum, mul_sum, mul_sum]; apply sum_congr rfl; intro e _; ring
    · rw [mul_sum]; apply sum_congr rfl; intro p _; ring
  have b : ∀ s : ℝ, 0 < s → V c (fun e => s * l e) = s * (-k * ∑ e, (c (ends e).1 + c (ends e).2) / 2 * l e * gaps l e) + ∑ p, m p * c p := by
    intro s h; rw [hV, ratios s h]; congr 1
    rw [mul_sum, mul_sum, mul_sum]; apply sum_congr rfl; intro e _; ring
  rw [a, a] at clocks; rw [b _ (by norm_num), b _ (by norm_num)] at lengths; linarith
$1};
s{(#print axioms Expand\.no_rest\n)}{$1#print axioms Expand.no_rest_at_all\n};
