import Detector

/-! Stronger control. Keep the tie, conjugation covariance, and the direct
axis calibrations. The response still need not be linear away from ties. -/
namespace Covariant
open Balance Detector
noncomputable section

def cross (v w : Raw) : Raw :=
  ⟨v.y*w.z-v.z*w.y, v.z*w.x-v.x*w.z, v.x*w.y-v.y*w.x⟩
def turn (v w : Raw) : Raw :=
  ⟨2*dot v w*v.x-w.x, 2*dot v w*v.y-w.y, 2*dot v w*v.z-w.z⟩
def response (v w : Raw) := (1+dot v w)/2 + dot v w * q (cross v w)^2/4

theorem axes (v : Raw) : response v ex = (1+v.x)/2 ∧
    response v ey = (1+v.y)/2 ∧ response v ez = (1+v.z)/2 := by
  simp [response,dot,q,cross,ex,ey,ez]

theorem tie_iff (v w : Raw) : response v w = 1/2 ↔ dot v w = 0 := by
  have k : 0 < 2 + q (cross v w)^2 := by positivity
  rw [← sub_eq_zero, show response v w - 1/2 =
    dot v w * (2+q (cross v w)^2) / 4 by unfold response; ring]
  simp [k.ne']

theorem covariant {v : Raw} (hv : dot v v = 1) (w : Raw) :
    response v (turn v w) = response v w := by
  have hd : dot v (turn v w) = dot v w := by
    simp only [dot,turn] at *
    linear_combination 2 * (v.x*w.x + v.y*w.y + v.z*w.z) * hv
  have hc : cross v (turn v w) = rev (cross v w) := by
    simp only [cross,turn,rev,Raw.mk.injEq]
    exact ⟨by ring, by ring, by ring⟩
  rw [response,hd,hc,response,show q (rev (cross v w)) = -q (cross v w) by unfold rev q; ring,neg_sq]

theorem swap (v w : Raw) : response v w = response w v := by
  have hc : cross v w = rev (cross w v) := by
    simp only [cross,rev,Raw.mk.injEq]
    exact ⟨by ring, by ring, by ring⟩
  rw [response,hc,response,show q (rev (cross w v)) = -q (cross w v) by unfold rev q; ring,
    neg_sq,show dot v w = dot w v by unfold dot; ring]

theorem reversed (v w : Raw) : response v (rev w) = 1-response v w := by
  have hc : cross v (rev w) = rev (cross v w) := by
    simp only [cross,rev,Raw.mk.injEq]
    exact ⟨by ring, by ring, by ring⟩
  rw [response,hc,response,show q (rev (cross v w)) = -q (cross v w) by unfold rev q; ring,
    neg_sq,show dot v (rev w) = -dot v w by unfold dot rev; ring]
  ring

theorem nonnegative {v w : Raw} (hv : dot v v = 1) (hw : dot w w = 1) :
    0 ≤ response v w := by
  let c := cross v w
  have hl : (dot v w)^2 + c.x^2+c.y^2+c.z^2 = 1 := by
    rw [← show dot v v * dot w w = 1 by rw [hv,hw,one_mul]]
    unfold c cross dot
    ring
  have h := sq_nonneg c.x
  have i := sq_nonneg c.y
  have j := sq_nonneg c.z
  have ht := sq_nonneg (dot v w)
  have hz : -1 ≤ dot v w := by nlinarith
  have hb : q c ^ 2 ≤ 1-(dot v w)^2 := by
    rw [q,mul_pow,mul_pow]
    calc
      _ ≤ c.x^2 * 1 * 1 := mul_le_mul (mul_le_mul_of_nonneg_left (by linarith) h)
        (by linarith) j (by positivity)
      _ ≤ _ := by linarith
  change 0 ≤ (1+dot v w)/2 + dot v w * q c^2/4
  nlinarith [mul_nonneg (show 0 ≤ 1+dot v w by linarith) (sq_nonneg (q c)),
    sq_nonneg (1+dot v w)]

theorem valid {v w : Raw} (hv : dot v v = 1) (hw : dot w w = 1) :
    0 ≤ response v w ∧ response v w ≤ 1 := by
  have h := nonnegative hv (show dot (rev w) (rev w) = 1 by simpa [dot,rev] using hw)
  rw [reversed] at h
  exact ⟨nonnegative hv hw, by linarith⟩

def w0 : Raw := ⟨2/3,2/3,-1/3⟩
theorem different : dot Tie.n Tie.n = 1 ∧ dot w0 w0 = 1 ∧
    (1+dot Tie.n w0)/2 = 13/18 ∧ response Tie.n w0 = 768437/1062882 ∧
    ¬ law Pooled.fair Tie.n w0 (response Tie.n w0) := by
  rw [born_iff]
  norm_num [response,q,cross,dot,Tie.n,w0]
end
end Covariant
#print axioms Covariant.axes
#print axioms Covariant.tie_iff
#print axioms Covariant.covariant
#print axioms Covariant.swap
#print axioms Covariant.reversed
#print axioms Covariant.valid
#print axioms Covariant.different
