import Mathlib
/-! The worst eigenvalue sizes, with the right pairs.  Sizes `r₁ ≥ r₂ ≥ r₃ ≥ r₄ ≥ 0`, sum `S`.  The pair inequality is about the products `r₁r₄` and `r₂r₃`:
both lie between `T₂` and `T₁`, and they multiply to `Z = T₁T₂`.  `t` = the larger product, `u` = the smaller one; `S/2 + x` = the sum of the pair with product `t`.
`x` can have either sign.  Then `e₂ = t + u + S²/4 - x²`, `e₃ = (t+u)S/2 - x(t-u)`; the penalty is `P₂e₂ + P₃e₃`.  Needed: `P₂ > 0`, and `P₂ ≥ |P₃| S/2` when `P₃ < 0`. -/
namespace FinsterWorst

noncomputable def pen (P2 P3 S t u x : ℝ) : ℝ := P2*(t+u+S^2/4-x^2) + P3*((t+u)*(S/2) - x*(t-u))

/-- the two symmetric functions in these coordinates -/
theorem coordinates (a b c d : ℝ) :
    let S := a+b+c+d; let x := (a+b-c-d)/2
    a*b+a*c+a*d+b*c+b*d+c*d = a*b+c*d+S^2/4-x^2 ∧ a*b*c+a*b*d+a*c*d+b*c*d = (a*b+c*d)*(S/2) - x*(a*b-c*d) := by
  constructor <;> ring

/-- same product, larger first factor: sum and difference both grow -/
theorem spread {t u t1 u1 : ℝ} (ht : 0 < t) (hu1 : 0 ≤ u1) (h : t*u = t1*u1) (hut : u ≤ t) (htt : t ≤ t1) :
    t+u ≤ t1+u1 ∧ t-u ≤ t1-u1 := by
  have a : u1 ≤ u := by
    by_contra c; push_neg at c
    nlinarith [mul_lt_mul_of_pos_left c ht, mul_le_mul_of_nonneg_right htt hu1]
  refine ⟨?_, by linarith⟩
  have b : t*((t1+u1)-(t+u)) = (t1-t)*(t-u1) := by linear_combination -h
  have c : 0 ≤ t*((t1+u1)-(t+u)) := by rw [b]; exact mul_nonneg (by linarith) (by linarith)
  have := nonneg_of_mul_nonneg_right c ht
  linarith

/-- `P₃ ≤ 0`: the pair with the larger product may be taken with the larger sum. -/
theorem swap_neg {P2 P3 S t u x : ℝ} (h3 : P3 ≤ 0) (hut : u ≤ t) (hx : 0 ≤ x) : pen P2 P3 S t u (-x) ≤ pen P2 P3 S t u x := by
  have := mul_nonneg (mul_nonneg (neg_nonneg.2 h3) hx) (sub_nonneg.2 hut)
  unfold pen; nlinarith

/-- `P₃ ≤ 0`, `x ≥ 0`: at fixed `x` the penalty grows with `t`. -/
theorem grows_neg {P2 P3 S t u t1 u1 x : ℝ} (ht : 0 < t) (hu1 : 0 ≤ u1) (h : t*u = t1*u1) (hut : u ≤ t) (htt : t ≤ t1)
    (hx : 0 ≤ x) (h3 : P3 ≤ 0) (h2 : -P3*(S/2) ≤ P2) : pen P2 P3 S t u x ≤ pen P2 P3 S t1 u1 x := by
  obtain ⟨a, b⟩ := spread ht hu1 h hut htt
  have q := mul_nonneg (by linarith : 0 ≤ P2 + P3*(S/2)) (sub_nonneg.2 a)
  have r := mul_nonneg (mul_nonneg (neg_nonneg.2 h3) hx) (sub_nonneg.2 b)
  unfold pen; nlinarith

