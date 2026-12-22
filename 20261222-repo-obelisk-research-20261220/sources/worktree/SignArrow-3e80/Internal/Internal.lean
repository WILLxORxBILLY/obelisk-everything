import Arrow
open Arrow Obelisk
namespace Internal
-- Coordinates on a hexagon with two antipodal starts.
-- s names one of them, b names the first move, t names the stage.
abbrev H := Bool × Bool × Bool
def visible (h : H) := (xor h.1 h.2.2, h.2.1)
theorem first : Rec visible (fun h => h.2.1) := by
  apply (recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact congrArg Prod.snd e
theorem noStage : ¬ Rec visible (fun h => h.2.2) := by
  intro h
  have bad : false = true := (recovery_iff_constant_on_fibres _ _).mp h
    (false,false,false) (true,false,true) rfl
  cases bad
theorem noLater {Y : Type} (f : Bool × Bool → Y) :
    ¬ Rec (fun h => f (visible h)) (fun h => h.2.2) :=
  permanent _ _ f noStage
theorem stagePrice (m : Nat) :
    (∃ r : H → Fin m, Rec (fun h => (visible h,r h)) id) ↔ 2 ≤ m := by
  let w : Fin 2 → H := fun i => (decide (i.val = 1), false, decide (i.val = 1))
  let tag : H → Fin 2 := fun h => if h.2.2 then 1 else 0
  suffices sep : Inj (fun i => id (w i)) by
    exact exactRepair visible id w (by decide +kernel) sep tag (by
      rintro ⟨a,b,c⟩ ⟨d,e,f⟩ eq h
      cases a <;> cases c <;> cases d <;> cases f <;>
        simp [tag,visible] at eq h ⊢ <;> simp_all)
  intro x y eq
  have e := congrArg Prod.fst eq
  change decide (x.val = 1) = decide (y.val = 1) at e
  apply Fin.ext
  simp at e
  omega
theorem allSix : ¬ Rec (fun h : Fin 3 × Bool =>
    if h.2 then (h.1 + 1) else (h.1 + 2)) Prod.snd := by
  intro h
  have e : true = false := (recovery_iff_constant_on_fibres _ _).mp h
    (1,true) (0,false) (by decide)
  cases e
theorem attractor {X : Type} (step : X → X) (p : X → Prop)
    (stay : ∀ x, p x → p (step x)) (x : X) (n : Nat)
    (returning : Nat → X) (a : returning 0 = step x)
    (b : ∀ i, returning (i+1) = step (returning i))
    (c : returning n = x) (enter : p (step x)) : p x := by
  have h : ∀ i, p (returning i) := by
    intro i
    induction i with
    | zero => rwa [a]
    | succ i ih => rw [b]; exact stay _ ih
  exact c ▸ h n
#print axioms first
#print axioms noStage
#print axioms noLater
#print axioms stagePrice
#print axioms allSix
#print axioms attractor
end Internal
