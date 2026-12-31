import Mathlib
namespace PopulationExtension

theorem occupancy (k q : ℕ) : k * (k - 1 : ℤ) ≥ (2*q:ℤ)*k - q*((q:ℤ)+1) := by
  rcases le_or_gt (k:ℤ) q with h | h
  · nlinarith [mul_nonneg (sub_nonneg.mpr h)
      (show 0 ≤ (q:ℤ)+1-k by omega)]
  · nlinarith [mul_nonneg (show (0:ℤ) ≤ k-q by omega)
      (show (0:ℤ) ≤ k-q-1 by omega)]

theorem root_cut (l : ℝ) :
    21*(1-5*l^2)-2*10*(1-l)*(1+3*l)=1-40*l-45*l^2 := by ring

theorem collar (a b d : ℝ) (hu : a+b+d=1)
    (h1 : 3*a ≤ 1) (h2 : 3*b ≤ 1) (h3 : 4*d ≤ 1) : False := by linarith

theorem six_gram (x y z : ℝ)
    (h : x + 2*y+3*z=1) :
    x^2+2*y^2+3*z^2 ≥ 1/6 := by
  nlinarith [sq_nonneg (x-1/6),sq_nonneg (y-1/6),sq_nonneg (z-1/6)]

theorem wedge (x y : ℝ) : 2*|x*y| ≤ x^2+y^2 := by
  rw [abs_mul]; nlinarith [sq_nonneg (|x|-|y|),sq_abs x,sq_abs y]

theorem raw (R T : ℝ) :
    43/50*(2*(1+249/250*R*T)^2-(R^2-1)*(T^2-1))-18/25*(1+R^2)*(1+T^2) =
    7/50*(1+R^2+T^2) + 86/25*249/250*R*T +
    (43/25*(249/250)^2-79/50)*R^2*T^2 := by ring

theorem split (R T : ℝ) (r : 0 ≤ R) (t : 0 ≤ T) :
    let M := 43/50*(20*(1/16:ℝ)/250+6/16^2+4/16^3+1/16^4)+18/25*(2/16^2+1/16^4)
    M*((1+R)^2*(1+T)^2) + 171/50*R*T ≤
    43/50*(2*(1+249/250*R*T)^2-(R^2-1)*(T^2-1))-18/25*(1+R^2)*(1+T^2) := by
  dsimp
  rw [raw]
  have a : (1+R)^2 ≤ 2*(1+R^2) := by nlinarith [sq_nonneg (1-R)]
  have b : (1+T)^2 ≤ 2*(1+T^2) := by nlinarith [sq_nonneg (1-T)]
  have h := mul_le_mul a b (sq_nonneg _) (show 0 ≤ 2*(1+R^2) by positivity)
  nlinarith [mul_nonneg r t, mul_nonneg (sq_nonneg R) (sq_nonneg T)]

theorem spill (M h o L : ℝ) (r : 1/5 ≤ h+o)
    (b : 171/50*M^2*h ≤ L) :
    171/50*M^2*(1/5-o) ≤ L :=
  le_trans (mul_le_mul_of_nonneg_left (by linarith : 1/5-o ≤ h) (by positivity)) b

#print axioms occupancy
#print axioms root_cut
#print axioms collar
#print axioms six_gram
#print axioms wedge
#print axioms raw
#print axioms split
#print axioms spill
end PopulationExtension
