import Mathlib
namespace FinsterWhole
theorem sqle {a b : ℝ} (hb : 0 ≤ b) (h : a^2 ≤ b^2) : a ≤ b := by
  by_contra c
  have c' : b < a := lt_of_not_ge c
  have : b*b < a*a := mul_self_lt_mul_self hb c'
  rw [pow_two, pow_two] at h; linarith

/-- `P = m₁ + m₂ + d²`: the third coordinate is a square. -/
theorem coord_O (s0 s q : ℝ) :
    (4*s0^2 + 2*s^2 + 2*q^2 - 4)/2 - ((1+s0+s)*(s0+q-1) + (1+s0-s)*(s0-q-1)) = (s-q)^2 := by ring

/-- `m₁ - m₂ = 2 (s₀ m - d)`. -/
theorem coord_H (s0 s q : ℝ) :
    (1+s0+s)*(s0+q-1) - (1+s0-s)*(s0-q-1) = 2*(s0*(s+q) - (s-q)) := by ring

theorem coord_H_nonneg {s0 s q : ℝ} (h0 : 1 ≤ s0) (hs : 0 ≤ s) (hq : 0 ≤ q) :
    0 ≤ 2*(s0*(s+q) - (s-q)) := by nlinarith [mul_nonneg (sub_nonneg.2 h0) (add_nonneg hs hq)]

/-- size of `X² - |X|²/4`. -/
theorem E_size (s0 s q : ℝ) :
    ((s0+s)^2 - (4*s0^2+2*s^2+2*q^2)/4)^2 + ((s0-s)^2 - (4*s0^2+2*s^2+2*q^2)/4)^2
    + ((-s0+q)^2 - (4*s0^2+2*s^2+2*q^2)/4)^2 + ((-s0-q)^2 - (4*s0^2+2*s^2+2*q^2)/4)^2
    = 2*(2*s0^2*((s-q)^2+(s+q)^2) + (s-q)^2*(s+q)^2/2) := by ring

/-- upper bound of `Q`. -/
theorem Q_upper {s0 d m Q : ℝ} (h0 : 1 ≤ s0) (hm : 0 < m) (hQ : Q^2 = 2*s0^2*(d^2+m^2) + d^2*m^2/2) :
    Q ≤ s0*(3*m^2+d^2)/(2*m) + d^2*m/(6*s0) := by
  have hs : 0 < s0 := by linarith
  apply sqle (by positivity)
  have e : (s0*(3*m^2+d^2)/(2*m) + d^2*m/(6*s0))^2 - (2*s0^2*(d^2+m^2) + d^2*m^2/2)
      = (s0*(m^2-d^2)/(2*m))^2 + d^4/6 + (d^2*m/(6*s0))^2 := by
    field_simp; ring
  have : 0 ≤ (s0*(m^2-d^2)/(2*m))^2 + d^4/6 + (d^2*m/(6*s0))^2 := by positivity
  rw [hQ]; linarith

