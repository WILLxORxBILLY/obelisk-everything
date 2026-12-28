import Obelisk
open Obelisk
namespace PairTriple
#print axioms Obelisk.recovery_iff_constant_on_fibres
theorem contraction (x y : Bool) : BinarySign.crossing x y = (x && y) :=
  BinarySign.crossing_eq_and x y
#print axioms contraction
theorem cancelPair (a b c d : Bool) :
    ((a && b) ^^ (c && d) ^^ (c && d)) = (a && b) := by
  revert a b c d
  decide
#print axioms cancelPair
theorem liftConflict {X : Type} (r : X → X → Bool)
    (x y : X) (admissible : X → Prop) (bad : r x y = true)
    (add : X → X → X) (same : ∀ u v, admissible u → admissible v →
    r (add x u) (add y v) = r x y) :
    ¬ ∃ u v, admissible u ∧ admissible v ∧ r (add x u) (add y v) = false := by
  rintro ⟨u,v,hu,hv,h⟩
  rw [same u v hu hv, bad] at h
  contradiction
#print axioms liftConflict
end PairTriple
