import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Constant absolute bias on the counted first shell.
All examples below concern exact conditional populations, not schedules.
-/
set_option autoImplicit false
namespace ShellFlags

/-- Squared and cleared variables. The true bias, squared radius, mean
and the transverse coefficient are M/D, T/D, A/D and √3 W/D. -/
def Witness (a b D M A T W : ℝ) : Prop :=
  0 < b ∧ 0 < A ∧ A < M ∧ M < D ∧ 0 < T ∧ T < D ∧
  D = a^2 + 3*b^2 ∧ A = 8*a*b ∧ T = 64*b^2 ∧ W = 8*b^2 ∧
  M^2 + 192*b^4 = D^2

theorem cleared_shell {a b D M A T W : ℝ} (h : Witness a b D M A T W) :
    A^2 + 3*W^2 = T*D ∧ 64*(3*W^2) = 3*T^2 ∧ 3*W^2 = D^2 - M^2 := by
  obtain ⟨_,_,_,_,_,_,rfl,rfl,rfl,rfl,e⟩ := h
  exact ⟨by ring, by ring, by linarith⟩

theorem flag_geometry {a b D M A T W : ℝ} (h : Witness a b D M A T W) :
    let U := 1 - (M/D)^2
    let d := A/D
    let t := T/D
    0 < d ∧ d < M/D ∧ M/D < 1 ∧ t < 1 ∧
    (d^2 + U = t) ∧ 64*U = 3*t^2 ∧ (Real.sqrt 3*W/D)^2 = U := by
  obtain ⟨g,l,u⟩ := cleared_shell h
  obtain ⟨_,ha,ham,hmd,_,ht,_,_,_,_,_⟩ := h
  have hd : 0 < D := by linarith
  have e := Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)
  dsimp only
  refine ⟨div_pos ha hd, (div_lt_div_iff_of_pos_right hd).mpr ham, (div_lt_one hd).mpr hmd,
    (div_lt_one hd).mpr ht, ?_, ?_, ?_⟩
  · field_simp
    nlinarith
  · field_simp
    nlinarith
  · rw [div_pow, mul_pow, e]
    field_simp
    nlinarith

/-- In coordinates (1,X,√3 Z) the second rim is normalized,
and crossing it after (1,1,0) gives (d,d,−√3 W/D). -/
theorem rim_geometry {a b D M A T W : ℝ} (h : Witness a b D M A T W) :
    let X := (a^2 - 3*b^2)/D
    let Z := -2*a*b/D
    X^2 + 3*Z^2 = 1 ∧ -4*Z = A/D ∧ 4*(X-1)/3 = -W/D := by
  obtain ⟨_,_,_,_,t,td,ed,rfl,_,rfl,_⟩ := h
  have hd : 0 < D := lt_trans t td
  dsimp only
  refine ⟨?_,?_,?_⟩ <;> field_simp <;> try rw [ed]
  all_goals ring

/-- Two signed flags, both with the same residual. -/
theorem flag_moments {d m : ℝ} (h : 0 < d) (l : d < m) (u : m < 1) :
    let p := (1+d/m)/2
    0 < p ∧ p < 1 ∧ p*m + (1-p)*(-m) = d ∧
    p*(1-m^2)+(1-p)*(1-(-m)^2)=1-m^2 ∧
    p*m*(1-m^2)+(1-p)*(-m)*(1-(-m)^2)=d*(1-m^2) ∧
    0 < 1-m^2 := by
  have hm : 0 < m := lt_trans h l
  have hlo := div_pos h hm
  have hu := (div_lt_one hm).mpr l
  dsimp only
  refine ⟨by linarith, by linarith, ?_, by ring, ?_, ?_⟩
  · field_simp; ring
  · field_simp; ring
  · nlinarith

theorem exact_witness :
    Witness 1265716 19665 1603197129331 1603188174419
      199122441120 24749582400 3093697800 := by
  norm_num [Witness]

/-- Counts in row order +,− and sign order +,− within each row.
The row intensities are opposite, and the mean is A/D. -/
theorem exact_counts :
    let D : ℕ := 1603197129331
    let M : ℕ := 1603188174419
    let A : ℕ := 199122441120
    let a : ℕ := 2889451135228432992485625
    let b : ℕ := 8069766479408788784
    let c : ℕ := 6286642541954007344
    let d : ℕ := 2250987866374440302285625
    a+b+c+d = 2*D*M ∧
    a*D = b*D+(a+b)*M ∧ d*D = c*D+(c+d)*M ∧
    (a+c)*D = (b+d)*D+(a+b+c+d)*A := by
  decide +kernel

#print axioms cleared_shell
#print axioms flag_geometry
#print axioms rim_geometry
#print axioms flag_moments
#print axioms exact_witness
#print axioms exact_counts
end ShellFlags

namespace ShellFlags

theorem quartic_cubic (w Y : ℝ) (h : Y^2 = (w^2+3)^2-192) :
    let x := 2*(Y+w^2+3)
    let y := 2*w*x
    y^2 = x*(x^2-12*x+768) := by
  dsimp only
  linear_combination -8*(Y+w^2+3)*h

theorem cubic_quartic (x w : ℝ) (nx : x ≠ 0) (h : (2*w*x)^2 = x*(x^2-12*x+768)) :
    (x/2-w^2-3)^2 = (w^2+3)^2-192 := by
  apply mul_left_cancel₀ nx
  linear_combination -h/4

#print axioms quartic_cubic
#print axioms cubic_quartic
end ShellFlags
