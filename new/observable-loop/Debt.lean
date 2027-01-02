import Std
namespace Debt
-- Integer log ticks. h is cumulative unavoidable deficit, z actual loss from the cap.
def windows (h : Nat → Int) (d : Int) : Prop :=
  ∀ i j, i ≤ j → h j - h i ≤ d
-- Dominate any service history by the last cap fallback or the initial cut.
theorem envelope (h z : Nat → Int) (r d : Int) (start : z 0 ≤ r)
 (step : ∀ n, z (n+1) ≤ r ∨ z (n+1) ≤ z n + h (n+1) - h n)
 (bounded : windows h d) (n : Nat) : z n ≤ r + d := by
 have aux : ∀ m, ∃ i ≤ m, z m ≤ r + h m - h i := by
   intro m
   induction m with
   | zero => exact ⟨0, Nat.le_refl _, by omega⟩
   | succ k ih =>
     obtain ⟨j,hj,hz⟩ := ih
     rcases step k with a | a
     · exact ⟨k+1,Nat.le_refl _,by omega⟩
     · exact ⟨j,by omega,by omega⟩
 obtain ⟨i,hi,hu⟩ := aux n
 have x := bounded i n hi
 omega
theorem necessity (h z : Nat → Int) (d : Int)
 (floor : ∀ n, 0 ≤ z n ∧ z n ≤ d)
 (step : ∀ n, z (n+1) ≥ z n + h (n+1) - h n) : windows h d := by
 intro i j ij
 have aux : z j ≥ z i + h j - h i := by
  induction j with
  | zero => simp_all
  | succ k ih =>
    by_cases eq : i = k+1
    · subst i; omega
    specialize ih (by omega)
    have s := step k
    omega
 have a := floor i
 have b := floor j
 omega
-- a is true capacity of the high service, b the extra cost of a fallback.
theorem controller (x a b : Int) (pos : 0 ≤ x) (small : 0 ≤ b)
 (ok : Bool) :
 let h := if ok then -a else b
 let z := if ok && decide (a ≤ x) then x-a else x+b
 0 ≤ z ∧ (z ≤ a+b ∨ z=x+h) := by
 cases ok
 · simp; omega
 · simp; split <;> omega
#print axioms envelope
#print axioms necessity
#print axioms controller
end Debt
