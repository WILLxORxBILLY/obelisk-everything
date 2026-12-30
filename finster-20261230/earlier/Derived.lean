/-
Derived.lean - the machine-checked pieces of SIX.md. Agent-written, 2026-12-26. Lean 4.15.0, Mathlib v4.15.0.
In `turkevich`, `pair_t`, `pair_q` the sizes of the four eigenvalues of xy are a^2 >= b^2 >= c^2 >= d^2, so abcd = sqrt(det x det y).
In `two_valued_bounds` the sizes are p, p', s, s'. Everywhere |t| <= sum of sizes and q <= sum of squares, with t = tr(xy), q = tr(xyxy).
Not proved here: the kernel positivity (exactcheck.py, exact fractions) and the full minimum.
-/
import Mathlib
namespace FinsterDerived


/-- Turkevich's inequality for ordered nonnegative numbers. -/
theorem turkevich {a b c d : ℝ} (hd : 0 ≤ d) (h1 : d ≤ c) (h2 : c ≤ b) (h3 : b ≤ a) :
    a^2*b^2 + a^2*c^2 + a^2*d^2 + b^2*c^2 + b^2*d^2 + c^2*d^2 ≤ a^4 + b^4 + c^4 + d^4 + 2*(a*b*c*d) := by
  obtain ⟨z, hz, rfl⟩ : ∃ z, 0 ≤ z ∧ c = d + z := ⟨c - d, by linarith, by ring⟩
  obtain ⟨y, hy, rfl⟩ : ∃ y, 0 ≤ y ∧ b = d + z + y := ⟨b - (d + z), by linarith, by ring⟩
  obtain ⟨x, hx, rfl⟩ : ∃ x, 0 ≤ x ∧ a = d + z + y + x := ⟨a - (d + z + y), by linarith, by ring⟩
  have e : (d+z+y+x)^4 + (d+z+y)^4 + (d+z)^4 + d^4 + 2*((d+z+y+x)*(d+z+y)*(d+z)*d) - ((d+z+y+x)^2*(d+z+y)^2 + (d+z+y+x)^2*(d+z)^2 + (d+z+y+x)^2*d^2 + (d+z+y)^2*(d+z)^2 + (d+z+y)^2*d^2 + (d+z)^2*d^2) = 3*d^2*x^2 + 4*d^2*x*y + 2*d^2*x*z + 4*d^2*y^2 + 4*d^2*y*z + 3*d^2*z^2 + 4*d*x^3 + 10*d*x^2*y + 8*d*x^2*z + 6*d*x*y^2 + 10*d*x*y*z + 2*d*x*z^2 + 4*d*y^3 + 10*d*y^2*z + 4*d*y*z^2 + 2*d*z^3 + x^4 + 4*x^3*y + 4*x^3*z + 5*x^2*y^2 + 10*x^2*y*z + 4*x^2*z^2 + 2*x*y^3 + 6*x*y^2*z + 4*x*y*z^2 + y^4 + 4*y^3*z + 4*y^2*z^2 := by ring
  rw [← sub_nonneg, e]; positivity

/-- First new pair bound: L ≥ (1/12 + κ) t² - (4/3) √(det x det y), with a b c d = √(det x det y). -/
theorem pair_t {a b c d t κ : ℝ} (hd : 0 ≤ d) (h1 : d ≤ c) (h2 : c ≤ b) (h3 : b ≤ a) (hκ : -(1/12) ≤ κ)
    (ht : t^2 ≤ (a^2 + b^2 + c^2 + d^2)^2) :
    (1/12 + κ) * t^2 - 4/3 * (a*b*c*d) ≤ (a^4 + b^4 + c^4 + d^4) - (1/4 - κ) * (a^2 + b^2 + c^2 + d^2)^2 := by
  have T := sub_nonneg.2 (turkevich hd h1 h2 h3)
  have m := mul_nonneg (by linarith : 0 ≤ 1/12 + κ) (sub_nonneg.2 ht)
  rw [← sub_nonneg]
  have e : (a^4 + b^4 + c^4 + d^4) - (1/4 - κ) * (a^2 + b^2 + c^2 + d^2)^2 - ((1/12 + κ) * t^2 - 4/3 * (a*b*c*d)) = 2/3 * (a^4 + b^4 + c^4 + d^4 + 2*(a*b*c*d) - (a^2*b^2 + a^2*c^2 + a^2*d^2 + b^2*c^2 + b^2*d^2 + c^2*d^2)) + (1/12 + κ) * ((a^2 + b^2 + c^2 + d^2)^2 - t^2) := by ring
  rw [e]; positivity

