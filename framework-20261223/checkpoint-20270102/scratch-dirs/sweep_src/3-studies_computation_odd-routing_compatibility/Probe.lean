import Obelisk
import Launch
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Succession.orbit
#print axioms Succession.returned
#print axioms Succession.outside
#print axioms Compatibility.valid
#print axioms Compatibility.descent
#print axioms Compatibility.factors
#print axioms Compatibility.classify
#print axioms Compatibility.realize
#print axioms Compatibility.calibrated
#print axioms Compatibility.cost
#print axioms Compatibility.eligible
#print axioms Compatibility.roundTrip
#print axioms Compatibility.pairEffect
#print axioms Compatibility.exactInverse
#print axioms Compatibility.autonomous
#print axioms Compatibility.eightWrites
#print axioms Compatibility.rival
#print axioms Compatibility.exampleContact
#print axioms Compatibility.subgroups
#print axioms Compatibility.residual
#print axioms Compatibility.identityEnough
#print axioms Compatibility.candidates
#print axioms Compatibility.exactMatch
#print axioms Compatibility.remaining
#print axioms Compatibility.automorphism
#print axioms Compatibility.exchanges
#print axioms Compatibility.generated
#print axioms Compatibility.cycles
#print axioms Compatibility.forceOrder
#print axioms Compatibility.orderProbe
#print axioms Compatibility.startOK
#print axioms Compatibility.incoming
#print axioms Compatibility.restoreIff
#print axioms Compatibility.oppositeReturn
#print axioms Compatibility.exchangeForcesMotion
#print axioms Compatibility.launchDetermines
#print axioms Compatibility.launchProduct
#print axioms Compatibility.arrivalBit
namespace Compatibility
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
-- The fourth finite-engine case. The two independent toggles act by
-- addition on the sign and the extra central bit. Keep their whole profile.
def answers (s t : Bool × Bool) := (s.1 ^^ t.1) ^^ (s.2 ^^ t.2)
theorem sector :
    ¬ Reads (fun s : Bool × Bool => s.1) answers ∧
    Reads (fun s : Bool × Bool => (s.1,s.2)) answers ∧
    ∀ (Z : Type) (tag : Bool × Bool → Z),
      Reads (fun s => (s.1,tag s)) answers → ∀ b, tag (b,false) ≠ tag (b,true) := by
  have d (b : Bool) : answers (b,false) ≠ answers (b,true) := by
    intro h
    have e := congrFun h (false,false)
    cases b <;> contradiction
  refine ⟨fun h => d false ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ rfl),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h;exact congrArg answers h
  · intro Z tag h b e
    exact d b ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext rfl e))
end Compatibility
#print axioms Compatibility.sector