/-- `P₃ ≥ 0`: at fixed `t` the penalty falls with `x`, so take the least allowed `x`. -/
theorem falls_pos {P2 P3 S t u x y : ℝ} (h2 : 0 ≤ P2) (h3 : 0 ≤ P3) (hut : u ≤ t) (hy : 0 ≤ y) (hyx : y ≤ x) :
    pen P2 P3 S t u x ≤ pen P2 P3 S t u y := by
  have a := mul_nonneg h2 (mul_nonneg (sub_nonneg.2 hyx) (by linarith : 0 ≤ x+y))
  have b := mul_nonneg h3 (mul_nonneg (sub_nonneg.2 hyx) (sub_nonneg.2 hut))
  unfold pen; nlinarith

/-- `P₃ ≥ 0`, `x ≤ 0`: at fixed `x` the penalty grows with `t`.  (For `x > 0` this can fail; there `falls_pos` lowers `x` first.) -/
theorem grows_pos {P2 P3 S t u t1 u1 x : ℝ} (ht : 0 < t) (hu1 : 0 ≤ u1) (h : t*u = t1*u1) (hut : u ≤ t) (htt : t ≤ t1)
    (hS : 0 ≤ S) (hx : x ≤ 0) (h2 : 0 ≤ P2) (h3 : 0 ≤ P3) : pen P2 P3 S t u x ≤ pen P2 P3 S t1 u1 x := by
  obtain ⟨a, b⟩ := spread ht hu1 h hut htt
  have q := mul_nonneg (add_nonneg h2 (mul_nonneg h3 (by linarith : 0 ≤ S/2))) (sub_nonneg.2 a)
  have r := mul_nonneg (mul_nonneg h3 (neg_nonneg.2 hx)) (sub_nonneg.2 b)
  unfold pen; nlinarith

/-- `t = T₁`: the free `x`.  Always at most case b; and at most the end value when the best `x` lies below the allowed range. -/
theorem free_x {P2 P3 S t u x : ℝ} (h2 : 0 < P2) :
    pen P2 P3 S t u x ≤ P2*(S^2/4+t+u) + P3*((t+u)*(S/2)) + P3^2*(t-u)^2/(4*P2) := by
  have e : P2*(S^2/4+t+u) + P3*((t+u)*(S/2)) + P3^2*(t-u)^2/(4*P2) - pen P2 P3 S t u x = P2*(x + P3*(t-u)/(2*P2))^2 := by
    unfold pen; field_simp; ring
  have : 0 ≤ P2*(x + P3*(t-u)/(2*P2))^2 := by positivity
  linarith
theorem free_x_end {P2 P3 S t u x y : ℝ} (h2 : 0 < P2) (hy : -P3*(t-u) ≤ 2*P2*y) (hyx : y ≤ x) : pen P2 P3 S t u x ≤ pen P2 P3 S t u y := by
  have e : pen P2 P3 S t u y - pen P2 P3 S t u x = (x-y)*(P2*(x-y) + (2*P2*y + P3*(t-u))) := by unfold pen; ring
  have : 0 ≤ (x-y)*(P2*(x-y) + (2*P2*y + P3*(t-u))) := mul_nonneg (by linarith) (add_nonneg (mul_nonneg h2.le (by linarith)) (by linarith))
  linarith

/-- Where case b starts (`S ≥ 4ρ - ζ`, `ζ = -P₃(T₁-T₂)/P₂` of either sign, so `ζ S ≤ 2(T₁-T₂)`), the root of case a is already beyond `ρ`: `S ≥ 3ρ + T₂/ρ`. -/
theorem root_beyond {S ρ T2 ζ : ℝ} (hρ : 0 < ρ) (hT : T2 ≤ ρ^2) (h0 : 0 ≤ T2) (hS : 2*ρ ≤ S) (hz : ζ*S ≤ 2*(ρ^2 - T2)) (hb : 4*ρ - ζ ≤ S) :
    3*ρ^2 + T2 ≤ ρ*S := by
  have q : 0 ≤ S^2 - 4*ρ*S + 2*(ρ^2 - T2) := by nlinarith [mul_le_mul_of_nonneg_right hb (by linarith : 0 ≤ S)]
  by_contra c; push_neg at c
  have a : 0 < 3*ρ^2 + T2 - ρ*S := by linarith
  have b : 0 ≤ ρ*(S - 2*ρ) := mul_nonneg hρ.le (by linarith)
  have d : 0 < ρ*S - ρ^2 + T2 := by nlinarith [mul_pos hρ hρ]
  have e : ρ^2*(S^2 - 4*ρ*S + 2*(ρ^2 - T2)) = -((3*ρ^2 + T2 - ρ*S)*(ρ*S - ρ^2 + T2)) - (ρ^2 - T2)*(ρ^2+T2) + 0 := by ring
  have f : 0 ≤ ρ^2*(S^2 - 4*ρ*S + 2*(ρ^2 - T2)) := mul_nonneg (sq_nonneg _) q
  nlinarith [mul_pos a d, mul_nonneg (sub_nonneg.2 hT) (by positivity : 0 ≤ ρ^2+T2)]

