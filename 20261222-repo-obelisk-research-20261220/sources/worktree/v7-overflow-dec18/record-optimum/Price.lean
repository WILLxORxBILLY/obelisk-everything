import ObeliskV6.Analysis.Information.StabilizerCeiling
import Mathlib.Tactic.FieldSimp

/-!
Standalone study. The input to the aggregate theorem is the price inequality
for each physical row. The separate determinant certificates address those
inequalities after coordinate sorting. All grouping and orbit arguments
outside these declarations are in the written proof.
-/
namespace RecordOptimum
open Finset

/-- Sorting both two-point orbits in the same direction increases their
interaction if the same-side kernel is larger. -/
theorem sorting (p q a b c d : ℝ) (h : q ≤ p) :
    p*(a*c+b*d)+q*(a*d+b*c) ≤
    p*(max a b * max c d + min a b * min c d) +
    q*(max a b * min c d + min a b * max c d) := by
  rcases le_total a b with ab|ab <;> rcases le_total c d with cd|cd
  · rw [max_eq_right ab, max_eq_right cd, min_eq_left ab, min_eq_left cd]
    exact le_of_eq (by ring)
  · rw [max_eq_right ab, max_eq_left cd, min_eq_left ab, min_eq_right cd]
    linarith only [mul_nonneg (sub_nonneg.mpr h)
      (mul_nonneg (sub_nonneg.mpr ab) (sub_nonneg.mpr cd))]
  · rw [max_eq_left ab, max_eq_right cd, min_eq_right ab, min_eq_left cd]
    linarith only [mul_nonneg (sub_nonneg.mpr h)
      (mul_nonneg (sub_nonneg.mpr ab) (sub_nonneg.mpr cd))]
  · rw [max_eq_left ab, max_eq_left cd, min_eq_right ab, min_eq_right cd]

/-- Nonnegative certificate for the mixed support. The middle group
has price inverse b. After eliminating it the two diagonal coefficients
are D and D/L². -/
theorem mixed (x y z b D L : ℝ) (hb : 0 < b) (h : b < 1)
    (hd : 0 < D) (hl : 0 < L) :
    let k := 1/(1-b)
    (x+y+z)^2 - 2*(1-(D/L-b*k))*x*z ≤
      (D+k)*x^2 + y^2/b + (D/L^2+k)*z^2 := by
  dsimp
  have cert : (D+1/(1-b))*x^2 + y^2/b + (D/L^2+1/(1-b))*z^2 -
      ((x+y+z)^2 - 2*(1-(D/L-b*(1/(1-b))))*x*z) =
      (1-b)/b*(y-b*(x+z)/(1-b))^2 + D*(x-z/L)^2 := by
    have hne : 1-b ≠ 0 := by linarith
    field_simp
    ring
  rw [← sub_nonneg, cert]
  have : 0 < 1-b := by linarith
  positivity

/-- Sharp pair readout forces every other branch contribution to vanish.
No restriction on the number of rows and no symmetry of their amplitudes. -/
theorem no_other {F : Type} [Fintype F] (pair other price : F → ℝ)
    (q : ℝ) (hq : 0 < q) (hn : ∀ i, 0 ≤ other i)
    (bound : ∀ i, pair i + q*other i ≤ price i)
    (hit : ∑ i, price i ≤ ∑ i, pair i) : ∀ i, other i = 0 := by
  have t := sum_le_sum (s := (univ : Finset F)) (fun i _ => bound i)
  rw [sum_add_distrib, ← mul_sum] at t
  intro i
  have si := single_le_sum (f := other) (fun j _ => hn j) (mem_univ i)
  have hi : q*other i ≤ 0 := by
    linarith only [mul_le_mul_of_nonneg_left si hq.le, t, hit]
  exact le_antisymm (nonpos_of_mul_nonpos_right hi hq) (hn i)

/-- The stationarity equality is precisely the missing middle-layer mass
equation for the four active even cliques. -/
theorem middle (p₀ p₂ p₄ p₆ p₈ : ℝ) :
    7*(p₀+p₈) - (p₂+p₆) + 3/5*p₄ = 0 ↔
    5*((p₂-7*p₀)/3) + 5*((p₆-7*p₈)/3) = p₄ := by
  constructor <;> intro e <;> linarith

/-- A separating row after elimination excludes a nonnegative solution.
The same row certifies a quantitative residual even with perturbed equations. -/
theorem separation {I : Type} [Fintype I] (a : ℝ) (b v : I → ℝ)
    (ha : a ≠ 0) (hv : ∀ i, 0 ≤ v i) (mass : 64 * ∑ i, v i < 1)
    (row : ∀ i, |b i| ≤ 64 * |a|) :
    |a| * (1 - 64 * ∑ i, v i) ≤ |a - ∑ i, b i * v i| ∧
    a ≠ ∑ i, b i * v i := by
  have h : |∑ i, b i * v i| ≤ 64 * |a| * ∑ i, v i := by
    rw [mul_sum]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    apply sum_le_sum
    intro i _
    rw [abs_mul, abs_of_nonneg (hv i)]
    exact mul_le_mul_of_nonneg_right (row i) (hv i)
  have c := abs_sub_abs_le_abs_sub a (∑ i, b i * v i)
  have r : |a| * (1 - 64 * ∑ i, v i) ≤ |a - ∑ i, b i * v i| := by
    linarith only [c, h]
  refine ⟨r, ?_⟩
  have pos := lt_of_lt_of_le (mul_pos (abs_pos.mpr ha) (sub_pos.mpr mass)) r
  exact sub_ne_zero.mp (abs_pos.mp pos)

/-- A weight-one and a weight-three center must both strictly outweigh
their complements when the common interval price is stationary in this range. -/
theorem compulsory (a b c d e : ℝ)
    (h0 : e < a) (h4 : 0 < c) (h8 : 0 ≤ e)
    (stationary : b+d = (a+e)/4 + 3*c/2) (upper : 16*d ≤ 9*c) :
    0 < (a-e)/8 ∧ 0 < (b-d-2*((a-e)/8))/6 := by
  constructor <;> linarith

/-- Once the two incidence identities are established, the same adjustment
works for all three possible endpoint counts m. -/
theorem cancellation (m e D : ℝ) :
    (e + (1-2*m)*D/128) + (16*D/4096)*(4*m-2) = e := by
  ring

#print axioms separation
#print axioms compulsory
#print axioms cancellation

#print axioms sorting
#print axioms mixed
#print axioms no_other
#print axioms middle
#print axioms RecordFuture.Histogram.separation3
end RecordOptimum
