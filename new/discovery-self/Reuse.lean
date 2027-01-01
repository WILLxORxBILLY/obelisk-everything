import Chain
open ObeliskChain
namespace SelfUse
variable {V R : Type} (C : Comparison V)

-- Even just respecting positive edges forces all profile distinctions under fusion.
theorem separates (r : V → R)
    (reuse : ∀ x y a, r x = r y → r (C.add x a) = r (C.add y a))
    (sound : ∀ x y, r x = r y → C.B x y = false)
    (x y : V) (eq : r x = r y) : ∀ z, C.B x z = C.B y z := by
  intro z
  have h := sound _ _ (reuse x y z eq)
  rw [C.B_add_left,C.B_add_right,C.B_add_right,C.B_self,sound x y eq,C.B_symm z y] at h
  cases a : C.B x z <;> cases b : C.B y z <;> simp_all

theorem faithful (sep : ∀ x, (∀ s, C.B s x = false) → x = C.zero)
    (r : V → R)
    (reuse : ∀ x y a, r x = r y → r (C.add x a) = r (C.add y a))
    (sound : ∀ x y, r x = r y → C.B x y = false)
    (x y : V) (eq : r x = r y) : x = y := by
  have h := separates C r reuse sound x y eq
  have e : C.add x y = C.zero := by
    apply sep
    intro z
    rw [C.B_add_right,C.B_symm z x,C.B_symm z y,h]
    simp
  have d := C.add_cancel_left x y
  rw [e,C.add_zero] at d
  exact d

-- The distinction at a successful fusion is also comparison of adjacent states.
theorem adjacent (x a : V) : C.B x (C.add x a) = C.B x a := by
  simp [C.B_add_right,C.B_self]

-- A tested comparison already exhibits both truth values.
theorem positive_varies (x a : V) (e : C.B x a = true) :
    C.B x x ≠ C.B x a := by simp [C.B_self,e]
end SelfUse
#print axioms SelfUse.separates
#print axioms SelfUse.faithful
#print axioms SelfUse.adjacent
#print axioms SelfUse.positive_varies
