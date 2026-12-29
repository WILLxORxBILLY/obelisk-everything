import SeedTable
import Upgrade

/-! Two more comparisons decide global carrying from the two seed actors. -/
namespace SeedSteps
open TwoIsForced TwoIsForced.Reading Bonus Bonus.S RightTable.Tag SeedActors BareReturn
set_option autoImplicit false
variable {R : Reading}

theorem normal (a : By R R.X) (b : By R R.Y) (w : Th) (d : Made w) :
    R.say w = value R (Bonus.read.say w) := by
  induction d with
  | x | y => rfl
  | fire u v hu hv e i j =>
    rw [say,i,j]
    exact table a b _ _ (by rw [say_mean Bonus.read u hu,say_mean Bonus.read v hv]; exact e)

def Join (R : Reading) :=
  value R xy = value R (ordinary t2) ∧ value R yx = value R (ordinary t3)

theorem factor (a : By R R.X) (b : By R R.Y) :
    RightTable.Factors R (RightTable.Same read) := by
  intro u v hu hv e
  unfold RightTable.Same at e
  rw [normal a b u hu,normal a b v hv,e]

theorem join_iff (a : By R R.X) (b : By R R.Y) (g : Generated R) :
    R.Carries ↔ Join R := by
  constructor
  · intro h
    have q := (RightTable.fourteen_iff g).mp h
    exact ⟨q _ _ (legal xy) (legal (ordinary t2)) rfl,
      q _ _ (legal yx) (legal (ordinary t3)) rfl⟩
  · intro j
    have drop (i : S) : value R i = value R (ordinary (project i)) := by
      cases i with
      | ordinary => rfl
      | xy => exact j.1
      | yx => exact j.2
    apply (RightTable.fourteen_iff g).mpr
    intro u v hu hv e
    change RightTable.tag u = RightTable.tag v at e
    rw [normal a b u hu,normal a b v hv,drop (Bonus.read.say u),drop (Bonus.read.say v),
      projection,projection,e]

def Two (R : Reading) :=
  R.op R.X R.Y = R.op R.X (R.op R.X (R.op R.Y R.X)) ∧
  R.op R.Y R.X = R.op R.Y (R.op R.Y (R.op R.X R.Y))

theorem two_iff (a : By R R.X) (b : By R R.Y) (g : Generated R) :
    R.Carries ↔ Two R := by
  have u := normal a b _ (Made.fire .x (RightTable.rep t5) .x (RightTable.legal _) (by decide))
  have v := normal a b _ (Made.fire .y (RightTable.rep t6) .y (RightTable.legal _) (by decide))
  change R.op R.X (R.op R.X (R.op R.Y R.X)) = value R (ordinary t2) at u
  change R.op R.Y (R.op R.Y (R.op R.X R.Y)) = value R (ordinary t3) at v
  rw [join_iff a b g]
  unfold Two
  rw [u,v]
  exact Iff.rfl

#print axioms normal
#print axioms factor
#print axioms join_iff
#print axioms two_iff
end SeedSteps
