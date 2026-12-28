import Readout
import Gravity
namespace Focus
open Real BinaryGravity Forcing.Quantum
noncomputable section

def spin (v : V) : M := (-Complex.I / 2) • event v.t ⟨v.x,v.y,v.z⟩

theorem determinant (v : V) :
    (event v.t ⟨v.x,v.y,v.z⟩).det = ((-g v v : ℝ) : ℂ) := by
  rw [light]
  congr 1
  unfold g Balance.dot
  ring

set_option maxHeartbeats 2000000 in
theorem commutator (u v : V) :
    spin u * spin v - spin v * spin u = spin (B e0 u v) := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [spin,event,BinarySign.axis,X,Y,Z,e0,B,Matrix.mul_apply,Fin.sum_univ_two] <;> ring

/-- Width of one column for the constant, isotropic tidal matrix. -/
def width (w t : ℝ) := cos (w/2*t)
def area (w t : ℝ) := width w t ^ 2

theorem column (w t : ℝ) :
    deriv (deriv (width w)) t = -(w^2/4)*width w t := by
  have d (s : ℝ) : HasDerivAt (fun t => w/2*t) (w/2) s := by
    simpa using (hasDerivAt_id s).const_mul (w/2)
  have e : deriv (width w) = fun s => -sin (w/2*s)*(w/2) :=
    funext fun s => (d s).cos.deriv
  rw [e]
  refine ((((d t).sin.neg).mul_const (w/2)).congr_deriv ?_).deriv
  unfold width
  ring

theorem area_second (w : ℝ) : deriv (deriv (area w)) 0 = -w^2/2 := by
  have d (s : ℝ) : HasDerivAt (fun t => w*t) w s := by
    simpa using (hasDerivAt_id s).const_mul w
  have id : area w = fun s => (1+cos (w*s))/2 := by
    funext s
    unfold area width
    rw [show w*s = 2*(w/2*s) by ring, Real.cos_two_mul]
    ring
  have d1 : deriv (area w) = fun s => -sin (w*s)*w/2 := by
    rw [id]
    exact funext fun s => (((d s).cos.const_add 1).div_const 2).deriv
  rw [d1]
  refine (((((d 0).sin.neg).mul_const w).div_const 2).congr_deriv ?_).deriv
  simp [sq]

theorem finite_area (w t : ℝ) :
    4 * area w t * (1 - area w t) = 9 * (1 - 2*prob w t)^2 := by
  unfold area width prob
  rw [show w*t = 2*(w/2*t) by ring, Real.sin_two_mul]
  have e := Real.sin_sq_add_cos_sq (w/2*t)
  linear_combination -4 * (cos (w/2*t))^2 * e

theorem focusing (a k e : V) (hk : g k k = 0) (he : g e k = 0) (hu : g e e = 1) :
    deriv (deriv (area (speed a k e))) 0 = (9*log 2/2) *
      deriv (deriv (fun t => Reverse.read (turn (speed a k e) t) Balance.ex)) 0 := by
  rw [area_second,rate a k e hk he hu,pooled a k e hk he hu]
  ring
end
end Focus
#print axioms Focus.determinant
#print axioms Focus.commutator
#print axioms Focus.column
#print axioms Focus.finite_area
#print axioms Focus.focusing
