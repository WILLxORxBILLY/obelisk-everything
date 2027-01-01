import Demand
open ObeliskChain Demand
namespace Valuation
variable {S I : Type} (step : S → I → S)

theorem concatenate (x : S) (u v : List I) :
    run step x (u ++ v) = run step (run step x u) v := by
  induction u generalizing x with
  | nil => rfl
  | cons i w ih => exact ih (step x i)

-- A two-image word and one generating column suffice for all nonconstant views.
theorem universal (V : List (S → Bool)) (b : S → Bool) (p q : S) (w : List I)
    (image : ∀ x, run step x w = if b x then p else q)
    (connected : ∀ a d, Path step p q a d)
    (generates : (∀ u : List I, Aff V (fun x => b (run step x u))) →
      ∀ t : S → Bool, Aff V t)
    (v : S → Bool) (varies : Varies v)
    (reads : ∀ u : List I, Aff V (fun x => v (run step x u))) :
    ∀ t : S → Bool, Aff V t := by
  classical
  have ne := (force_pair step p q).mpr connected v varies
  have h : ∃ z, future step v p z ≠ future step v q z := by
    apply Classical.byContradiction
    intro e
    apply ne
    funext z
    exact Classical.byContradiction (fun no => e ⟨z,no⟩)
  obtain ⟨z,diff⟩ := h
  rw [Demand.observe,Demand.observe] at diff
  apply generates
  intro u
  let c := v (run step q z)
  have free : Aff V (fun _ => c) := ⟨c,[],by simp,fun _ => by simp [affv,xs]⟩
  have e : (fun x => b (run step x u)) =
      (fun x => xor c (v (run step x ((u ++ w) ++ z)))) := by
    funext x
    rw [concatenate,concatenate,image]
    dsimp [c]
    cases b (run step x u) <;> simp
    cases a : v (run step p z) <;> cases d : v (run step q z) <;> simp_all
  rw [e]
  exact aff_xor _ _ _ free (reads _)
end Valuation
#print axioms Valuation.universal
