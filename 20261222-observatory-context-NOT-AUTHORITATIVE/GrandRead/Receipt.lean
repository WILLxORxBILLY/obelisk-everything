import Init
set_option autoImplicit false
namespace ObservableReturn
variable {A X S R : Type}

-- Rows X retain original-world identity. A is a recipient choice.
def Separates (post : A → X → S) (log : A → R) :=
  ∀ a b, log a = log b → post a = post b

def Restores (post : A → X → S) (log : A → R) (origin : X → S)
    (undo : R → S → S) :=
  ∀ a x, undo (log a) (post a x) = origin x

def OneToOne (f : S → S) := ∀ x y, f x = f y → x = y

theorem necessary {post : A → X → S} {log : A → R} {origin : X → S}
    {undo : R → S → S} (rev : ∀ r, OneToOne (undo r))
    (h : Restores post log origin undo) : Separates post log := by
  intro a b hab
  funext x
  apply rev (log b)
  rw [← hab, h, hab, h]

theorem sufficient {post : A → X → S} {log : A → R} {origin : X → S}
    (admissible : (S → S) → Prop)
    (recover : ∀ a, ∃ u, admissible u ∧ OneToOne u ∧ ∀ x, u (post a x) = origin x)
    (sectionOf : R → A) (right : ∀ r, log (sectionOf r) = r)
    (sep : Separates post log) :
    ∃ undo, (∀ r, admissible (undo r) ∧ OneToOne (undo r)) ∧
      Restores post log origin undo := by
  let undo := fun r => Classical.choose (recover (sectionOf r))
  have spec := fun r => Classical.choose_spec (recover (sectionOf r))
  refine ⟨undo, fun r => ⟨(spec r).1, (spec r).2.1⟩, ?_⟩
  intro a x
  have heq := sep a (sectionOf (log a)) (right (log a)).symm
  rw [heq]
  exact (spec (log a)).2.2 x

#print axioms necessary
#print axioms sufficient
end ObservableReturn
