import Erasure

/- The preparation pair may have two different directions. Only their dot
product enters a uniform-axis comparison. Calibration is sufficient. -/
namespace Anon.Fan
open Anon Anon.Corner Word Obelisk Forcing Pooled
noncomputable section
set_option autoImplicit false

def separatedRead (w : Device) (u v : Dir) (x y : ℝ) :=
  ∑ j, kernel w j (x*u.v j) (y*v.v j)

theorem orthogonal (w : Device) (a b : ℝ) :
    let g := separatedRead w (axis 0) (axis 1)
    g b b + g a a = g b a + g a b := by
  dsimp only [separatedRead]
  simp [Fin.sum_univ_three,axis]
  ring

def byName (a b : ℝ) (g : ℝ → ℝ → ℝ) (s : Word) : ℝ :=
  mean (fun t => g (point a b t.1).1 (point a b t.1).2) (s,axis 0)

/-- Each card is still paired, but perpendicular preparations defeat every
randomized output channel built from the nine original settings. -/
theorem no_alignment (w : Device) (a b : ℝ) :
    ¬ Recovers (byName a b (separatedRead w (axis 0) (axis 1))) fraction := by
  intro recov
  have e : byName a b (separatedRead w (axis 0) (axis 1)) bacc =
      byName a b (separatedRead w (axis 0) (axis 1)) iccc := by
    simp only [byName,mean,labels,point]
    linarith only [orthogonal w a b]
  have eq := (recovery_iff_constant_on_fibres _ _).mp recov _ _ e
  rw [gap.1,gap.2] at eq
  norm_num at eq

def dot (u v : Dir) := ∑ j, u.v j * v.v j

def pairRate (x y : ℝ) (u v : Dir) :=
  (∑ j, other (x*u.v j) (y*v.v j)) / 3

theorem cross_rate (x y : ℝ) (u v : Dir) :
    pairRate x y u v = 1/2 - x*y*dot u v/6 := by
  simp only [pairRate,dot,other,Fin.sum_univ_three]
  ring

theorem self_rate (x : ℝ) (u : Dir) :
    pairRate x x u u = 1/2 - x^2/6 := by
  rw [cross_rate,show dot u u = 1 by simpa [dot,pow_two] using u.unit]
  ring

def tuned (a b t x y : ℝ) (u v : Dir) :=
  (pairRate x y u v + t*b/(a+b)*(1-pairRate x x u u)
    + t*a/(a+b)*(1-pairRate y y v v))/(1+t)

theorem calibrated_dot {a b t : ℝ} {u v : Dir} (ha : 0 < a) (hab : a < b)
    (ht : 0 < t) (he : dot u v = t) (x y : ℝ) :
    tuned a b t x y u v =
    1/2 + t * (x-y)*(b*x-a*y)/(6*(1+t)*(a+b)) := by
  have hab' : a + b ≠ 0 := by linarith
  have ht' : 1 + t ≠ 0 := by linarith
  unfold tuned
  rw [self_rate,self_rate,cross_rate,he]
  field_simp
  ring

theorem tuned_corners {a b t : ℝ} {u v : Dir} (ha : 0 < a) (hab : a < b)
    (ht : 0 < t) (he : dot u v = t) (c : Corner) :
    tuned a b t (point a b c).1 (point a b c).2 u v =
      1/2 + t*(b-a)^2/(6*(1+t)) * inside (c,u) := by
  have hab' : a + b ≠ 0 := by linarith
  have ht' : 1 + t ≠ 0 := by linarith
  rw [calibrated_dot ha hab ht he]
  cases c <;> simp only [point,inside] <;> field_simp <;> ring
end
end Anon.Fan
#print axioms Anon.Fan.no_alignment
#print axioms Anon.Fan.tuned_corners
