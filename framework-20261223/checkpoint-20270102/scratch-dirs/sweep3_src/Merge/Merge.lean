import Return

/-! Include just the proposed identities and consequences of determinism. -/
namespace ChangeQuestion.Merge
open Return
set_option autoImplicit false
variable {Q : Type}

inductive Close (H : List Q → List Q → Prop) : List Q → List Q → Prop where
  | base {u v} : H u v → Close H u v
  | refl (u : List Q) : Close H u u
  | symm {u v} : Close H u v → Close H v u
  | trans {u v w} : Close H u v → Close H v w → Close H u w
  | step (i : Q) {u v} : Close H u v → Close H (u ++ [i]) (v ++ [i])

def setoid (H : List Q → List Q → Prop) : Setoid (List Q) where
  r := Close H
  iseqv := ⟨Close.refl,Close.symm,Close.trans⟩

theorem raw_close {S : Type} {H : List Q → List Q → Prop} {M : Machine Q S} {s : S}
    (f : ∀ u v, H u v → go M s u = go M s v) {u v : List Q} (h : Close H u v) :
    go M s u = go M s v := by
  induction h with
  | base e => exact f _ _ e
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ a b => exact a.trans b
  | step i _ ih => rw [Return.append,Return.append,ih]

end ChangeQuestion.Merge
#print axioms ChangeQuestion.Merge.raw_close
