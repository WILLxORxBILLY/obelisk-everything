import BlockDeletion
import Carrier

/-! The abstract block algebra is explicit. There is no assumption that
an observed physical system realizes this algebra. -/
set_option autoImplicit false

namespace Otherness
open Module
abbrev Sectors (K : Type) (t q : ℕ) :=
  Fin (2^t) → Matrix (Fin (2^q)) (Fin (2^q)) K

/-- Integral block-deletion law and exact least faithful dimension for
the associated sector algebra, over any target field K. -/
theorem accounting {V : Type} [AddCommGroup V] [Module (ZMod 2) V]
    [FiniteDimensional (ZMod 2) V] {B : LinearMap.BilinForm (ZMod 2) V}
    (a : B.IsAlt) (nd : B.Nondegenerate) (H : Submodule (ZMod 2) V)
    (K : Type) [Field K] :
    ∃ m q t k : ℕ,
      finrank (ZMod 2) V = 2*m ∧
      finrank (ZMod 2) (H ⧸ Block.silent B H) = 2*q ∧
      finrank (ZMod 2) (H ⊓ B.orthogonal H : Submodule (ZMod 2) V) = t ∧
      finrank (ZMod 2) V - finrank (ZMod 2) H = t + 2*k ∧
      m - q = t + k ∧ m - (q+t) = k ∧
      (2:ℕ)^m = 2^(q+t) * 2^k ∧
      (q+t = m ↔ B.orthogonal H ≤ H) ∧
      (∀ (U : Type) [AddCommGroup U] [Module K U] [FiniteDimensional K U],
        ∀ ρ : Sectors K t q →ₐ[K] Module.End K U, Function.Injective ρ →
          2^(q+t) ≤ finrank K U) ∧
      (∃ ρ : Sectors K t q →ₐ[K] Module.End K (Fin (2^q) × Fin (2^t) → K),
        Function.Injective ρ ∧ finrank K (Fin (2^q) × Fin (2^t) → K) = 2^(q+t)) := by
  obtain ⟨m,q,t,_,hm,hq,ht,_⟩ := Block.deletion a nd H
  obtain ⟨k,h1,h2,h3,h4,h5⟩ := Block.carrier a nd H hm hq ht
  have pow : (2:ℕ)^(q+t) = 2^t * 2^q := by rw [Nat.add_comm, pow_add]
  refine ⟨m,q,t,k,hm,hq,ht,h1,h2,h3,by rw [pow,h4],h5,?_,?_⟩
  · intro U _ _ _ ρ inj
    simpa only [Fintype.card_fin, pow] using Carrier.lower ρ inj
  · simpa only [Fintype.card_fin, pow] using Carrier.attain K (Fin (2^t)) (Fin (2^q))
end Otherness

#check Otherness.accounting
#print axioms Otherness.accounting

