s{def find \(n : ℕ\).*?def small}{noncomputable def find (n : ℕ) (l : List (ℕ × ℤ)) : ℤ := List.rec (motive := fun _ => ℤ) 0 (fun t _ r => Bool.rec (motive := fun _ => ℤ) r t.2 (Nat.beq n t.1)) l
noncomputable def count (l : List (ℕ × ℤ)) (n : ℕ) (r : List (ℤ × ℕ)) : ℤ := List.rec (motive := fun _ => ℤ) 0 (fun t _ s => Int.add (Int.mul t.1 (find (Nat.add n t.2) l)) s) r
theorem count_is (l : List (ℕ × ℤ)) (n : ℕ) (r : List (ℤ × ℕ)) : count l n r = (r.map fun t => t.1 * find (n + t.2) l).sum := by
  induction r with
  | nil => rfl
  | cons t r ih => rw [List.map_cons, List.sum_cons, ← ih]; rfl
def small}s;
s{show \(bif Nat\.beq \(codeL f \+ 34636833\) \(codeL a1 \+ 34636833\) then a2 else find \(codeL f \+ 34636833\) \((.*?)\)\) = _}{show (Bool.rec (motive := fun _ => ℤ) (find (codeL f + 34636833) ($1)) a2 (Nat.beq (codeL f + 34636833) (codeL a1 + 34636833)) : ℤ) = _}s;
