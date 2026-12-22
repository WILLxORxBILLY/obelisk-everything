import Obelisk
open Obelisk Lean.Grind

/-! T3a: with the do-nothing profile (everything reported at the radial bin), the "arrival record"
is the table itself re-indexed: the step index already is the endpoint separation. -/
def stay : Nat → Nat → Rat := fun _ m => if m = 0 then 1 else 0
theorem arrival_stay (e : Nat → Nat → Rat) (k s : Nat) : arrivalBy stay e k s = e k (k + s) := by
  unfold arrivalBy
  rw [sumTo_single (k + 1) k _ (by omega) (fun i hi hne => by
    have : k - i ≠ 0 := by omega
    simp only [stay, this, ite_false]; grind)]
  simp only [stay, Nat.sub_self, ite_true]; grind

/-! T3b: `hij` in walk_arrival_outside is not needed. -/
theorem walk_arrival_outside' (a pD pX : Rat) (i j k s : Nat)
    (h : s ≠ j - i ∨ k < i ∨ j < k) :
    arrivalBy (kappa a pD pX) (unitCell i j) k s = 0 := by
  apply sumTo_zero
  intro x hx
  by_cases hc : x = i ∧ x + s = j
  · have hsup := kappa_support a pD pX s (k - x)
    rcases h with h | h | h
    · omega
    · omega
    · rw [hsup (by omega)]; grind
  · simp only [unitCell, hc, ite_false]; grind

/-! T3c: when the shares cancel, the one entry that table_arrival_steps_differ compares is equal. -/
example (a p : Rat) :
    arrivalBy (kappa a p (-p))
      (fun x y => (1 / 2) * unitCell 1 2 x y + (1 / 2) * unitCell 2 3 x y) 2 0 =
    arrivalBy (kappa a p (-p))
      (fun x y => (1 / 2) * unitCell 1 3 x y + (1 / 2) * unitCell 2 2 x y) 2 0 := by
  have h := table_arrival_steps_differ a p (-p)
  rw [h.1, h.2]; grind

/-! T3d: entries below the diagonal are never read. -/
example (κ : Nat → Nat → Rat) (e : Nat → Nat → Rat) (k s : Nat) :
    arrivalBy κ (fun x y => if y < x then 7 else e x y) k s = arrivalBy κ e k s := by
  unfold arrivalBy
  have : (fun i => κ s (k - i) * (if i + s < i then 7 else e i (i + s))) =
      (fun i => κ s (k - i) * e i (i + s)) := by
    funext i; have : ¬ (i + s < i) := by omega
    simp [this]
  simp only [this]

/-! T3e: the list tables (prepI, prepII) and the function tables are different objects.
A bridge is definable; it is not in the library. -/
def ofTable (s : Table) : Nat → Nat → Rat := fun x y =>
  s.foldr (fun e acc => (if e.1 = x ∧ e.2.1 = y then e.2.2 else 0) + acc) 0
#eval (List.range 4).map (radialTotal prepI)
#eval (List.range 4).map (verticalTotal prepI)
#eval (List.range 4).map (radialTotal prepII)
#eval (List.range 4).map (verticalTotal prepII)
#eval (List.range 5).map (fun k => (List.range 4).map (fun s => arrivalBy (kappa (1/3) (2/5) (3/5)) (ofTable prepI) k s))
#eval (List.range 5).map (fun k => (List.range 4).map (fun s => arrivalBy (kappa (1/3) (2/5) (3/5)) (ofTable prepII) k s))
/-! bin-only record (summed over steps) at a = 0: identical for I and II -/
#eval (List.range 5).map (fun k => (List.range 4).foldl (fun acc s => acc + arrivalBy (kappa 0 (2/5) (3/5)) (ofTable prepI) k s) 0)
#eval (List.range 5).map (fun k => (List.range 4).foldl (fun acc s => acc + arrivalBy (kappa 0 (2/5) (3/5)) (ofTable prepII) k s) 0)
#eval (List.range 5).map (fun k => (List.range 4).foldl (fun acc s => acc + arrivalBy (kappa (1/3) (2/5) (3/5)) (ofTable prepI) k s) 0)
#eval (List.range 5).map (fun k => (List.range 4).foldl (fun acc s => acc + arrivalBy (kappa (1/3) (2/5) (3/5)) (ofTable prepII) k s) 0)
/-! kappa direction: a = 0, d = 3: pX at offset 0 (radial bin), pD at offset 3 (vertical bin) -/
#eval (List.range 5).map (kappa 0 (2/5) (3/5) 3)
#eval (List.range 5).map (kappa (1/3) (2/5) (3/5) 2)

/-! T3f: endpoint_totals_cannot_predict is about coincidentMass, a static function of the list. -/
#check @endpoint_totals_cannot_predict
#print axioms walk_arrival_recovers_table
#print axioms relabel_preserves
