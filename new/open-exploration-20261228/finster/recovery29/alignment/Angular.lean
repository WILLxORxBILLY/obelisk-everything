import Mathlib

namespace BareAngular

theorem cornerW (w z : ℝ) :
 let P := fun x : ℝ => -w/5-(w-1/10-4*z/7)*x-w*(x^2-1/5)-z*(x^3-3*x/7)
 P 0 = 0 ∧ P 1 + 2*w - 1/10 = 0 ∧ P (-1) + 1/10 = 0 := by
 dsimp
 constructor
 · ring
 constructor <;> ring

theorem cornerD (u z r : ℝ) :
 let H := u/4 + z
 let C := 96*z/175 + 3*u/50
 let k := 10*(-16/1000+16*H/100+z*(3/35-8/1000))-2*(C-8/100)
 let P := fun x : ℝ => -k/10-C*x-H*(x^2-1/5)-z*(x^3-3*x/7)
 P (1/5-r)-2*u*(1/8*(1/5-r)+11/40*1/5)*r = z*r*(r-4/5)^2 ∧
 P 1 + 4/5*(2*k-u/5) = 0 := by
 dsimp
 constructor <;> ring

theorem bootstrap :
 (1/5:ℝ) + Real.sqrt ((4/5 + 4/27)*(52/833)) < 4/9 := by
 rw [← lt_sub_iff_add_lt']
 apply (Real.sqrt_lt (by norm_num) (by norm_num)).mpr
 norm_num

theorem signed_charge (e Dp Dn A B k : ℝ)
 (ha : 0 ≤ A+B) (hb : B ≤ k)
 (hp : 0 ≤ Dp) (hn : 0 ≤ Dn) (h : Dp-Dn ≤ e) :
 -B*max e 0 - A*max (-e) 0 ≥ -k*e+(k-B)*Dp-(k+A)*Dn := by
 rcases le_total e 0 with he|he
 · rw [max_eq_right he,max_eq_left (neg_nonneg.mpr he)]
   have hk : 0 ≤ k+A := by linarith
   nlinarith [mul_nonneg hk (show 0 ≤ e-(Dp-Dn) by linarith),mul_nonneg ha hp]
 · rw [max_eq_left he,max_eq_right (neg_nonpos.mpr he)]
   nlinarith [mul_nonneg (sub_nonneg.mpr hb) (show 0 ≤ e-(Dp-Dn) by linarith),mul_nonneg ha hn]

theorem lower (d q w m : ℝ) (hd : d ≤ 3/8) (hq : 1/2 ≤ q)
 (hm : 0 ≤ m) (hw : w ≤ 49/100) :
 w*(999/1000*d + (999/1000*d-m)) ≤ (999/1000)^2*q ∨
 (999/1000*d + (999/1000*d-m)) < 0 := by
 rcases lt_or_ge (999/1000*d+(999/1000*d-m)) 0 with h|h
 · exact Or.inr h
 left
 nlinarith [mul_nonneg (sub_nonneg.mpr hw) h]

#print axioms cornerW
#print axioms cornerD
#print axioms bootstrap
#print axioms signed_charge
#print axioms lower
end BareAngular
