import Algebra

/-! A smooth response on pairs of unit bias vectors. This checks Review 08
without granting either affine dependence or the conjugation premise. -/
namespace Detector
open Balance BinarySign
noncomputable section

def q (v : Raw) := v.x * v.y * v.z
def rev (v : Raw) : Raw := ⟨-v.x,-v.y,-v.z⟩
def p (v w : Raw) := (1 + dot v w)/2 + (1 - (dot v w)^2)*q v*q w/4

theorem prod_bound {v : Raw} (hv : dot v v = 1) : |q v| ≤ 1 := by
  unfold dot at hv
  have hx : |v.x| ≤ 1 := abs_le.mpr (by constructor <;> nlinarith [sq_nonneg v.y,sq_nonneg v.z])
  have hy : |v.y| ≤ 1 := abs_le.mpr (by constructor <;> nlinarith [sq_nonneg v.x,sq_nonneg v.z])
  have hz : |v.z| ≤ 1 := abs_le.mpr (by constructor <;> nlinarith [sq_nonneg v.x,sq_nonneg v.y])
  rw [q, abs_mul, abs_mul]
  simpa using mul_le_mul (mul_le_mul hx hy (abs_nonneg _) zero_le_one) hz (abs_nonneg _) (by norm_num)

theorem complement (v w : Raw) : p v (rev w) = 1 - p v w := by
  unfold p dot q rev
  ring

theorem reciprocal (v w : Raw) : p v w = p w v := by
  unfold p dot
  ring

theorem calibrated (v : Raw) :
    p v ex = (1+v.x)/2 ∧ p v ey = (1+v.y)/2 ∧ p v ez = (1+v.z)/2 := by
  simp [p,dot,q,ex,ey,ez]

theorem sharp {v : Raw} (hv : dot v v = 1) : p v v = 1 := by
  norm_num [p,hv]

theorem nonneg {v w : Raw} (hv : dot v v = 1) (hw : dot w w = 1) : 0 ≤ p v w := by
  have h : -1 ≤ q v * q w := by
    have k := mul_le_mul (prod_bound hv) (prod_bound hw) (abs_nonneg _) zero_le_one
    rw [← abs_mul,one_mul] at k
    exact (abs_le.mp k).1
  have d : (dot v w)^2 ≤ 1 := by
    have lag : (dot v w)^2 + (v.x*w.y-v.y*w.x)^2 + (v.x*w.z-v.z*w.x)^2 +
        (v.y*w.z-v.z*w.y)^2 = dot v v * dot w w := by unfold dot; ring
    rw [hv,hw] at lag
    nlinarith [sq_nonneg (v.x*w.y-v.y*w.x),sq_nonneg (v.x*w.z-v.z*w.x),
      sq_nonneg (v.y*w.z-v.z*w.y)]
  unfold p
  nlinarith [mul_nonneg (sub_nonneg.mpr d) (show 0 ≤ 1 + q v*q w by linarith),
    sq_nonneg (1+dot v w)]

theorem probability {v w : Raw} (hv : dot v v = 1) (hw : dot w w = 1) :
    0 ≤ p v w ∧ p v w ≤ 1 := by
  have a := nonneg hv (show dot (rev w) (rev w) = 1 by simpa [dot,rev] using hw)
  rw [complement] at a
  exact ⟨nonneg hv hw, by linarith⟩

theorem failure : Reverse.read Tie.s Tie.n = 1 ∧
    axis Tie.s * axis Tie.n * axis Tie.s = -axis Tie.n ∧
    p Tie.s Tie.n = 721/1458 ∧ p Tie.s Tie.n ≠ 1/2 := by
  have h : Reverse.read Tie.s Tie.n = 1 := by
    rw [Reverse.full]
    norm_num [Tie.s,Tie.n,dot]
  refine ⟨h,(flip_iff _ _ (involution Tie.crossed.1)).mp ((balanced _ _).mp h),?_⟩
  norm_num [p,dot,q,Tie.s,Tie.n]
end
end Detector
#print axioms Detector.probability
#print axioms Detector.calibrated
#print axioms Detector.reciprocal
#print axioms Detector.complement
#print axioms Detector.sharp
#print axioms Detector.failure
