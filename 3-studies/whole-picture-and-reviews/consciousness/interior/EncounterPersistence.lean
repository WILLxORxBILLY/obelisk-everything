import Obelisk
import Revision
set_option autoImplicit false
noncomputable section
namespace EncounterPersistence
open Interior Interior.Revision Interior.Mutual
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V)
-- The same turn both creates and destroys positive relationships, according
-- to the pre-existing relation to the subsequent probe.
theorem compare (w q z : V) : B (turn B q w) z = B w z + B w q * B q z :=
  response B w z q

theorem active_flips (w q z : V) (a : B w q=1) (b : B q z=1) :
    B (turn B q w) z = B w z + 1 := by rw [compare, a, b, one_mul]

theorem inactive_stays (w q z : V) (a : B w q=0) :
    B (turn B q w) z = B w z := by rw [compare, a, zero_mul, add_zero]

-- Future outcome from current relation, encounter availability, and coupling.
def post (pre active coupling : Bool) := pre != (active && coupling)
def event (coupling : Bool) := post true true coupling

theorem examples : post true false true = true ∧ post true true true = false ∧
    post false true true = true ∧ post true true false = true := by decide

-- Record has the initial relation and availability, but lacks coupling.
-- Apply the canonical fibre theorem directly for both necessity and sufficiency.
theorem minimum {M : Type} [Fintype M] :
    (∃ save : Bool → M, Interior.Recovers (fun b => ((true,true),save b)) event) ↔
    2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    have ne : f false ≠ f true := by
      intro e
      have d := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true (Prod.ext rfl e)
      exact (by decide : event false ≠ event true) d
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card Bool ≤ Fintype.card M by simpa using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => congrArg event (f.injective (congrArg Prod.snd e)))⟩
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms compare
#print axioms active_flips
#print axioms inactive_stays
#print axioms examples
#print axioms minimum
end EncounterPersistence
