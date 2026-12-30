import Mathlib
namespace FinsterCells
theorem sqle {a b : ℝ} (hb : 0 ≤ b) (h : a^2 ≤ b^2) : a ≤ b := by
  by_contra c
  have c' : b < a := lt_of_not_ge c
  have : b*b < a*a := mul_self_lt_mul_self hb c'
  rw [pow_two, pow_two] at h; linarith

/-- New line, `c = 2/5`. Sizes in two pairs: `a, b` the sums, `p, p'` the products, `p p' = top bot`. -/
theorem line_c {a b p p' top bot : ℝ} (hp : 0 < p) (h1 : 4*p ≤ a^2)
    (hpp : p * p' = top * bot) (hle : p ≤ top) (h9 : 3*bot ≤ p) :
    2/5*(a+b)^2 - (2/3*top + 2*bot) ≤ (a^2 - 2*p) + (b^2 - 2*p') := by
  have e : p*((top - p)*(2/3) + 2*bot - 2*p') = (top - p)*(2/3*p - 2*bot) := by linear_combination (-2)*hpp
  have k : 0 ≤ p*((top - p)*(2/3) + 2*bot - 2*p') := by
    rw [e]; exact mul_nonneg (by linarith) (by linarith)
  have k2 := nonneg_of_mul_nonneg_right k hp
  have i : (a^2 - 2*p) + (b^2 - 2*p') - (2/5*(a+b)^2 - (2/3*top + 2*bot))
      = 3/5*(b - 2/3*a)^2 + 1/3*(a^2 - 4*p) + ((top - p)*(2/3) + 2*bot - 2*p') := by ring
  have j := sq_nonneg (b - 2/3*a)
  linarith

/-- the larger product is at least `3 bot` when `9 bot ≤ top`. -/
theorem three_bot {p p' top bot : ℝ} (hb : 0 ≤ bot) (hp' : 0 ≤ p') (hle : p' ≤ p) (hpp : p * p' = top * bot)
    (h9 : 9*bot ≤ top) : 3*bot ≤ p := by
  have hp : 0 ≤ p := hp'.trans hle
  by_contra c
  have c' : p < 3*bot := lt_of_not_ge c
  have h1 : p*p' ≤ p*p := mul_le_mul_of_nonneg_left hle hp
  have h2 : p*p < (3*bot)*(3*bot) := mul_self_lt_mul_self hp c'
  have h3 : 9*bot*bot ≤ top*bot := mul_le_mul_of_nonneg_right h9 hb
  linarith

/-- lines 8 and 9 for `L = R - S²/8`. -/
theorem lines_8_9 {R S t q C : ℝ} (h : 2/5*S^2 - C ≤ R) (hq : q ≤ R) (ht : t^2 ≤ S^2) :
    11/40*t^2 - C ≤ R - S^2/8 ∧ 11/16*q - 5/16*C ≤ R - S^2/8 := by
  constructor <;> linarith

/-- mixing three lines with a small shift of the coefficient of `q`. -/
theorem mix {L q a s A1 A2 A3 v1 v2 v3 u1 u2 u3 : ℝ} (h1 : A1*q+v1 ≤ L) (h2 : A2*q+v2 ≤ L) (h3 : A3*q+v3 ≤ L)
    (p1 : 0 ≤ u1) (p2 : 0 ≤ u2) (p3 : 0 ≤ u3) (hs : u1+u2+u3 = 1) (ha : u1*A1+u2*A2+u3*A3 = a+s) (hq : |q| ≤ 4) :
    a*q + (u1*v1+u2*v2+u3*v3) - 4*|s| ≤ L := by
  have k1 := mul_le_mul_of_nonneg_left h1 p1
  have k2 := mul_le_mul_of_nonneg_left h2 p2
  have k3 := mul_le_mul_of_nonneg_left h3 p3
  have e : u1*L+u2*L+u3*L = L := by rw [← add_mul, ← add_mul, hs, one_mul]
  have f : u1*(A1*q+v1)+u2*(A2*q+v2)+u3*(A3*q+v3) = (a+s)*q + (u1*v1+u2*v2+u3*v3) := by rw [← ha]; ring
  have g : -(4*|s|) ≤ s*q := by
    have : |s * q| ≤ |s| * 4 := by rw [abs_mul]; exact mul_le_mul_of_nonneg_left hq (abs_nonneg s)
    linarith [neg_abs_le (s*q)]
  have : (a+s)*q = a*q + s*q := by ring
  linarith

/-- any tangent is above the root. -/
theorem root_tangent {a b r e : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (he : 0 < e) (hr : r^2 = a*b) : r ≤ (a/e + e*b)/2 := by
  apply sqle (by positivity)
  have q : a/e*(e*b) = a*b := by rw [← mul_assoc, div_mul_cancel₀ a he.ne']
  have : ((a/e + e*b)/2)^2 - a*b = ((a/e - e*b)/2)^2 := by rw [← q]; ring
  rw [hr]; linarith [sq_nonneg ((a/e - e*b)/2)]

/-- the root is concave: sums. With scaling this gives the bound by the values at the corners of a cell. -/
theorem root_concave {a b a' b' r r' R : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (ha' : 0 ≤ a') (hb' : 0 ≤ b')
    (hr : r^2 = a*b) (hr' : r'^2 = a'*b') (hR : 0 ≤ R) (hRR : R^2 = (a+a')*(b+b')) : r + r' ≤ R := by
  apply sqle hR
  have k : r*r' ≤ (a*b' + a'*b)/2 := by
    apply sqle (by positivity)
    have : (r*r')^2 = (a*b')*(a'*b) := by rw [mul_pow, hr, hr']; ring
    have i : ((a*b' + a'*b)/2)^2 - (a*b')*(a'*b) = ((a*b' - a'*b)/2)^2 := by ring
    rw [this]; linarith [sq_nonneg ((a*b' - a'*b)/2)]
  have i : (r+r')^2 = r^2 + r'^2 + 2*(r*r') := by ring
  have j : (a+a')*(b+b') = a*b + a'*b' + (a*b' + a'*b) := by ring
  rw [hRR, i, j, hr, hr']; linarith

/-- second size bound for `E`: `|E| N² ≤ P H + P O/2 + 2 (1+s₀) |d|`, where `P H = 2 s₀ m - 2 d`, `P O = d²`, `|E|² N⁴ = 4 s₀²(d²+m²) + d² m²`. -/
theorem E_bound2 {s0 d m e : ℝ} (h0 : 0 ≤ s0) (hm0 : 0 ≤ m) (hm : m ≤ 2*s0)
    (he : e^2 = 4*s0^2*(d^2+m^2) + d^2*m^2) : e ≤ (2*s0*m - 2*d) + d^2/2 + 2*(1+s0)*|d| := by
  have ad := abs_nonneg d
  have k : e ≤ 2*s0*m + d^2/2 + 2*s0*|d| := by
    apply sqle (by positivity)
    have q : |d|^2 = d^2 := sq_abs d
    have ex : (2*s0*m + d^2/2 + 2*s0*|d|)^2 - (4*s0^2*(d^2+m^2) + d^2*m^2)
        = d^4/4 + d^2*m*(2*s0 - m) + 8*s0^2*m*|d| + 2*s0*d^2*|d| := by
      have : (2*s0*m + d^2/2 + 2*s0*|d|)^2 = 4*s0^2*m^2 + d^4/4 + 4*s0^2*|d|^2 + 2*s0*m*d^2 + 8*s0^2*m*|d| + 2*s0*d^2*|d| := by ring
      rw [this, q]; ring
    have p1 : 0 ≤ d^2*m*(2*s0 - m) := mul_nonneg (by positivity) (by linarith)
    have p2 : 0 ≤ d^4/4 + 8*s0^2*m*|d| + 2*s0*d^2*|d| := by positivity
    rw [he]; linarith
  have i : 2*(1+s0)*|d| = 2*|d| + 2*s0*|d| := by ring
  have hd : -|d| ≤ d := neg_abs_le d
  have hd2 : d ≤ |d| := le_abs_self d
  rw [i]; linarith

/-- `r ≤ (ε + r²/ε)/2`. -/
theorem split_eps {r ep : ℝ} (hep : 0 < ep) : r ≤ (ep + r^2/ep)/2 := by
  have : (ep + r^2/ep)/2 - r = (r - ep)^2/(2*ep) := by field_simp; ring
  have h : 0 ≤ (r - ep)^2/(2*ep) := by positivity
  linarith

/-- the action does not decrease when `κ` grows. -/
theorem mono {R S k k' : ℝ} (h : k ≤ k') : R - (1/4-k)*S^2 ≤ R - (1/4-k')*S^2 := by
  have := mul_le_mul_of_nonneg_right (sub_le_sub_left h (1/4)) (sq_nonneg S)
  linarith

end FinsterCells
#print axioms FinsterCells.line_c
#print axioms FinsterCells.three_bot
#print axioms FinsterCells.lines_8_9
#print axioms FinsterCells.mix
#print axioms FinsterCells.sqle
#print axioms FinsterCells.root_tangent
#print axioms FinsterCells.root_concave
#print axioms FinsterCells.E_bound2
#print axioms FinsterCells.split_eps
#print axioms FinsterCells.mono
