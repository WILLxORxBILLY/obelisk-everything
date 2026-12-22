import SixMinimum

/-! Additional reading. Lift the reversible basis update by its
permutation matrix, with no additional phases. Matrices use exact real
rational entries. A block is indexed by two field basis labels and
has the two boundary indices left open. -/
namespace TwistStudy.Memory.Auxiliary.Back
open Joint Return
abbrev Block := Bool → Bool → Rat
abbrev Matrix (F : Type) := F → F → Rat
abbrev JointState (F : Type) := F → F → Block
def trace (D : Block) := D false false + D true true
def contrast (D : Block) := D false true + D true false
def sameBlock (D E : Block) := trace D = trace E ∧ contrast D = contrast E
def basis (b : Bool) : Block := fun i j => if i = b ∧ j = b then 1 else 0
def even : Block := fun _ _ => 1/2
def odd : Block := fun i j => if i = j then 1/2 else -1/2
def shift (l r : Bool) (D : Block) : Block := fun i j => D (i ^^ l) (j ^^ r)
def scale (r : Rat) (D : Block) : Block := fun i j => r * D i j
def add (D E : Block) : Block := fun i j => D i j + E i j
def transpose (D : Block) : Block := fun i j => D j i

theorem tr_shift (D : Block) (l r : Bool) :
    trace (shift l r D) = if l = r then trace D else contrast D := by
  cases l <;> cases r <;> simp [trace,shift,contrast,Rat.add_comm]

theorem co_shift (D : Block) (l r : Bool) :
    contrast (shift l r D) = if l = r then contrast D else trace D := by
  cases l <;> cases r <;> simp [trace,shift,contrast,Rat.add_comm]

theorem scaled (r : Rat) (D : Block) :
    trace (scale r D) = r * trace D ∧ contrast (scale r D) = r * contrast D := by
  simp [trace,scale,contrast,Rat.mul_add]

variable {F : Type} {m : Machine} {d : Update}
def product (Y : Matrix F) (D : Block) : JointState F := fun i j => scale (Y i j) D
def reduce (ρ : JointState F) : Matrix F := fun i j => trace (ρ i j)
-- At output labels corresponding to input labels i,j, the block has
-- undergone one boundary permutation on each of its two indices.
def controlled (f : F → Bool) (ρ : JointState F) : JointState F :=
  fun i j => shift (f i) (f j) (ρ i j)

theorem reduced (Y : Matrix F) (D : Block) (f : F → Bool) (i j : F) :
    reduce (controlled f (product Y D)) i j =
      Y i j * (if f i = f j then trace D else contrast D) := by
  simp only [reduce,controlled,product,tr_shift,(scaled _ _).1,(scaled _ _).2]
  split <;> rfl

theorem injective_word (m : Machine) (w : Path) (y z : X)
    (h : Joint.actual m y w = Joint.actual m z w) : y = z := by
  induction w with
  | nil => exact h
  | cons i w ih =>
    rw [Joint.actual,Joint.actual] at h
    apply ih
    split at h
    · exact m.p.2.1 _ _ h
    · split at h
      · exact m.q.2.1 _ _ h
      · exact m.r.2.1 _ _ h

theorem inverse_word (ok : m.Test) (w : Path) (y : X) :
    Joint.actual m (Joint.actual m y w) (w ++ w ++ w) = y := by
  rw [← at_append]
  apply (same m ok y _ []).mpr
  simp only [(Joint.append false (wired false) _ _).1]
  exact (unitG (home w)).2.2.1

def undo (m : Machine) (w : Path) (y : X) := Joint.actual m y (w ++ w ++ w)
def pull (m : Machine) (d : Update) (w : Path) (ρ : JointState X) : JointState X :=
  fun i j r s => ρ (undo m w i) (undo m w j)
    (feed m (undo m w i) d r w) (feed m (undo m w j) d s w)

theorem pull_block (ok : m.Test) (form : Toggles d) (w : Path) (ρ : JointState X)
    (y z : X) :
    pull m d w ρ (Joint.actual m y w) (Joint.actual m z w) =
      controlled (toggleAt m d w) ρ y z := by
  funext i j
  simp only [pull,undo,inverse_word ok,toggle_word m form,controlled,shift]

theorem distinct (m : Machine) (d : Update) (y : X) (w : Path)
    (e : splitAt m d y w = true) : y ≠ Joint.actual m y w := by
  intro h; unfold splitAt at e; rw [← h] at e; simp at e

-- A balanced superposition on two distinct field labels.
noncomputable def arms (y z : F) : Matrix F := by
  classical
  exact fun i j => if (i = y ∨ i = z) ∧ (j = y ∨ j = z) then 1/2 else 0
def plus (Y : Matrix F) (i j : F) := (Y i i + Y i j + Y j i + Y j j)/2
noncomputable def test (m : Machine) (d : Update) (y : X) (w : Path) (D : Block) :=
  let z := Joint.actual m y w
  plus (reduce (pull m d w (product (arms y z) D))) (Joint.actual m y w) (Joint.actual m z w)

theorem fringe (ok : m.Test) (form : Toggles d) (y : X) (w : Path)
    (e : splitAt m d y w = true) (D : Block) :
    test m d y w D = (trace D + contrast D)/2 := by
  have n : toggleAt m d w y ≠ toggleAt m d w (Joint.actual m y w) := by
    intro h; unfold splitAt at e; rw [h] at e; simp at e
  simp only [test,plus,reduce,pull_block ok form]
  simp only [controlled,tr_shift,product,(scaled _ _).1,(scaled _ _).2]
  simp [arms,n,Ne.symm n]
  grind
#print axioms reduced
#print axioms injective_word
#print axioms inverse_word
#print axioms pull_block
#print axioms fringe
end TwistStudy.Memory.Auxiliary.Back
