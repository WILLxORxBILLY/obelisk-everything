import Mathlib
namespace ExteriorMark

theorem intervention (a b p : ℝ) :
    p*a^2+(1-p)*b^2-(p*a+(1-p)*b)^2=p*(1-p)*(a-b)^2 := by ring

theorem nontrivial (a b p : ℝ) (lo : 0 < p) (hi : p < 1) (hne : a ≠ b) :
    (p*a+(1-p)*b)^2 < p*a^2+(1-p)*b^2 := by
  have h1 := sub_pos.mpr hi
  have h2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
  apply sub_pos.mp
  rw [intervention]
  positivity

theorem hingeInteraction (e d f g c : ℝ) :
    6/5*((e-d)/2)*((f-g)/2) -
      (c+3/10)*(((e-d)/2)*f+((f-g)/2)*e)
    = 3/10*d*g-c*e*f+(c-3/10)/2*(d*f+e*g) := by ring

theorem triangle (z : Fin 6 → Fin 6 → ℝ)
    (hz : ∀ i j k, z i j + z j k = z i k) :
    ∃ t : Fin 6 → ℝ, ∀ i j, z i j = t i - t j := by
  refine ⟨fun i => z i 0, ?_⟩
  intro i j
  exact eq_sub_of_add_eq (hz i j 0)

theorem vertices (a b c d x y : ℝ)
    :
  (1-x)*(1-y)*a+x*(1-y)*b+(1-x)*y*c+x*y*d =
  a+(b-a)*x+(c-a)*y+(a-b-c+d)*x*y := by ring

theorem width (a b c d e : ℝ) (hc : c>0) (ha : a>0) (hb : b>0) (hd : 2*a < d)
    (hw : 2*b-e < c) (hsmall : c<a+b) :
    -(d:ℝ)<b-a ∧ b-a < e ∧ 2*b-c<e ∧ 2*a-c<d+c := by
  constructor
  · linarith
  constructor
  · linarith
  constructor
  · linarith
  · linarith

theorem cocycle (a b c : ℝ) :
    (a-b)+(b-c)+(c-a)=0 := by ring

theorem strictOrder (q r s u : ℝ) (hu : 0 < u) (hq : q < -23/1000)
    (hr : -7/1000 < r) (hr' : r < 2/10000) (hs : 1/1000 < s) :
    u*q < u*r ∧ u*r < u*s := by
  exact ⟨mul_lt_mul_of_pos_left (by linarith) hu,
    mul_lt_mul_of_pos_left (by linarith) hu⟩

theorem nonnegative (r : ℝ) (lo : 0 < r) (hi : r ≤ 1/40) :
    0 < 3*r/64-r^2/16 := by nlinarith

theorem transition :
    (13/18:ℝ)*(-1/1456)+(5/18)*(1/560)=0 := by norm_num

theorem sameMapPriceChange (b g c : ℝ)
    (hb : b ≤ 1/1000000) (hg : g ≤ 9/1000) (hc : c ≤ 3/10) :
    (b/12+c/36)*(690677552565/18014398509481984)
    + (b/10+g/4+3*c/20-3/20)*(1013840953125/18014398509481984)
    - c/10*(288547303275/18014398509481984) < -59/10000000 := by
  linarith

end ExteriorMark
#print axioms ExteriorMark.intervention
#print axioms ExteriorMark.nontrivial
#print axioms ExteriorMark.hingeInteraction
#print axioms ExteriorMark.triangle
#print axioms ExteriorMark.vertices
#print axioms ExteriorMark.width
#print axioms ExteriorMark.cocycle
#print axioms ExteriorMark.strictOrder
#print axioms ExteriorMark.nonnegative
#print axioms ExteriorMark.transition
#print axioms ExteriorMark.sameMapPriceChange
