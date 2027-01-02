import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Separation on rational ports by harmonic conjugation

Normalize the first pair to 0 and ∞. The formulas below are affine evaluations
of H(∞,a,x) and H(a,b,x). Only evaluations with a finite answer enter the test.
The sign comparison in the conclusions refers to the usual order on ℚ.
-/
namespace Forcing.Rational

def arm (a x : ℚ) := 2 * a - x
def harmonic (a b x : ℚ) := ((a + b) * x - 2 * a * b) / (2 * x - a - b)

def normal (p c : ℚ) := harmonic p (arm 0 p) c

theorem valid_normal {p c : ℚ} (hp : p ≠ 0) (hc : c ≠ 0) :
    p ≠ arm 0 p ∧ 2 * c - p - arm 0 p ≠ 0 := by
  unfold arm
  constructor
  · intro h
    apply hp
    linarith
  · intro h
    apply hc
    linarith

theorem normal_eq {c : ℚ} (hc : c ≠ 0) (p : ℚ) : normal p c = p ^ 2 / c := by
  unfold normal harmonic arm
  rw [show 2 * (0 : ℚ) - p = -p by ring,
    show 2 * c - p - -p = 2 * c by ring]
  field_simp
  ring

/-- Skip a missing summand. Every actual normal uses two distinct poles. -/
def step (c p x : ℚ) : ℚ :=
  if p = 0 then x else arm (normal p c) (arm 0 x)

def response (c p q r s : ℚ) :=
  step c s (step c r (step c q (step c p 0)))

def Reach (c d : ℚ) : Prop := ∃ p q r s, response c p q r s = d

theorem step_product {c : ℚ} (hc : c ≠ 0) (p x : ℚ) :
    c * step c p x = c * x + 2 * p ^ 2 := by
  by_cases hp : p = 0
  · simp [step,hp]
  · rw [step,ite_eq_right hp,normal_eq hc]
    unfold arm
    field_simp
    ring

theorem response_product {c : ℚ} (hc : c ≠ 0) (p q r s : ℚ) :
    c * response c p q r s = 2 * (p ^ 2 + q ^ 2 + r ^ 2 + s ^ 2) := by
  simp only [response,step_product hc]
  ring

