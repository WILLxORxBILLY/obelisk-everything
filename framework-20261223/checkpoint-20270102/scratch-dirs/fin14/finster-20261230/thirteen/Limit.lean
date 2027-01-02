import Mathlib
/-! The sign-aware limit on the third invariant, and how it relaxes the check at one pole.
A spectrum: two pairs with products `p, p' ≥ 0`; `a, b` = sums of the sizes in each pair, `α, β` = the actual sums (`|α| ≤ a`, `|β| ≤ b`).
`S = a+b`, `t = α+β`; third invariant of the sizes `p b + p' a`, of the spectrum `p β + p' α`. -/
namespace FinsterLimit

/-- A mixed spectrum whose third invariant is not too negative stays away from the pole `t = -S`. -/
theorem away {a b α β p p' q : ℝ} (ha : -a ≤ α) (hb : -b ≤ β) (hp : p ≤ q) (hp' : p' ≤ q) :
    (p*b+p'*a) + (p*β+p'*α) ≤ q*((a+b)+(α+β)) := by
  nlinarith [mul_nonneg (sub_nonneg.2 hp) (by linarith : 0 ≤ b+β), mul_nonneg (sub_nonneg.2 hp') (by linarith : 0 ≤ a+α)]

/-- One pole may fail by `μ (e₃ - c)`, as long as `μ q ≤ 2 S m` : the remainder of the sign identity covers it.
`P, N` = value of `K` at the two poles with the same sizes, `mX + ...` as in `signs`; `m ≤ D + tA`, `2m ≤ (D+E+tB) - |g|h`. -/
theorem one_pole {S t L K P N X Y Z D' c2 g h m μ q c er el : ℝ} (hS : 0 < S) (h1 : -S ≤ t) (h2 : t ≤ S) (hX : 0 ≤ X) (hY : 0 ≤ Y) (hXY : X + 2*Y = S^2 - t^2)
    (hm : m ≤ D') (hm2 : 2*m ≤ c2 - |g| *h) (hZ : |Z| ≤ Y*h) (hμ : 0 ≤ μ) (hq : μ*q ≤ 2*S*m)
    (id : (S+t)/2*P + (S-t)/2*N - S*K = S*(D'*X + c2*Y) - S*(g*Z))
    (far : er + el ≤ q*(S+t)) (lim : -c ≤ el) (hP : P ≤ L) (hN : N ≤ L + μ*(er - c)) : K ≤ L := by
  have z1 : g*Z ≤ |g| *h*Y := by
    have k1 : g*Z ≤ |g| *|Z| := by rw [← abs_mul]; exact le_abs_self _
    have k2 := mul_le_mul_of_nonneg_left hZ (abs_nonneg g)
    nlinarith
  have r : m*(S^2-t^2) ≤ D'*X + c2*Y - g*Z := by
    rw [← hXY]; nlinarith [mul_le_mul_of_nonneg_right hm hX, mul_le_mul_of_nonneg_right hm2 hY]
  have e : μ*(er-c) ≤ 2*S*m*(S+t) := by
    have a1 : er - c ≤ q*(S+t) := by linarith
    have a2 := mul_le_mul_of_nonneg_left a1 hμ
    have a3 := mul_le_mul_of_nonneg_right hq (by linarith : 0 ≤ S+t)
    nlinarith
  have n1 := mul_le_mul_of_nonneg_left hN (by linarith : 0 ≤ (S-t)/2)
  have p1 := mul_le_mul_of_nonneg_left hP (by linarith : 0 ≤ (S+t)/2)
  have n2 := mul_le_mul_of_nonneg_left e (by linarith : 0 ≤ (S-t)/2)
  have r2 := mul_le_mul_of_nonneg_left r hS.le
  have f : S*K ≤ S*L := by nlinarith
  exact le_of_mul_le_mul_left f hS

/-- The same for the other pole. -/
theorem away' {a b α β p p' q : ℝ} (ha : α ≤ a) (hb : β ≤ b) (hp : p ≤ q) (hp' : p' ≤ q) :
    (p*b+p'*a) - (p*β+p'*α) ≤ q*((a+b)-(α+β)) := by
  nlinarith [mul_nonneg (sub_nonneg.2 hp) (by linarith : 0 ≤ b-β), mul_nonneg (sub_nonneg.2 hp') (by linarith : 0 ≤ a-α)]

/-- the arithmetic of the rule, with `u = S+t`, `v = S-t`, `u+v = 2S` -/
theorem rule_core {S u v L P N μ ν q m α0 β0 a b : ℝ} (hS : 0 < S) (u0 : 0 ≤ u) (v0 : 0 ≤ v) (uv : u+v = 2*S) (hα : 0 ≤ α0) (hβ : 0 ≤ β0)
    (ha : a ≤ q*v) (hb : b ≤ q*u) (hμ : 0 ≤ μ) (hν : 0 ≤ ν) (hP : P + α0 ≤ L + μ*a) (hN : N + β0 ≤ L + ν*b)
    (hq : 2*S*(q*(μ+ν)) ≤ 2*S*(2*S*m) + (α0+β0)) : u*P + v*N ≤ 2*S*L + 2*S*m*(u*v) := by
  have e1 : u*P ≤ u*L + u*(μ*(q*v)) - u*α0 := by
    have := mul_le_mul_of_nonneg_left (show P ≤ L + μ*(q*v) - α0 by linarith [mul_le_mul_of_nonneg_left ha hμ]) u0
    linarith [this, show u*(L + μ*(q*v) - α0) = u*L + u*(μ*(q*v)) - u*α0 by ring]
  have e2 : v*N ≤ v*L + v*(ν*(q*u)) - v*β0 := by
    have := mul_le_mul_of_nonneg_left (show N ≤ L + ν*(q*u) - β0 by linarith [mul_le_mul_of_nonneg_left hb hν]) v0
    linarith [this, show v*(L + ν*(q*u) - β0) = v*L + v*(ν*(q*u)) - v*β0 by ring]
  have k := mul_le_mul_of_nonneg_left hq (mul_nonneg u0 v0)
  have a1 : u*v*α0 ≤ 2*S*(u*α0) := by
    have h : 0 ≤ (u*α0)*u := mul_nonneg (mul_nonneg u0 hα) u0
    have : 2*S*(u*α0) - u*v*α0 = (u*α0)*u := by rw [← uv]; ring
    linarith
  have a2 : u*v*β0 ≤ 2*S*(v*β0) := by
    have h : 0 ≤ (v*β0)*v := mul_nonneg (mul_nonneg v0 hβ) v0
    have : 2*S*(v*β0) - u*v*β0 = (v*β0)*v := by rw [← uv]; ring
    linarith
  have g : 2*S*(u*(μ*(q*v)) + v*(ν*(q*u))) ≤ 2*S*(2*S*m*(u*v)) + 2*S*(u*α0) + 2*S*(v*β0) := by
    have : u*v*(2*S*(q*(μ+ν))) = 2*S*(u*(μ*(q*v)) + v*(ν*(q*u))) := by ring
    have h2 : u*v*(2*S*(2*S*m) + (α0+β0)) = 2*S*(2*S*m*(u*v)) + u*v*α0 + u*v*β0 := by ring
    linarith
  have g' : u*(μ*(q*v)) + v*(ν*(q*u)) ≤ 2*S*m*(u*v) + u*α0 + v*β0 := by
    refine le_of_mul_le_mul_left ?_ (by linarith : 0 < 2*S)
    linarith [show 2*S*(2*S*m*(u*v) + u*α0 + v*β0) = 2*S*(2*S*m*(u*v)) + 2*S*(u*α0) + 2*S*(v*β0) by ring]
  have l : u*L + v*L = 2*S*L := by rw [← uv]; ring
  linarith

/-- The rule of the checker.  `α₀, β₀ ≥ 0` : what is left at the two poles after the multipliers `μ, ν ≥ 0` on the two limits.
Both poles may fail, if `q (μ+ν) ≤ 2 S m + (α₀+β₀)/(2S)`. -/
theorem two_poles {S t L K P N X Y Z D' c2 g h m μ ν q cp cm er el α0 β0 : ℝ} (hS : 0 < S) (h1 : -S ≤ t) (h2 : t ≤ S) (hX : 0 ≤ X) (hY : 0 ≤ Y) (hXY : X + 2*Y = S^2 - t^2)
    (hm : m ≤ D') (hm2 : 2*m ≤ c2 - |g| *h) (hZ : |Z| ≤ Y*h) (hμ : 0 ≤ μ) (hν : 0 ≤ ν) (hα : 0 ≤ α0) (hβ : 0 ≤ β0)
    (id : (S+t)/2*P + (S-t)/2*N - S*K = S*(D'*X + c2*Y) - S*(g*Z))
    (farm : er + el ≤ q*(S+t)) (farp : er - el ≤ q*(S-t)) (limm : -cm ≤ el) (limp : el ≤ cp)
    (hP : P + α0 ≤ L + μ*(er - cp)) (hN : N + β0 ≤ L + ν*(er - cm)) (hq : 2*S*(q*(μ+ν)) ≤ 2*S*(2*S*m) + (α0+β0)) : K ≤ L := by
  have z1 : g*Z ≤ |g| *h*Y := by
    have k1 : g*Z ≤ |g| *|Z| := by rw [← abs_mul]; exact le_abs_self _
    have k2 := mul_le_mul_of_nonneg_left hZ (abs_nonneg g)
    nlinarith
  have r : m*(S^2-t^2) ≤ D'*X + c2*Y - g*Z := by
    rw [← hXY]; nlinarith [mul_le_mul_of_nonneg_right hm hX, mul_le_mul_of_nonneg_right hm2 hY]
  have c := rule_core hS (by linarith : 0 ≤ S+t) (by linarith : 0 ≤ S-t) (by ring) hα hβ (by linarith : er - cp ≤ q*(S-t)) (by linarith : er - cm ≤ q*(S+t)) hμ hν hP hN hq
  have r2 := mul_le_mul_of_nonneg_left r (by linarith : 0 ≤ 2*S)
  have e : 2*S*m*((S+t)*(S-t)) = 2*S*(m*(S^2-t^2)) := by ring
  have i2 : 2*(S*K) = (S+t)*P + (S-t)*N - 2*S*(D'*X + c2*Y - g*Z) := by linarith [show 2*S*(D'*X + c2*Y - g*Z) = 2*(S*(D'*X + c2*Y) - S*(g*Z)) by ring]
  have f : S*K ≤ S*L := by linarith
  exact le_of_mul_le_mul_left f hS

/-- The limit `c` in the coordinates of the checker: `a₂ - b₂ = e`, `a₂ + b₂ = r` for one point and `f, r'` for the other. -/
theorem limit_minus (e r f r' : ℝ) : ((r-e)/2)*((r'+f)/2) + ((r+e)/2)*((r'-f)/2) = (r*r' - e*f)/2 := by ring
theorem limit_plus (e r f r' : ℝ) : ((r-e)/2)*((r'-f)/2) + ((r+e)/2)*((r'+f)/2) = (r*r' + e*f)/2 := by ring
/-- a polynomial upper bound for `r r'` -/
theorem mean_bound {r r' l : ℝ} (hl : 0 < l) : r*r' ≤ (l*r^2 + r'^2/l)/2 := by
  have : 0 ≤ (l*r - r')^2/l := by positivity
  have e : (l*r - r')^2/l = l*r^2 + r'^2/l - 2*(r*r') := by field_simp; ring
  linarith
end FinsterLimit
#print axioms FinsterLimit.away
#print axioms FinsterLimit.one_pole
#print axioms FinsterLimit.mean_bound
#print axioms FinsterLimit.rule_core
#print axioms FinsterLimit.two_poles
#print axioms FinsterLimit.away'
