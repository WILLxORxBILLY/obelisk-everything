import Recover

/-! The observable is defined with a binary relation, addition and
reversal alone. Neither a matrix nor numerical weights are arguments. -/
namespace Obelisk.Frontier
open Obelisk.Grouping.CountFromContrast
noncomputable section

def profile (D : RelationOnBags) (z v x : Bag) : Bag → Prop :=
  fun w => Reach D z v (x+w)

def Active (D : RelationOnBags) (z v x : Bag) : Prop :=
  ∀ w : Bag, ∃ n : ℕ, 0 < n ∧ profile D z v (x + n • w) = profile D z v x

def Observable (D : RelationOnBags) (z v : Bag) :=
  {p : Bag → Prop // ∃ x, profile D z v x = p ∧ Active D z v x}

theorem profiles (z v x y : Bag) :
    profile dark z v x = profile dark z v y ↔
    (closure z v).mkQ x = (closure z v).mkQ y := by
  rw [← continuation]
  simp only [profile, funext_iff, intrinsic, same, accepts, eq_iff_iff]

theorem active (z v x : Bag) :
    Active dark z v x ↔ returns ((closure z v).mkQ x) := by
  simp only [Active,returns,profiles,map_add,map_nsmul]

theorem equivalent (z v : Bag) : Nonempty (Returning z v ≃ Observable dark z v) := by
  choose lift hl using (Submodule.Quotient.mk_surjective (closure z v))
  have proj (q : State z v) : (closure z v).mkQ (lift q) = q := hl q
  let observe (q : Returning z v) : Observable dark z v :=
    ⟨profile dark z v (lift q.val),lift q.val,rfl,
      (active _ _ _).mpr (by rw [proj]; exact q.2)⟩
  refine ⟨Equiv.ofBijective observe ⟨?_,?_⟩⟩
  · intro p q eq
    have eq' := (profiles z v (lift p.val) (lift q.val)).mp (congrArg Subtype.val eq)
    rw [proj,proj] at eq'
    exact Subtype.ext eq'
  · rintro ⟨_,x,rfl,hx⟩
    refine ⟨⟨_,(active _ _ _).mp hx⟩,Subtype.ext ?_⟩
    exact (profiles z v (lift ((closure z v).mkQ x)) x).mpr (proj _)

theorem forced (D : RelationOnBags) (h : Compact D) (z v : Bag) :
    Finite (Observable D z v) ∧ (Nat.card (Observable D z v) : ℤ) = count z v := by
  rw [(compact_iff D).mp h]
  obtain ⟨e⟩ := equivalent z v
  have inst := returning_finite z v
  exact ⟨Finite.of_equiv _ e, by rw [← Nat.card_congr e,return_count]⟩

theorem observable_count (z v : Bag) :
    (Nat.card (Observable dark z v) : ℤ) = count z v :=
  (forced dark ((compact_iff dark).mpr rfl) z v).2

theorem coefficient (k : ℤ)
    (agrees : ∀ z v : Bag, (Nat.card (Observable dark z v) : ℤ) =
      k * dot_raw (flipPair z) v ^ 2 + dot_raw (Obelisk.Grouping.Orbit.H (flipPair z)) v ^ 2) :
    k = 2 := by
  have h := agrees ![1,0,0,0] ![0,1,0,0]
  rw [observable_count] at h
  simp [count,dot_raw,flipPair,Obelisk.Grouping.Orbit.H] at h
  exact h.symm

theorem trial : Nat.card (Observable dark ![1,0,0,0] ![0,2,1,0]) = 9 := by
  have h := observable_count ![1,0,0,0] ![0,2,1,0]
  rw [show count ![1,0,0,0] ![0,2,1,0] = 9 by decide] at h
  exact_mod_cast h
end
end Obelisk.Frontier
#print axioms Obelisk.Frontier.equivalent
#print axioms Obelisk.Frontier.forced
#print axioms Obelisk.Frontier.coefficient
#print axioms Obelisk.Frontier.trial
