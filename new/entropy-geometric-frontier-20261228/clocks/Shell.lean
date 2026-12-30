import Flow
set_option autoImplicit false
namespace Shell
noncomputable section

def residual (U t : ℝ) := 64 * U - 3 * t^2
def mix (a x y : ℝ) := a*x + (1-a)*y

theorem defect (x y m n : ℝ) (p : 0 < x+y) :
    (x+y) * (1-((x*m+y*n)/(x+y))^2) - (x*(1-m^2)+y*(1-n^2)) =
      x*y/(x+y)*(m-n)^2 := by
  field_simp
  ring

theorem mean_square (a u v : ℝ) :
    mix a u v ^ 2 = mix a (u^2) (v^2) - a*(1-a)*(u-v)^2 := by
  unfold mix
  ring

/-- J is the summed conditional defect gain, q the signed mean spread. -/
theorem gap (a U V x y J q : ℝ) :
    let b := mix a x y
    let t := b + J - q
    residual (mix a U V + J) t - mix a (residual U x) (residual V y) =
      3*a*(1-a)*(x-y)^2 + (64-3*(t+b))*J + 3*(t+b)*q := by
  unfold residual mix
  ring

theorem rigid {a U V x y J q : ℝ} (ha : 0 < a) (hb : a < 1)
    (hn : 0 ≤ J) (hq : 0 ≤ q)
    (lo : 0 < (mix a x y + J - q) + mix a x y)
    (hi : (mix a x y + J - q) + mix a x y ≤ 2)
    (u : residual U x = 0) (v : residual V y = 0) :
    residual (mix a U V + J) (mix a x y + J - q) = 0 ↔
      x = y ∧ J = 0 ∧ q = 0 := by
  have he := gap a U V x y J q
  dsimp only at he
  rw [u,v,show mix a 0 0 = 0 by simp [mix],sub_zero] at he
  rw [he]
  have pp := sub_pos.mpr hb
  have px : 0 < 3*a*(1-a) := by positivity
  have pj : 0 < 64 - 3 * (mix a x y + J - q + mix a x y) := by linarith
  have pq := mul_pos (show (0 : ℝ) < 3 by norm_num) lo
  rw [add_eq_zero_iff_of_nonneg
        (add_nonneg (mul_nonneg px.le (sq_nonneg _)) (mul_nonneg pj.le hn))
        (mul_nonneg pq.le hq),
      add_eq_zero_iff_of_nonneg (mul_nonneg px.le (sq_nonneg _)) (mul_nonneg pj.le hn)]
  simp [mul_eq_zero,px.ne',pj.ne',pq.ne',sub_eq_zero,and_assoc]

theorem tilt (p n u v : ℝ) (h : 0 < p+n) (g : 0 < p*u+n*v) :
    (p*u-n*v)/(p*u+n*v) - (p-n)/(p+n) =
    2*p*n*(u-v)/((p+n)*(p*u+n*v)) := by
  field_simp
  ring

theorem sharp (s z : ℝ) (hs : 1 < s) (hz : 0 < z) :
    (s-1)/(s+1) - (z-1)*(s^2-z)/(z*(s^2-1)) =
      (z-s)^2/(z*(s^2-1)) := by
  have h : 0 < s^2 - 1 := by nlinarith
  have v : 0 < s+1 := by linarith
  field_simp
  ring

#print axioms defect
#print axioms mean_square
#print axioms gap
#print axioms rigid
#print axioms tilt
#print axioms sharp
end
end Shell
