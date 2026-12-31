import Std

namespace Aperture
-- Polynomial identities over exact integers, before any division.
def area (x y a b : Int) := x*b - y*a

theorem pivot (p x y q a b : Int) :
    p * area x y a b = x * area p y q b - y * area p x q a := by
  unfold area
  grind

theorem context (x y a b t : Int) :
    area x y (a-t*x) (b-t*y) = area x y a b := by
  unfold area
  grind

theorem foldDet (x y a b : Int) :
    (x*b + y*a)^2 - 4*(x*a)*(y*b) = (area x y a b)^2 := by
  unfold area
  grind

theorem normSplit (x y a b : Int) :
    (x*a + y*b)^2 + (area x y a b)^2 = (x^2+y^2)*(a^2+b^2) := by
  unfold area
  grind

theorem ratioRoots (x y a b t : Int) :
    (y*b)*t^2 - area x y a b*t - (x*a) =
      (y*t-x)*(b*t+a) := by
  unfold area
  grind

theorem wedgeSwap (x y a b : Int) : area a b x y = -area x y a b := by
  unfold area
  grind

theorem xor_product (x y a b : Bool) :
    ((x && b) ^^ (y && a)) =
      (((x && b) && !(y && a)) ^^ ((y && a) && !(x && b))) := by
  cases x <;> cases y <;> cases a <;> cases b <;> rfl

theorem lost {W R T : Type} (r : W → R) (t : W → T) (x y : W)
    (same : r x = r y) (diff : t x ≠ t y) :
    ¬ ∃ f : R → T, ∀ w, f (r w) = t w := by
  rintro ⟨f,h⟩
  exact diff ((h x).symm.trans ((congrArg f same).trans (h y)))

-- A five-arm cycle. The first arm is visible now and any arm can be asked later.
abbrev State := Bool × Bool × Bool × Bool × Bool × Bool
def shift (s : State) : State :=
  (s.1,s.2.2.1,s.2.2.2.1,s.2.2.2.2.1,s.2.2.2.2.2,s.2.1)
def undo (s : State) : State :=
  (s.1,s.2.2.2.2.2,s.2.1,s.2.2.1,s.2.2.2.1,s.2.2.2.2.1)
def now (s : State) := (s.1,s.2.1)
def roll (s : State) := (s.2.1,s.2.2.2.2.2)
def groupRead (s : State) := (s.1,s.2.1,s.2.2.1)
theorem reversed (s : State) : undo (shift s) = s ∧ shift (undo s) = s := ⟨rfl,rfl⟩
theorem delayed :
    ∃ s t, roll s = roll t ∧ groupRead s = groupRead t ∧
      now (shift (shift s)) ≠ now (shift (shift t)) := by
  exact ⟨(false,false,false,false,false,false),(false,false,false,true,false,false),
    rfl,rfl,by decide⟩
def trace5 (s : State) : State :=
  ((now s).1,(now s).2,(now (shift s)).2,(now (shift (shift s))).2,
   (now (shift (shift (shift s)))).2,(now (shift (shift (shift (shift s))))).2)
theorem continuation (s t : State) (h : trace5 s = trace5 t) : s = t := h

#print axioms pivot
#print axioms context
#print axioms foldDet
#print axioms normSplit
#print axioms ratioRoots
#print axioms wedgeSwap
#print axioms xor_product
#print axioms lost
#print axioms reversed
#print axioms delayed
#print axioms continuation
end Aperture
