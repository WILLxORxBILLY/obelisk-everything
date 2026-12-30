import Mathlib

namespace Extendibility

theorem pathNorm :
  let d : ℚ := 1/500
  let v : ℚ := 11/15
  2+4*v^2+2*(1/10+d)+8*v*(d-v) < (1/3)^2 := by norm_num

theorem pathTest (u v w : ℚ)
    (hu : u = -11/15 ∨ u = 1/10)
    (hv : v = -11/15 ∨ v = 1/10)
    (hw : w = -11/15 ∨ w = 1/10) :
    1/3+(2+22/15)/500 < |u+(22/15)*v+w| := by
  rcases hu with rfl | rfl <;> rcases hv with rfl | rfl <;> rcases hw with rfl | rfl <;> norm_num

theorem matchingGap :
    let d : ℚ := 1/500
    6*(d+d^2+3*3/2*d) < 1-11/15-2/10 := by norm_num

theorem collision (N q r : ℝ) (h : N = 5*q+r) :
    N*(N-1)-(5*q*(q-1)+2*r*q) =
    N^2-(5-r)*q^2-r*(q+1)^2 := by rw [h]; ring

theorem compression (a b c d : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    a*c+b*d ≤ max ((a+b)*c) ((a+b)*d) := by
  rcases le_total c d with h|h
  · exact le_max_of_le_right (by linear_combination mul_le_mul_of_nonneg_left h ha)
  · exact le_max_of_le_left (by linear_combination mul_le_mul_of_nonneg_left h hb)

theorem balanced (a b : ℝ) (h : b+2 ≤ a) :
    (a-1)^2+(b+1)^2 < a^2+b^2 := by nlinarith

theorem phase (l : ℝ) (h : 0 < l) (hu : l < 1/5) :
    let x := (1-5*l^2)/(10*(1-l)*(1+3*l))
    (2/21 ≤ x ↔ 45*l^2+40*l ≤ 1) ∧
    (1/15 ≤ x ↔ 9*l^2+4*l ≤ 1) := by
  have hp : 0 < 10*(1-l)*(1+3*l) := by
    have h' : 0 < 1-l := by linarith
    positivity
  dsimp
  rw [le_div_iff₀ hp, le_div_iff₀ hp]
  constructor <;> constructor <;> intro h0 <;> nlinarith

theorem defect :
    let x : ℚ := 19/234
    let p := 9/10*x
    (p-1/5)^2-1/10*(p+1/10)^2-(1/5+(1/10)^2-9/10*p)*p=87/33800 ∧
    2/21-x=23/1638 ∧ 1/5-x=139/1170 := by norm_num

#print axioms pathNorm
#print axioms pathTest
#print axioms matchingGap
#print axioms collision
#print axioms compression
#print axioms balanced
#print axioms phase
#print axioms defect
end Extendibility
