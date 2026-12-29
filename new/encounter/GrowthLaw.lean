import Additional
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity
namespace Encounter
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S K : P n → Prop} {x y a z : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable {r t : P n}

-- Every non-radical target can realize a hidden addition if a silent
-- external displacement exists. Both the inside twin and the new actor hit.
theorem hidden_choice (s : Pool D S) (m : S x) (u : S a) (hit : B x a = true)
    (q : QuietOn D S z) (o : ¬ S z) :
    ¬ S (a +ₒ z) ∧ B x (a +ₒ z) = true ∧ Fits D S (a +ₒ z) :=
  ⟨fun h => o ((back D s u).mp h),by rw [Routing.addR,q x m,hit];rfl,
    a,u,(agree_shift D).mpr q⟩

include sym
-- If a radical witness exists, choose an outside hit that registers
-- against it. Activity.common produces a single partner hitting both.
theorem visible_choice (s : Pool D S) (v : Active D x) (q : Rad D S r) (k : Active D r) :
    ∃ y, ¬ S y ∧ B x y = true ∧ ¬ Fits D S y := by
  obtain ⟨y,m,h⟩ := Activity.common D v k
  have e := (recognized D sym s).mpr ⟨r,q,h⟩
  exact ⟨y,fun f => e (member_fits D f),m,e⟩

include diag
theorem successor (m : S x) (h : B x y = true) :
    Grown S y (x +ₒ y) ∧ ¬ Rad D (Grown S y) (x +ₒ y) := by
  refine ⟨Or.inr (by rwa [Oriented.undo]),fun e => ?_⟩
  have g := e.2 x (Or.inl m)
  rw [Routing.addR,pairD_self D sym diag,h] at g
  contradiction

-- In the hidden case the new radical consists of two disjoint copies
-- of the old one. Use a+y as the second coset representative.
theorem hidden_rad (s : Pool D S) (m : S a) (e : Agree D S a y) :
    Rad D (Grown S y) t ↔ Rad D S t ∨ Rad D S (t +ₒ (a +ₒ y)) := by
  have k := (difference D).mp e
  have l : B y (a +ₒ y) = false := by
    rw [Routing.addR,pairD_symm D sym y a,← e a m,pairD_self D sym diag,pairD_self D sym diag]
    rfl
  have f (t) : S (t +ₒ (a +ₒ y)) ↔ S (t +ₒ y) := by
    have j : t +ₒ (a +ₒ y) = a +ₒ (t +ₒ y) := by
      funext j; exact Bool.xor_left_comm _ _ _
    rw [j,back D s m]
  have q (u) (g : Rad D S u) : B y u = false := by
    rw [pairD_symm D sym y u,← e _ g.1,pairD_symm D sym u a,g.2 a m]
  rw [new_rad D s]
  constructor
  · rintro ⟨h,g,_⟩
    rcases h with h|h
    · exact Or.inl ⟨h,g⟩
    · exact Or.inr ⟨(f t).mpr h,fun b p => by rw [Routing.addR,g b p,k b p];rfl⟩
  · rintro (h|h)
    · exact ⟨.inl h.1,h.2,q _ h⟩
    · have r := q _ h
      rw [Routing.addR,l,Bool.xor_false] at r
      refine ⟨.inr ((f t).mp h.1),?_,r⟩
      intro u v
      have b := h.2 u v
      rwa [Routing.addR,k u v,Bool.xor_false] at b

end Encounter
#print axioms Encounter.hidden_choice
#print axioms Encounter.visible_choice
#print axioms Encounter.successor
#print axioms Encounter.hidden_rad
