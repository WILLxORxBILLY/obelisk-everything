import Occurrence
import Four
set_option autoImplicit false
namespace Occurrence
open Recursive Four
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000

def recipe (a b : Idx) : Term Idx := .diff (.atom a) (.atom b)
def profile (a b : Idx) := pair D (recipe a b)

theorem oppositeSigns :
    D 4 39 = true ∧ D 12 47 = false ∧ ∀ t, F t = diff D 12 47 t := by
  decide +kernel

theorem fullAgreement :
    profile 4 39 = profile 12 47 ∧ profile 4 39 = profile 7 36 := by
  constructor
  · exact funext ((complete (D := D) (recipe 4 39) (recipe 12 47)).mp (fun t => oppositeSigns.2.2 t))
  · exact funext ((complete (D := D) (recipe 4 39) (recipe 7 36)).mp (fun t => twoRows t))

/-- Restrict to positive operand pairs and to shortest recipes for F. -/
theorem noOperand :
    ¬ ∃ decode : (Term Idx → Bool) → Bool, ∀ a b : Idx,
      D a b = true → (∀ t, F t = diff D a b t) →
      decode (profile a b) = (a == 4 || b == 4) := by
  rintro ⟨decode, ok⟩
  have h := ok 4 39 oppositeSigns.1 (fun _ => rfl)
  rw [fullAgreement.2,ok 7 36 (by decide +kernel) twoRows] at h
  contradiction

theorem noSign :
    ¬ ∃ decode : (Term Idx → Bool) → Bool, ∀ a b : Idx,
      (∀ t, F t = diff D a b t) → decode (profile a b) = D a b := by
  rintro ⟨decode, ok⟩
  have h := ok 4 39 (fun _ => rfl)
  rw [fullAgreement.1,ok 12 47 oppositeSigns.2.2,oppositeSigns.1,oppositeSigns.2.1] at h
  contradiction

#print axioms oppositeSigns
#print axioms fullAgreement
#print axioms noOperand
#print axioms noSign
end Occurrence