/-- Apply Lagrange to the product of the numerator and denominator. -/
theorem four_squares {x : ℚ} (hx : 0 ≤ x) :
    ∃ a b c d : ℚ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = x := by
  have hn : 0 ≤ x.num := Rat.num_nonneg.mpr hx
  have hd : (x.den : ℚ) ≠ 0 := by exact_mod_cast x.den_ne_zero
  obtain ⟨a,b,c,d,h⟩ := Nat.sum_four_squares (x.num.toNat * x.den)
  have h' : (a : ℚ)^2 + (b : ℚ)^2 + (c : ℚ)^2 + (d : ℚ)^2 =
      (x.num.toNat : ℚ) * x.den := by exact_mod_cast h
  rw [← Int.cast_natCast (R := ℚ) x.num.toNat, Int.toNat_of_nonneg hn] at h'
  refine ⟨a / (x.den : ℚ),b / (x.den : ℚ),c / (x.den : ℚ),d / (x.den : ℚ),?_⟩
  simp only [div_pow,← add_div,h']
  calc
    _ = (x.num : ℚ) / x.den := by field_simp
    _ = x := x.num_div_den

theorem reach_iff {c d : ℚ} (hc : c ≠ 0) :
    Reach c d ↔ 0 ≤ c * d := by
  constructor
  · rintro ⟨p,q,r,s,rfl⟩
    rw [response_product hc]
    positivity
  · intro h
    obtain ⟨p,q,r,s,e⟩ := four_squares (show 0 ≤ c * d / 2 by positivity)
    refine ⟨p,q,r,s,mul_left_cancel₀ hc ?_⟩
    rw [response_product hc,e]
    ring

theorem same_side {c d : ℚ} (hc : c ≠ 0) (hd : d ≠ 0) :
    Reach c d ↔ 0 < c * d := by
  rw [reach_iff hc]
  exact ⟨fun h => lt_of_le_of_ne h (Ne.symm (mul_ne_zero hc hd)), le_of_lt⟩

theorem separation {c d : ℚ} (hc : c ≠ 0) (hd : d ≠ 0) :
    Reach c (arm 0 d) ↔ c * d < 0 := by
  rw [show arm 0 d = -d by simp [arm], same_side hc (neg_ne_zero.mpr hd), mul_neg]
  exact neg_pos

/-- The single common perpendicular exists exactly for a square product. -/
theorem single_iff {c d : ℚ} (hc : c ≠ 0) (hd : d ≠ 0) :
    (∃ p, p ≠ 0 ∧ normal p c = d) ↔ IsSquare (c * d) := by
  rw [isSquare_iff_exists_sq]
  constructor
  · rintro ⟨p,_,e⟩
    rw [normal_eq hc, div_eq_iff hc] at e
    exact ⟨p, (mul_comm c d).trans e.symm⟩
  · rintro ⟨p,e⟩
    have hp : p ≠ 0 := by
      rintro rfl
      exact mul_ne_zero hc hd (by simpa using e)
    refine ⟨p,hp,?_⟩
    rw [normal_eq hc, div_eq_iff hc,← e,mul_comm]

theorem same_side_without_perpendicular :
    Reach 1 2 ∧ ¬ ∃ p, p ≠ 0 ∧ normal p 1 = 2 := by
  rw [reach_iff (by decide), single_iff (by decide) (by decide)]
  norm_num

theorem separation_without_single_witness :
    Reach 1 (arm 0 (-2)) ∧ ¬ ∃ p, p ≠ 0 ∧ arm 0 (normal p 1) = -2 := by
  refine ⟨(separation (by decide) (by decide)).mpr (by norm_num),?_⟩
  rintro ⟨p,hp,e⟩
  exact same_side_without_perpendicular.2 ⟨p,hp,by simpa [arm] using e⟩

/-! Sharpness for this particular repeated step. -/

private theorem odd_square (x : ℤ) (h : x % 2 ≠ 0) : x ^ 2 % 8 = 1 := by
  obtain ⟨t, e | e⟩ : ∃ t : ℤ, x = 4*t+1 ∨ x = 4*t+3 := ⟨x / 4, by omega⟩
  · rw [e,show (4*t+1)^2 = 8*(2*t^2+t)+1 by ring]
    omega
  · rw [e,show (4*t+3)^2 = 8*(2*t^2+3*t+1)+1 by ring]
    omega

private theorem descent (a b c d : ℤ) (hd : 0 < d)
    (h : a^2 + b^2 + c^2 = 7*d^2) : False := by
  have ha := Int.sq_emod_four a
  have hb := Int.sq_emod_four b
  have hc := Int.sq_emod_four c
  have he := Int.sq_emod_four d
  by_cases e : d % 2 = 0
  · obtain ⟨x,ex⟩ : ∃ x : ℤ, a = 2*x := ⟨a/2, by omega⟩
    obtain ⟨y,ey⟩ : ∃ y : ℤ, b = 2*y := ⟨b/2, by omega⟩
    obtain ⟨z,ez⟩ : ∃ z : ℤ, c = 2*z := ⟨c/2, by omega⟩
    obtain ⟨w,ew⟩ : ∃ w : ℤ, d = 2*w := ⟨d/2, by omega⟩
    rw [ex,ey,ez,ew] at h
    exact descent x y z w (by omega) (by linarith)
  · have h1 := odd_square a (by omega)
    have h2 := odd_square b (by omega)
    have h3 := odd_square c (by omega)
    have h4 := odd_square d e
    omega
termination_by d.toNat
decreasing_by omega

theorem seven (a b c : ℚ) : a^2 + b^2 + c^2 ≠ 7 := by
  intro h
  have da : (a.den : ℚ) ≠ 0 := by exact_mod_cast a.den_ne_zero
  have db : (b.den : ℚ) ≠ 0 := by exact_mod_cast b.den_ne_zero
  have dc : (c.den : ℚ) ≠ 0 := by exact_mod_cast c.den_ne_zero
  rw [← a.num_div_den,← b.num_div_den,← c.num_div_den] at h
  apply descent (a.num*b.den*c.den) (b.num*a.den*c.den) (c.num*a.den*b.den)
    ((a.den : ℤ)*b.den*c.den) (by positivity)
  have hh : ((a.num : ℚ)*b.den*c.den)^2 + ((b.num : ℚ)*a.den*c.den)^2 +
      ((c.num : ℚ)*a.den*b.den)^2 = 7*((a.den : ℚ)*b.den*c.den)^2 := by
    field_simp at h
    linarith
  exact_mod_cast hh

theorem four_steps_sharp :
    Reach 1 14 ∧ ∀ p q r, response 1 p q r 0 ≠ 14 := by
  refine ⟨(reach_iff (by decide)).mpr (by norm_num), ?_⟩
  intro p q r e
  have h := response_product (c := 1) (by decide) p q r 0
  rw [e] at h
  exact seven p q r (by linarith)

end Forcing.Rational
#print axioms Forcing.Rational.same_side
#print axioms Forcing.Rational.separation
#print axioms Forcing.Rational.single_iff
#print axioms Forcing.Rational.same_side_without_perpendicular
#print axioms Forcing.Rational.separation_without_single_witness
#print axioms Forcing.Rational.four_steps_sharp