/-- Second new pair bound: L ≥ (1/4 + 3κ) q - (1 - 4κ) √(det x det y). -/
theorem pair_q {a b c d q κ : ℝ} (hd : 0 ≤ d) (h1 : d ≤ c) (h2 : c ≤ b) (h3 : b ≤ a) (hκ : -(1/12) ≤ κ) (hκ' : κ ≤ 1/4)
    (hq : q ≤ a^4 + b^4 + c^4 + d^4) :
    (1/4 + 3*κ) * q - (1 - 4*κ) * (a*b*c*d) ≤ (a^4 + b^4 + c^4 + d^4) - (1/4 - κ) * (a^2 + b^2 + c^2 + d^2)^2 := by
  have T := mul_nonneg (by linarith : 0 ≤ (1 - 4*κ)/2) (sub_nonneg.2 (turkevich hd h1 h2 h3))
  have m := mul_nonneg (by linarith : 0 ≤ 1/4 + 3*κ) (sub_nonneg.2 hq)
  rw [← sub_nonneg]
  have e : (a^4 + b^4 + c^4 + d^4) - (1/4 - κ) * (a^2 + b^2 + c^2 + d^2)^2 - ((1/4 + 3*κ) * q - (1 - 4*κ) * (a*b*c*d)) = (1 - 4*κ)/2 * (a^4 + b^4 + c^4 + d^4 + 2*(a*b*c*d) - (a^2*b^2 + a^2*c^2 + a^2*d^2 + b^2*c^2 + b^2*d^2 + c^2*d^2)) + (1/4 + 3*κ) * (a^4 + b^4 + c^4 + d^4 - q) := by ring
  rw [e]; linarith


theorem four_sq (p p' s s' : ℝ) : (p + p' + s + s')^2 * (1/4) ≤ p^2 + p'^2 + s^2 + s'^2 := by
  have h1 := sq_nonneg (p-p'); have h2 := sq_nonneg (s-s'); have h3 := sq_nonneg (p+p'-s-s')
  linarith [(by ring : p^2 + p'^2 + s^2 + s'^2 - (p + p' + s + s')^2 * (1/4) = 1/2*(p-p')^2 + 1/2*(s-s')^2 + 1/4*(p+p'-s-s')^2)]

theorem sixteen {p p' s s' g : ℝ} (hp : 0 ≤ p) (hp' : 0 ≤ p') (hs : 0 ≤ s) (hs' : 0 ≤ s') (e1 : p * p' = g) (e2 : s * s' = g) :
    16*g ≤ (p + p' + s + s')^2 := by
  have g0 : 0 ≤ g := e1 ▸ mul_nonneg hp hp'
  have q := Real.sq_sqrt g0
  have q0 := Real.sqrt_nonneg g
  have a1 : (2 * Real.sqrt g)^2 ≤ (p + p')^2 := by
    have := sq_nonneg (p-p'); rw [mul_pow, q]; linarith [(by ring : (p+p')^2 = (p-p')^2 + 4*(p*p'))]
  have a2 : (2 * Real.sqrt g)^2 ≤ (s + s')^2 := by
    have := sq_nonneg (s-s'); rw [mul_pow, q]; linarith [(by ring : (s+s')^2 = (s-s')^2 + 4*(s*s'))]
  have c1 : 2 * Real.sqrt g ≤ p + p' := le_of_sq_le_sq a1 (by linarith)
  have c2 : 2 * Real.sqrt g ≤ s + s' := le_of_sq_le_sq a2 (by linarith)
  have c3 : (4 * Real.sqrt g)^2 ≤ (p + p' + s + s')^2 := pow_le_pow_left₀ (by linarith) (by linarith) 2
  rw [mul_pow, q] at c3; linarith

