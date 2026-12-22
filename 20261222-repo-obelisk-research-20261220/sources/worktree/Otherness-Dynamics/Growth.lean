import Period

/-! A fixed nonzero linear bit under an irreducible update. Every bit
string up to the dimension occurs. Later strings still name the start. -/
noncomputable section
set_option autoImplicit false
namespace Otherness.Turns
open Function Module Otherness.Invariant
variable {V : Type} [AddCommGroup V] [Module F V] [FiniteDimensional F V]
    (T : Module.End F V) (h : Irred T) (f : V →ₗ[F] F) (hf : f ≠ 0)

def prefixBits (n : ℕ) (x : V) (i : Fin n) := f ((T^i.val) x)

include h hf
theorem complete : Bijective (prefixBits T f (finrank F V)) := by
  let : Finite V := Module.finite_of_finite F
  let := Fintype.ofFinite V
  apply (Fintype.bijective_iff_injective_and_card _).mpr
  constructor
  · exact fun x y e => (fibres _ _).mp ((dynamic T).mp h f hf) x y e
  · rw [Fintype.card_fun,Fintype.card_fin,← Nat.card_eq_fintype_card (α:=V),
        Module.natCard_eq_pow_finrank (K:=F),Nat.card_eq_fintype_card]

theorem growth (n : ℕ) :
    Nat.card (Set.range (prefixBits T f n)) = 2 ^ min n (finrank F V) := by
  have b := complete T h f hf
  rcases le_total n (finrank F V) with le|le
  · have onto : Surjective (prefixBits T f n) := by
      intro w
      let pad := fun i : Fin (finrank F V) => if lt : i.val < n then w ⟨i.val,lt⟩ else 0
      obtain ⟨x,eq⟩ := b.2 pad
      refine ⟨x,?_⟩
      funext i
      have a := congrFun eq (Fin.castLE le i)
      simpa only [prefixBits,pad,Fin.val_castLE,dite_eq_left i.isLt] using a
    rw [min_eq_left le,Set.range_eq_univ.mpr onto,Nat.card_congr (Equiv.Set.univ _),
        Nat.card_eq_fintype_card,Fintype.card_fun,Fintype.card_fin,ZMod.card]
  · have inj : Injective (prefixBits T f n) := by
      intro x y e
      apply b.1
      funext i
      exact congrFun e (Fin.castLE le i)
    rw [min_eq_right le,Nat.card_range_of_injective inj,Module.natCard_eq_pow_finrank (K:=F),
        Nat.card_eq_fintype_card,ZMod.card]

theorem optimum (n : ℕ) :
    (∀ {M : Type} (m : V → M), recovers m (prefixBits T f n) →
      2 ^ min n (finrank F V) ≤ Nat.card (Set.range m)) ∧
    (∃ (A : Type) (m : V → A), recovers m (prefixBits T f n) ∧
      Nat.card (Set.range m) = 2 ^ min n (finrank F V)) := by
  constructor
  · intro M m good
    let : Finite V := Module.finite_of_finite F
    have ok := (fibres _ _).mp good
    let p := Set.rangeFactorization (prefixBits T f n)
    obtain ⟨d,hd⟩ := (fibres m p).mpr (fun x y e => Subtype.ext (ok x y e))
    have onto : Surjective d := by
      rintro ⟨_,x,rfl⟩
      exact ⟨⟨m x,x,rfl⟩,hd x⟩
    rw [← growth T h f hf]
    exact Nat.card_le_card_of_surjective d onto
  · exact ⟨_,prefixBits T f n,(fibres _ _).mpr (fun _ _ e => e),growth T h f hf n⟩
end Otherness.Turns
