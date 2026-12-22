import Init
namespace Direction
variable {X : Type} (D : X → X → Bool) (I : X → X)
def back (x : X) := I (I (I x))
def yes (x : X) := if D x (I x) then I x else back I x
def no (x : X) := if D x (I x) then back I x else I x
variable (symm : ∀ x y, D x y = D y x)
    (flip : ∀ x y, D x (I (I y)) = !(D x y)) (four : ∀ x, I (I (I (I x))) = x)
include four in
theorem inverse (x : X) : I (back I x) = x ∧ back I (I x) = x :=
  ⟨four x, four x⟩
include flip in
theorem opposite (x : X) : D x (back I x) = !(D x (I x)) := flip x (I x)
include symm flip in
theorem alternating (x : X) : D (I x) (I (I x)) = !(D x (I x)) := by
  rw [flip, symm (I x) x]
include symm flip four in
theorem retrace (x : X) : yes D I (yes D I x) = x ∧ no D I (no D I x) = x := by
  have a := alternating D I symm flip x
  have b : D (back I x) x = !(D x (I x)) := by
    rw [symm, opposite D I flip]
  cases e : D x (I x) <;>
    simp [yes,no,e,a,b,(inverse I four x).1,(inverse I four x).2]
include symm flip in
theorem no_fixed_sign (x : X) (h : D x (I x) = D (I x) (I (I x))) : False := by
  rw [alternating D I symm flip x] at h
  cases e : D x (I x) <;> simp [e] at h
#print axioms inverse
#print axioms opposite
#print axioms alternating
#print axioms retrace
#print axioms no_fixed_sign
end Direction