/-- Two-valued points: the sizes pair up with equal products g. The three bounds used in the certificate. -/
theorem two_valued_bounds {p p' s s' g t q κ : ℝ} (hp : 0 ≤ p) (hp' : 0 ≤ p') (hs : 0 ≤ s) (hs' : 0 ≤ s')
    (e1 : p * p' = g) (e2 : s * s' = g) (k0 : 0 ≤ κ) (k1 : κ ≤ 1/4)
    (ht : t^2 ≤ (p + p' + s + s')^2) (hq : q ≤ p^2 + p'^2 + s^2 + s'^2) :
    (1 + 4*κ)/6 * (t^2 + q) - 4*(1 - (1 + 4*κ)/6)*g ≤ (p^2 + p'^2 + s^2 + s'^2) - (1/4 - κ) * (p + p' + s + s')^2 ∧
    (1 + 4*κ)/2 * q - 4*(1 - (1 + 4*κ)/2)*g ≤ (p^2 + p'^2 + s^2 + s'^2) - (1/4 - κ) * (p + p' + s + s')^2 ∧
    16*κ*g ≤ (p^2 + p'^2 + s^2 + s'^2) - (1/4 - κ) * (p + p' + s + s')^2 := by
  have g0 : 0 ≤ g := e1 ▸ mul_nonneg hp hp'
  have h := sq_nonneg (p + p' - s - s')
  have m1 := mul_nonneg (by linarith : 0 ≤ (1 + 4*κ)/6) (sub_nonneg.2 ht)
  have m2 := mul_nonneg (by linarith : 0 ≤ (1 + 4*κ)/6) (sub_nonneg.2 hq)
  have m3 := mul_nonneg (by linarith : 0 ≤ (1 - (1 + 4*κ)/6)/2) h
  have m4 := mul_nonneg (by linarith : 0 ≤ (1 + 4*κ)/2) (sub_nonneg.2 hq)
  have m5 := mul_nonneg (by linarith : 0 ≤ (1 - (1 + 4*κ)/2)/2) h
  refine ⟨?_, ?_, ?_⟩
  · rw [← sub_nonneg]
    have e : (p^2 + p'^2 + s^2 + s'^2) - (1/4 - κ) * (p + p' + s + s')^2 - ((1 + 4*κ)/6 * (t^2 + q) - 4*(1 - (1 + 4*κ)/6)*g) = (1 + 4*κ)/6 * ((p + p' + s + s')^2 - t^2) + (1 + 4*κ)/6 * (p^2 + p'^2 + s^2 + s'^2 - q) + (1 - (1 + 4*κ)/6)/2 * (p + p' - s - s')^2 + (1 - (1 + 4*κ)/6) * (4*g - 2*(p*p') - 2*(s*s')) := by ring
    rw [e, e1, e2]; linarith
  · rw [← sub_nonneg]
    have e : (p^2 + p'^2 + s^2 + s'^2) - (1/4 - κ) * (p + p' + s + s')^2 - ((1 + 4*κ)/2 * q - 4*(1 - (1 + 4*κ)/2)*g) = (1 + 4*κ)/2 * (p^2 + p'^2 + s^2 + s'^2 - q) + (1 - (1 + 4*κ)/2)/2 * (p + p' - s - s')^2 + (1 - (1 + 4*κ)/2) * (4*g - 2*(p*p') - 2*(s*s')) := by ring
    rw [e, e1, e2]; linarith
  · have r4 := four_sq p p' s s'
    have r5 := sixteen hp hp' hs hs' e1 e2
    have m6 := mul_le_mul_of_nonneg_left r5 k0
    linarith


/-- With b₁,b₂ ≥ 0, a₁ ≥ a₂ and trace 4: the exact gap between ½(tr x² − 8) and m₁ + m₂. -/
theorem hostile_gap {a1 a2 b1 b2 : ℝ} (tr : a1 + a2 - b1 - b2 = 4) :
    (a1^2 + a2^2 + b1^2 + b2^2 - 8)/2 - (a1*b1 + a2*b2) = ((a1 - a2) - (b1 - b2))^2/4 := by
  obtain rfl : a1 = 4 - a2 + b1 + b2 := by linarith
  ring

/-- The points that make m₁ as large as tr x² allows, with m₂ = 0, are exactly (2+β, 2, −β, 0). -/
theorem hostile_family {a1 a2 b1 b2 : ℝ} (tr : a1 + a2 - b1 - b2 = 4) (ha : a2 ≤ a1) (h2 : 0 ≤ a2) (hb : b2 ≤ b1) (hb2 : 0 ≤ b2)
    (m2 : a2*b2 = 0) (gap : (a1^2 + a2^2 + b1^2 + b2^2 - 8)/2 = a1*b1 + a2*b2) :
    a1 = 2 + b1 ∧ a2 = 2 ∧ b2 = 0 := by
  have e := hostile_gap tr
  have z : ((a1 - a2) - (b1 - b2))^2 = 0 := by linarith
  have w : a1 - a2 = b1 - b2 := by have := pow_eq_zero_iff (two_ne_zero) |>.1 z; linarith
  rcases mul_eq_zero.1 m2 with h | h
  · exfalso; linarith
  · exact ⟨by linarith, by linarith, h⟩

