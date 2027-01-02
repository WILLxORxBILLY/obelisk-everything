import Std

namespace Selection

-- A preferred rival has to be selected whenever the inferior option is selected.
def forced {α : Type} (better : α → α → Prop) (q : α) :=
  ∀ p, better p q → q = p

theorem force_iff_minimal {α : Type} {better : α → α → Prop}
    (irrefl : ∀ a, ¬ better a a) (q : α) :
    forced better q ↔ ∀ p, ¬ better p q := by
  constructor
  · intro h p hp
    have e := h p hp
    subst p
    exact irrefl q hp
  · intro h p hp
    exact False.elim (h p hp)

theorem unique_winner {α : Type} [DecidableEq α] {better : α → α → Prop}
    (total : ∀ a b, a ≠ b → better a b ∨ better b a)
    {a b : α} (ha : forced better a) (hb : forced better b) : a = b := by
  by_cases e : a = b
  · exact e
  · cases total a b e with
    | inl h => exact (hb a h).symm
    | inr h => exact ha b h

-- Each read is chosen independently by public context and code.
theorem additive {α β : Type} (cost : α → β → Nat) (f g : α → β)
    (h : ∀ i, cost i (f i) ≤ cost i (g i)) (L : List α) :
    (L.map (fun i => cost i (f i))).sum ≤ (L.map (fun i => cost i (g i))).sum := by
  induction L with
  | nil => exact Nat.le_refl 0
  | cons i xs ih => simpa only [List.map_cons,List.sum_cons] using Nat.add_le_add (h i) ih

-- Loss vectors recomputed from the two conflicting draws in each data set.
def tomo1 : Array Nat := #[1,0,1,1,2,1,2]
def tomo4 : Array Nat := #[1,1,1,1,1,0,1]
def trans3 : Array Nat := #[1,1,2,0,1,1,2,2,1,1,1,2,3,2,3]
def trans6 : Array Nat := #[1,3,1,1,0,1,1,1,1,1,1,1,3,1,3]

theorem tomography : ∀ i : Fin 7, 1 ≤ tomo1[i.val]! + tomo4[i.val]! := by decide
theorem transducers : ∀ i : Fin 15, 1 ≤ trans3[i.val]! + trans6[i.val]! := by decide
theorem separate :
  tomo1[1]! + tomo4[5]! = 0 ∧ trans3[3]! + trans6[4]! = 0 := by decide

#print axioms force_iff_minimal
#print axioms unique_winner
#print axioms additive
#print axioms tomography
#print axioms transducers
#print axioms separate

-- Natural-number comparison on each original menu with exact variance cross-products.
def better (r : Array Nat) (t q p : Nat) : Bool := Id.run do
  let a := 4 + q * 6
  let b := 4 + p * 6
  if r[a]! != r[b]! then return r[a]! < r[b]!
  if r[a+t+1]! != r[b+t+1]! then return r[a+t+1]! < r[b+t+1]!
  let left := r[a+4]! * r[b+5]!
  let right := r[b+4]! * r[a+5]!
  if left != right then return left < right
  return q < p

def verify (r : Array Nat) : Bool := Id.run do
  if r.size < 4 || r[3]! == 0 || r.size != 4 + 6 * r[3]! then return false
  for t in [:3] do
    let pick := r[t]!
    if pick >= r[3]! then return false
    for p in [:r[3]!] do
      if r[4+p*6+5]! == 0 || better r t p pick then return false
  return true
end Selection

def main (args : List String) : IO Unit := do
  let rows ← IO.FS.lines (args.headD "rows.txt")
  if rows.size != 8280 then throw (IO.userError "missing rows")
  for i in [:rows.size] do
    let row := ((rows[i]!.splitOn " ").map fun w => w.toNat!).toArray
    unless Selection.verify row do throw (IO.userError s!"failed at {i}")
  IO.println s!"PASS {rows.size * 3} full-menu selections"
