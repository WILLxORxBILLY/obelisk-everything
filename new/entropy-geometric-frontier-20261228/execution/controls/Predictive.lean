import Mathlib.GroupTheory.Perm.Basic

/-! The prefix is tested as a transformation of an unknown input.
    A terminal observation records failure of recovery or the full
    function on the raw report. -/
set_option autoImplicit false
namespace PredictiveTests
open Equiv
variable {S R Q : Type} (D : S → R) (q : S → Q)
def Read (g : Perm S) (r : R → Q) := ∀ x, q (g x) = r (D x)

def Same (G : Set (Perm S)) (g h : Perm S) :=
  ∀ t ∈ G, ∀ r : R → Q, Read D q (t*g) r ↔ Read D q (t*h) r

variable (G : Set (Perm S))
theorem iff_fix (g h : Perm S)
    (right : ∀ v ∈ G, v*g⁻¹ ∈ G)
    (separates : ∀ x y, (∀ v ∈ G, ∀ r : R → Q, Read D q v r → r (D x) = r (D y)) →
      D x = D y) :
    Same D q G g h ↔ ∀ x, D (g⁻¹ (h x)) = D x := by
  constructor
  · intro same x
    apply separates
    intro v hv r good
    have b := (same (v*g⁻¹) (right v hv) r).mp (by simpa using good)
    have c := b x
    exact (good (g⁻¹ (h x))).symm.trans c
  · intro fixed t _ r
    constructor
    · intro base x
      simpa using (base (g⁻¹ (h x))).trans (congrArg r (fixed x))
    · intro base x
      have e : D x = D (h⁻¹ (g x)) := by simpa using fixed (h⁻¹ (g x))
      simpa using (base (h⁻¹ (g x))).trans (congrArg r e.symm)
#print axioms iff_fix
end PredictiveTests
