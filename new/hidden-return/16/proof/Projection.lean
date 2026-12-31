import OneWait
namespace Projection16

theorem reflected (r : Int → Rat)
    (same : ∀ h, r (h-1)-r h = r (-h-1)-r (-h)) (h : Int) :
    r h + r (-h-1) = r (h-1) + r (-(h-1)-1) := by
  have a := same h
  rw [show -(h-1)-1 = -h by omega]
  grind

theorem balance (g c i energy lag : Rat)
    (h : g+c=0) (j : g-c= -energy) (k : c-i= -lag) :
    2*c=energy ∧ 2*g= -energy ∧ i=c+lag := by grind

theorem fractionBound (a b : Rat) :
    a*(1-a)+b*(1-b)-(a+b)*(1-(a+b))=2*a*b ∧
    a*(1-a)+b*(1-b)-(a+b-1)*(2-a-b)=2*(1-a)*(1-b) := by grind

theorem loss (c g cost err t2 : Rat)
    (gap : cost ≥ 8*t2/5-err) (eq : c-g ≥ cost-t2/10) (shrink : err ≤ t2/4)
    (pos : 0<t2) : c-g > t2 := by grind

#print axioms reflected
#print axioms balance
#print axioms fractionBound
#print axioms loss
end Projection16
