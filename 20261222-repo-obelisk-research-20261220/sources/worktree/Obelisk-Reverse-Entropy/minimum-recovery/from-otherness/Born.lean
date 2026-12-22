import Calibrated

/-! Final step of the reconstruction. The geometric argument that the state
set is the unit ball is separate. No Born rule is used for the effect. -/
namespace FromOtherness
open Pooled
noncomputable section

def valid (c x y z : ℝ) := ∀ a b d : ℝ, a^2 + b^2 + d^2 ≤ 1 →
  0 ≤ c + x*a + y*b + z*d ∧ c + x*a + y*b + z*d ≤ 1

set_option maxHeartbeats 1200000 in
/-- A binary affine response attaining both endpoints on the unit ball. -/
theorem sharp (c x y z : ℝ) (v : valid c x y z)
    (n m : Ball) (yes : c + x*n.x + y*n.y + z*n.z = 1)
    (no : c + x*m.x + y*m.y + z*m.z = 0) :
    c = 1/2 ∧ n.r = 1 ∧ 2*x = n.x ∧ 2*y = n.y ∧ 2*z = n.z := by
  have bound (s : Ball) : s.x^2 + s.y^2 + s.z^2 ≤ 1 := by
    rw [← s.norm]
    nlinarith [s.hi,s.lo]
  have inv (s : Ball) := v (-s.x) (-s.y) (-s.z) (by simpa using bound s)
  have hc : c = 1/2 := by linarith [(inv n).1, (inv m).2]
  let r := Real.sqrt (x^2 + y^2 + z^2)
  have hr : r^2 = x^2 + y^2 + z^2 := Real.sq_sqrt (by positivity)
  have hp : 0 < r := by
    apply Real.sqrt_pos.mpr
    by_contra! bad
    have hx : x = 0 := by nlinarith [sq_nonneg y, sq_nonneg z]
    have hy : y = 0 := by nlinarith [sq_nonneg x, sq_nonneg z]
    have hz : z = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
    rw [hx,hy,hz] at yes
    linarith
  have unit : (x/r)^2 + (y/r)^2 + (z/r)^2 = 1 := by
    rw [div_pow,div_pow,div_pow,← add_div,← add_div,← hr,div_self (by positivity)]
  have upper := (v _ _ _ unit.le).2
  have val : c + x*(x/r) + y*(y/r) + z*(z/r) = c + r := by
    field_simp
    nlinarith
  have sq : x^2+y^2+z^2 ≤ 1/4 := by
    rw [val] at upper
    nlinarith
  have gap : (2*x-n.x)^2 + (2*y-n.y)^2 + (2*z-n.z)^2 ≤ 0 := by
    nlinarith [bound n]
  have hx : 2*x = n.x := by nlinarith [sq_nonneg (2*y-n.y),sq_nonneg (2*z-n.z)]
  have hy : 2*y = n.y := by nlinarith [sq_nonneg (2*x-n.x),sq_nonneg (2*z-n.z)]
  have hz : 2*z = n.z := by nlinarith [sq_nonneg (2*x-n.x),sq_nonneg (2*y-n.y)]
  refine ⟨hc,?_,hx,hy,hz⟩
  have e := n.norm
  rw [← hx,← hy,← hz] at e yes
  nlinarith [n.lo]

theorem trace_rule (s t : Ball) :
    (rho s * rho t).trace = ((1 + s.x*t.x + s.y*t.y + s.z*t.z)/2 : ℝ) := by
  simp [rho,Matrix.trace,Matrix.diag,Matrix.mul_apply,Fin.sum_univ_two]
  ring_nf
  simp [Complex.I_sq]
  ring

theorem born (c x y z : ℝ) (v : valid c x y z)
    (n m : Ball) (yes : c + x*n.x + y*n.y + z*n.z = 1)
    (no : c + x*m.x + y*m.y + z*m.z = 0) (s : Ball) :
    (c + x*s.x + y*s.y + z*s.z : ℝ) = (rho s * rho n).trace ∧
    c + x*s.x + y*s.y + z*s.z = 2 - 3 * comparePair fair s n := by
  obtain ⟨hc,_,hx,hy,hz⟩ := sharp c x y z v n m yes no
  have k : c + x*s.x + y*s.y + z*s.z = (1 + s.x*n.x + s.y*n.y + s.z*n.z)/2 := by
    rw [hc, ← hx, ← hy, ← hz]
    ring
  rw [trace_rule,k]
  exact ⟨rfl,by linarith [overlap s n]⟩

end
end FromOtherness
#print axioms FromOtherness.sharp
#print axioms FromOtherness.trace_rule
#print axioms FromOtherness.born
