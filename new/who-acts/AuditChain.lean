import Mathlib
/-! AuditChain.lean -- audit of ChainRound.lean (round 57). Lean 4.15.0, Mathlib v4.15.0. No `sorry`.
I: what is put in. f: the run that a law in the constructions makes of it, so a symmetry of the input gives the same symmetry of the run. A run that no symmetry but 1 keeps.
1. `at_least`   then I has at least |G| values. So log2 |G| bits is a lower bound on what is put in, not only a count of runs.
2. `enough`     and |G| values are enough, for every run.
3. `no_use`     an input that no symmetry moves (a coin that does not say which of the two is meant by heads) gives no such run at all, if G has more than one element. So what is put in has to be a name. -/
namespace AuditChain
variable {G I R : Type*} [Group G] [MulAction G I] [MulAction G R]
theorem at_least [Finite I] {f : I → R} (eq : ∀ (g : G) i, f (g • i) = g • f i) (i : I) (free : ∀ g : G, g • f i = f i → g = 1) : Nat.card G ≤ Nat.card I :=
  Nat.card_le_card_of_injective (fun g : G => g • i) fun g h e => by
    have e' : g • f i = h • f i := by rw [← eq, ← eq]; exact congrArg f e
    have := free (h⁻¹ * g) (by rw [mul_smul, e', inv_smul_smul]); exact (inv_mul_eq_one.1 this).symm
theorem enough (r : R) : ∃ f : G → R, (∀ g h : G, f (g * h) = g • f h) ∧ f 1 = r := ⟨fun g => g • r, fun g h => mul_smul g h r, one_smul G r⟩
theorem no_use {f : I → R} (eq : ∀ (g : G) i, f (g • i) = g • f i) (i : I) (still : ∀ g : G, g • i = i) (free : ∀ g : G, g • f i = f i → g = 1) : ∀ g : G, g = 1 := fun g => free g (by rw [← eq, still])
end AuditChain
#print axioms AuditChain.at_least
#print axioms AuditChain.enough
#print axioms AuditChain.no_use
