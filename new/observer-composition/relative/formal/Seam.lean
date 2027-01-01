import Std
set_option autoImplicit false

namespace Seam47
local infixl:60 " ⊻ " => Bool.xor

/- Contract every stretch of uniquely determined transport to one local frame.
   The first frame is a, and xs lists all subsequent choices of orientation.
   This lemma concerns the interface returning the true adjacent differences. -/
def seams (a : Bool) : List Bool → List Bool
  | [] => []
  | b :: xs => (a ⊻ b) :: seams b xs

def glue (a : Bool) : List Bool → List Bool
  | [] => []
  | d :: ds => (a ⊻ d) :: glue (a ⊻ d) ds

def endpoint (a : Bool) : List Bool → Bool
  | [] => a
  | b :: xs => endpoint b xs

def parity : List Bool → Bool
  | [] => false
  | d :: ds => d ⊻ parity ds

theorem lengths (a : Bool) (xs : List Bool) :
    (glue a xs).length = xs.length ∧ (seams a xs).length = xs.length := by
  induction xs generalizing a with
  | nil => exact ⟨rfl, rfl⟩
  | cons b xs ih =>
    exact ⟨congrArg Nat.succ (ih (a ⊻ b)).1, congrArg Nat.succ (ih b).2⟩

theorem read_glue (a : Bool) (ds : List Bool) : seams a (glue a ds) = ds := by
  induction ds generalizing a with
  | nil => rfl
  | cons d ds ih =>
    simp only [glue, seams, ih]
    cases a <;> cases d <;> rfl

theorem glue_read (a : Bool) (xs : List Bool) : glue a (seams a xs) = xs := by
  induction xs generalizing a with
  | nil => rfl
  | cons b xs ih =>
    have h : a ⊻ (a ⊻ b) = b := by cases a <;> cases b <;> rfl
    simp only [seams, glue, h, ih]

theorem fixed_start (a : Bool) (xs ds : List Bool) :
    seams a xs = ds ↔ xs = glue a ds := by
  constructor
  · intro h
    rw [← h, glue_read]
  · intro h
    rw [h, read_glue]

theorem global_flip (a : Bool) (xs : List Bool) :
    seams (!a) (xs.map Bool.not) = seams a xs := by
  induction xs generalizing a with
  | nil => rfl
  | cons b xs ih =>
    simp only [List.map_cons, seams, ih]
    cases a <;> cases b <;> rfl

theorem fibre (a b : Bool) (xs ys : List Bool) :
    seams b ys = seams a xs ↔
      (b = a ∧ ys = xs) ∨ (b = !a ∧ ys = xs.map Bool.not) := by
  constructor
  · intro h
    have split : b = a ∨ b = !a := by cases a <;> cases b <;> decide
    rcases split with e | e
    · subst b
      exact .inl ⟨rfl, ((fixed_start _ _ _).mp h).trans (glue_read a xs)⟩
    · subst b
      rw [← global_flip a xs] at h
      exact .inr ⟨rfl, ((fixed_start _ _ _).mp h).trans (glue_read _ _)⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · exact global_flip _ _

theorem end_parity (a : Bool) (ds : List Bool) :
    endpoint a (glue a ds) = (a ⊻ parity ds) := by
  induction ds generalizing a with
  | nil => cases a <;> rfl
  | cons d ds ih =>
    simp only [glue, endpoint, ih, parity]
    cases a <;> cases d <;> cases parity ds <;> rfl

theorem same_end (a : Bool) (ds es : List Bool) :
    endpoint a (glue a ds) = endpoint a (glue a es) ↔ parity ds = parity es := by
  rw [end_parity, end_parity]
  cases a <;> cases parity ds <;> cases parity es <;> decide

theorem missing_link (a : Bool) (before after : List Bool) :
    endpoint a (glue a (before ++ false :: after)) ≠
    endpoint a (glue a (before ++ true :: after)) := by
  induction before generalizing a with
  | nil =>
    rw [end_parity, end_parity]
    simp only [List.nil_append, parity]
    cases a <;> cases parity after <;> decide
  | cons d ds ih => exact ih (a ⊻ d)

#print axioms lengths
#print axioms read_glue
#print axioms glue_read
#print axioms fixed_start
#print axioms global_flip
#print axioms fibre
#print axioms end_parity
#print axioms same_end
#print axioms missing_link

end Seam47
