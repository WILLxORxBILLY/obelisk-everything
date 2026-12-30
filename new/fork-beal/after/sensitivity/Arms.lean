import Palette

namespace Passage.Promise.Arms
set_option autoImplicit false
variable {d : Nat}

def Feasible (R x : Nat) (y : Fin d → Nat) : Prop :=
  0 < x ∧ ∀ j, 0 < y j ∧ x + y j ≤ R * y j ∧ y j ≤ R * x

def Bounded (R x : Nat) (y : Fin d → Nat) := Feasible R x y ∧ x ≤ 1

theorem tight (x : Nat) (y : Fin d → Nat) :
    Bounded 2 x y ↔ x = 1 ∧ ∀ j, y j = 1 ∨ y j = 2 := by
  constructor
  · rintro ⟨⟨p,f⟩,b⟩
    refine ⟨by omega,fun j => ?_⟩
    have := f j
    omega
  · rintro ⟨rfl,h⟩
    refine ⟨⟨by decide,fun j => ?_⟩,le_rfl⟩
    have := h j
    omega

theorem least (d : Nat) : Feasible 2 1 (fun _ : Fin d => 1) ∧
    ∀ x (y : Fin d → Nat), Feasible 2 x y → 1 ≤ x ∧ ∀ j, 1 ≤ y j := by
  refine ⟨⟨by decide,fun _ => by change 0 < (1:Nat) ∧ 1+1 ≤ 2*1 ∧ 1 ≤ 2*1; decide⟩,?_⟩
  exact fun _ _ f => ⟨f.1,fun j => (f.2 j).1⟩

theorem one_impossible (x : Nat) (y : Fin d → Nat) (p : 0 < d) :
    ¬ Feasible 1 x y := by
  rintro ⟨hx,h⟩
  have := (h ⟨0,p⟩).2.1
  omega

abbrev Accepted (d : Nat) := {t : Nat × (Fin d → Nat) // Bounded 2 t.1 t.2}

def codes (d : Nat) : Word d ≃ Accepted d where
  toFun a := ⟨(1,fun j => if a j then 2 else 1),
    (tight ..).mpr ⟨rfl,fun j => by cases h : a j <;> simp [h]⟩⟩
  invFun t j := decide (t.val.2 j = 2)
  left_inv a := by
    funext j
    cases h : a j <;> simp [h]
  right_inv t := by
    apply Subtype.ext
    apply Prod.ext
    · exact ((tight ..).mp t.2).1.symm
    funext j
    rcases ((tight ..).mp t.2).2 j with h|h <;> simp [h]

theorem count (d : Nat) : Nat.card (Accepted d) = 2^d := by
  rw [← Nat.card_congr (codes d),Nat.card_eq_fintype_card]
  simp [Word]

#print axioms tight
#print axioms least
#print axioms one_impossible
#print axioms codes
#print axioms count
end Passage.Promise.Arms
