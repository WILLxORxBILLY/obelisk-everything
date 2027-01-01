import Std
namespace Wave
-- Packed two-edge intervals and numbers of paid acts.
def debt (g : Nat → Bool) : Nat → Nat
 | 0 => 0
 | 1 => 0
 | i+2 => max (debt g (i+1)) (debt g i + (if g (i+2) then 1 else 0))
def valid (g : Nat → Bool) (u : Nat → Nat) : Prop :=
 (∀ i, u (i+1) ≤ u i ∧ u i ≤ u (i+1)+1) ∧
 (∀ i, g (i+2) = true → 0 < u (i+2) → u (i+2) < u i)
theorem stride (g : Nat → Bool) (i : Nat) :
 debt g i ≤ debt g (i+1) ∧ debt g (i+1) ≤ debt g i+1 := by
 induction i with
 | zero => simp [debt]
 | succ i ih =>
   rw [debt]
   split <;> omega
theorem ceiling (g : Nat → Bool) (u : Nat → Nat) (ok : valid g u) (i : Nat) :
 u i ≤ u 0 - debt g i := by
 induction i using Nat.strongRecOn with
 | ind i ih =>
   match i with
   | 0 => simp [debt]
   | 1 => simpa [debt] using (ok.1 0).1
   | i+2 =>
     have x := ih i (by omega)
     have y := ih (i+1) (by omega)
     have p : u (i+2) ≤ u (i+1) := (ok.1 (i+1)).1
     have q := ok.1 i
     have a := ok.2 i
     rw [debt]
     by_cases e : g (i+2) = true
     · specialize a e
       simp only [e,if_true]
       omega
     · simp only [if_neg e]
       omega
theorem feasible (g : Nat → Bool) (k : Nat) :
 valid g (fun i => k - debt g i) := by
 constructor
 · intro i
   have s := stride g i
   dsimp
   omega
 · intro i eq
   simp only [debt, eq, if_true]
   omega
theorem dense (i : Nat) : debt (fun _ => true) i = i / 2 := by
 induction i using Nat.strongRecOn with
 | ind i ih =>
   match i with
   | 0 => rfl
   | 1 => rfl
   | i+2 =>
     rw [debt, ih i (by omega), ih (i+1) (by omega)]
     simp only [if_true]
     omega
#print axioms ceiling
#print axioms feasible
#print axioms dense
end Wave
