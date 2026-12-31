import Mathlib

namespace AdjBridge

theorem exterior (a b c d : ℝ) :
    (a+b+c+d)^3-2*(a+b+c+d)*(a*b+a*c+a*d+b*c+b*d+c*d) +
      (a*b*c+a*b*d+a*c*d+b*c*d) =
    (a+b+c+d)*(a^2+b^2+c^2+d^2)+(a*b*c+a*b*d+a*c*d+b*c*d) := by ring

theorem corner (s u : ℝ) :
    let p := u^2/4
    let q := (s-u)^2/4
    let v := u*(s-u)
    p+q+v = s^2/4+v/2 ∧ p*(s-u)+q*u = s*v/4 ∧ p*q = v^2/16 := by
  dsimp
  constructor
  · ring
  constructor <;> ring

theorem collapse (p q u v s b d : ℝ) (h : s = u+v) :
    (43/100-b-2*d*s)*(p+q+u*v)+d*(p*v+q*u) -
    ((43/100-b-2*d*s)*(p+u*v)+d*p*v) =
    q*(43/100-b-d*(u+2*v)) := by rw [h]; ring

theorem cap (p q L c : ℝ) (hp : L*p ≤ c) (hq : L*q ≤ c) (h : 0 < L) :
    c*(p+q)-L*p*q ≤ c^2/L := by
  rw [le_div_iff₀ h]
  nlinarith [mul_nonneg (sub_nonneg.mpr hp) (sub_nonneg.mpr hq)]

theorem quartic (p q a b t : ℝ) (hq : 0 ≤ q)
    (h : p*q = t^2) (ha : a ≤ b*p) :
    a*q ≤ b*t^2 := by
  rw [← h, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right ha hq

theorem angular_loss (s t Q q : ℝ) (hs : |t| ≤ s) (hq : |q| ≤ Q) :
    0 ≤ s*Q - t*q := by
  apply sub_nonneg.mpr
  calc
    _ ≤ |t*q| := le_abs_self _
    _ = |t| * |q| := abs_mul t q
    _ ≤ _ := mul_le_mul hs hq (abs_nonneg _) ((abs_nonneg t).trans hs)

theorem balance (a u v : ℝ) (ha : 0 < a) (hu : a ≤ u) :
    2*(u*v-a^2) = u*(2*v-(2*a-a^2/u)-v)+(u*v-a^2)+2*a*(u-a) := by
  have h : 0 < u := lt_of_lt_of_le ha hu
  field_simp
  ring

theorem mean_cut (G F L : ℝ) (hg : 0 ≤ G) (hf : 0 ≤ F)
    (h : L ≤ 47/50)
    (h1 : 9403/10000 + F/20 - 4234/10000*G^2 ≤ L)
    (h2 : 9403/10000 + F/20 - 15/8*G*F ≤ L) :
    43/1000 < G := by
  by_contra! hh
  have f : 3/10000 ≤ (15/8*G-1/20)*F := by linarith
  have a : 3/10000 ≤ (15/8*(43/1000)-1/20)*F := by nlinarith
  nlinarith

theorem rms_cut (D L : ℝ) (hd : 0 ≤ D) (h : L ≤ 47/50)
    (h1 : 9403/10000 - 829469/100000*D^2 ≤ L) :
    6/1000 < D := by
  by_contra! hh
  nlinarith

theorem bounded_cut (D L : ℝ) (hd : 0 ≤ D) (h : L ≤ 47/50)
    (h1 : 9403/10000+D/20 - 829469/100000*D^2 ≤ L) :
    97/10000 < D := by
  by_contra! hh
  nlinarith
end AdjBridge
#print axioms AdjBridge.exterior
#print axioms AdjBridge.corner
#print axioms AdjBridge.collapse
#print axioms AdjBridge.cap
#print axioms AdjBridge.quartic
#print axioms AdjBridge.angular_loss
#print axioms AdjBridge.balance
#print axioms AdjBridge.mean_cut
#print axioms AdjBridge.rms_cut
#print axioms AdjBridge.bounded_cut
