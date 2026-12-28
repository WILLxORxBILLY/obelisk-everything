import PxUpper
import PxGroup
set_option autoImplicit false
noncomputable section
namespace PxFinal
open Twisted Otherness.Return Px Module PxKernel PxGroup
variable {V E H : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E] [Group H]
variable (D : Model V E) [FiniteDimensional F V]
theorem exactKernel (dim : 6 ≤ finrank F V) (P : E → H) (U : V → H) (d : V → E)
    (h : Laws D P U) :
    Satisfies D P U d ↔ perp D ≤ kernel D P U h :=
  (kernelIff D P U d h).trans (leastLocal D dim d _ (PxGroup.stable D P U h))

theorem noSection (dim : 6 ≤ finrank F V) (P : E → H) (U : V → H) (d : V → E)
    (h : Laws D P U) (inj : Function.Injective P) : ¬ Satisfies D P U d := by
  intro good
  have hr : D.r ∈ perp D := D.altE.self_eq_zero _
  have p : P D.r = 1 := (exactKernel D dim P U d h).mp good hr
  have e := inj (p.trans (kernelZero D P U h).symm)
  have a := D.er
  rw [e,map_zero] at a
  exact zero_ne_one a

def Rec {Y : Type} (f : perp D → Y) :=
  ∃ g : {y // ∃ x, f x = y} → perp D, ∀ x, g ⟨f x,x,rfl⟩ = id x

omit [FiniteDimensional F V] in
theorem decoder {Y : Type} (f : perp D → Y) : Rec D f ↔ Function.Injective f := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => h _ _ e,fun h _ _ e => h e⟩

theorem bits [FiniteDimensional F E] :
    (∃ f : perp D → Fin (finrank F V + 1) → F, Rec D f) ∧
    ∀ n : ℕ, ∀ f : perp D → Fin n → F, Rec D f → finrank F V + 1 ≤ n := by
  let e := (Module.finBasisOfFinrankEq F (perp D) (perp_dim D)).equivFun
  refine ⟨⟨e,(decoder D e).mpr e.injective⟩,?_⟩
  intro n f h
  have a := Fintype.card_le_of_injective (f ∘ e.symm) (((decoder D f).mp h).comp e.symm.injective)
  simp only [Fintype.card_fun,Fintype.card_fin,show Fintype.card F = 2 from ZMod.card 2] at a
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < (2:ℕ))).mp a
end PxFinal
end
