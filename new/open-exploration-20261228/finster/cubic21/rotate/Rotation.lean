import Mathlib
namespace Rotation
theorem angle (t : ℝ) :
    (t^2-1)^2+(2*t)^2=(t^2+1)^2 := by ring
theorem payment (h l : ℝ) (hh : 0 < h) (hl : 0 < l) (hs : 3*h+l < 1) :
    0 < 2*(3*h+l)-(3*h+l)^2-3*h^2-l^2 := by
  nlinarith [mul_pos hh hl, mul_lt_mul_of_pos_left hs (show 0 < 3*h+l by positivity)]
theorem threshold :
    let v : ℝ := 152648771824033300744566802070553342455
    let w : ℝ := 15262415824286928541041008293038984535978945
    99983*v ≤ w ∧ w < 99984*v := by norm_num
#print axioms angle
#print axioms payment
#print axioms threshold
end Rotation
