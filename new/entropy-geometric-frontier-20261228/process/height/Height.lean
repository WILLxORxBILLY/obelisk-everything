import Std

namespace Height
set_option autoImplicit false

/-- V is the ambient binary space. T consists of abstract trees with meanings in F.
Only right additivity of the comparison is used. -/
structure System (V T : Type) where
  F : V → Prop
  xor : V → V → V
  B : V → V → Bool
  add : ∀ x y z, B x (xor y z) = (B x y ^^ B x z)
  common : ∀ x y, F x → F y → B x y = false →
    ∃ z, F z ∧ B x z = true ∧ B y z = true
  value : T → V
  inside : ∀ t, F (value t)
  depth : T → Nat
  pair : T → T → T → Prop
  node : ∀ t, 0 < depth t → ∃ p q, pair p q t
  shape : ∀ p q t, pair p q t →
    B (value p) (value q) = true ∧
    value t = xor (value p) (value q) ∧ depth t = max (depth p) (depth q) + 1
  fuse : ∀ p q, B (value p) (value q) = true → ∃ t, pair p q t

variable {V T : Type} (S : System V T)

def Witnesses (h₀ : Nat) : Prop :=
  ∀ v, S.F v → ∃ y, S.value y = v ∧ S.depth y ≤ h₀

def Downward (present : T → Prop) : Prop :=
  ∀ p q t, S.pair p q t → present t → present p ∧ present q

/-- The quantifier includes abstract trees that have never been built. -/
def Owed (present : T → Prop) (p : T) (limit : Nat) : Prop :=
  ∀ z, S.B (S.value p) (S.value z) = true → S.depth z < limit → present z

def OwnStep (present : T → Prop) : Prop :=
  ∀ p q t, S.pair p q t → present t →
    Owed S present p (S.depth q) ∧ Owed S present q (S.depth p)

variable {present : T → Prop} {h₀ d : Nat}

/-- A silent tree is a child of an abstract tree that touches the operand. -/
theorem extension (hw : Witnesses S h₀) (p z : T)
    (silent : S.B (S.value p) (S.value z) = false) :
    ∃ y t, S.pair z y t ∧ S.B (S.value p) (S.value t) = true ∧
      S.depth t ≤ max (S.depth z) h₀ + 1 := by
  obtain ⟨v, hv, hp, hz⟩ := S.common _ _ (S.inside p) (S.inside z) silent
  obtain ⟨y, hy, hl⟩ := hw v hv
  subst v
  obtain ⟨t, ht⟩ := S.fuse z y hz
  obtain ⟨_, val, dep⟩ := S.shape z y t ht
  refine ⟨y, t, ht, ?_, ?_⟩
  · rw [val, S.add, silent, hp]
    rfl
  · omega

theorem from_operand (hw : Witnesses S h₀) (hd : Downward S present)
    (p : T) (limit : Nat) (owed : Owed S present p limit)
    (large : max d h₀ + 1 < limit) :
    ∀ z, S.depth z ≤ d → present z := by
  intro z hz
  cases h : S.B (S.value p) (S.value z) with
  | true => exact owed z h (by omega)
  | false =>
    obtain ⟨y, t, pair, touch, dep⟩ := extension S hw p z h
    exact (hd _ _ _ pair (owed t touch (by omega))).1

/-- One tall enacted tree forces the complete abstract layer through depth d. -/
theorem certificate (hw : Witnesses S h₀) (hd : Downward S present)
    (own : OwnStep S present) (t : T) (ht : present t)
    (tall : max d h₀ + 2 < S.depth t) :
    ∀ z, S.depth z ≤ d → present z := by
  obtain ⟨p, q, pair⟩ := S.node t (by omega)
  obtain ⟨_, _, dep⟩ := S.shape p q t pair
  obtain ⟨left, right⟩ := own p q t pair ht
  by_cases h : S.depth p ≤ S.depth q
  · exact from_operand S hw hd p (S.depth q) left (by omega)
  · exact from_operand S hw hd q (S.depth p) right (by omega)

#print axioms extension
#print axioms from_operand
#print axioms certificate
end Height
