import Obelisk
import Obelisk.Readings.Reciprocity
set_option autoImplicit false
namespace Query
open Obelisk.Readings.Reciprocity.Arrow
variable {V : Type} (add : V → V → V) (b : V → V → Bool) (q : V → Bool)
-- Active productions and all positive crossings. A silent turn merely reuses its target.
inductive Generated (seed : V → Prop) : V → Prop where
 | atom {x} : seed x → Generated seed x
 | pos {x y} : Generated seed x → Generated seed y → b x y = true → Generated seed (add x y)
variable (pol : ∀ x y, q (add x y) = (q x ^^ q y ^^ b x y))
include pol in
theorem closed {seed : V → Prop} (initial : ∀ x, seed x → q x = true)
    {x : V} (h : Generated add b seed x) : q x = true := by
  induction h with
  | atom h => exact initial _ h
  | pos _ _ e left right => rw [pol, left, right, e]; rfl
include pol in
theorem obstruction {seed : V → Prop} (initial : ∀ x, seed x → q x = true)
    {x y : V} (hx : Generated add b seed x) (hy : Generated add b seed y)
    (quiet : b x y = false) : ¬ Generated add b seed (add x y) := by
  intro h
  have e := closed add b q pol initial h
  rw [pol,closed add b q pol initial hx,closed add b q pol initial hy,quiet] at e
  contradiction
-- Any outsider distinguishing the endpoint from every other item
-- separates it from every expression built out of the other items.
inductive Span (seed : V → Prop) : V → Prop where
 | atom {x} : seed x → Span seed x
 | sum {x y} : Span seed x → Span seed y → Span seed (add x y)
theorem separator (probe : V → Bool) (lin : ∀ x y, probe (add x y) = (probe x ^^ probe y))
    {seed : V → Prop} (quiet : ∀ x, seed x → probe x = false) {z : V}
    (hz : probe z = true) : ¬ Span add seed z := by
  intro h
  have aux : ∀ t, Span add seed t → probe t = false := by
    intro t ht
    induction ht with
    | atom a => exact quiet _ a
    | sum _ _ u v => rw [lin, u, v]; rfl
  rw [aux _ h] at hz
  contradiction
-- One omitted standing decision at an otherwise fixed record.
theorem price (m : Nat) :
    (∃ t : Fin 2 → Fin m, Rec (fun x => ((),t x)) (fun x => x)) ↔ 2 ≤ m := by
  apply exactRepair (fun _ : Fin 2 => ()) (fun x => x) (fun i : Fin 2 => i)
    (fun _ _ => rfl) _ (fun x => x) (fun _ _ _ h => h)
  exact fun _ _ h => h
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms closed
#print axioms obstruction
#print axioms separator
#print axioms price
end Query
