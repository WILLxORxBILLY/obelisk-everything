import OrbitScores

/-! The scalar decoder after a balanced triple is aligned.
The alignment geometry, chart and lower bound are documented separately. -/
namespace TiePanel
open OrbitScores
noncomputable section

def readThree (u v x y z : ℝ) :=
  (9/8)*(((x+z-2*y)/u)^2 - ((z-x)/v)^2)

theorem decode (a b j c e m : ℝ) (hu : c+e-2 ≠ 0) (hv : c-e ≠ 0)
    (prodEq : 9*a*b = 2*m) :
    readThree (c+e-2) (c-e) (e*a+c*b+j) (a+b+j) (c*a+e*b+j) = m := by
  have hsum : (e*a+c*b+j+(c*a+e*b+j)-2*(a+b+j))/(c+e-2) = a+b := by
    apply (div_eq_iff hu).mpr
    ring
  have hdiff : (c*a+e*b+j-(e*a+c*b+j))/(c-e) = a-b := by
    apply (div_eq_iff hv).mpr
    ring
  unfold readThree
  rw [hsum,hdiff]
  linarith

theorem product_from_tie (s t f : ℝ) (hs : s ≠ 0) (ht : t ≠ 0) :
    9 * (s*(2/3)/(2*t)) * (t*f/(2*s)) = 2*(3*f/4) := by
  field_simp
  ring

def x := bins 12 4 1 1
def y := bins 24 8 2 2
def z := bins 48 16 4 4

theorem anchors :
    rate x = 1/2 ∧ rate y = 1/2 ∧ rate z = 1/2 ∧
    score x y = 7/6 ∧ score y z = 7/6 ∧ score x z = 7/4 := by
  norm_num [x,y,z,rate,score,bins,total,Counts.q,Fintype.sum_prod_type]

def decoder (p : Counts.Bag) :=
  (9*(score p x + score p z - 2*score p y)^2 - (score p z - score p x)^2)/2

theorem recovered :
    decoder (bins 30 4 1 1) = 7/24 ∧ decoder (bins 6 4 1 1) = 5/8 := by
  norm_num [decoder,x,y,z,score,bins,total,Counts.q,Fintype.sum_prod_type]

/-- Componentwise conformal connection correction for g'=exp(2φ)g.
The acceleration under g is λ(σW − bV), with grad φ = λW.
The result is parallel to V. -/
theorem conformal (l speed b w v : ℝ) :
    Selection.force l speed b w v + 2*l*b*v - speed*(l*w) = l*b*v := by
  unfold Selection.force
  ring
end
end TiePanel
#print axioms TiePanel.decode
#print axioms TiePanel.product_from_tie
#print axioms TiePanel.anchors
#print axioms TiePanel.recovered
#print axioms TiePanel.conformal
