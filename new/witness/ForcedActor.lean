import ChoicePair
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
namespace Witness
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S : P n → Prop} {x y a b z w : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

-- The target ranges over the ENTIRE positive fibre of z.
-- Which fixed actor is certain to hit for every such target?
def SameRow (a z : P n) := ∀ t, B a t = B z t

theorem sole_actor (live : Active D z) :
    (∀ w, B z w = true → B a w = true) ↔ SameRow D a z := by
  constructor
  · intro u t
    apply Classical.byContradiction
    intro k
    have g : Active D (a +ₒ z) := by
      refine ⟨t,?_⟩
      rw [Routing.add]
      revert k
      cases B a t <;> cases B z t <;> decide
    obtain ⟨w,h,p⟩ := Activity.common D live g
    rw [Routing.add,u w h,h] at p
    contradiction
  · intro e w h
    exact (e w).trans h

include sym in
theorem neither_safe (r : Rad D S z) (m : S b) (h : B x b = true)
    (live : Active D z) :
    ¬ (∀ w, B z w = true → B x w = true) ∧
    ¬ (∀ w, B z w = true → B (x +ₒ z) w = true) := by
  have c : B z b = false := (pairD_symm D sym z b).trans (r.2 b m)
  constructor
  · intro u
    rw [(sole_actor D live).mp u b,c] at h
    contradiction
  · intro u
    have e := (sole_actor D live).mp u b
    rw [Routing.add,h,c] at e
    contradiction

include sym diag
theorem shift_stays (e : SameRow D a z) (h : B z w = true) :
    B z (w +ₒ a) = true := by
  have q : B z a = false := (e a).symm.trans (pairD_self D sym diag a)
  rw [Routing.addR,h,q]
  rfl

theorem all_words (live : Active D z) (xs : List (P n)) :
    (∀ w, B z w = true → Positive D w xs) ↔ ∀ i ∈ xs, SameRow D i z := by
  induction xs with
  | nil => simp [Positive]
  | cons a l ih =>
    rw [List.forall_mem_cons]
    constructor
    · intro u
      have e : SameRow D a z := (sole_actor D live).mp (fun w h => (u w h).1)
      refine ⟨e,ih.mp ?_⟩
      intro w h
      have q := u (w +ₒ a) (shift_stays D sym diag e h)
      have j := q.2
      rw [(at_hit D q.1).1,Oriented.undo] at j
      exact j
    · rintro ⟨e,g⟩ w h
      have p := (sole_actor D live).mpr e w h
      refine ⟨p,?_⟩
      rw [(at_hit D p).1]
      exact ih.mpr g _ (shift_stays D sym diag e h)

end Witness
#print axioms Witness.sole_actor
#print axioms Witness.neither_safe
#print axioms Witness.shift_stays
#print axioms Witness.all_words
