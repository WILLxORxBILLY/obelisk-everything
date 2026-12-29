import Origin

/-! The charged bare-pair projection never changes. These are finite
readings of the existing ordered trees, with no new start symbols. -/
namespace Seed
open TwoIsForced Origin
set_option autoImplicit false
set_option maxHeartbeats 4000000

abbrev S := M × Fin 3

def spin (a b : M) : Fin 3 := if sign a b then 2 else 1
def join (s t : S) : S := (third s.1 t.1,s.2 + t.2 + spin s.1 t.1)
def read : Reading where
  S := S
  m := Prod.fst
  op := join
  m_op _ _ _ := rfl
  X := (.x,0)
  Y := (.y,0)
  mX := rfl
  mY := rfl

def flip : M → M
  | .x => .y
  | .y => .x
  | .z => .z

def rotate (s : S) : S := (nx s.1,s.2)
def reflect (s : S) : S := (flip s.1,0-s.2)

theorem symmetry (u v : S) (ne : u.1 ≠ v.1) :
    rotate (rotate (rotate u)) = u ∧ reflect (reflect u) = u ∧
    rotate (join u v) = join (rotate u) (rotate v) ∧
    reflect (join u v) = join (reflect u) (reflect v) ∧
    reflect (rotate u) = rotate (rotate (reflect u)) := by
  obtain ⟨i,x⟩ := u
  obtain ⟨j,y⟩ := v
  revert ne
  cases i <;> cases j <;> revert x y <;> decide

theorem separates (u v : S) (ne : u.1 ≠ v.1) : join u v ≠ join v u := by
  obtain ⟨i,x⟩ := u
  obtain ⟨j,y⟩ := v
  revert ne
  cases i <;> cases j <;> revert x y <;> decide

theorem cancel (s t u : S) (a : s.1 ≠ t.1) (b : s.1 ≠ u.1) :
    (join s t = join s u → t = u) ∧ (join t s = join u s → t = u) := by
  obtain ⟨i,x⟩ := s
  obtain ⟨j,y⟩ := t
  obtain ⟨k,z⟩ := u
  revert a b
  cases i <;> cases j <;> cases k <;> revert x y z <;> decide

theorem keeps : read.KeepsSecond := fun s t u a b => (cancel s t u a b).1

theorem failure :
    read.say l = (M.y,(2 : Fin 3)) ∧ read.say r = (M.y,(1 : Fin 3)) ∧
    ¬ read.Carries ∧ ¬ read.CarriesFirst := by
  have ne : read.say l ≠ read.say r :=
    fun p => (show (2 : Fin 3) ≠ 1 by decide) (congrArg Prod.snd p)
  exact ⟨rfl,rfl,fun h => ne (h read.X read.X read.Y (by decide)),
    fun h => ne (h read.X read.Y read.X (by decide)).symm⟩

def xy := Th.made .x .y
def yx := Th.made .y .x

theorem generated (s : S) : ∃ w, Made w ∧ read.say w = s := by
  have a : Made xy := .fire _ _ .x .y (by decide)
  have b : Made yx := .fire _ _ .y .x (by decide)
  obtain ⟨i,n⟩ := s
  have cases3 : n = 0 ∨ n = 1 ∨ n = 2 :=
    (by decide : ∀ m : Fin 3, m = 0 ∨ m = 1 ∨ m = 2) n
  cases i <;> rcases cases3 with rfl|rfl|rfl
  · exact ⟨_,.x,rfl⟩
  · exact ⟨_,.fire _ _ b .y (by decide),rfl⟩
  · exact ⟨_,.fire _ _ .y a (by decide),rfl⟩
  · exact ⟨_,.y,rfl⟩
  · exact ⟨_,legal.2,rfl⟩
  · exact ⟨_,legal.1,rfl⟩
  · exact ⟨_,.fire _ _ .x legal.1 (by decide),rfl⟩
  · exact ⟨_,a,rfl⟩
  · exact ⟨_,b,rfl⟩

/-- Both sides are reversible. Use the same actors five more times to undo. -/
def six (f : S → S) (x : S) := f (f (f (f (f (f x)))))
theorem reversible (s c : S) :
    six (read.turn c) s = s ∧ six (read.turnFirst c) s = s := by
  obtain ⟨i,x⟩ := s
  obtain ⟨j,y⟩ := c
  cases i <;> cases j <;> revert x y <;> decide

#print axioms symmetry
#print axioms separates
#print axioms cancel
#print axioms keeps
#print axioms failure
#print axioms generated
#print axioms reversible
end Seed
