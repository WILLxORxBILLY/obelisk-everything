import Std
import Obelisk.Recovery
namespace Descent
variable {I : Type}
abbrev Mask (I : Type) := I → Prop
def read (A : Mask I) (x : I → Bool) : {i // A i} → Bool := fun i => x i.val
def Rec {X Y Z : Type} (f : X → Y) (g : X → Z) :=
  ∃ d : {y // ∃ x, f x = y} → Z, ∀ x, d ⟨f x, x, rfl⟩ = g x
theorem containment (A B : Mask I) : Rec (read A) (read B) ↔ ∀ i, B i → A i := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i b
    apply Classical.byContradiction
    intro a
    classical
    have same : read A (fun _ => false) = read A (fun j => decide (j=i)) := by
      funext j
      have ne : j.val ≠ i := fun p => a (p ▸ j.property)
      simp [read,ne]
    have bad := congrFun (h _ _ same) ⟨i,b⟩
    simp [read] at bad
  · intro h x y e
    funext i
    exact congrFun e ⟨i.val,h i.val i.property⟩
theorem joined (A B : Mask I) (x y : I → Bool) :
    (read A x,read B x) = (read A y,read B y) ↔
    read (fun i => A i ∨ B i) x = read (fun i => A i ∨ B i) y := by
  constructor
  · intro h
    funext i
    rcases i.property with hi|hi
    · exact congrFun (congrArg Prod.fst h) ⟨i.val,hi⟩
    · exact congrFun (congrArg Prod.snd h) ⟨i.val,hi⟩
  · intro h
    exact Prod.ext (funext fun i => congrFun h ⟨i.val,Or.inl i.property⟩)
      (funext fun i => congrFun h ⟨i.val,Or.inr i.property⟩)
theorem glue (A B : Mask I) (x y : I → Bool) :
    (∃ z, read A z = read A x ∧ read B z = read B y) ↔
    read (fun i => A i ∧ B i) x = read (fun i => A i ∧ B i) y := by
  constructor
  · rintro ⟨z,h,k⟩
    funext i
    exact (congrFun h ⟨i.val,i.property.1⟩).symm.trans (congrFun k ⟨i.val,i.property.2⟩)
  · intro h
    classical
    refine ⟨fun i => if A i then x i else y i,?_,?_⟩
    · funext i
      simp [read,i.property]
    · funext i
      by_cases hi : A i
      · have a : x i.val = y i.val := congrFun h ⟨i.val,hi,i.property⟩
        simp [read,hi,a]
      · simp [read,hi]
theorem common {Z : Type} (A B : Mask I) (q : (I → Bool) → Z)
    (ha : Rec (read A) q) (hb : Rec (read B) q) :
    Rec (read (fun i => A i ∧ B i)) q := by
  unfold Rec at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at ha hb ⊢
  intro x y h
  obtain ⟨z,hx,hy⟩ := (glue A B x y).mpr h
  exact (ha z x hx).symm.trans (hb z y hy)
end Descent
#print axioms Descent.containment
#print axioms Descent.joined
#print axioms Descent.glue
#print axioms Descent.common
