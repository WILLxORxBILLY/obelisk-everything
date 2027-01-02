import Two
import Residue

namespace Obelisk.History
open Forcing.Universal.Residue
open Universal

/-- The same two probes that jointly recover the history at port resolution
have identical charge at every stage. -/
theorem same_label (w : List Letter) :
    label (colRun w (-1,1)) = label (colRun w (2,1)) := by
  obtain ⟨a,b,_⟩ := inv_run w
  exact congrArg colour (Prod.ext ((ZMod.intCast_eq_intCast_iff' _ _ 3).mpr a)
    ((ZMod.intCast_eq_intCast_iff' _ _ 3).mpr b))

def silent : List Letter := [.right,.left,.right,.left,.right,.left]
theorem silent_reduced : Reduced silent := by simp [silent,Reduced]

theorem silent_move (x : ℚ) : run silent (some x) = some (x+6) := by
  simp [silent,run,act]
  ring

theorem silent_column (p q : ℤ) : colRun silent (p,q) = (p+6*q,q) := by
  simp [silent,colRun,step]
  ring

theorem silent_label (u : Col) : label (colRun silent u) = label u := by
  obtain ⟨p,q⟩ := u
  rw [silent_column]
  exact congrArg colour (Prod.ext ((ZMod.intCast_eq_intCast_iff' (p+6*q) p 3).mpr (by omega))
    (show (q : ZMod 3) = q from rfl))

theorem every_repeat (n : ℕ) (x : ℚ) (u : Col) :
    (run silent)^[n] (some x) = some (x+6*n) ∧
    label ((colRun silent)^[n] u) = label u := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply' (colRun silent),
      ih.1,silent_move,silent_label,ih.2]
    simp
    ring

end Obelisk.History
#print axioms Obelisk.History.same_label
#print axioms Obelisk.History.every_repeat
