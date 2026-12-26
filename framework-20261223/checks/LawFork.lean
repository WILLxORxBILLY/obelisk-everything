/-! # Step 79: decisions 1, 3 and 4 do not fix the firing law; whether the law is written in the language does

Agent-written, Dec 26, 2026 (framework session). Lean 4.15.0 core, no Mathlib.

One pair: labels 0, x = 1, y = 2, x + y = 3 (XOR). A record is the list of items present now.
A law says, for the record and an ordered pair of meanings (u, v), whether the pair fires. A fired pair leaves
the item u + v (step 77: a choice-free trace of two others with neither first is nothing or their sum).

`every` is the chain's law: every positive comparison fires.
`noCopy` fires a positive pair only if no item of the record already means u + v. It uses no name, no literal and
no history: it reads the present record only (decision 4), it treats every pair in the same position alike
(decision 3), and it fires at the start (decision 1). It is unchanged by every shared turn (choice-free).
But it looks at the company, and its run stops. -/
namespace LawFork

def B (x y : Fin 4) : Bool := x != 0 && y != 0 && x != y
def add (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
/-- the turn by `a` (step 3) -/
def T (a x : Fin 4) : Fin 4 := if B x a then add x a else x

def every (_ : List (Fin 4)) (u v : Fin 4) : Bool := B u v
def noCopy (R : List (Fin 4)) (u v : Fin 4) : Bool := B u v && !(R.contains (add u v))

/-- one round: every ordered pair of items present at the start of the round is asked; fired pairs leave u + v -/
def round (law : List (Fin 4) → Fin 4 → Fin 4 → Bool) (R : List (Fin 4)) : List (Fin 4) :=
  R ++ R.flatMap (fun u => R.filterMap (fun v => if law R u v then some (add u v) else none))

theorem T_keeps (a u v : Fin 4) : B (T a u) (T a v) = B u v := by revert a u v; decide
theorem T_inj (a x y : Fin 4) : (T a x == T a y) = (x == y) := by revert a x y; decide

/-- a shared turn of the record keeps which meanings are present -/
theorem contains_map (a w : Fin 4) : ∀ R : List (Fin 4), (R.map (T a)).contains (T a w) = R.contains w
  | [] => rfl
  | r :: R => by
      simp only [List.map_cons, List.contains_cons, contains_map a w R]
      rw [show (T a w == T a r) = (w == r) from T_inj a w r]

/-- **1. Both laws are choice-free:** a shared turn of the whole record and of the pair gives the same answer. -/
theorem every_choice_free (a : Fin 4) (R : List (Fin 4)) (u v : Fin 4) :
    every (R.map (T a)) (T a u) (T a v) = every R u v := T_keeps a u v
theorem noCopy_choice_free (a : Fin 4) (R : List (Fin 4)) (u v : Fin 4) :
    noCopy (R.map (T a)) (T a u) (T a v) = noCopy R u v := by
  unfold noCopy
  rw [T_keeps]
  cases h : B u v
  · rfl
  · have e : add (T a u) (T a v) = T a (add u v) := by revert a u v; decide
    rw [e, contains_map]

/-- **2. Both fire at F2's minimal start** (decision 1), on both orders alike (decision 3). -/
theorem both_fire_at_start :
    every [1, 2] 1 2 = true ∧ every [1, 2] 2 1 = true ∧ noCopy [1, 2] 1 2 = true ∧ noCopy [1, 2] 2 1 = true := by decide

/-- **3. `noCopy` sees the company:** the same pair, with the same comparison, gets a different answer when an
item meaning x + y is present. So by `LawReads.company_unseen` it is not one expression of the closed grammar. -/
theorem noCopy_sees_company : noCopy [1, 2] 1 2 = true ∧ noCopy [1, 2, 3] 1 2 = false := by decide

/-- **4. They disagree on what the run makes.** Under `noCopy` the run from one x and one y stops after one round:
(1,1,0) then (1,1,2) for ever. Under `every` the same record keeps growing (4 items, then 14). -/
theorem noCopy_stops : round noCopy [1, 2] = [1, 2, 3, 3] ∧ round noCopy [1, 2, 3, 3] = [1, 2, 3, 3] := by decide
theorem every_goes_on : (round every [1, 2]).length = 4 ∧ (round every (round every [1, 2])).length = 14 := by decide

end LawFork
#print axioms LawFork.noCopy_choice_free
#print axioms LawFork.noCopy_sees_company
#print axioms LawFork.noCopy_stops
#print axioms LawFork.every_goes_on
