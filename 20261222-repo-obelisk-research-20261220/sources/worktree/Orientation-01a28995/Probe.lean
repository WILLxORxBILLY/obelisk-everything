import Obelisk
namespace Orientation
abbrev X := Fin 6
def opp (x : X) : X := if x.val % 2 = 0 then x+1 else x-1
def nxt (x : X) : X := if x.val % 2 = 0 then x+4 else x+2
def legal (x y : X) : Bool := x.val / 2 != y.val / 2
-- The two partners on the axis of nxt(nxt x) both yield nxt x.
def f (x y : X) : X :=
 if legal x y then
   if y = nxt x then opp (nxt (nxt x))
   else if y = opp (nxt x) then nxt (nxt x)
   else nxt x
 else y
theorem law : ∀ x y, legal x y = true →
  legal x (f x y) = true ∧ legal y (f x y) = true ∧ f y x = opp (f x y) := by
 decide +kernel
theorem repeated : ∀ x y, legal x y = true →
  f x y = f x (opp y) → f x y = nxt x := by decide +kernel
theorem witness : ∀ x, legal x (nxt (nxt x)) = true ∧
  f x (nxt (nxt x)) = nxt x ∧ f x (opp (nxt (nxt x))) = nxt x := by decide +kernel
theorem covers : ∀ x y, y = x ∨ y = opp x ∨ y = nxt x ∨ y = opp (nxt x) ∨
 y = nxt (nxt x) ∨ y = opp (nxt (nxt x)) := by decide +kernel
theorem rigid (p : X → X) (o : ∀ x, p (opp x) = opp (p x))
 (l : ∀ x y, legal (p x) (p y) = legal x y)
 (m : ∀ x y, p (f x y) = f (p x) (p y)) (x : X) (h : p x = x) : ∀ y, p y = y := by
 have step (a : X) : p (nxt a) = nxt (p a) := by
  obtain ⟨u,v,w⟩ := witness a
  have eq := repeated (p a) (p (nxt (nxt a))) ((l _ _).trans u)
  rw [← o, ← m, ← m, v, w] at eq
  exact eq rfl
 intro y
 rcases covers x y with rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [o,step,h]
theorem loss : f 0 2 ≠ f 2 0 ∧ f (f 0 2) 2 = f (f 2 0) 2 ∧
 f (f 0 2) 0 ≠ f (f 2 0) 0 := by decide +kernel
#print axioms law
#print axioms rigid
#print axioms loss
end Orientation

namespace Orientation
theorem localStep : ∀ x, f x (opp (nxt x)) = nxt (nxt x) := by decide +kernel
theorem oneRow (p : X → X) (o : ∀ x, p (opp x) = opp (p x))
 (x : X) (h : p x = x) (l : ∀ y, legal x (p y) = legal x y)
 (m : ∀ y, p (f x y) = f x (p y)) : ∀ y, p y = y := by
 obtain ⟨u,v,w⟩ := witness x
 have eq := repeated x (p (nxt (nxt x))) ((l _).trans u)
 rw [← o, ← m, ← m, v, w] at eq
 have b := eq rfl
 have c := m (opp (nxt x))
 rw [localStep, o, b, localStep] at c
 intro y
 rcases covers x y with rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [o,h,b,c]
#print axioms oneRow
end Orientation
