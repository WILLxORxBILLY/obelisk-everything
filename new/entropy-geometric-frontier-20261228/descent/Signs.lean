import Grid
set_option autoImplicit false
namespace Signs

theorem latent (z w a b : ℝ) :
    ((a+z)*(b+w)+(a-z)*(b-w))/2 - a*b = z*w := by ring

theorem lag (m : ℝ) :
    2*(2*m^2-1)^2-1=1-8*(1-m^2)*m^2 := by ring

theorem sphere (u q : ℚ) (a : u = -2310/21038)
    (b : q = u^2+(597^2+499^2+507^2+417^2)/21038^2) :
    let d := 6/7 + (4/147)*u
    let U := (4/147)*(1-q)
    64*U=3*(d^2+U)^2 ∧ d=62894/73633 ∧ d^2+U=55696/73633 := by
  subst q
  subst u
  norm_num

theorem monic (x s : ℝ) :
    ((x^2-2*s)^2-2*s^2)^2-2*s^4 =
    x^8-8*s*x^6+20*s^2*x^4-16*s^3*x^2+2*s^4 := by ring

theorem price (v : ℝ) :
    4*(v/2)^4/2=v^4/8 := by ring

theorem gate (a b c d e f : ℚ) :
    let h := fun x y => a+b*x+c*y+d*x^2+e*x*y+f*y^2
    (h 0 0-4*h 1 0+4*h 2 0+2*h 2 1-4*h 3 1+h 4 2)/8 = f/4 := by
  dsimp
  ring

theorem first_tv : (8:ℚ)/150528^2 = 1/2832334848 := by norm_num

theorem odds (v r x y z : ℝ) (a : x*(1+v)=1)
    (b : y*(1+v*r)=1) (c : z*(1+v*r^2)=1) :
    y^2*(1-x)*(1-z) = x*z*(1-y)^2 := by
  rw [show 1-x=x*v by linarith, show 1-y=y*v*r by linarith,
      show 1-z=z*v*r^2 by linarith]
  ring


theorem fourth (w s : ℝ) :
    w*(2-2*(2*(2*s-1)^2-1))=16*w*s*(1-s) := by ring

theorem equality (m : ℝ) :
    m^2*(1-m^2)=0 ↔ m*(1-m^2)=0 := by
  simp [mul_eq_zero]

theorem upper_literal (a b d u z : ℝ) (hd : d ≠ 0)
    (ha : a*z = b*d) (hb : (1-u)*z = b*d) (hpos : b ≠ 0) :
    a = 1-u := by
  have hz : z ≠ 0 := by
    intro h
    rw [h, mul_zero] at ha
    exact (mul_ne_zero hpos hd) ha.symm
  exact mul_right_cancel₀ hz (ha.trans hb.symm)

#print axioms fourth
#print axioms equality
#print axioms upper_literal


#print axioms latent
#print axioms lag
#print axioms sphere
#print axioms monic
#print axioms price
#print axioms gate
#print axioms first_tv
#print axioms odds
end Signs
