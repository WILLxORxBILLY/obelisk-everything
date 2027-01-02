import Product
namespace Moving
open Compatibility
open Succession (allTests Test protectedSite)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X state Reads)

-- Two signed values for the same active source, with a fixed opposite
-- participant. Any helpers initially agree across the two runs.
def signed (b : Bool) : ObeliskV6.Bridges.QuaternionFourClass.G := if b then 5 else 1
theorem newAccess {S : Type} (env : S → X) (r : Bool) :
    let old := fun i => allTests Succession.regular (state (signed i),env)
    let goal := fun i => compose r (signed i) 2
    ¬ Reads old goal ∧ Reads (fun i => (old i,i)) goal ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun i => (old i,tag i)) goal →
      tag true ≠ tag false := by
  intro old goal
  have e : old true = old false := by
    apply protectedSite
    rfl
  have d : goal true ≠ goal false := by
    unfold goal
    cases r <;> decide
  refine ⟨fun h => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h;exact congrArg goal (congrArg Prod.snd h)
  · intro Z tag h b
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext e b))
