import Std
namespace ContinuityPanel

/-- D=T-R and E=T-2R+S. The leakage l is a squared length. -/
theorem split (T z c l : Rat) :
    let R := T - (1-c)*z
    let S := T - (1-c*c)*z + l
    z * (T - 2*R + S) - (T-R)^2 = z*l := by
  dsimp
  grind

theorem summed (T x y e f a b l k : Rat)
    (t : T=x+y) (h : y*e-a^2=y*l) (g : x*f-b^2=x*k) :
    (T*e*f - a^2*f - b^2*e) = y*l*f + x*k*e := by
  grind

theorem clip (a b u v : Rat) (eq : u*(a+b)=b) (eq' : v*(a+b)=b)
    (g : a+b ≠ 0) : u=v := by
  grind

theorem sameAxis (x c : Rat) :
    let r := x + c*(1-x)
    let s := 1-x+c*x
    (2-r-s)*x = 1-s := by
  dsimp
  grind

theorem supportPoly (a b u v s : Rat) :
    let w := 1-u^2-v^2
    (1-u^2)*a^2+(1-v^2)*b^2+(w+2*u*v)*a*b+w*s =
    (a*v+b*u)^2 + w*(a^2+b^2+a*b+s) := by
  dsimp
  grind

theorem upperAxis (c : Rat) :
    c^2 + 2*((1-c^2)/2)^2=(1+c^4)/2 := by
  grind

/-- In the level-4 sector bank, b and c name the source and
    restored sectors. The extra record uses the active quarter. -/
def sector (b c : Fin 4) : Int := if b=c then -2 else 0

theorem separate : ∀ b c : Fin 4, sector b c = -2 ↔ b=c := by
  decide +kernel

theorem ordinaryFails :
    ¬∃ f : Int → Int → Int → Int → Int → Int → Bool,
    ∀ b c : Fin 4, f 2 2 8 1 2 0 = decide (b=c) := by
  rintro ⟨f,h⟩
  have a := h 0 0
  have b := h 0 1
  rw [a] at b
  revert b
  decide +kernel

#print axioms split
#print axioms summed
#print axioms clip
#print axioms sameAxis
#print axioms supportPoly
#print axioms upperAxis
#print axioms separate
#print axioms ordinaryFails
end ContinuityPanel
