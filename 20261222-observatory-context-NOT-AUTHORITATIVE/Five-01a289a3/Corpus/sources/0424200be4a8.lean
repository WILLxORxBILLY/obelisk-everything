import FiveEditBoundary
namespace QB
/-- Information cost on the fourteen excess labels, with fixed q and radius. -/
def excessRecovery {Z : Type} (extra : Fin 14 → Z) :=
  ∃ d : {y // ∃ i, ((7:ℕ), extra i) = y} → Fin 14, ∀ i, d ⟨(7,extra i),i,rfl⟩ = i

theorem excessCriterion {Z : Type} (extra : Fin 14 → Z) :
    excessRecovery extra ↔ Function.Injective extra := by
  unfold excessRecovery
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => h _ _ (Prod.ext rfl e), fun h _ _ e => h (congrArg Prod.snd e)⟩

theorem excessBits (b : ℕ) : (∃ extra : Fin 14 → Fin (2^b), excessRecovery extra) ↔ 4 ≤ b := by
  constructor
  · rintro ⟨extra,h⟩
    have t := Fintype.card_le_of_injective extra ((excessCriterion extra).mp h)
    simp only [Fintype.card_fin] at t
    by_contra! l
    have p : 2^b ≤ (2:ℕ)^3 := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  · intro h
    have p : 14 ≤ 2^b := le_trans (by decide : 14 ≤ (2:ℕ)^4) (Nat.pow_le_pow_right (by decide) h)
    exact ⟨Fin.castLE p,(excessCriterion _).mpr (fun _ _ e => Fin.ext (congrArg (fun x : Fin (2^b) => x.val) e))⟩
end QB
