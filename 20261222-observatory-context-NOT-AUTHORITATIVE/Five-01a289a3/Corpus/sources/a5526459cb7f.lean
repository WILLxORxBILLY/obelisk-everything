import Continuation
open Continuation Continuation.Eight
namespace Antecedent

variable {X Y Z : Type}

-- The no-new-outcomes condition for an arbitrary set of histories.
theorem criterion (before : X → Y) (after : X → Z) :
    Recovers before after ↔
    ∀ p q, after p ≠ after q → before p ≠ before q := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h p q ne e => ne (h p q e)
  · intro h p q e
    apply Classical.byContradiction
    exact fun ne => h p q ne e

def actGraph (p : Point) :=
  let d := (p.g.getD p.a 0) ^^^ (1 <<< p.b)
  vertices.map fun i => (p.g.getD i 0) ^^^ (if i == p.b then d else 0) ^^^
    (if d.testBit i then 1 <<< p.b else 0)

def degree (g : Graph) (i : Nat) := (vertices.filter (bit g i)).length
def size (p : Point) := (vertices.map (degree (actGraph p))).sum / 2
def first := (next seed).headD seed
def optionAt (r : Bool) : Point := (next first).getD (if r then 1 else 0) seed
def answer (r : Bool) := size (optionAt r)
theorem split : ((next first).map Point.b = [3,4]) ∧ answer false = 15 ∧
    answer true = 17 := by native_decide

theorem priorFails : ¬ Recovers (fun _ : Bool => first) answer := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by native_decide : answer true ≠ answer false) (h true false rfl)

theorem repair (r : Bool → Y) :
    Recovers (fun x => (first, r x)) answer ↔ r true ≠ r false := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by native_decide : answer true ≠ answer false)
      (h true false (Prod.ext rfl e))
  · intro h i j same
    have eq : r i = r j := congrArg Prod.snd same
    cases i <;> cases j <;> simp_all

-- Neighbor-degree multisets encoded in base 9 (at most seven entries).
def mark (g : Graph) (i : Nat) :=
  ((vertices.filter (bit g i)).map fun j => 9 ^ degree g j : List Nat).sum
def label (p : Point) := (vertices.map (mark (actGraph p))).mergeSort
def distinguish := reachable.all fun p =>
  let opts := next p
  (opts.map label).eraseDups.length == opts.length
theorem separate : distinguish = true := by native_decide

def initial := vertices.map fun i => (1 : Nat) <<< i
def addRow (rows : List Nat) (p : Point) := vertices.map fun i =>
  (rows.getD i 0) ^^^ (if i == p.b then rows.getD p.a 0 else 0)
def chase : List Nat → Point → List Nat → Bool
  | [], p, rows => p == seed && rows == initial
  | i::is, p, rows =>
    let rows' := addRow rows p
    (rows' == initial) == (i == 71) &&
    match (next p).filter (fun q => core.contains q) with
    | [q] => ((q == seed) == ((i+1)%24 == 0)) && chase is q rows'
    | _ => false
theorem fullReturn : chase (List.range 72) seed initial = true := by native_decide

-- One unit of fuel per exchange, including the pending contact.
def traces : Nat → Point → Nat
  | 0, _ => 1
  | 1, _ => 1
  | n+2, p =>
    let opts := next p
    if opts.isEmpty then 1 else (opts.map (traces (n+1))).sum
theorem horizons : traces 24 seed = 37 ∧ traces 72 seed = 117 := by native_decide
end Antecedent
