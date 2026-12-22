import Boolean
/-! Finite certificates for the information lower bound. The fixed
probe search uses the pair separation criterion below. -/
namespace Retained
open Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
def reps : List Triple := [(0, 0, 0),(0, 0, 1),(0, 0, 2),(0, 1, 0),(0, 1, 1),(0, 1, 2),(0, 2, 0),(0, 2, 1),(0, 2, 2),(0, 2, 3),(1, 0, 0),(1, 0, 1),(1, 0, 2),(1, 1, 0),(1, 1, 1),(1, 1, 2),(1, 2, 0),(1, 2, 1),(1, 2, 2),(1, 2, 3),(2, 0, 0),(2, 0, 1),(2, 0, 2),(2, 0, 3),(2, 1, 0),(2, 1, 1),(2, 1, 2),(2, 1, 3),(2, 2, 0),(2, 2, 1),(2, 2, 2),(2, 2, 3),(2, 3, 0),(2, 3, 1),(2, 3, 2),(2, 3, 3)]
def target3 (u : Triple) := relations 1 u.1 u.2.1 u.2.2
theorem distinct : (reps.map target3).Nodup := by
  set_option maxHeartbeats 8000000 in decide +kernel
theorem lower (n : Nat) (r : Triple → Fin n) (e : Decode r target3) : 36 ≤ n := by
  have sep := (Obelisk.recovery_iff_constant_on_fibres _ _).mp e
  have k : (reps.map r).Nodup := by
    apply List.pairwise_map.mpr
    have g : List.Pairwise (fun i j => target3 i ≠ target3 j) reps :=
      List.pairwise_map.mp distinct
    exact g.imp (fun {i j} t w => t (sep i j w))
  have b : reps.map r ⊆ List.finRange n := fun _ _ => List.mem_finRange _
  have h := k.length_le_of_subset b
  rw [List.length_map,List.length_finRange] at h
  exact h
theorem noFive (r : Triple → Fin 32) : ¬ Decode r target3 := by
  intro e
  have := lower _ _ e
  omega

theorem menuCriterion {P : Type} (r : P → Triple → Bool) :
    Decode (fun t p => r p t) target3 ↔
    ∀ i j, target3 i ≠ target3 j → ∃ p, r p i ≠ r p j := by
  rw [show Decode _ _ ↔ _ from Obelisk.recovery_iff_constant_on_fibres
    (fun t p => r p t) target3]
  constructor
  · intro k i j h
    apply Classical.byContradiction
    intro e
    apply h
    apply k
    funext p
    exact Classical.byContradiction fun d => e ⟨p,d⟩
  · intro k i j h
    apply Classical.byContradiction
    intro g
    obtain ⟨p,d⟩ := k i j g
    exact d (congrFun h p)

theorem attainSix : Decode (fun t => pick (target3 t)) target3 := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  have k (u : Triple) : unpack6 (pick (target3 u)) = target3 u := truth 1 _ _ _ (by decide)
  exact (k i).symm.trans ((congrArg unpack6 e).trans (k j))
end Retained
