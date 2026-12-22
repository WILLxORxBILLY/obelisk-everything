import Std

/-! With only two active charges, otherness is Boolean disequality.
Every relation defined by a network of such constraints, including
fixed charges and arbitrary hidden ports, is closed under ternary XOR. -/
namespace Obelisk.Computation

universe u
variable {P : Type u}

/-- Pins are allowed to prescribe any collection of constant charges. -/
def BinaryValid (edge : P → P → Prop) (pin : P → Bool → Prop)
    (a : P → Bool) : Prop :=
  (∀ u v, edge u v → a u ≠ a v) ∧ (∀ u b, pin u b → a u = b)

/-- Each vertex receives the parity of its three charges. -/
def parityAssignment (a b c : P → Bool) (v : P) : Bool :=
  a v ^^ b v ^^ c v

private theorem parity_other : ∀ x y u v s t : Bool,
    x ≠ y → u ≠ v → s ≠ t → (x ^^ u ^^ s) ≠ (y ^^ v ^^ t) := by
  decide

theorem binary_parity {edge : P → P → Prop} {pin : P → Bool → Prop}
    {a b c : P → Bool} (ha : BinaryValid edge pin a)
    (hb : BinaryValid edge pin b) (hc : BinaryValid edge pin c) :
    BinaryValid edge pin (parityAssignment a b c) := by
  constructor
  · intro u v e
    exact parity_other _ _ _ _ _ _ (ha.1 _ _ e) (hb.1 _ _ e) (hc.1 _ _ e)
  · intro v i p
    unfold parityAssignment
    rw [ha.2 v i p,hb.2 v i p,hc.2 v i p]
    cases i <;> rfl

/-- Extension semantics permits arbitrarily many assignments of the
internal ports for each accepted boundary value. -/
def BinaryAccepts (edge : P → P → Prop) (pin : P → Bool → Prop)
    (x y z : P) (i j k : Bool) : Prop :=
  ∃ a : P → Bool, BinaryValid edge pin a ∧ a x = i ∧ a y = j ∧ a z = k

/-- The three NAND rows with output true force the forbidden fourth row. -/
theorem no_binary_nand (edge : P → P → Prop) (pin : P → Bool → Prop)
    (x y z : P) :
    ¬ (∀ i j k : Bool, BinaryAccepts edge pin x y z i j k ↔ k = !(i && j)) := by
  intro h
  obtain ⟨a,ha,ax,ay,az⟩ := (h false false true).mpr rfl
  obtain ⟨b,hb,bx,by',bz⟩ := (h false true true).mpr rfl
  obtain ⟨c,hc,cx,cy,cz⟩ := (h true false true).mpr rfl
  have bad : BinaryAccepts edge pin x y z true true true := by
    refine ⟨_,binary_parity ha hb hc,?_,?_,?_⟩
    · unfold parityAssignment
      rw [ax,bx,cx]
      rfl
    · unfold parityAssignment
      rw [ay,by',cy]
      rfl
    · unfold parityAssignment
      rw [az,bz,cz]
      rfl
  have contradictionRow := (h true true true).mp bad
  contradiction

end Obelisk.Computation
#print axioms Obelisk.Computation.binary_parity
#print axioms Obelisk.Computation.no_binary_nand
