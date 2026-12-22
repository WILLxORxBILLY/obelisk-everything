import FieldQuestion

/-! Remove all transport access. A question about whether just the
second field is idle, repeated in suitable reversible contexts, can
separate every pair in a regular machine. No fixed visible coordinate
system for the hidden slots is used. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def Indist (m : Machine) (y z : X) :=
  ∀ w : Path, idle (act m w y) = idle (act m w z)

theorem squared (ok : m.Test) (y : X) (w : Path)
    (eq : act m w (act m w y) = y) : (act m w y).1 = y.1 := by
  have t := (same m ok y (w ++ w) []).mp ((at_append _ _ _ _).trans eq)
  rw [(Joint.append false (wired false) _ _).1] at t
  have choices := (by decide +kernel : ∀ g, gmul g g = home [] →
    g = home [] ∨ g = home [0,0] ∨ g = home [1,0,2] ∨ g = home [0,1,2]) _ t
  unfold act
  rcases choices with e|e|e|e
  · exact congrArg Prod.fst ((same m ok y w []).mpr e)
  · rw [(same m ok y w [0,0]).mpr e]; exact closedSq m 0 y
  · rw [(same m ok y w [1,0,2]).mpr e]
    exact closedTri m (by unfold perm; decide : perm 1 0 2) y
  · rw [(same m ok y w [0,1,2]).mpr e]
    exact closedTri m (by unfold perm; decide : perm 0 1 2) y

theorem first_same (m : Machine) (w : Path) (y z : X) (a : y.1 = z.1) :
    (act m w y).1 = (act m w z).1 := by
  induction w with
  | nil => exact a
  | cons i w ih =>
    change (step m i (act m w y)).1 = (step m i (act m w z)).1
    rw [visible,visible,ih]

theorem double (m : Machine) (w : Path) (y : X) :
    (act m w (act m w y)).1 = y.1 := by
  have sum (u) : ∀ y : X, (act m u y).1 = xor y.1 (act m u (0,0)).1 := by
    induction u with
    | nil => exact fun z => (by decide : ∀ a : V, a = xor a 0) z.1
    | cons a u ih =>
      intro z
      change (step m a (act m u z)).1 = xor z.1 (step m a (act m u (0,0))).1
      rw [visible,visible,ih z]
      exact (by decide : ∀ a b c : V, xor (xor a b) c = xor a (xor b c)) _ _ _
  rw [sum w (act m w y),sum w y]
  exact (by decide : ∀ a b : V, xor (xor a b) b = a) _ _

def NoVisibleInvolution (m : Machine) := ∀ y w, act m w (act m w y) = y → (act m w y).1 = y.1

theorem blank_unique (r : Reuse m x) (ok : NoVisibleInvolution m) (y : X)
    (a : Indist m (0,0) y) : y = (0,0) := by
  have n : y.2 = 0 := by
    have e : true = (y.2 == 0) := a []
    exact eq_of_beq e.symm
  obtain ⟨w,h⟩ := onto r (0,0) y
  have j := a w
  rw [h] at j
  have l : (act m w y).2 = 0 := by
    unfold idle at j; rw [n] at j
    exact eq_of_beq j.symm
  have e : act m w (act m w (0,0)) = (0,0) :=
    Prod.ext (double _ _ _) (by rw [h]; exact l)
  exact Prod.ext (by rw [← h]; exact ok _ _ e) n

theorem separate_idle (r : Reuse m x) (ok : NoVisibleInvolution m) (y z : X) (ne : y ≠ z) :
    ∃ w, idle (act m w y) ≠ idle (act m w z) := by
  apply Classical.byContradiction
  intro n
  have a : Indist m y z := fun w => Classical.byContradiction fun k => n ⟨w,k⟩
  obtain ⟨p,e⟩ := onto r y (0,0)
  have h : Indist m (0,0) (act m p z) := by
    intro w
    rw [← e]; unfold act; rw [← at_append,← at_append]; exact a _
  exact ne (Back.injective_word m p _ _ (e.trans (blank_unique r ok _ h).symm))

theorem full_reading (r : Reuse m x) (ok : NoVisibleInvolution m) :
    Reads (fun y w => idle (act m w y)) (fun y : X => y) := by
  apply (fibres _ _).mpr
  intro y z e
  exact Classical.byContradiction fun n => by
    obtain ⟨w,l⟩ := separate_idle r ok y z n
    exact l (congrFun e w)

#print axioms squared
#print axioms double
#print axioms separate_idle
#print axioms full_reading
#print axioms first_same
#print axioms blank_unique
end TwistStudy.Memory.React
