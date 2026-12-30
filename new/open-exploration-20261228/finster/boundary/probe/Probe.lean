import Mathlib

/- Scalar controls for Report 34. The matrix and measure arguments are in the report. -/
namespace DemicubeProbe

theorem fiveBounds (R M h B g A L : ℝ)
    (hm : h^2 ≤ M) (hg : g ≤ M) (hv : M ≤ R)
    (hl : L ≤ R) (ha : 2*M-R ≤ A) (hd : 4*M-3*R ≤ g)
    (ht : L = 2*h^2-A+2*B) :
    let C := 43/50*R-18/25*M
    7/50*g ≤ C ∧ 7/50*h^2 ≤ C ∧ h^2-43/50*A+B ≤ C ∧
    16/25*h^2-8/25*A+16/25*B-9/50*g ≤ C ∧
    32/75*h^2-43/150*g ≤ C := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem eliminate (A g c a v theta u : ℝ)
    (gg : 0 ≤ g) (gap : 2*v ≤ A-g) (gv : 0 ≤ v)
    (hc : u ≤ a) (hr : u ≤ a+c) (ht : theta ≤ u) :
    theta*A + 2*(u-theta)*v ≤ a*A + c*g := by
  have h : 0 ≤ A-g := by linarith
  nlinarith [mul_nonneg (sub_nonneg.mpr hc) h,
    mul_nonneg (sub_nonneg.mpr hr) gg,
    mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr gap)]

theorem distance (w t e : ℝ) :
    2*(w-t*e/2)^2 = (2*w-t*e)^2/2 := by ring

theorem splitgap (p q R : ℝ) :
    R^2 + (p^2+q^2)/2 - 1 - ((R+1)*(R-1) - p*q) = 2*((p+q)/2)^2 := by ring

theorem splitnorm (p q : ℝ) : ((p+q)/2)^2 ≤ (p^2+q^2)/2 := by
  nlinarith [sq_nonneg (p-q)]

theorem squareCluster (n d r : ℝ) (hn : 0 < n)
    (h : 2*n*(n-1) ≤ n*d - r^2) : 2*(n-1) ≤ d := by
  apply le_of_mul_le_mul_left _ hn
  nlinarith [sq_nonneg r]

theorem mixed :
    (47/51:ℝ)*(51/50)=47/50 ∧ (47/48:ℝ)*(24/25)=47/50 ∧
    (47/51:ℝ)*(47/48)*(3/800) > (1-47/51)*(1-47/48)*(47/50) := by
  norm_num

theorem traceRestore (t j : ℝ) :
    t^2*j+(1-2*t)*47/50=t^2*(j-47/50)+(t-1)^2*(47/50) := by ring

#print axioms fiveBounds
#print axioms eliminate
#print axioms distance
#print axioms splitgap
#print axioms splitnorm
#print axioms squareCluster
#print axioms mixed
#print axioms traceRestore
end DemicubeProbe
