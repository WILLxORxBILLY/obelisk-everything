import Shell
set_option autoImplicit false
noncomputable section
namespace Locus

def f (m : ℝ) := 20449*m^3 - 72072*m^2 + 15827784*m + 2074464
def d (m : ℝ) := 6/7 + 4/147*m
def U (q : ℝ) := 4/147*(1-q)
def r (m q : ℝ) := d m ^ 2 + U q
def F (m q : ℝ) := Shell.residual (U q) (r m q)

theorem equal_means (m : ℝ) : F m (m^2) = -16*m*f m/155649627 := by
  unfold F r U d Shell.residual f
  ring

theorem increasing {x y : ℝ} (h : x < y) : f x < f y := by
  have c : 0 < 20449*(y^2+x*y+x^2)-72072*(y+x)+15827784 := by
    nlinarith [sq_nonneg (y-x),sq_nonneg (x+y-3),sq_nonneg (x+y)]
  have e : f y - f x = (y-x)*(20449*(y^2+x*y+x^2)-72072*(y+x)+15827784) := by
    unfold f
    ring
  exact sub_pos.mp (e.symm ▸ mul_pos (sub_pos.mpr h) c : 0 < f y - f x)

theorem bracket : f (-131/1000) < 0 ∧ 0 < f (-130/1000) := by norm_num [f]

theorem slope (m q z : ℝ) :
    F m q - F m z = (4/147)*(z-q)*(64-3*(r m q + r m z)) := by
  unfold F r U d Shell.residual
  ring

theorem small {m q : ℝ} (hm : -1 ≤ m) (hq : m^2 ≤ q) (uq : q ≤ 1)
    (hr : r m q ≤ 1) (h : F m q = 0) : -131/1000 < m ∧ m ≤ 0 ∧ q < (131/1000)^2 := by
  have up : m ≤ 1 := by nlinarith
  have le (z : ℝ) (hz : 0 ≤ z) : r m z ≤ 1 := by
    unfold r U d
    nlinarith [show m^2 ≤ 1 by linarith]
  have good : 0 ≤ F m (m^2) := by
    have s := slope m (m^2) q
    have a := mul_nonneg (show (0:ℝ) ≤ 4/147 by norm_num) (sub_nonneg.mpr hq)
    have b : 0 ≤ 64-3*(r m (m^2)+r m q) := by linarith [le _ (sq_nonneg m)]
    linarith [mul_nonneg a b]
  rw [equal_means] at good
  have left : -131/1000 < m := by
    by_contra! g
    have k : f m < 0 := by
      rcases g.eq_or_lt with e|e
      · rw [e]; exact bracket.1
      · exact lt_trans (increasing e) bracket.1
    nlinarith
  have right : m ≤ 0 := by
    by_contra! g
    have k := lt_trans bracket.2 (increasing (show -130/1000 < m by linarith))
    nlinarith
  refine ⟨left,right,?_⟩
  by_contra! big
  have a := slope m ((131/1000)^2) q
  have b : 0 ≤ 64-3*(r m ((131/1000)^2)+r m q) := by linarith [le _ (sq_nonneg (131/1000))]
  have c : 0 ≤ F m ((131/1000)^2) := by
    linarith [mul_nonneg (mul_nonneg (show (0:ℝ) ≤ 4/147 by norm_num)
      (sub_nonneg.mpr big)) b]
  have e : r (-131/1000) ((131/1000)^2) < r m ((131/1000)^2) := by
    unfold r U d
    nlinarith
  have t : 0 < r (-131/1000) ((131/1000)^2) := by norm_num [r,U,d]
  have g : F (-131/1000) ((131/1000)^2) < 0 := by norm_num [F,r,U,d,Shell.residual]
  unfold F Shell.residual at g c
  nlinarith

theorem hidden_gap {m z q : ℝ} (hm : -1 ≤ m) (hq : q < (131/1000)^2) (hz : z^2 ≤ 8*q) :
    z < d m := by
  unfold d
  nlinarith

theorem rational_control : F (-1155/10519) (1593112/110649361) = 0 ∧
    d (-1155/10519) = 62894/73633 ∧
    r (-1155/10519) (1593112/110649361) = 55696/73633 := by
  norm_num [F,r,U,d,Shell.residual]

#print axioms equal_means
#print axioms increasing
#print axioms bracket
#print axioms slope
#print axioms small
#print axioms hidden_gap
#print axioms rational_control
end Locus
