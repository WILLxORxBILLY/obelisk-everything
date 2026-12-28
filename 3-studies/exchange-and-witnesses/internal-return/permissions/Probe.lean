import Obelisk.Recovery
namespace Permission
variable {Slot Move : Type}

inductive Reach (src : Move → Slot → Prop) (out : Move → Slot)
    (permit : Move → Prop) (start : Slot → Prop) : Slot → Prop where
  | here {x} : start x → Reach src out permit start x
  | use {m} : permit m → (∀ y, src m y → Reach src out permit start y) →
      Reach src out permit start (out m)

variable {src : Move → Slot → Prop} {out : Move → Slot}
variable {permit : Move → Prop} {start : Slot → Prop}

theorem firstExit {x : Slot} (p : Reach src out permit start x) (lost : ¬start x) :
    ∃ m, permit m ∧ (∀ y, src m y → start y) ∧ ¬start (out m) := by
  classical
  induction p with
  | here h => exact (lost h).elim
  | @use m ok _ ih =>
    by_cases h : ∀ y, src m y → start y
    · exact ⟨m,ok,h,lost⟩
    · apply Classical.byContradiction
      intro noExit
      apply h
      intro a ha
      exact Classical.byContradiction (fun missing => noExit (ih a ha missing))

theorem forced {x : Slot} (p : Reach src out permit start x) (lost : ¬start x)
    (m : Move) (only : ∀ z, (∀ y, src z y → start y) → ¬start (out z) → z = m) :
    permit m := by
  obtain ⟨z,h,v,w⟩ := firstExit p lost
  exact only z v w ▸ h

theorem collision {State Read : Type} (read : State → Read) (goal : State → Slot)
    (a b : State) (same : read a = read b) (diff : goal a ≠ goal b) :
    ¬ ∃ d : {y // ∃ x, read x = y} → Slot, ∀ x, d ⟨read x,x,rfl⟩ = goal x := by
  intro h
  exact diff ((Obelisk.recovery_iff_constant_on_fibres read goal).mp h a b same)

theorem doubleSign {G : Type} (op : G → G → G) (neg : G → G)
    (flip : ∀ a b, op a (neg b) = neg (op a b)) (inv : ∀ a, neg (neg a) = a)
    (x y z t u : G) (first : op x y = neg z) (second : op t z = neg u) :
    op t (op x y) = u := by
  rw [first, flip, second, inv]
end Permission
#print axioms Permission.firstExit
#print axioms Permission.forced
#print axioms Permission.collision
#print axioms Permission.doubleSign