/-- Slices: with `t` capped at `h² = (θS)²` and `2θ² ≤ 4θ - 1` (true for `0.3 ≤ θ ≤ 1/2`), the free `x` is never better than the equal pair `r = h`. -/
theorem slice_end {P2 P3 S θ u x : ℝ} (hS : 0 < S) (h2 : 0 < P2) (h2' : -P3*S ≤ 2*P2) (hu0 : 0 ≤ u) (hu : u ≤ (θ*S)^2) (hθ : 2*θ^2 ≤ 4*θ-1) (hx : 2*(θ*S) - S/2 ≤ x) :
    pen P2 P3 S ((θ*S)^2) u x ≤ pen P2 P3 S ((θ*S)^2) u (2*(θ*S) - S/2) := by
  apply free_x_end h2 _ hx
  have c : 0 ≤ (θ*S)^2 - u := by linarith
  rcases le_total 0 P3 with h | h
  · have a1 : -P3*((θ*S)^2-u) ≤ 0 := by nlinarith [mul_nonneg h c]
    have a2 : 0 ≤ 2*P2*(2*(θ*S)-S/2) := by
      have : 0 ≤ S*(4*θ-1) := mul_nonneg hS.le (by nlinarith [sq_nonneg θ])
      nlinarith [mul_nonneg h2.le this]
    linarith
  · have a1 : -P3*((θ*S)^2-u) ≤ -P3*(θ*S)^2 := by nlinarith [mul_nonneg (neg_nonneg.2 h) hu0]
    have a2 : -P3*(θ*S)^2 ≤ 2*P2*(θ^2*S) := by
      have := mul_le_mul_of_nonneg_right h2' (by positivity : 0 ≤ θ^2*S)
      nlinarith
    have a3 : 2*P2*(θ^2*S) ≤ 2*P2*(2*(θ*S)-S/2) := by
      have : 0 ≤ P2*S*(4*θ-1-2*θ^2) := mul_nonneg (mul_nonneg h2.le hS.le) (by linarith)
      nlinarith
    linarith

/-- Case a, `l₁ = l₂ = r`: `t = r²`, `x = 2r - S/2`.  Compare `r = b` with `r = a`; `w = Z/(a²b²)`, so `Z/b² = w a²` and `Z/a² = w b²`. -/
theorem case_a_difference (P2 P3 S a b w : ℝ) :
    a*(pen P2 P3 S (a^2) (w*b^2) (2*a-S/2) - pen P2 P3 S (b^2) (w*a^2) (2*b-S/2))
      = (a-b)*(P2*(2*(a*S-3*a^2-w*b^2) + (a-b)*(3*a-w*(a+2*b))) + P3*((a+b)*(a*S-3*a^2-w*b^2) + (a-b)*(a*(a+2*b)-w*b*(2*a+b)))) := by
  unfold pen; ring

/-- Below the root (`3a + Z/a³ ≤ S`) a larger `r` is worse: `r = b ≤ a` gives at most the value at `a`. -/
theorem case_a_up {P2 P3 S a b w : ℝ} (hb : 0 < b) (hba : b ≤ a) (hw : 0 ≤ w) (hw1 : w ≤ 1) (hE : 3*a^2 + w*b^2 ≤ a*S) (h2 : 0 ≤ P2) (h2' : -P3*(S/2) ≤ P2) :
    pen P2 P3 S (b^2) (w*a^2) (2*b-S/2) ≤ pen P2 P3 S (a^2) (w*b^2) (2*a-S/2) := by
  have ha : 0 < a := lt_of_lt_of_le hb hba
  have d : 0 ≤ a-b := by linarith
  have E : 0 ≤ a*S-3*a^2-w*b^2 := by linarith
  have k1 : 0 ≤ 3*a-w*(a+2*b) := by nlinarith [mul_le_mul_of_nonneg_right hw1 (by linarith : 0 ≤ a+2*b)]
  have k2 : 0 ≤ a*(a+2*b)-w*b*(2*a+b) := by nlinarith [mul_le_mul_of_nonneg_right hw1 (by positivity : 0 ≤ b*(2*a+b)), mul_nonneg d (by linarith : 0 ≤ a+b)]
  have S3 : 3*a ≤ S := by
    have : 0 ≤ a*(S-3*a) := by nlinarith [mul_nonneg hw (sq_nonneg b)]
    linarith [nonneg_of_mul_nonneg_right this ha]
  set X := 2*(a*S-3*a^2-w*b^2) + (a-b)*(3*a-w*(a+2*b)) with hX
  set Y := (a+b)*(a*S-3*a^2-w*b^2) + (a-b)*(a*(a+2*b)-w*b*(2*a+b)) with hY
  have X0 : 0 ≤ X := add_nonneg (by linarith) (mul_nonneg d k1)
  have Y0 : 0 ≤ Y := add_nonneg (mul_nonneg (by linarith) E) (mul_nonneg d k2)
  have k3 : 0 ≤ S/2*(3*a-w*(a+2*b)) - (a*(a+2*b)-w*b*(2*a+b)) := by
    have := mul_le_mul_of_nonneg_right (by linarith : 3*a/2 ≤ S/2) k1
    nlinarith [mul_nonneg (sub_nonneg.2 hw1) (by nlinarith [mul_nonneg d hb.le] : 0 ≤ 3/2*a^2+a*b-b^2), mul_nonneg d (by linarith : 0 ≤ 2*a-b)]
  have SX : Y ≤ S/2*X := by
    have : S/2*X - Y = (S-a-b)*(a*S-3*a^2-w*b^2) + (a-b)*(S/2*(3*a-w*(a+2*b)) - (a*(a+2*b)-w*b*(2*a+b))) := by rw [hX, hY]; ring
    have := add_nonneg (mul_nonneg (by linarith : 0 ≤ S-a-b) E) (mul_nonneg d k3)
    linarith
  have B : 0 ≤ P2*X + P3*Y := by
    rcases le_total 0 P3 with h | h
    · exact add_nonneg (mul_nonneg h2 X0) (mul_nonneg h Y0)
    · nlinarith [mul_le_mul_of_nonneg_right h2' X0, mul_le_mul_of_nonneg_left SX (neg_nonneg.2 h)]
  have := case_a_difference P2 P3 S a b w
  rw [← hX, ← hY] at this
  have q : 0 ≤ a*(pen P2 P3 S (a^2) (w*b^2) (2*a-S/2) - pen P2 P3 S (b^2) (w*a^2) (2*b-S/2)) := by rw [this]; exact mul_nonneg d B
  linarith [nonneg_of_mul_nonneg_right q ha]

/-- Beyond the root (`S ≤ 3a + Z/a³`) a larger `r` is better for us: `r = b ≥ a` gives at most the value at `a`. -/
theorem case_a_down {P2 P3 S a b w : ℝ} (ha : 0 < a) (hab : a ≤ b) (hw : 0 ≤ w) (hw1 : w*b^2 ≤ a^2) (hE : a*S ≤ 3*a^2 + w*b^2) (hbS : 2*b ≤ S) (h2 : 0 ≤ P2) (h2' : -P3*(S/2) ≤ P2) :
    pen P2 P3 S (b^2) (w*a^2) (2*b-S/2) ≤ pen P2 P3 S (a^2) (w*b^2) (2*a-S/2) := by
  have hb : 0 < b := lt_of_lt_of_le ha hab
  have d : 0 ≤ b-a := by linarith
  have E : 0 ≤ 3*a^2+w*b^2-a*S := by linarith
  have k1 : 0 ≤ 3*a-w*(a+2*b) := by
    have : 0 ≤ b^2*(3*a-w*(a+2*b)) := by nlinarith [mul_le_mul_of_nonneg_right hw1 (by linarith : 0 ≤ a+2*b), mul_nonneg ha.le (mul_nonneg d (by linarith : 0 ≤ 3*b+a))]
    exact nonneg_of_mul_nonneg_right this (by positivity)
  have k2 : 0 ≤ a*(a+2*b)-w*b*(2*a+b) := by
    have : 0 ≤ b*(a*(a+2*b)-w*b*(2*a+b)) := by nlinarith [mul_le_mul_of_nonneg_right hw1 (by linarith : 0 ≤ 2*a+b), mul_nonneg ha.le (mul_nonneg d (by linarith : 0 ≤ b+a))]
    exact nonneg_of_mul_nonneg_right this hb
  set X := 2*(3*a^2+w*b^2-a*S) + (b-a)*(3*a-w*(a+2*b)) with hX
  set Y := (a+b)*(3*a^2+w*b^2-a*S) + (b-a)*(a*(a+2*b)-w*b*(2*a+b)) with hY
  have X0 : 0 ≤ X := add_nonneg (by linarith) (mul_nonneg d k1)
  have Y0 : 0 ≤ Y := add_nonneg (mul_nonneg (by linarith) E) (mul_nonneg d k2)
  have k3 : 0 ≤ S/2*(3*a-w*(a+2*b)) - (a*(a+2*b)-w*b*(2*a+b)) := by
    have := mul_le_mul_of_nonneg_right (by linarith : b ≤ S/2) k1
    have wb : w*b ≤ a := by
      have : 0 ≤ b*(a-w*b) := by nlinarith [mul_nonneg ha.le d]
      linarith [nonneg_of_mul_nonneg_right this hb]
    nlinarith [mul_nonneg d (sub_nonneg.2 wb)]
  have SX : Y ≤ S/2*X := by
    have : S/2*X - Y = (S-a-b)*(3*a^2+w*b^2-a*S) + (b-a)*(S/2*(3*a-w*(a+2*b)) - (a*(a+2*b)-w*b*(2*a+b))) := by rw [hX, hY]; ring
    have := add_nonneg (mul_nonneg (by linarith : 0 ≤ S-a-b) E) (mul_nonneg d k3)
    linarith
  have B : 0 ≤ P2*X + P3*Y := by
    rcases le_total 0 P3 with h | h
    · exact add_nonneg (mul_nonneg h2 X0) (mul_nonneg h Y0)
    · nlinarith [mul_le_mul_of_nonneg_right h2' X0, mul_le_mul_of_nonneg_left SX (neg_nonneg.2 h)]
  have t := case_a_difference P2 P3 S a b w
  have t2 : a*(pen P2 P3 S (a^2) (w*b^2) (2*a-S/2) - pen P2 P3 S (b^2) (w*a^2) (2*b-S/2)) = (b-a)*(P2*X+P3*Y) := by rw [t, hX, hY]; ring
  have q : 0 ≤ a*(pen P2 P3 S (a^2) (w*b^2) (2*a-S/2) - pen P2 P3 S (b^2) (w*a^2) (2*b-S/2)) := by rw [t2]; exact mul_nonneg d B
  linarith [nonneg_of_mul_nonneg_right q ha]
end FinsterWorst
#print axioms FinsterWorst.coordinates
#print axioms FinsterWorst.spread
#print axioms FinsterWorst.swap_neg
#print axioms FinsterWorst.grows_neg
#print axioms FinsterWorst.falls_pos
#print axioms FinsterWorst.grows_pos
#print axioms FinsterWorst.free_x
#print axioms FinsterWorst.free_x_end
#print axioms FinsterWorst.root_beyond
#print axioms FinsterWorst.slice_end
#print axioms FinsterWorst.case_a_difference
#print axioms FinsterWorst.case_a_up
#print axioms FinsterWorst.case_a_down
