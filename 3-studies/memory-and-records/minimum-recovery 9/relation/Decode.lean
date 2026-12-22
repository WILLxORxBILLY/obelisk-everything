import Third
import Origin
import Bare

/-! A control before completion, followed by reconstruction inside a
completed algebra. No distinguished origin is supplied to the decoder. -/
set_option autoImplicit false
namespace Decode
open Third
variable {A : Type}
def contrasts (D : Table A) (t a b : A) := xor (D t a) (D t b)

def pathPlus (a b : Fin 4) :=
  Bare.path a b || ((a == 0 && b == 2) || (a == 2 && b == 0))

/-- Both candidate tables have distinct, nonzero rows. The whole table
outside AC and CA agrees. This includes all third readings of A and C. -/
theorem single_entry_free :
    (∀ D, D = Bare.path ∨ D = pathPlus →
       Bare.Symmetric D ∧ Bare.Irreflexive D ∧ (∀ x, ∃ t, D x t = true) ∧
       (∀ x y, (∀ t, D x t = D y t) → x = y)) ∧
    (∀ a b, (a,b) ≠ (0,2) → (a,b) ≠ (2,0) → Bare.path a b = pathPlus a b) ∧
    Bare.path 0 2 = false ∧ pathPlus 0 2 = true := by
  constructor
  · rintro D (rfl|rfl) <;> unfold Bare.Symmetric Bare.Irreflexive <;> decide +kernel
  · decide +kernel

def reversedPath (a b : Fin 4) := (a != b) && !Bare.path a b

/-- Even with all contrasts indexed by probe, reversing all unequal
entries at once is invisible. Both choices have positive edges. -/
theorem indistinguishable_paths :
    Fits (contrasts Bare.path) Bare.path ∧ Fits (contrasts Bare.path) reversedPath ∧
    Bare.path 0 1 = true ∧ reversedPath 0 1 = false ∧ reversedPath 0 2 = true := by
  unfold Fits
  decide +kernel

variable {W : Type} (B : Response.Algebra W)
theorem silent (x : W) : ∀ t, B.test (B.join x x) t = false := by
  intro t
  simp [B.law]
theorem data : Fits (contrasts B.test) B.test :=
  ⟨B.diag,B.sym,fun _ _ _ _ _ => rfl⟩

theorem identify_zero (x z : W) :
    Blank (contrasts B.test) z ↔ z = B.join x x := by
  rw [blank_iff (data B) ⟨_,silent B x⟩]
  exact ⟨fun h => B.sep _ _ fun t => (h t).trans (silent B x t).symm,
    fun eq => eq.symm ▸ silent B x⟩

/-- A formula mentioning only indexed contrasts and equality, all
nontrivial queries using three distinct objects. -/
def relation (T : Record W) (a b : W) :=
  ∃ z, Blank T z ∧ a ≠ z ∧ a ≠ b ∧ z ≠ b ∧ T a z b = true

theorem recover (a b : W) :
    B.test a b = true ↔ relation (contrasts B.test) a b :=
  decode (data B) ⟨_,silent B a⟩ a b
end Decode
#print axioms Decode.single_entry_free
#print axioms Decode.indistinguishable_paths
#print axioms Decode.identify_zero
#print axioms Decode.recover
