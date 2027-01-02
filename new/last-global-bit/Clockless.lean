import Std
namespace Clockless

-- A case is a record representative together with its invisible binary lift.
-- p i is B(c,z_i). q i j is B(z_i,z_j).
variable {R : Type}
structure Frame (R : Type) where
  p : R → Bool
  q : R → R → Bool
  self : ∀ i, q i i = false

variable (F : Frame R)
abbrev State (R : Type) := R × Bool
def flip (x : State R) : State R := (x.1,!x.2)

def hot (x y : State R) : Bool :=
  xor (F.q x.1 y.1) (xor (x.2 && F.p y.1) (y.2 && F.p x.1))

theorem within (i : R) (a b : Bool) :
    hot F (i,a) (i,b) = true ↔ F.p i = true ∧ b = (!a) := by
  simp only [hot,F.self]
  cases a <;> cases b <;> cases F.p i <;> decide

-- The list records only new symbols after the initial one.
-- The Boolean says whether the first effective act is the invisible one.
inductive Path : State R → State R → List R → Bool → Prop
  | empty (x) : Path x x [] false
  | hidden {x y l flag} (can : F.p x.1 = true)
      (rest : Path (flip x) y l flag) : Path x y l true
  | visible {x z y l flag} (ne : x.1 ≠ z.1) (hit : hot F x z = true)
      (rest : Path z y l flag) : Path x y (z.1 :: l) false

theorem eraseOrSlide {x z : State R} (can : F.p x.1 = true)
    (hit : hot F (flip x) z = true) :
    (F.p z.1 = false ∧ hot F x z = true) ∨
    (F.p z.1 = true ∧ hot F x (flip z) = true) := by
  unfold hot at *
  simp only [flip,can] at *
  cases hx : x.2 <;> cases hz : z.2 <;> cases hp : F.p z.1 <;>
    cases h : F.q x.1 z.1 <;> simp_all

theorem noForcedHidden {x y : State R} {l : List R} {flag : Bool}
    (h : Path F x y l flag) (nonempty : l ≠ []) : Path F x y l false := by
  induction h with
  | empty => exact False.elim (nonempty rfl)
  | visible ne hit rest => exact .visible ne hit rest
  | hidden can rest ih =>
    cases ih nonempty with
    | empty => exact False.elim (nonempty rfl)
    | @visible _ z _ _ _ ne hit tail =>
      rcases eraseOrSlide F can hit with ⟨_,h⟩ | ⟨p,h⟩
      · exact .visible ne h tail
      · have back : flip (flip z) = z := by simp [flip]
        have rev := Path.hidden (F := F) (x := flip z) p (by rw [back]; exact tail : Path F (flip (flip z)) _ _ _)
        exact Path.visible (z := flip z) ne h rev

theorem forcedFirst {x y : State R} {l : List R} (live : ∃ b, Path F x y l b) :
    (∀ b, Path F x y l b → b = true) ↔ l = [] ∧ x ≠ y := by
  constructor
  · intro forced
    obtain ⟨b,h⟩ := live
    have nil : l = [] := by
      apply Classical.byContradiction
      intro ne
      have bad := forced false (noForcedHidden F h ne)
      contradiction
    subst l
    refine ⟨rfl,?_⟩
    intro e
    subst y
    have bad := forced false (.empty _)
    contradiction
  · rintro ⟨rfl,ne⟩ b path
    cases path with
    | empty => exact False.elim (ne rfl)
    | hidden => rfl

#print axioms within
#print axioms eraseOrSlide
#print axioms noForcedHidden
#print axioms forcedFirst
end Clockless
