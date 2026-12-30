import Mathlib

/-! A root-free chord and an upper bound on the capped pair sum. -/
namespace ResidualChord
noncomputable section

def sum4 (x y z d : ℝ) := x + y + z + 4*d
def pair4 (x y z d : ℝ) := x*y + y*z + z*x + 3*(x+y+z)*d + 6*d^2
def triple4 (x y z d : ℝ) :=
  x*y*z + 2*(x*y + y*z + z*x)*d + 3*(x+y+z)*d^2 + 4*d^3
def prod4 (x y z d : ℝ) := (x+d)*(y+d)*(z+d)*d

/-- Sort the magnitudes as x+d, y+d, z+d, d. Both extremal
    polynomials are nonnegative, without a positive-product assumption. -/
theorem factors (x y z d : ℝ) (hxy : y ≤ x) (hyz : z ≤ y) (hz : 0 ≤ z) (hd : 0 ≤ d) :
    let s := sum4 x y z d
    let b := pair4 x y z d
    let c := triple4 x y z d
    let Z := prod4 x y z d
    0 ≤ s^4-27*s*c+176*Z ∧
    0 ≤ 7*s^4-27*s^2*b+54*s*c-64*Z := by
  let t := x+y+z
  let u := x*y+y*z+z*x
  let v := x*y*z
  have hy : 0 ≤ y := hz.trans hyz
  have hx : 0 ≤ x := hy.trans hxy
  have ht : 0 ≤ t := by unfold t; positivity
  have hu : 0 ≤ u := by unfold u; positivity
  have hv : 0 ≤ v := by unfold v; positivity
  have hs : 0 ≤ t^3-4*t*u+9*v := by
    have h1 : 0 ≤ x+y-z := by linarith
    have h2 : 0 ≤ x-z := by linarith
    have h3 : 0 ≤ y-z := by linarith
    have eq : t^3-4*t*u+9*v = (x-y)^2*(x+y-z)+z*(x-z)*(y-z) := by
      unfold t u v
      ring
    rw [eq]
    positivity
  have he : 0 ≤ t^2-3*u := by
    have eq : t^2-3*u = ((x-y)^2+(y-z)^2+(x-z)^2)/2 := by unfold t u; ring
    rw [eq]
    positivity
  have ha : 0 ≤ t*u-9*v := by
    have eq : t*u-9*v = x*(y-z)^2+y*(x-z)^2+z*(x-y)^2 := by unfold t u v; ring
    rw [eq]
    positivity
  dsimp [sum4,pair4,triple4,prod4]
  constructor
  · have h : 0 ≤ t*(t*(t^2-3*u)+3*(t*u-9*v)) +
        d*(6*(t^3-4*t*u+9*v)+10*t*(t^2-3*u)+14*v) +
        d^2*(15*(t^2-3*u)+5*u) := by positivity
    unfold t u v at h
    convert h using 1
    ring
  · have h : 0 ≤ t*(6*(t^3-4*t*u+9*v)+t*(t^2-3*u)) +
        d*(15*(t^3-4*t*u+9*v)+16*t*(t^2-3*u)+17*v) +
        d^2*(24*(t^2-3*u)+8*u) := by positivity
    unfold t u v at h
    convert h using 1
    ring

/-- Chord between three and four equal nonzero magnitudes,
    multiplied by 27*s² to include s=0. -/
theorem chord (x y z d P g : ℝ) (hxy : y ≤ x) (hyz : z ≤ y)
    (hz : 0 ≤ z) (hd : 0 ≤ d) (hp : 0 ≤ P) (hg : 0 ≤ 2*P+g*sum4 x y z d) :
    let s := sum4 x y z d
    let b := pair4 x y z d
    let c := triple4 x y z d
    let Z := prod4 x y z d
    27*s^2*(P*b+g*c) ≤ (9*P+g*s)*s^4+(288*P+176*g*s)*Z := by
  obtain ⟨h₁,h₂⟩ := factors x y z d hxy hyz hz hd
  dsimp only
  linear_combination (2*P+g*sum4 x y z d)*h₁ + P*h₂

/-- The capped vertex bound, multiplied by 4P. -/
theorem cap (a s U V b P g η : ℝ) (ha : 2*b ≤ a) (hp : 0 ≤ P) (hη : 0 ≤ η) :
    4*P*(P*(a*(s-a)+U+V)+g*(U*(s-a)+V*a)) ≤
    4*P*(P*(s^2/4+U+V)+g*(U+V)*s/2 - η*(4*b-s)/2)+(g*(U-V)-η)^2 := by
  have h := mul_nonneg (mul_nonneg hp hη) (sub_nonneg.mpr ha)
  linear_combination 4*h + sq_nonneg (P*(2*a-s)+g*(U-V)-η)

#print axioms factors
#print axioms chord
#print axioms cap
end
end ResidualChord
