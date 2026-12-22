import Obelisk
import Residue
import Service
import Concrete
namespace Join
open LastDifference PortPairs.Line
noncomputable section

theorem actual {n e : ℕ} (pos : Fin n → ℤ) (inj : Function.Injective pos)
    (t : World table none → Bool) :
    (Safe pos e (changed (H := table) (p := none)) ↔ 2*e+1 ≤ n) ∧
    (Safe pos e (motion (H := table) (p := none)) ↔ 2*e+2 ≤ n) ∧
    (0 < e → n = 2*e+1 → (Safe pos e t ↔ Encounter.Rec changed t)) := by
  have pa : (none : Pt) ≠ some 0 := by decide
  have pb : (none : Pt) ≠ some 1 := by decide
  have ab : (some 0 : Pt) ≠ some 1 := by decide
  exact ⟨detect rational_model pa pb ab pos e,(precise rational_model pa pb ab inj e).1,
    fun q r => residue rational_model pa pb ab inj q r t⟩

#print axioms actual
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortPairs.Line.rational_model
#print axioms Join.residue
#print axioms Join.winding
#print axioms Join.identify
#print axioms Join.precise
#print axioms Join.exactProducer
#print axioms Anchor.local_iff
end
end Join
