import Arrow
open Arrow Obelisk
namespace Order
variable {X : Type}
theorem noFirst (s : X) (r : X → X) (fixed : r s = s)
    (f : X → Bool) (sym : ∀ x, f (r x) = !(f x)) : False := by
  have h := sym s
  rw [fixed] at h
  cases e : f s <;> simp [e] at h
theorem noRead (s : X) :
    ¬ Rec (fun _ : Bool => s) id := by
  intro h
  have t : true = false := (recovery_iff_constant_on_fibres _ _).mp h true false rfl
  cases t
theorem price (n m : Nat) :
    (∃ s : Fin n → Fin m, Rec (fun x => ((),s x)) id) ↔ n ≤ m := by
  refine exactRepair _ _ id (fun _ _ => rfl) ?_ id ?_
  · intro x y e
    exact e
  · intro x y _ e
    exact e
theorem conjugate (A B r : X → X) (a : ∀ x, r (A x) = B (r x))
    (b : ∀ x, r (B x) = A (r x)) (x : X) :
    r (B (A x)) = A (B (r x)) := by rw [b,a]
theorem undo (A B : X → X) (a : ∀ x, A (A x) = x)
    (b : ∀ x, B (B x) = x) (x : X) : A (B (B (A x))) = x := by rw [b,a]
theorem residue (s : Nat) (h : s = 0 ∨ s = 14 ∨ s = 10) :
    (10+s)%16 ≠ 0 ∧ (4+s)%16 ≠ 0 := by omega
#print axioms noFirst
#print axioms noRead
#print axioms price
#print axioms conjugate
#print axioms undo
#print axioms residue
end Order
