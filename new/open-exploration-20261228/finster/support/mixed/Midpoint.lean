import Mathlib

namespace Mixed

theorem midpoint (t s m : ℝ) :
    m^2+2*t*s*m+t^2+s^2-1 =
    m^2+2*((t+s)/2)^2*m+2*((t+s)/2)^2-1 +
       2*((t-s)/2)^2*(1-m) := by ring

noncomputable def base (x y : ℝ) := (7*(1-x)*(1-y)-47*x*y)/50

theorem shift (t s : ℝ) :
    let u := ((t+s)/2)^2
    let h := ((t-s)/2)^2
    base (t^2) (s^2) = base u u+h*(8*u/5-7/25-4*h/5) := by
  dsimp [base]
  ring

theorem small (u h : ℝ) (hu : u ≤ 249/1000) (hh : 0 ≤ h) (le : h ≤ u) :
    h/1000 < 7/50-7/25*(u+h)-4/5*(u-h)^2 := by
  have h1 : (u-h)^2 ≤ 249/1000*(u-h) := by nlinarith
  linarith

theorem large (u h : ℝ) (hu : 249/1000 ≤ u) (hh : h ≤ 1/4)
    (hs : 8*u/5-7/25-4*h/5 ≤ 1/1000) :
    h/1000 < 43/25*(u+h)-33/50-4/5*(u-h)^2 := by
  have h1 : u-h ≤ 103/1000 := by linarith
  have h2 : (u-h)^2 ≤ (103/1000 : ℝ)^2 := by nlinarith
  linarith

theorem endpoint (v a b x : ℝ) (h : 1/2 ≤ v) (ha : 0 ≤ a)
    (hb : 0 ≤ b) (hx : 0 ≤ x) (hy : x ≤ 1) :
    0 ≤ (1-x)*a+x*b+(v-1/2)*x*(1-x) := by
  have he : 0 ≤ 1-x := by linarith
  have hf : 0 ≤ v-1/2 := by linarith
  positivity

#print axioms midpoint
#print axioms shift
#print axioms small
#print axioms large
#print axioms endpoint
end Mixed
