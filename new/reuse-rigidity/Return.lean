import Std
namespace ReturnPath
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 12000

/-- One routed coefficient in forward and return frame coordinates. -/
def route (a d b : Bool) := a && d && b
theorem complement : ∀ a d b : Bool,
    (route a d b ^^ route (!a) d (!b) ^^ d) = (d && (a ^^ b)) := by decide
theorem same {I X : Type} (D : I → I → Bool) (left right : I → X → Bool) :
    (∀ i j x, (route (right j x) (D j i) (left i x) ^^
       route (!(right j x)) (D j i) (!(left i x)) ^^ D j i) = false) ↔
    (∀ i j, D j i = true → ∀ x, right j x = left i x) := by
  simp only [complement]
  constructor
  · intro h i j d x
    have t := h i j x
    rw [d] at t
    revert t
    cases right j x <;> cases left i x <;> decide
  · intro h i j x
    cases d : D j i
    · rfl
    · rw [h i j d x]; simp

/-- Check with a separate four-bit realization of the mixed return. -/
abbrev W := BitVec 4
def parity (x : W) := (x.getLsbD 0) ^^ (x.getLsbD 1) ^^ (x.getLsbD 2) ^^ (x.getLsbD 3)
def H (x : W) := if parity x then ~~~x else x
def mixed (x y : W) := H (H x &&& H (x &&& y))
theorem falseCalibration : ∀ x y : W, mixed 15 y = y ∧ mixed x x = x ∧
    mixed x (mixed x y) = mixed x y := by decide +kernel
theorem basis : ∀ y : W, mixed 1 y = (1 &&& y) ∧ mixed 2 y = (2 &&& y) ∧
    mixed 4 y = (4 &&& y) ∧ mixed 8 y = (8 &&& y) := by decide +kernel
theorem witness : mixed 3 1 = 13 ∧ (mixed 3 1 ^^^ mixed 12 1 ^^^ mixed 15 1) = 12 ∧
    mixed 1 3 = 1 := by decide +kernel

/-- Walsh lower bounds on a four-coordinate restriction, over every affine perturbation. -/
def count (f : W → Bool) : Nat :=
    ((List.range 16).map (fun i => (f (BitVec.ofNat 4 i)).toNat)).sum
def q (x : W) := x.getLsbD 0 && x.getLsbD 2
def qq (x : W) := q x ^^ (x.getLsbD 1 && x.getLsbD 3)
theorem weights : ∀ m : W, ∀ b : Bool,
    4 ≤ count (fun x => q x ^^ parity (x &&& m) ^^ b) ∧
    6 ≤ count (fun x => qq x ^^ parity (x &&& m) ^^ b) := by decide +kernel
theorem total (a b marked : Nat) (h : 9 * 4 ≤ a) (k : 6 * 6 ≤ b)
    (covers : a+b = 8*marked) : 9 ≤ marked := by omega

#print axioms same
#print axioms falseCalibration
#print axioms basis
#print axioms witness
#print axioms weights
#print axioms total
end ReturnPath

namespace ReturnPath
set_option autoImplicit false
def pairRead (a d b : Bool) := route a d b ^^ route (!a) d (!b)
theorem entry : ∀ a d b : Bool, pairRead a d b = (d && !(a ^^ b)) := by decide
theorem visible {X : Type} {a b : X → Bool} (d t : Bool)
    (passed : ∀ x, pairRead (a x) d (b x) = t)
    (one : ∃ x, a x = b x) : d=t := by
  obtain ⟨x,h⟩ := one
  have e := passed x
  simpa [entry,h] using e
theorem consistent {X : Type} {a b : X → Bool} (d : Bool)
    (passed : ∀ x, pairRead (a x) d (b x) = true) : ∀ x, a x = b x := by
  intro x
  have h := passed x
  revert h
  cases d <;> cases a x <;> cases b x <;> decide
theorem triangle : ∀ a b c d : Bool,
    a = b ∨ c = d ∨ (a ^^ c) = (b ^^ d) := by decide
#print axioms entry
#print axioms visible
#print axioms consistent
#print axioms triangle
end ReturnPath