/-- The largest possible M for given tr x², tr y². -/
theorem M_le {m1 m2 n1 n2 P Q : ℝ} (h1 : 0 ≤ m1) (h2 : 0 ≤ m2) (k1 : 0 ≤ n1) (k2 : 0 ≤ n2) (hP : m1 + m2 ≤ P) (hQ : n1 + n2 ≤ Q) :
    m1*n1 + m2*n2 ≤ P*Q := by
  have := mul_le_mul hP hQ (by linarith) (by linarith)
  have := mul_nonneg h1 k2; have := mul_nonneg h2 k1; nlinarith

/-- The forced weight: the place of tr xy in its range, with X, Y the traceless parts. It is ½ exactly when X ⟂ Y. -/
theorem forced_weight {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (X Y : V) (hX : X ≠ 0) (hY : Y ≠ 0) :
    0 ≤ (1 + (inner X Y : ℝ) / (‖X‖*‖Y‖))/2 ∧ (1 + (inner X Y : ℝ) / (‖X‖*‖Y‖))/2 ≤ 1 ∧ ((1 + (inner X Y : ℝ) / (‖X‖*‖Y‖))/2 = 1/2 ↔ (inner X Y : ℝ) = 0) := by
  have h := abs_le.1 (abs_real_inner_div_norm_mul_norm_le_one X Y)
  have n : ‖X‖*‖Y‖ ≠ 0 := mul_ne_zero (norm_ne_zero_iff.2 hX) (norm_ne_zero_iff.2 hY)
  refine ⟨by linarith [h.1], by linarith [h.2], ⟨fun e => ?_, fun e => by rw [e]; norm_num⟩⟩
  have : (inner X Y : ℝ) / (‖X‖*‖Y‖) = 0 := by linarith
  exact (div_eq_zero_iff.1 this).resolve_right n


/-- Three nonzero eigenvalues of sizes a³, b³, c³. -/
theorem three_var {a b c : ℝ} (hc : 0 ≤ c) (h1 : c ≤ b) (h2 : b ≤ a) :
    2*(a^3*b^3 + b^3*c^3 + c^3*a^3) ≤ a^6 + b^6 + c^6 + 3*(a*b*c)^2 := by
  obtain ⟨y, hy, rfl⟩ : ∃ y, 0 ≤ y ∧ b = c + y := ⟨b - c, by linarith, by ring⟩
  obtain ⟨x, hx, rfl⟩ : ∃ x, 0 ≤ x ∧ a = c + y + x := ⟨a - (c + y), by linarith, by ring⟩
  rw [← sub_nonneg]; ring_nf; positivity

/-- tr(xy) and tr(xyxy) do not fix the eigenvalues of xy: x = diag(3,3,-1,-1), y and y' have the same eigenvalues. -/
def X : Matrix (Fin 4) (Fin 4) ℤ := !![3,0,0,0; 0,3,0,0; 0,0,-1,0; 0,0,0,-1]
def Y : Matrix (Fin 4) (Fin 4) ℤ := !![1,2,2,2; 2,1,2,2; 2,2,1,-2; 2,2,-2,1]
def Y' : Matrix (Fin 4) (Fin 4) ℤ := !![1,-2,2,2; -2,1,2,2; 2,2,1,2; 2,2,2,1]
def Pm : Matrix (Fin 4) (Fin 4) ℤ := !![0,0,1,0; 0,0,0,1; 1,0,0,0; 0,1,0,0]
theorem same_spectrum : Pm * Y * Pm.transpose = Y' ∧ Pm * Pm.transpose = 1 := by decide
theorem collision : (X*Y).trace = (X*Y').trace ∧ (X*Y*(X*Y)).trace = (X*Y'*(X*Y')).trace ∧ (X*Y).det = (X*Y').det ∧
    (X*Y*(X*Y)*(X*Y)).trace ≠ (X*Y'*(X*Y')*(X*Y')).trace := by
  refine ⟨by decide, by decide, ?_, by decide⟩
  rw [Matrix.det_mul, Matrix.det_mul, ← same_spectrum.1, Matrix.det_mul, Matrix.det_mul]
  have : Pm.det * Pm.transpose.det = 1 := by rw [← Matrix.det_mul, same_spectrum.2, Matrix.det_one]
  linear_combination (-(X.det * Y.det)) * this
end FinsterDerived
#print axioms FinsterDerived.turkevich
#print axioms FinsterDerived.pair_t
#print axioms FinsterDerived.pair_q
#print axioms FinsterDerived.two_valued_bounds
#print axioms FinsterDerived.hostile_family
#print axioms FinsterDerived.forced_weight
#print axioms FinsterDerived.three_var
#print axioms FinsterDerived.same_spectrum
#print axioms FinsterDerived.collision
