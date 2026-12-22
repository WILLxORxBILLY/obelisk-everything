import MinimalHistory
import Hidden
import Cohen

namespace Obelisk.History
open Universal Forcing
open Forcing.Universal.Residue

abbrev Trace := {w : List Letter // Reduced w}
def twoPorts (w : Trace) :=
  (run w.val (probe .left), run w.val (probe .right))

def onePort (z : P) (w : Trace) := run w.val z
def allCharges (w : Trace) (u : Col) := label (colRun w.val u)

theorem two_recover : Recovers twoPorts (fun w => w) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro u v eq
  exact Subtype.ext (two_faithful u.val v.val u.property v.property
    (congrArg Prod.fst eq) (congrArg Prod.snd eq))

theorem single_missing (z : P) : ¬ Recovers (onePort z) (fun w => w) := by
  obtain ⟨u,v,hu,hv,ne,eq⟩ := one_fails z
  intro recover
  have t := (Obelisk.recovery_iff_constant_on_fibres _ _).mp recover ⟨u,hu⟩ ⟨v,hv⟩
    (show onePort z ⟨u,hu⟩ = onePort z ⟨v,hv⟩ from eq)
  exact ne (congrArg Subtype.val t)

theorem charge_split :
    Function.Surjective (differs (r := allCharges) (fun w => w)) := by
  apply split_of_witness
  refine ⟨⟨[],trivial⟩, ⟨silent,silent_reduced⟩, funext (fun u => (silent_label u).symm), ?_⟩
  intro eq
  have e : [] = silent := congrArg Subtype.val eq
  contradiction

theorem charges_missing : ¬ Recovers allCharges (fun w => w) :=
  (split_iff _ _).mp charge_split

end Obelisk.History
#print axioms Obelisk.History.two_recover
#print axioms Obelisk.History.single_missing
#print axioms Obelisk.History.charge_split
