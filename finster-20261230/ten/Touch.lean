import Mathlib

/-! Touching the bound: lemmas for the 100% theorem for side-by-side points. -/
namespace FinsterTouch
/-- Sign lemma with both corrections and no separate demand. `M` is what the pole must pay: `M ≥ 0`, `M ≥ -(D + t A)`, `2 M ≥ -(c2 - |g| h)`. -/
theorem signs_two {A D c2 g S t X Y Z L P N K M h : ℝ} (hS : 0 < S) (ht : 0 ≤ t) (htS : t ≤ S)
    (hX : 0 ≤ X) (hY : 0 ≤ Y) (hXY : X + 2*Y = S^2 - t^2) (hM1 : -(D + t*A) ≤ M) (hM2 : -(c2 - |g| *h) ≤ 2*M)
    (hZ : |Z| ≤ Y*h)
    (id : (S+t)/2*P + (S-t)/2*N - S*K = S*((D+t*A)*X + c2*Y) - S*(g*Z))
    (hP : 2*S*(S-t)*M ≤ L - P) (hN : 0 ≤ L - N) : K ≤ L := by
  have z1 : g*Z ≤ |g| *h*Y := by
    have k1 : g*Z ≤ |g| *|Z| := by rw [← abs_mul]; exact le_abs_self _
    have k2 : |g| *|Z| ≤ |g| *(Y*h) := mul_le_mul_of_nonneg_left hZ (abs_nonneg g)
    have k3 : |g| *(Y*h) = |g| *h*Y := by ring
    linarith
  have x1 : -M*X ≤ (D+t*A)*X := mul_le_mul_of_nonneg_right (by linarith) hX
  have x2 : -(2*M)*Y ≤ (c2 - |g| *h)*Y := mul_le_mul_of_nonneg_right (by linarith) hY
  have x3 : -M*(S^2-t^2) ≤ (D+t*A)*X + c2*Y - g*Z := by
    have e : -M*(S^2-t^2) = -M*X + -(2*M)*Y := by rw [← hXY]; ring
    have e2 : (c2 - |g| *h)*Y = c2*Y - |g| *h*Y := by ring
    rw [e]; linarith
  have w1 : (S+t)/2*(2*S*(S-t)*M) ≤ (S+t)/2*(L-P) := mul_le_mul_of_nonneg_left hP (by linarith)
  have w2 : 0 ≤ (S-t)/2*(L - N) := mul_nonneg (by linarith) hN
  have e1 : (S+t)/2*(2*S*(S-t)*M) = S*(M*(S^2-t^2)) := by ring
  have x4 : S*(-M*(S^2-t^2)) ≤ S*((D+t*A)*X + c2*Y - g*Z) := mul_le_mul_of_nonneg_left x3 hS.le
  have e3 : S*(-M*(S^2-t^2)) = -(S*(M*(S^2-t^2))) := by ring
  have e4 : S*((D+t*A)*X + c2*Y - g*Z) = S*((D+t*A)*X + c2*Y) - S*(g*Z) := by ring
  have e5 : (S+t)/2*(L-P) + (S-t)/2*(L-N) = S*L - ((S+t)/2*P + (S-t)/2*N) := by ring
  have : S*K ≤ S*L := by linarith
  exact le_of_mul_le_mul_left this hS

/-- The second kind of forced spectrum covers the first kind at its end `r = ρ`. -/
theorem b_covers {S ρ T T' P2 P3 : ℝ} (h2 : 0 < P2) :
    P2*(2*ρ*(S-2*ρ)+T+T') + P3*(T*(S-2*ρ)+T'*(2*ρ)) ≤ P2*(S^2/4+T+T') + P3*((T+T')*(S/2)) + P3^2*(T-T')^2/(4*P2) := by
  obtain ⟨d, hd⟩ : ∃ d : ℝ, 2*P2*d = P3*(T-T') := ⟨P3*(T-T')/(2*P2), by field_simp⟩
  have e : P3^2*(T-T')^2/(4*P2) = P2*d^2 := by
    rw [div_eq_iff (by positivity : (4*P2) ≠ 0)]
    have : (P3*(T-T'))^2 = (2*P2*d)^2 := by rw [hd]
    linear_combination this
  have q : (P2*(S^2/4+T+T') + P3*((T+T')*(S/2)) + P2*d^2) - (P2*(2*ρ*(S-2*ρ)+T+T') + P3*(T*(S-2*ρ)+T'*(2*ρ)))
      = P2*(2*ρ - (S/2 - d))^2 := by linear_combination (-(2*ρ - S/2))*hd
  have : 0 ≤ P2*(2*ρ - (S/2 - d))^2 := by positivity
  rw [e]; linarith

/-- A symmetric form that kills `v` and is positive on the vectors with `x r = 0` (where `v r ≠ 0`) is `≥ 0` everywhere. -/
theorem null_direction {n : ℕ} (B : (Fin n → ℝ) →ₗ[ℝ] (Fin n → ℝ) →ₗ[ℝ] ℝ) (v : Fin n → ℝ) (r : Fin n) (hv : v r ≠ 0)
    (h1 : ∀ x, B v x = 0) (h2 : ∀ x, B x v = 0) (hp : ∀ y : Fin n → ℝ, y r = 0 → 0 ≤ B y y) (x : Fin n → ℝ) : 0 ≤ B x x := by
  have k := hp (x - (x r / v r) • v) (by simp [div_mul_cancel₀ _ hv])
  simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, h1, h2, smul_zero, sub_zero] at k
  exact k

/-- The slack at the ten words at `κ = 1/8`, everything divided by 64: same, other or opposite; the mean is `V/64`. -/
theorem word_values : ((7:ℝ)/8*(3/2)^2 - 2*(19/32) = 50/64) ∧ ((7:ℝ)/8*(1/2)^2 - 2*(3/32) = 2/64) ∧ ((50 + 9*2)/10 = (34:ℝ)/5) := by norm_num
end FinsterTouch
#print axioms FinsterTouch.signs_two
#print axioms FinsterTouch.b_covers
#print axioms FinsterTouch.null_direction
#print axioms FinsterTouch.word_values
