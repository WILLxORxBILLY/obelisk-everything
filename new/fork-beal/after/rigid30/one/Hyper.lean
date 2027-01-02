import Std
namespace Hyper30

def auxB (a b c y : Bool) := c && (((!a) && (!b)) ^^ y)
def auxC (a b c y : Bool) :=
  y && (((!a) && (!b)) ^^ auxB a b c y ^^ c)

theorem point (a b c y : Bool) :
    auxC a b c y = ((!a) && (!b) && (!c) && y) := by
  cases a <;> cases b <;> cases c <;> cases y <;> rfl

theorem pair (u v C D : Bool) :
    (C ^^ (u && (v ^^ C)) ^^ D) =
      ((u && v) ^^ ((!u) && C) ^^ D) := by
  cases u <;> cases v <;> cases C <;> cases D <;> rfl

theorem nested (c₀ c₁ w₀ w₁ t : Bool) :
    (((c₀ && w₀) ^^ (c₁ && w₁)) ^^
     ((c₀ && (w₀ ^^ t)) ^^ (c₁ && (w₁ ^^ t)))) =
    ((c₀ ^^ c₁) && t) := by
  cases c₀ <;> cases c₁ <;> cases w₀ <;> cases w₁ <;> cases t <;> rfl

theorem mismatch {V : Type} (f g : V → Bool) (shift : V → V) (z w : V)
    (atZ : f z = g z) (atD : f (shift z) ≠ g (shift z))
    (atW : f w = g w) (atV : f (shift w) = g (shift w))
    (h : ∀ a b, ((f a ^^ g a) ^^ (f (shift a) ^^ g (shift a))) =
                ((f b ^^ g b) ^^ (f (shift b) ^^ g (shift b)))) : False := by
  have k := h z w
  rw [atZ, atW, atV] at k
  simp at k
  exact atD k

end Hyper30
#print axioms Hyper30.point
#print axioms Hyper30.pair
#print axioms Hyper30.nested
#print axioms Hyper30.mismatch

namespace Hyper30

theorem allerr (a b c y h : Bool)
    (legal : c = true ∨ ((a = false ∧ b = false) ∧ (h = true ∨ y = false)) ∨ ((a = true ∨ b = true) ∧ h = false)) :
    (c ^^ (h && y) ^^ (c && (((!a) && (!b)) ^^ y ^^ (h && y)))) =
      (c ^^ auxB a b c y ^^ auxC a b c y) := by
  cases a <;> cases b <;> cases c <;> cases y <;> cases h <;>
    first | rfl | simp at legal

theorem noerr (z₁ z₂ z₃ y h : Bool)
    (legal : (z₁ ^^ z₂ ^^ z₃) = true ∨
      (z₁ = z₃ ∧ z₂ = z₃) ∨ h = false) :
    ((z₁ ^^ z₂ ^^ y) ^^ (((z₁ && y) ^^ z₃) &&
      (((z₁ ^^ z₂ ^^ z₃) && (z₂ ^^ y ^^ h)) ^^ z₃ ^^ y ^^ h))) =
      ((z₁ ^^ z₂ ^^ z₃) ^^ auxB (z₁ ^^ z₃) (z₂ ^^ z₃) (z₁ ^^ z₂ ^^ z₃) y ^^
       auxC (z₁ ^^ z₃) (z₂ ^^ z₃) (z₁ ^^ z₂ ^^ z₃) y) := by
  cases z₁ <;> cases z₂ <;> cases z₃ <;> cases y <;> cases h <;>
    first | rfl | simp at legal

theorem missing (u v r : Bool)
    (a : (((!u) && v) ^^ r) = false)
    (b : ((u && (!v)) ^^ r) = false)
    (c : (((!u) && (!v)) ^^ r) = false) :
    u = true ∧ v = true ∧ r = false := by
  cases u <;> cases v <;> cases r <;> simp_all

end Hyper30
#print axioms Hyper30.allerr
#print axioms Hyper30.noerr
#print axioms Hyper30.missing
