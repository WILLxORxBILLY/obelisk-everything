
/-! ## 58. Prices from steps that erase nothing (DICTIONARY.md lines 59 and 60: `other` cost 0, `change` cost 1; D5:
    "`other` is a CNOT-level (Clifford) operation with no ancilla; `change` needs a Toffoli"). Every reversible step
    on two bits is affine, so no such step outputs a nonaffine gate; one extra bit suffices for every gate. So the price
    of a two-input gate, counted as the extra bits an erasure-free step needs, is 0 for the affine gates and 1 for every
    other gate. -/
namespace Prices
open ChangeForced
/-- A step on two bits that erases nothing: different inputs give different outputs. -/
def Rev2 (s : Bool → Bool → Bool × Bool) : Prop := ∀ x y x' y', s x y = s x' y' → x = x' ∧ y = y'
theorem table_core : ∀ t0 t1 t2 t3 t4 t5 t6 t7 : Bool,
    let s := fun x y : Bool => if x then (if y then (t6, t7) else (t4, t5)) else (if y then (t2, t3) else (t0, t1))
    (∀ x y x' y' : Bool, s x y = s x' y' → x = x' ∧ y = y') →
    (∃ p q r : Bool, ∀ x y : Bool, (s x y).1 = xor (xor (p && x) (q && y)) r) ∧
    (∃ p q r : Bool, ∀ x y : Bool, (s x y).2 = xor (xor (p && x) (q && y)) r) := by decide
theorem table_eq (s : Bool → Bool → Bool × Bool) (x y : Bool) :
    s x y = (if x then (if y then ((s true true).1, (s true true).2) else ((s true false).1, (s true false).2))
      else (if y then ((s false true).1, (s false true).2) else ((s false false).1, (s false false).2))) := by
  cases x <;> cases y <;> rfl
/-- Every erasure-free step on two bits is affine in both outputs. -/
theorem rev2_affine (s : Bool → Bool → Bool × Bool) (h : Rev2 s) :
    Affine2 (fun x y => (s x y).1) ∧ Affine2 (fun x y => (s x y).2) := by
  have k := table_core (s false false).1 (s false false).2 (s false true).1 (s false true).2
    (s true false).1 (s true false).2 (s true true).1 (s true true).2
  simp only [← table_eq s] at k
  exact k h
/-- So no erasure-free step on two bits outputs a nonaffine gate, AND included. -/
theorem rev2_no_change (g : Bool → Bool → Bool) (hg : ¬ Affine2 g) (s : Bool → Bool → Bool × Bool) (h : Rev2 s) :
    ¬ (∀ x y, (s x y).1 = g x y) ∧ ¬ (∀ x y, (s x y).2 = g x y) := by
  obtain ⟨a1, a2⟩ := rev2_affine s h
  refine ⟨fun e => hg ?_, fun e => hg ?_⟩
  · obtain ⟨p, q, r, hp⟩ := a1; exact ⟨p, q, r, fun x y => by rw [← e x y]; exact hp x y⟩
  · obtain ⟨p, q, r, hp⟩ := a2; exact ⟨p, q, r, fun x y => by rw [← e x y]; exact hp x y⟩
/-- One extra bit suffices for every gate: (x, y, z) ↦ (x, y, z ⊕ g(x, y)) erases nothing, and with z = 0 its third
    output is g. -/
theorem extra_bit_suffices (g : Bool → Bool → Bool) :
    (∀ x y z x' y' z', (x, y, xor z (g x y)) = (x', y', xor z' (g x' y')) → x = x' ∧ y = y' ∧ z = z') ∧
    ∀ x y, xor false (g x y) = g x y := by
  refine ⟨fun x y z x' y' z' e => ?_, fun x y => by cases g x y <;> rfl⟩
  simp only [Prod.mk.injEq] at e
  obtain ⟨rfl, rfl, e3⟩ := e
  refine ⟨rfl, rfl, ?_⟩
  revert e3; cases z <;> cases z' <;> cases g x y <;> simp
/-- And `other` needs no extra bit: (x, y) ↦ (x, x ⊕ y) erases nothing. -/
theorem other_free : Rev2 (fun x y => (x, xor x y)) := by
  intro x y x' y' e
  simp only [Prod.mk.injEq] at e
  obtain ⟨rfl, e2⟩ := e
  refine ⟨rfl, ?_⟩
  revert e2; cases x <;> cases y <;> cases y' <;> simp
end Prices
