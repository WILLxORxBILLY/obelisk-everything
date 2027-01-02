import TwoPort
open Module LinearMap Submodule
namespace ConfinementClock.Device
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)

lemma cutWord (c i : V) (w : List Bool) (b : Bool) :
    walk c i (w ++ [b]) → walk c i w := by
  induction w generalizing i with
  | nil => exact fun h => h.1
  | cons a w ih => exact fun h => ⟨h.1,ih _ h.2⟩

lemma appendMove (w : List Bool) (b : Bool) (x : H) :
    M.K (w ++ [b]) x = M.T b (M.K w x) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih => exact ih _

lemma visibilityDown (n : ℕ) :
    ker (M.effect (n+1) covered) ≤ ker (M.effect n covered) := by
  intro x hx
  apply (M.test_iff _ _ _).mpr
  intro w hw ne
  by_contra h
  have kill (b) : M.T b (M.K w x) = 0 := by
    by_contra e
    obtain ⟨c,hc⟩ := (M.test_iff _ _ _).mp hx (w ++ [b]) (by simp [hw])
      (by rw [M.appendMove];exact e)
    exact h ⟨c,cutWord c 0 w b hc⟩
  apply ne
  apply M.inj
  rw [map_zero,M.split false,kill,kill,add_zero]

theorem visibilityAfter (n : ℕ) (h : 2*d+1 ≤ n) :
    ker (M.effect n covered) = M.total := by
  refine le_antisymm ?_ (M.trapAll n)
  have dec : Antitone (fun j => ker (M.effect j covered)) := antitone_nat_of_succ_le M.visibilityDown
  exact (dec h).trans M.twoPortVisibility.le

def settles (d n : ℕ) : Prop :=
  ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
    (M : Device H d) (m : ℕ), n ≤ m → ker (M.effect m covered) = M.total

noncomputable def horizon (d : ℕ) : ℕ := sInf {n | settles d n}
theorem twoPortHorizon (d : ℕ) : settles d (horizon d) ∧ horizon d ≤ 2*d+1 := by
  have t : 2*d+1 ∈ {n | settles d n} := by
    intro H _ _ _ M m h
    exact M.visibilityAfter m h
  exact ⟨Nat.sInf_mem ⟨_,t⟩,Nat.sInf_le t⟩
#print axioms cutWord
#print axioms appendMove
#print axioms visibilityDown
#print axioms visibilityAfter
#print axioms twoPortHorizon
#check twoPortHorizon
