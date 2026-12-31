import Mathlib
namespace Partners

theorem norm_identity (x b t : ℝ) :
    ((t-1)*x-b)^2+t^2*(x*b) = (t-1)^2*x*(x+b)+b*(x+b) := by ring

theorem count (t x b W : ℝ) (hw : 0 ≤ W) (hc : W ≤ 1-b)
    (hn : ((t-1)*x-b)^2 + t^2*x*b ≤ W^2) :
    (t-1)^2*x^2 + ((t-1)^2+1)*x*b + 2*b ≤ 1 := by
  linarith [sq_le_sq' (show -(1-b) ≤ W by linarith) hc]

theorem exchange (a b B H y z : ℝ) (hb : 0 ≤ b) (hz : 0 ≤ z)
    (hB : 0 < B) (h : y^2/B+b*z ≤ a+b*H) :
    y^2 ≤ B*(a+b*H) := by
  have h' : y^2/B ≤ a+b*H := by nlinarith
  rw [div_le_iff₀ hB] at h'
  linarith

theorem energy (x b W e η : ℝ)
    (hl : x^2 ≤ e)
    (hu : e ≤ -x*b+η*(W^2-b*(x+b))) :
    x*(x+b) ≤ η*(W^2-b*(x+b)) := by linarith

#print axioms norm_identity
#print axioms count
#print axioms exchange
#print axioms energy
end Partners
