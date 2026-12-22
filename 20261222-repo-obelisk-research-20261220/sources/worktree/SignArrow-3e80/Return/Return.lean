import Arrow
open Arrow Obelisk
namespace ReturnLaw
variable {S V : Type}
theorem repeatTwo (f : S → S) (s : Nat → S) (step : ∀ i, s (i+1) = f (s i))
    (h : s 2 = s 0) (n : Nat) : s (n+2) = s n := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [show n+1+2 = n+2+1 by omega, step (n+2), step n, ih]

theorem traceNeeded (f : S → S) (s : Nat → S) (step : ∀ i, s (i+1) = f (s i))
    (move : S → Bool) (both : ∃ i, move (s i) ≠ move (s 0))
    (back : move (s 1) = move (s 0)) : s 2 ≠ s 0 := by
  intro h
  have same : ∀ i, move (s i) = move (s 0) ∧ move (s (i+1)) = move (s 0) := by
    intro i
    induction i with
    | zero => exact ⟨rfl,back⟩
    | succ i ih =>
      refine ⟨ih.2, ?_⟩
      rw [repeatTwo f s step h i]
      exact ih.1
  obtain ⟨i,e⟩ := both
  exact e (same i).1

def tick (A B : V → V) (x : V × Fin 4) : V × Fin 4 :=
  (if x.2.val < 2 then A x.1 else B x.1, x.2 + 1)
theorem restored (A B : V → V) (a : ∀ x, A (A x) = x) (b : ∀ x, B (B x) = x)
    (s : V) : let f := tick A B
              f (f (f (f (s,0)))) = (s,0) := by
  have n0 : (0:Fin 4)+1 = 1 := by decide
  have n1 : (1:Fin 4)+1 = 2 := by decide
  have n2 : (2:Fin 4)+1 = 3 := by decide
  have n3 : (3:Fin 4)+1 = 0 := by decide
  simp only [tick,n0,n1,n2,n3]
  simp [a,b] <;> intro h <;> omega

theorem historyLost (s : V) : ¬ Rec (fun _ : Bool => s) id := by
  intro h
  have e : true = false := (recovery_iff_constant_on_fibres _ _).mp h true false rfl
  cases e

theorem price (n m : Nat) :
    (∃ c : Fin n → Fin m, Rec (fun i => ((),c i)) id) ↔ n ≤ m := by
  refine exactRepair _ _ id (fun _ _ => rfl) ?_ id ?_
  · intro x y e; exact e
  · intro x y _ e; exact e

theorem dimensionOne (x y : Nat) (a : x = 0 ↔ y = 0)
    (b : x + y ≤ 1) : x = 0 ∧ y = 0 := by omega
#print axioms repeatTwo
#print axioms traceNeeded
#print axioms restored
#print axioms historyLost
#print axioms price
#print axioms dimensionOne
end ReturnLaw
