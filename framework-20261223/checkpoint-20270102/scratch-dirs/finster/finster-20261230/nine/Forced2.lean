import Mathlib

/-! Forced spectra: the pair inequality K ≤ L reduced to same-sign spectra with a doubled value. -/
namespace FinsterForced
/-- the kernel as a polynomial in the invariants `e1 e2 e3` of the spectrum -/
def Ker (A B C D E F G : ℝ) (e1 e2 e3 : ℝ) : ℝ :=
  A*(e1^3 - 2*e1*e2 + e3) + B*(e1*e2 - e3) + C*e3 + D*(e1^2 - e2) + E*e2 + F*e1 + G

/-- Two pairs of eigenvalues with sums `α β` and products `p p'`; `a b` are the sums of the sizes, `S = a + b`, `t = α + β`.
Exact identity: `K` at any spectrum against `K` at the two poles (all signs plus, all signs minus). -/
theorem poles_identity (A B C D E F G α β a b p p' : ℝ) :
    ((a+b)+(α+β))/2 * Ker A B C D E F G (a+b) (a*b+p+p') (p*b+p'*a)
    + ((a+b)-(α+β))/2 * Ker A B C D E F G (-(a+b)) (a*b+p+p') (-(p*b+p'*a))
    - (a+b) * Ker A B C D E F G (α+β) (α*β+p+p') (p*β+p'*α)
    = (a+b)*((D+(α+β)*A)*((a^2-α^2)+(b^2-β^2)) + (D+E+(α+β)*B)*(a*b-α*β))
      - (A-B+C)*((a*β-b*α)*(p-p')) := by
  unfold Ker; ring

/-- the third term is small: `|a β - b α| ≤ a b - α β` when `|α| ≤ a`, `|β| ≤ b`. -/
theorem cross_le {α β a b : ℝ} (ha : |α| ≤ a) (hb : |β| ≤ b) : |a*β - b*α| ≤ a*b - α*β := by
  obtain ⟨h1, h2⟩ := abs_le.1 ha
  obtain ⟨h3, h4⟩ := abs_le.1 hb
  rw [abs_le]
  constructor
  · have := mul_nonneg (by linarith : 0 ≤ a - α) (by linarith : 0 ≤ b + β)
    nlinarith
  · have := mul_nonneg (by linarith : 0 ≤ a + α) (by linarith : 0 ≤ b - β)
    nlinarith

/-- Sharpened sign lemma, for `t = α + β ≥ 0`. `L` depends on the sizes only. `P` and `N` are the values of `K` at the two poles.
If `L - N ≥ 0` and `L - P + 2 S (S - t) min(0, D + t A) ≥ 0` and the second condition holds, then `K ≤ L`. -/
theorem signs {A D c2 g S t X Y Z L P N K m0 h : ℝ} (hS : 0 < S) (ht : 0 ≤ t) (htS : t ≤ S)
    (hX : 0 ≤ X) (hY : 0 ≤ Y) (hXY : X + 2*Y = S^2 - t^2) (hm0 : m0 ≤ 0) (hm : m0 ≤ D + t*A)
    (hZ : |Z| ≤ Y*h) (hc : |g| *h ≤ c2)
    (id : (S+t)/2*P + (S-t)/2*N - S*K = S*((D+t*A)*X + c2*Y) - S*(g*Z))
    (hP : 0 ≤ L - P + 2*S*(S-t)*m0) (hN : 0 ≤ L - N) : K ≤ L := by
  have z1 : g*Z ≤ c2*Y := by
    have k1 : g*Z ≤ |g| *|Z| := by rw [← abs_mul]; exact le_abs_self _
    have k2 : |g| *|Z| ≤ |g| *(Y*h) := mul_le_mul_of_nonneg_left hZ (abs_nonneg g)
    have k3 : |g| *(Y*h) = |g| *h*Y := by ring
    have k4 : |g| *h*Y ≤ c2*Y := mul_le_mul_of_nonneg_right hc hY
    linarith
  have x1 : m0*(S^2-t^2) ≤ (D+t*A)*X := by
    have k1 : m0*X ≤ (D+t*A)*X := mul_le_mul_of_nonneg_right hm hX
    have k2 : m0*(X+2*Y) ≤ m0*X := by
      have := mul_nonneg (neg_nonneg.2 hm0) (by linarith : 0 ≤ 2*Y)
      nlinarith
    rw [← hXY]; linarith
  have w1 : 0 ≤ (S+t)/2*(L - P + 2*S*(S-t)*m0) := mul_nonneg (by linarith) hP
  have w2 : 0 ≤ (S-t)/2*(L - N) := mul_nonneg (by linarith) hN
  have e1 : (S+t)/2*(L - P + 2*S*(S-t)*m0) + (S-t)/2*(L-N)
      = S*L - ((S+t)/2*P + (S-t)/2*N) + S*(m0*(S^2-t^2)) := by ring
  have e2 : S*(m0*(S^2-t^2)) ≤ S*((D+t*A)*X) := mul_le_mul_of_nonneg_left x1 hS.le
  have e3 : S*(g*Z) ≤ S*(c2*Y) := mul_le_mul_of_nonneg_left z1 hS.le
  have e4 : S*((D+t*A)*X + c2*Y) = S*((D+t*A)*X) + S*(c2*Y) := by ring
  have : S*K ≤ S*L := by rw [e4] at id; linarith
  exact le_of_mul_le_mul_left this hS

/-- the factor `(p-p')/S` is at most `ρ/2`, where `4p ≤ a²`, `4p' ≤ b²`, `p ≤ ρ²`. -/
theorem size_bound {a b p p' ρ : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hp' : 0 ≤ p') (hρ : 0 ≤ ρ) (h1 : 4*p ≤ a^2) (h3 : p ≤ ρ^2) :
    p - p' ≤ (a+b)*(ρ/2) := by
  have k : p ≤ a*(ρ/2) := by
    by_contra c
    have c' : a*(ρ/2) < p := lt_of_not_ge c
    have hp : 0 < p := lt_of_le_of_lt (by positivity) c'
    have e1 : (a*(ρ/2))*(a*(ρ/2)) < p*p := mul_self_lt_mul_self (by positivity) c'
    have e2 : p*p ≤ (a^2/4)*ρ^2 := mul_le_mul (by linarith) h3 hp.le (by positivity)
    have e3 : (a*(ρ/2))*(a*(ρ/2)) = (a^2/4)*ρ^2 := by ring
    linarith
  have : 0 ≤ b*(ρ/2) := by positivity
  have e : (a+b)*(ρ/2) = a*(ρ/2) + b*(ρ/2) := by ring
  rw [e]; linarith

/-- Forced spectra. Same-sign spectrum in two pairs: sums `α β`, products `p p'`, `p ≤ T`, `p p' = T T'`, `r = √p`, `α ≥ 2 r`.
What `K` rewards is `Ψ = P2 e2 + P3 e3`. Its maximum is on the family with one doubled value `(r, r, ·, ·)`, or at `p = T`. -/
theorem forced {α β p p' r S T T' P2 P3 : ℝ} (hS : α + β = S) (hr0 : 0 ≤ r) (hr : r^2 = p) (hα : 2*r ≤ α)
    (hp' : 0 ≤ p') (hle : p' ≤ p) (hpT : p ≤ T) (hT : 0 < T) (hTT : p*p' = T*T') (h2 : 0 < P2) (h3 : 0 ≤ P2 + P3*(S/2)) :
    P2*(α*β+p+p') + P3*(p*β+p'*α) ≤ P2*(2*r*(S-2*r)+p+p') + P3*(p*(S-2*r)+p'*(2*r))
    ∨ P2*(α*β+p+p') + P3*(p*β+p'*α) ≤ P2*(S^2/4+T+T') + P3*((T+T')*(S/2)) + P3^2*(T-T')^2/(4*P2) := by
  have hβ : β = S - α := by linarith
  subst hβ
  have hp : 0 ≤ p := hp'.trans hle
  obtain ⟨d, hdP⟩ : ∃ d : ℝ, 2*P2*d = P3*(p-p') := ⟨P3*(p-p')/(2*P2), by field_simp⟩
  by_cases c : S/2 - d ≤ 2*r
  · left
    have e : (P2*(2*r*(S-2*r)+p+p') + P3*(p*(S-2*r)+p'*(2*r))) - (P2*(α*(S-α)+p+p') + P3*(p*(S-α)+p'*α))
        = P2*((α - 2*r)*((α - (S/2-d)) + (2*r - (S/2-d)))) := by linear_combination (-(α - 2*r))*hdP
    have : 0 ≤ P2*((α - 2*r)*((α - (S/2-d)) + (2*r - (S/2-d)))) :=
      mul_nonneg h2.le (mul_nonneg (by linarith) (by linarith))
    linarith
  · right
    have e : (P2*(S^2/4+p+p') + P3*((p+p')*(S/2)) + P2*d^2) - (P2*(α*(S-α)+p+p') + P3*(p*(S-α)+p'*α))
        = P2*(α - (S/2-d))^2 := by linear_combination (-(α - S/2))*hdP
    have s0 : 0 ≤ P2*(α - (S/2-d))^2 := by positivity
    have hT' : 0 ≤ T' := by
      by_contra n
      have n' : T' < 0 := lt_of_not_ge n
      have : T*T' < 0 := mul_neg_of_pos_of_neg hT n'
      have : 0 ≤ p*p' := mul_nonneg hp hp'
      linarith
    have a1 : p + p' ≤ T + T' := by
      have : T*((T+T')-(p+p')) = (T-p)*(T-p') := by linear_combination (-1)*hTT
      have : 0 ≤ T*((T+T')-(p+p')) := by rw [this]; exact mul_nonneg (by linarith) (by linarith)
      have := nonneg_of_mul_nonneg_right this hT
      linarith
    have a2 : p - p' ≤ T - T' := by
      have : T*((T-T')-(p-p')) = (T-p)*(T+p') := by linear_combination hTT
      have : 0 ≤ T*((T-T')-(p-p')) := by rw [this]; exact mul_nonneg (by linarith) (by linarith)
      have := nonneg_of_mul_nonneg_right this hT
      linarith
    have b1 : (P2 + P3*(S/2))*(p+p') ≤ (P2 + P3*(S/2))*(T+T') := mul_le_mul_of_nonneg_left a1 h3
    have b2 : P2*d^2 ≤ P3^2*(T-T')^2/(4*P2) := by
      rw [le_div_iff₀ (by linarith)]
      have q : P2*d^2*(4*P2) = P3^2*(p-p')^2 := by
        have : (2*P2*d)^2 = (P3*(p-p'))^2 := by rw [hdP]
        linear_combination this
      rw [q]
      have : (p-p')^2 ≤ (T-T')^2 := pow_le_pow_left₀ (by linarith) a2 2
      exact mul_le_mul_of_nonneg_left this (sq_nonneg P3)
    have f1 : (P2 + P3*(S/2))*(p+p') = P2*(p+p') + P3*((p+p')*(S/2)) := by ring
    have f2 : (P2 + P3*(S/2))*(T+T') = P2*(T+T') + P3*((T+T')*(S/2)) := by ring
    rw [f1, f2] at b1
    have g1 : P2*(S^2/4+p+p') = P2*(S^2/4) + P2*(p+p') := by ring
    have g2 : P2*(S^2/4+T+T') = P2*(S^2/4) + P2*(T+T') := by ring
    rw [g1] at e; rw [g2]; linarith

/-- Bounds that hold for all sizes. -/
theorem all_equal {α β p p' : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β) (h1 : 4*p ≤ α^2) (h2 : 4*p' ≤ β^2) :
    α*β+p+p' ≤ 3/8*(α+β)^2 ∧ p*β+p'*α ≤ (α+β)^3/16 := by
  constructor
  · have : 3/8*(α+β)^2 = α*β + α^2/4 + β^2/4 + (α-β)^2/8 := by ring
    have := sq_nonneg (α-β)
    linarith
  · have k1 : p*β ≤ α^2/4*β := mul_le_mul_of_nonneg_right (by linarith) hβ
    have k2 : p'*α ≤ β^2/4*α := mul_le_mul_of_nonneg_right (by linarith) hα
    have : (α+β)^3/16 = α^2/4*β + β^2/4*α + (α+β)*(α-β)^2/16 := by ring
    have : 0 ≤ (α+β)*(α-β)^2/16 := by positivity
    linarith

/-- On the doubled family `(r, r, ·, ·)` the invariants grow with `r` up to the triple point: if `Z ≤ r⁴` and `3ρ⁴ + Z ≤ S ρ³`
then the value at `ρ ≥ r` is not smaller. Here `z = Z/r²`, `w = Z/ρ²`. -/
theorem e2_grows {r ρ S Z : ℝ} (hr : 0 < r) (hle : r ≤ ρ) (hZ : 0 ≤ Z) (hZr : Z ≤ r^4) (hS : 3*ρ + Z/ρ^3 ≤ S) :
    2*r*S - 3*r^2 + Z/r^2 ≤ 2*ρ*S - 3*ρ^2 + Z/ρ^2 := by
  have hρ : 0 < ρ := lt_of_lt_of_le hr hle
  have e : (2*ρ*S - 3*ρ^2 + Z/ρ^2) - (2*r*S - 3*r^2 + Z/r^2)
      = 2*(ρ-r)*(S - (3*ρ + Z/ρ^3)) + (ρ-r)^2*(3*r^2*ρ^3 - Z*(ρ+2*r))/(r^2*ρ^3) := by
    field_simp; ring
  have k : Z*(ρ+2*r) ≤ 3*r^2*ρ^3 := by
    have a1 : Z*(ρ+2*r) ≤ r^4*(3*ρ) := mul_le_mul hZr (by linarith) (by positivity) (by positivity)
    have a2 : r^2 ≤ ρ^2 := pow_le_pow_left₀ hr.le hle 2
    have a3 : r^4*(3*ρ) = 3*r^2*ρ*r^2 := by ring
    have a4 : 3*r^2*ρ*r^2 ≤ 3*r^2*ρ*ρ^2 := mul_le_mul_of_nonneg_left a2 (by positivity)
    have a5 : 3*r^2*ρ*ρ^2 = 3*r^2*ρ^3 := by ring
    linarith
  have h1 : 0 ≤ 2*(ρ-r)*(S - (3*ρ + Z/ρ^3)) := mul_nonneg (by linarith) (by linarith)
  have h2 : 0 ≤ (ρ-r)^2*(3*r^2*ρ^3 - Z*(ρ+2*r))/(r^2*ρ^3) :=
    div_nonneg (mul_nonneg (sq_nonneg _) (by linarith)) (by positivity)
  linarith

/-- exact formula for the size of `E`: `|E|² = (P H + w b)² + b² (1 - b²)`, `b² = P O`, written with `s₀ d m`, `N² = 4 s₀² + d² + m²`. -/
theorem E_exact {s0 d m N : ℝ} (hN : 0 < N) (hN2 : N^2 = 4*s0^2 + d^2 + m^2) :
    (4*s0^2*(d^2+m^2) + d^2*m^2)/N^4 = (2*s0*m/N^2)^2 + d^2/N^2*(1 - d^2/N^2) := by
  have h4 : N^4 = (4*s0^2 + d^2 + m^2)*N^2 := by rw [← hN2]; ring
  have hn : N ≠ 0 := hN.ne'
  field_simp
  have : (4*s0^2*(d^2+m^2) + d^2*m^2) = (2*s0*m)^2 + d^2*(N^2 - d^2) := by rw [hN2]; ring
  rw [this]; ring

/-- the correction term is largest at its vertex: `(S-τ)(cτ-D) ≤ (cS-D)²/(4c)`. -/
theorem corr_le {S τ c D : ℝ} (hc : 0 < c) : (S-τ)*(c*τ-D) ≤ (c*S-D)^2/(4*c) := by
  rw [le_div_iff₀ (by linarith)]
  have : (c*S-D)^2 - (S-τ)*(c*τ-D)*(4*c) = (c*S + D - 2*c*τ)^2 := by ring
  linarith [sq_nonneg (c*S + D - 2*c*τ)]

/-- Signature rule. `R₊`, `R₋` = root spaces of `xy` for its positive and negative eigenvalues, both of dimension 2. `(p,q)`, `(p',q')` = signature of the
`y`-form on them. The `y`-form has signature (2,2) in total, and so has the form of `yxy`, which keeps the signs on `R₊` and swaps them on `R₋`. Then both are (1,1). -/
theorem signature_rule {p q p' q' : ℕ} (h1 : p + q = 2) (h2 : p' + q' = 2) (h3 : p + p' = 2) (h4 : p + q' = 2) :
    p = 1 ∧ q = 1 ∧ p' = 1 ∧ q' = 1 := by omega

/-- If the product `P` of one same-sign pair satisfies `bot ≤ P` and the products multiply to `top * bot`, the other product is at most `top`. -/
theorem partner_le {P Q top bot : ℝ} (hb : 0 < bot) (hP : bot ≤ P) (hQ : 0 ≤ Q) (h : P*Q = top*bot) : Q ≤ top := by
  have h1 : bot*Q ≤ P*Q := mul_le_mul_of_nonneg_right hP hQ
  have h2 : bot*(top - Q) = top*bot - bot*Q := by ring
  have h3 : 0 ≤ bot*(top - Q) := by rw [h2]; linarith
  linarith [nonneg_of_mul_nonneg_right h3 hb]

/-- First variation. If `yP = Py`-type criticality holds, i.e. `y P = P y`, and `P` commutes with `x y` with `y` invertible, then `P` commutes with `x`:
so the two halves of the space split both points. -/
theorem split {R : Type*} [Ring R] {x y yi P : R} (hy : y*yi = 1) (h1 : y*P = P*y) (h2 : (x*y)*P = P*(x*y)) : x*P = P*x := by
  have a : x*P*y = P*x*y := by
    calc x*P*y = x*(P*y) := by rw [mul_assoc]
      _ = x*(y*P) := by rw [h1]
      _ = (x*y)*P := by rw [mul_assoc]
      _ = P*(x*y) := h2
      _ = P*x*y := by rw [mul_assoc]
  calc x*P = x*P*(y*yi) := by rw [hy, mul_one]
    _ = (x*P*y)*yi := by rw [mul_assoc (x*P)]
    _ = (P*x*y)*yi := by rw [a]
    _ = P*x*(y*yi) := by rw [mul_assoc (P*x)]
    _ = P*x := by rw [hy, mul_one]

/-- The two forced families join: where `S/2 - d = 2ρ` the bound of the second family is the value of the first at `r = ρ`. -/
theorem join {S ρ T T' P2 P3 : ℝ} (h2 : 0 < P2) (hj : 2*P2*(S/2 - 2*ρ) = P3*(T-T')) :
    P2*(S^2/4+T+T') + P3*((T+T')*(S/2)) + P3^2*(T-T')^2/(4*P2) = P2*(2*ρ*(S-2*ρ)+T+T') + P3*(T*(S-2*ρ)+T'*(2*ρ)) := by
  have e : P3^2*(T-T')^2/(4*P2) = P2*(S/2-2*ρ)^2 := by
    rw [div_eq_iff (by positivity : (4*P2) ≠ 0)]
    have : (P3*(T-T'))^2 = (2*P2*(S/2-2*ρ))^2 := by rw [hj]
    linear_combination this
  rw [e]; linear_combination (S/2 - 2*ρ)*hj

/-- Collision found by obelisk-lang: same trace, same trace of squares, different action. Eigenvalues (-5,-1,0) and (-4,-3,1). -/
theorem collision : ((-5:ℝ)+(-1)+0 = (-4)+(-3)+1) ∧ ((-5:ℝ)^2+(-1)^2+0^2 = (-4)^2+(-3)^2+1^2)
    ∧ ((26:ℝ) - (5+1+0)^2/8 ≠ 26 - (4+3+1)^2/8) := by norm_num

end FinsterForced
#print axioms FinsterForced.poles_identity
#print axioms FinsterForced.cross_le
#print axioms FinsterForced.signs
#print axioms FinsterForced.size_bound
#print axioms FinsterForced.forced
#print axioms FinsterForced.all_equal
#print axioms FinsterForced.e2_grows
#print axioms FinsterForced.E_exact
#print axioms FinsterForced.corr_le
#print axioms FinsterForced.collision
#print axioms FinsterForced.signature_rule
#print axioms FinsterForced.partner_le
#print axioms FinsterForced.split
#print axioms FinsterForced.join
