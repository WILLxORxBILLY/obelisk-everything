import Mathlib

/-! Scalar ingredients of the oriented-plane and sharp-shell arguments. -/
namespace PlaneMoments

theorem contraction (a b : ℝ) (h : b = 4*a + 1/5) :
    (b-1/5)/4 = a := by linarith

theorem traceGram (c z p : ℝ) (h : z = 1 - p + c^2) :
    ((4*c)^2 + (8*(c^2+z)-4))/2 - 2/5 = 16*c^2+8/5-4*p := by
  rw [h]
  ring

theorem decompose (cc rr aa : ℝ) (h : 4*aa = rr-2/5) :
    16*cc+8/5-4*rr = 16*(cc-aa) := by linarith

theorem complementWeight (a b : ℝ) (h : 0 ≤ a + b) (hn : a < 0) :
    0 ≤ -20*a ∧ 0 ≤ 5*(b+a) := by constructor <;> linarith

theorem sharpRank (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : a+b ≤ 1/5) :
    a^2+b^2 ≤ (a+b)/5 := by nlinarith [mul_nonneg ha hb]

theorem spectralIdentity (A B P Q : ℝ)
    (h : P = 16*A + 8/5 - 4*B)
    (hz : Q = 1 - B + A) :
    A = 1/5 + P/12 - Q/3 := by linarith

theorem cliffordReserve (d k : ℝ) (hd : 0 < d) (hk : 0 < k) :
    ((d*(d+1)/2 - (k-1)*d/2)/k - d/(2*(d+1))) =
       d*(d+2)*(d+1-k)/(2*k*(d+1)) := by
  have h : 0 < d+1 := by linarith
  field_simp
  ring

theorem triangle (x y : ℝ) (h : x < 0) (k : 0 ≤ x+y) : 0 < y := by linarith

#print axioms traceGram
#print axioms decompose
#print axioms complementWeight
#print axioms sharpRank
#print axioms spectralIdentity
#print axioms cliffordReserve
#print axioms triangle
#print axioms contraction
end PlaneMoments
