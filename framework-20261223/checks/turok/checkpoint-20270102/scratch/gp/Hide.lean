import SizeInput
/-! # Why signs hide the three-word difference: the sign patterns at a place in all three words -/
namespace GhostParity

/-- **At a place in three signed vectors, the three pair products multiply to `+1`.** -/
theorem pair_products_one (s1 s2 s3 : ℤ) (h1 : s1 * s1 = 1) (h2 : s2 * s2 = 1) (h3 : s3 * s3 = 1) :
    (s1 * s2) * (s1 * s3) * (s2 * s3) = 1 := by
  calc (s1 * s2) * (s1 * s3) * (s2 * s3) = (s1 * s1) * (s2 * s2) * (s3 * s3) := by ring
    _ = 1 := by rw [h1, h2, h3]; ring

/-- the patterns with product `+1` (the ones that occur), and those with product `-1` (the ones that do not) -/
noncomputable def Jp (P Q R : ℝ) : ℝ := P * Q * R + P * Q⁻¹ * R⁻¹ + P⁻¹ * Q * R⁻¹ + P⁻¹ * Q⁻¹ * R
noncomputable def Jm (P Q R : ℝ) : ℝ := P * Q * R⁻¹ + P * Q⁻¹ * R + P⁻¹ * Q * R + P⁻¹ * Q⁻¹ * R⁻¹

/-- **The two halves add up to the free product** `abc`, with `a = P + 1/P` etc. -/
theorem halves_sum (P Q R : ℝ) : Jp P Q R + Jm P Q R = (P + P⁻¹) * (Q + Q⁻¹) * (R + R⁻¹) := by
  unfold Jp Jm; ring

/-- the two halves differ by the product of the differences -/
theorem halves_diff (P Q R : ℝ) : Jp P Q R - Jm P Q R = (P - P⁻¹) * (Q - Q⁻¹) * (R - R⁻¹) := by
  unfold Jp Jm; ring

theorem sq_minus {P : ℝ} (hP : P ≠ 0) : (P - P⁻¹) ^ 2 = (P + P⁻¹) ^ 2 - 4 := by
  have h := mul_inv_cancel₀ hP
  linear_combination (-4 : ℝ) * h

/-- **Their product depends only on the pairs.** -/
theorem halves_product {P Q R : ℝ} (hP : P ≠ 0) (hQ : Q ≠ 0) (hR : R ≠ 0) :
    Jp P Q R * Jm P Q R =
      (P + P⁻¹) ^ 2 * (Q + Q⁻¹) ^ 2 + (Q + Q⁻¹) ^ 2 * (R + R⁻¹) ^ 2 + (R + R⁻¹) ^ 2 * (P + P⁻¹) ^ 2
        - 4 * ((P + P⁻¹) ^ 2 + (Q + Q⁻¹) ^ 2 + (R + R⁻¹) ^ 2) + 16 := by
  have e : Jp P Q R * Jm P Q R = ((Jp P Q R + Jm P Q R) ^ 2 - (Jp P Q R - Jm P Q R) ^ 2) / 4 := by ring
  rw [e, halves_sum, halves_diff]
  have hp := sq_minus hP; have hq := sq_minus hQ; have hr := sq_minus hR
  generalize P + P⁻¹ = a at hp ⊢; generalize Q + Q⁻¹ = b at hq ⊢; generalize R + R⁻¹ = c at hr ⊢
  generalize P - P⁻¹ = A at hp ⊢; generalize Q - Q⁻¹ = B at hq ⊢; generalize R - R⁻¹ = C at hr ⊢
  have : (A * B * C) ^ 2 = A ^ 2 * B ^ 2 * C ^ 2 := by ring
  rw [this, hp, hq, hr]; ring

/-- **Signs hide the three-word difference.** The difference of the two codes over ordered triples of weight-4 words,
after the sum over signs, is `1344 · 2⁷` times this expression (computed from the code words), and it is zero. -/
theorem signs_hide {P Q R : ℝ} (hP : P ≠ 0) (hQ : Q ≠ 0) (hR : R ≠ 0) :
    let a := P + P⁻¹; let b := Q + Q⁻¹; let c := R + R⁻¹; let J := Jp P Q R
    2 * a * b * c * J - 2 * (a ^ 2 * b ^ 2 + b ^ 2 * c ^ 2 + c ^ 2 * a ^ 2) - 2 * J ^ 2
      + 8 * (a ^ 2 + b ^ 2 + c ^ 2) - 32 = 0 := by
  intro a b c J
  have h1 := halves_sum P Q R
  have h2 := halves_product hP hQ hR
  linear_combination (-2 * J) * h1 + 2 * h2
end GhostParity
#print axioms GhostParity.pair_products_one
#print axioms GhostParity.halves_product
#print axioms GhostParity.signs_hide
