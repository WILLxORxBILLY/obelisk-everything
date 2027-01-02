import Mathlib
namespace Contact
theorem variation (z u v g A B c e : ℝ) :
    (A*z+B)*(z^2-2*v*z+g) + ((c-A)*z+(e-B))*(z^2-2*u*z+g)
    = (c*z+e)*(z^2-2*u*z+g)+2*(u-v)*z*(A*z+B) := by ring

noncomputable def price (x y : ℝ) := (x^2+y^2)/2 + 18/100*(x-y)^2

theorem pair (x y b c : ℝ) :
    86/100*(x^2+y^2-(b+c)/2)-72/100*((x+y)/2)^2 =
    price x y - 43/100*(b+c) := by unfold price; ring

theorem tangent (x y u v : ℝ) :
    price u v + (136/100*u-36/100*v)*(x-u) +
      (136/100*v-36/100*u)*(y-v) ≤ price x y := by
  have eq : price x y - (price u v + (136/100*u-36/100*v)*(x-u) +
      (136/100*v-36/100*u)*(y-v)) = price (x-u) (y-v) := by unfold price; ring
  have hp : 0 ≤ price (x-u) (y-v) := by unfold price; positivity
  linarith only [eq,hp]

theorem product (x y g : ℝ) (hg : 1 ≤ g) (hp : x*y=g^2)
    (p : ℝ) (h : -(144*p^2) ≤ (x-g)*(y-g)) :
    x+y-2*g ≤ 144*p^2 := by
  by_contra! neg
  nlinarith [mul_nonneg (sub_nonneg.mpr hg)
    (show 0 ≤ x+y-2*g by nlinarith)]

theorem reserve (p d : ℝ) (hd : 0 < d) (hu : d ≤ 5/10000)
    (hp : p ≤ 1/10000000) (hs : 40000*p^2 ≤ d) :
    72/100*d^2 + 4*p*d + 4*p^2 < 5/10000*d := by
  nlinarith [mul_le_mul_of_nonneg_right hu hd.le,
    mul_le_mul_of_nonneg_right hp hd.le]

theorem hinge (s v u g : ℝ) (hu : u=v+s) (hg : g=v^2) :
    (u^2-g)/2 = v*s+s^2/2 := by rw [hg,hu];ring
end Contact
#print axioms Contact.variation
#print axioms Contact.pair
#print axioms Contact.tangent
#print axioms Contact.product
#print axioms Contact.reserve
#print axioms Contact.hinge
