import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
namespace Quadratic
-- Two possible pairs of transfers. A mode is its zero-based index.
def step (a b i : Nat) : Int := (if b = i then 1 else 0) - (if a = i then 1 else 0)
def middle (z : Bool) : Nat := if z then 13 else 2
def first (common : Nat → Int) (z : Bool) (i : Nat) :=
  common i + step 8 (middle z) i + step (middle z) 12 i

theorem telescope (common : Nat → Int) (z : Bool) (i : Nat) :
    first common z i = common i + step 8 12 i := by
  unfold first step
  omega

theorem oneFails (common : Nat → Int) :
    ¬ (∃ f : {r // ∃ z, first common z = r} → Bool,
      ∀ z, f ⟨first common z,z,rfl⟩ = id z) := by
  rw [Obelisk.recovery_iff_constant_on_fibres (first common) id]
  intro h
  have e : first common false = first common true := by
    funext i
    rw [telescope, telescope]
  exact Bool.false_ne_true (h false true e)

-- Extra statistic is the sum of (n_8-w_8)(n_2-w_2) over the cell.
def quadratic (shared : Int) (z : Bool) :=
  shared + step 8 (middle z) 8 * step 8 (middle z) 2 +
    step (middle z) 12 8 * step (middle z) 12 2
def bit (shared : Int) (z : Bool) : Bool := decide (quadratic shared z = shared)

theorem repair (shared : Int) (z : Bool) : bit shared z = z := by
  cases z <;> simp [bit,quadratic,step,middle] <;> omega

theorem allFuture {T Y : Type} (target : Bool → T → Y) (shared : Int) :
    ∃ f : Bool → T → Y, ∀ z, f (bit shared z) = target z := by
  exact ⟨target,fun z => by rw [repair]⟩

-- In a finite bidirectional forest, after the other edges at a leaf
-- have been recovered, its known imbalance and the known total fix both flows.
theorem leaf (u v x y : Int) (mass : u + v = x + y) (flow : u - v = x - y) :
    u = x ∧ v = y := by omega
#print axioms telescope
#print axioms oneFails
#print axioms repair
#print axioms allFuture
#print axioms leaf
end Quadratic
