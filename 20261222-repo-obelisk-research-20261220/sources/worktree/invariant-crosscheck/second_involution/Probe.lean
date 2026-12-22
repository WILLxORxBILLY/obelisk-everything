import Obelisk
import Minimum
namespace Second
open Obelisk.One PortPairs PortChoice Anonymous Blind Classical
noncomputable section
theorem contact_nonedge {P : Type} {H : Op P} (h : Axiom H) (m : Room P)
    (x y : Act H) (r : one x y) : ¬ cell OrderFree x y := by
  obtain ⟨p,_,_,d⟩ := stationary h x y r
  exact fun e => (disjoint_cell h m x x (.inl rfl) y e) r
end
end Second
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Blind.obstruction
#print axioms Blind.lossless
-- AUDIT
#print axioms Second.contact_nonedge