/-- lower bound of `Q/N` when `0 ≤ d ≤ m`. -/
theorem Q_lower {s0 d m Q N : ℝ} (h0 : 1 ≤ s0) (hd : 0 ≤ d) (hdm : d ≤ m) (hQ0 : 0 ≤ Q) (hN : 0 ≤ N)
    (hQ : Q^2 = 2*s0^2*(d^2+m^2) + d^2*m^2/2) (hN2 : N^2 = 4*s0^2 + d^2 + m^2) :
    N*d*(1 - 3*d^2/(8*s0^2+4*d^2)) ≤ Q := by
  have hs : 0 < s0 := by linarith
  have hD : 0 < 8*s0^2+4*d^2 := by positivity
  apply sqle hQ0
  have hv : (0:ℝ) ≤ m^2 - d^2 := by nlinarith
  have k1 : (N*d*(1 - 3*d^2/(8*s0^2+4*d^2)))^2 = (4*s0^2+d^2+m^2)*d^2*((8*s0^2+d^2)/(8*s0^2+4*d^2))^2 := by
    rw [mul_pow, mul_pow, hN2]; congr 1; field_simp; ring
  have k2 : ((8*s0^2+d^2)/(8*s0^2+4*d^2))^2 ≤ (8*s0^2+d^2)/(8*s0^2+4*d^2) := by
    have a : 0 ≤ (8*s0^2+d^2)/(8*s0^2+4*d^2) := by positivity
    have b : (8*s0^2+d^2)/(8*s0^2+4*d^2) ≤ 1 := by rw [div_le_one hD]; nlinarith [sq_nonneg d]
    nlinarith
  have k3 : (4*s0^2+d^2+m^2)*d^2*((8*s0^2+d^2)/(8*s0^2+4*d^2)) ≤ 2*s0^2*(d^2+m^2) + d^2*m^2/2 := by
    rw [mul_div_assoc', div_le_iff₀ hD]
    obtain ⟨v, hv'⟩ : ∃ v, v = m^2 - d^2 := ⟨_, rfl⟩
    have hm2 : m^2 = d^2 + v := by linarith
    have hv0 : 0 ≤ v := by rw [hv']; exact hv
    rw [hm2]
    have : 0 ≤ v*(16*s0^4 + 4*s0^2*d^2 + d^4) := by positivity
    nlinarith [this]
  rw [k1, hQ]
  exact (mul_le_mul_of_nonneg_left k2 (by positivity)).trans k3

/-- `s μ·μ′ ≤ s/2 + H H′/2`, coordinates `μ₁ = T/2 + H`, `μ₂ = T/2`. -/
theorem weight_A {T H O T' H' O' s : ℝ} (hO : 0 ≤ O) (hT : 0 ≤ T) (hH : 0 ≤ H) (e : T+H+O = 1)
    (hO' : 0 ≤ O') (hT' : 0 ≤ T') (hH' : 0 ≤ H') (e' : T'+H'+O' = 1) (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    s*((T/2+H)*(T'/2+H') + (T/2)*(T'/2)) ≤ s/2 + H*H'/2 := by
  have a : (T/2+H)*(T'/2+H') + (T/2)*(T'/2) = (T+H)*(T'+H')/2 + H*H'/2 := by ring
  have b : (T+H)*(T'+H') ≤ 1 := by
    have : (T+H)*(T'+H') ≤ 1*1 := mul_le_mul (by linarith) (by linarith) (by linarith) (by norm_num)
    linarith
  have c : 0 ≤ H*H' := mul_nonneg hH hH'
  rw [a]; nlinarith [mul_nonneg h0 (sub_nonneg.2 b), mul_nonneg (sub_nonneg.2 h1) c]

theorem weight_D {T H O T' H' O' : ℝ} (hO : 0 ≤ O) (hT : 0 ≤ T) (hH : 0 ≤ H) (e : T+H+O = 1)
    (hO' : 0 ≤ O') (hT' : 0 ≤ T') (hH' : 0 ≤ H') (e' : T'+H'+O' = 1) :
    (T/2+H)*(T'/2+H') + (T/2)*(T'/2) ≤ 1 := by
  have b : (T+H)*(T'+H') ≤ 1*1 := mul_le_mul (by linarith) (by linarith) (by linarith) (by norm_num)
  have c : H*H' ≤ 1*1 := mul_le_mul (by linarith) (by linarith) hH' (by norm_num)
  nlinarith

/-- two upper bounds of the root. -/
theorem root_upper {a b r : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hr : r^2 = a*b) (h : a+b ≤ 1) :
    r ≤ 1/2 ∧ r ≤ (a/4+4*b)/2 := by
  constructor <;> apply sqle (by positivity)
  · nlinarith [sq_nonneg (a-b)]
  · nlinarith [sq_nonneg (a/4-4*b)]

/-- `(1-s) r r′ ≥ (T T′ - s)/4` when `r ≥ T/2`. -/
theorem weight_E2 {T T' r r' s : ℝ} (hT : 0 ≤ T) (hT1 : T ≤ 1) (hT' : 0 ≤ T') (hT1' : T' ≤ 1)
    (hr : T/2 ≤ r) (hr' : T'/2 ≤ r') (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    (T*T' - s)/4 ≤ (1-s)*(r*r') := by
  have a : T/2*(T'/2) ≤ r*r' := mul_le_mul hr hr' (by linarith) (by linarith)
  have b : T*T' ≤ 1*1 := mul_le_mul hT1 hT1' hT' (by norm_num)
  nlinarith [mul_le_mul_of_nonneg_left a (sub_nonneg.2 h1), mul_nonneg h0 (sub_nonneg.2 b)]

/-- one entry of a unit vector with sum zero. -/
theorem entry_bound {a b c d : ℝ} (h : a+b+c+d = 0) (h2 : a^2+b^2+c^2+d^2 = 1) : a^2 ≤ 3/4 := by
  have : a = -(b+c+d) := by linarith
  nlinarith [sq_nonneg (b-c), sq_nonneg (b-d), sq_nonneg (c-d), congrArg (·^2) this]

/-- size bound for `E`: `(N-2) Q ≤ N G`, with `G = d² + 2 s₀ m - 2 d = P (H + O)`. -/
theorem E_bound {s0 d m Q N : ℝ} (h0 : 1 ≤ s0) (hd : |d| ≤ m) (hm : m ≤ 2*s0) (hQ0 : 0 ≤ Q) (hN : 0 < N)
    (hQ : Q^2 = 2*s0^2*(d^2+m^2) + d^2*m^2/2) (hN2 : N^2 = 4*s0^2 + d^2 + m^2) :
    (N-2)*Q ≤ N*(d^2 + 2*s0*m - 2*d) := by
  have hs : 0 < s0 := by linarith
  have hm0 : 0 ≤ m := (abs_nonneg d).trans hd
  rcases hm0.eq_or_lt with h | hmp
  · have d0 : d = 0 := by rw [← h] at hd; exact abs_nonpos_iff.1 hd
    have q0 : Q = 0 := by
      have : Q^2 = 0 := by rw [hQ, d0, ← h]; ring
      exact pow_eq_zero_iff (two_ne_zero) |>.1 this
    rw [q0, d0, ← h]; simp
  have U := Q_upper h0 hmp hQ
  have dm : d^2 ≤ m^2 := sq_le_sq' (by linarith [neg_abs_le d]) ((le_abs_self d).trans hd)
  -- G - (upper bound of Q) ≥ d²·(2/3) - 2 d
  have g1 : d^2*(2/3) - 2*d ≤ d^2 + 2*s0*m - 2*d - Q := by
    have a : 0 ≤ s0*(m^2-d^2)/(2*m) := by
      apply div_nonneg (mul_nonneg hs.le (by linarith)) (by linarith)
    have b : d^2*m/(6*s0) ≤ d^2*(1/3) := by
      rw [div_le_iff₀ (by linarith)]; nlinarith [mul_nonneg (sq_nonneg d) (sub_nonneg.2 hm)]
    have e : 2*s0*m - s0*(3*m^2+d^2)/(2*m) = s0*(m^2-d^2)/(2*m) := by field_simp; ring
    linarith
  rcases le_total d 0 with hneg | hpos
  · have : 0 ≤ d^2 + 2*s0*m - 2*d - Q := by nlinarith [sq_nonneg d]
    nlinarith [mul_nonneg hN.le this]
  · have L := Q_lower h0 hpos ((le_abs_self d).trans hd) hQ0 hN.le hQ hN2
    have c : d*(3*d^2/(8*s0^2+4*d^2)) ≤ d^2*(3/10) := by
      rw [mul_div_assoc', div_le_iff₀ (by positivity)]
      have : 0 ≤ d^2*(8*s0^2+4*d^2-10*d) := by
        apply mul_nonneg (sq_nonneg d); nlinarith [sq_nonneg (d-5/4)]
      nlinarith [this]
    have key : N*(2*d - d^2*(3/5)) ≤ 2*Q := by
      have : N*(d*(3*d^2/(8*s0^2+4*d^2))) ≤ N*(d^2*(3/10)) := mul_le_mul_of_nonneg_left c hN.le
      have e0 : N*d*(1 - 3*d^2/(8*s0^2+4*d^2)) = N*d - N*(d*(3*d^2/(8*s0^2+4*d^2))) := by ring
      have e3 : N*(2*d - d^2*(3/5)) = 2*(N*d) - 2*(N*(d^2*(3/10))) := by ring
      rw [e0] at L; rw [e3]; linarith
    have g2 := mul_le_mul_of_nonneg_left g1 hN.le
    have p : 0 ≤ N*d^2/15 := by positivity
    have e1 : N*(d^2 + 2*s0*m - 2*d - Q) = N*(d^2 + 2*s0*m - 2*d) - N*Q := by ring
    have e2 : N*(d^2*(2/3) - 2*d) + N*(2*d - d^2*(3/5)) = N*d^2/15 := by ring
    have e4 : (N-2)*Q = N*Q - 2*Q := by ring
    rw [e4]; rw [e1] at g2; linarith

/-- lower bound of the root on the triangle. -/
theorem root_lower {T H r : ℝ} (hT : 0 ≤ T) (hH : 0 ≤ H) (hr0 : 0 ≤ r) (hr : r^2 = (T/2+H)*(T/2)) : T/2 ≤ r := by
  apply sqle hr0; rw [hr]; nlinarith [mul_nonneg hT hH]

/-- a floor at two values of the coupling holds between them, because the action is affine in it. -/
theorem between {A B c1 c2 u v x : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v) (h1 : c1 ≤ A) (h2 : c2 ≤ B)
    (hx : x = u*A + v*B) : u*c1 + v*c2 ≤ x := by
  rw [hx]; exact add_le_add (mul_le_mul_of_nonneg_left h1 hu) (mul_le_mul_of_nonneg_left h2 hv)

end FinsterWhole
#print axioms FinsterWhole.coord_O
#print axioms FinsterWhole.coord_H
#print axioms FinsterWhole.coord_H_nonneg
#print axioms FinsterWhole.E_size
#print axioms FinsterWhole.Q_upper
#print axioms FinsterWhole.Q_lower
#print axioms FinsterWhole.E_bound
#print axioms FinsterWhole.weight_A
#print axioms FinsterWhole.weight_D
#print axioms FinsterWhole.weight_E2
#print axioms FinsterWhole.root_upper
#print axioms FinsterWhole.root_lower
#print axioms FinsterWhole.entry_bound
#print axioms FinsterWhole.between
