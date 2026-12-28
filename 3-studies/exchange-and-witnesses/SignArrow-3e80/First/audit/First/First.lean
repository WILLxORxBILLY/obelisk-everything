import Arrow
open Obelisk Arrow
namespace First
variable {X Y Z Q : Type}

inductive Chain (l : X → Y) (r : X → Z) : X → X → Prop where
 | left {x y} : l x = l y → Chain l r x y
 | right {x y} : r x = r y → Chain l r x y
 | link {x y z} : Chain l r x y → Chain l r y z → Chain l r x z

theorem common (l : X → Y) (r : X → Z) (f : X → Q) :
    Rec l f ∧ Rec r f ↔ ∀ x y, Chain l r x y → f x = f y := by
  unfold Rec
  rw [recovery_iff_constant_on_fibres, recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨a,b⟩ x y t
    induction t with
    | left e => exact a _ _ e
    | right e => exact b _ _ e
    | link _ _ u v => exact u.trans v
  · intro h
    exact ⟨fun x y e => h x y (.left e),fun x y e => h x y (.right e)⟩

theorem noRead (l : X → Y) (r : X → Z) (f : X → Q)
    (con : ∀ x y, Chain l r x y) (ne : ∃ x y, f x ≠ f y) :
    ¬ (Rec l f ∧ Rec r f) := by
  obtain ⟨x,y,n⟩ := ne
  exact fun h => n ((common l r f).mp h x y (con x y))

theorem intersectionRead (l : X → Y × Y) (p : X → Q)
    (has : Y → Q → Prop) (hit : ∀ x, has (l x).1 (p x) ∧ has (l x).2 (p x))
    (unique : ∀ x q, has (l x).1 q → has (l x).2 q → p x = q) : Rec l p := by
  apply (recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  apply unique
  · rw [e];exact (hit y).1
  · rw [e];exact (hit y).2

-- Predecessor inside one four-clique. The final triple can be any other vertex.
abbrev Pair := {z : Fin 4 × Fin 4 // z.1 ≠ z.2}
def localView {m : Nat} (c : Fin 4 → Fin m) (s : Pair) := (c s.val.1,s.val.2)
def orig (s : Pair) := s.val.1
theorem four (m : Nat) :
    (∃ c : Fin 4 → Fin m, Rec (localView c) orig) ↔ 4 ≤ m := by
  constructor
  · rintro ⟨c,h⟩
    apply count c
    intro x y e
    have ex : ∀ a b : Fin 4, ∃ z : Fin 4, a ≠ z ∧ b ≠ z := by decide +kernel
    obtain ⟨z,u,v⟩ := ex x y
    exact (recovery_iff_constant_on_fibres _ _).mp h ⟨(x,z),u⟩ ⟨(y,z),v⟩
      (congrArg (fun i => (i,z)) e)
  · intro h
    refine ⟨fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩, ?_⟩
    apply (recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    exact Fin.ext (congrArg (fun a : Fin m × Fin 4 => a.1.val) e)
#print axioms common
#print axioms noRead
#print axioms intersectionRead
#print axioms four
end First
