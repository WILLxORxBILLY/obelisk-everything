import Std
set_option autoImplicit false

namespace History
variable {A Y F : Type}

/-- Full continuation row with the current response included. -/
def row (view : List A → Y) (h t : List A) := view (h ++ t)

theorem advance (view : List A → Y) (h : List A) (a : A) (t : List A) :
    row view (h ++ [a]) t = row view h (a :: t) := by simp [row]

theorem stable (view : List A → Y) (h k : List A) (e : row view h = row view k) (a : A) :
    row view (h ++ [a]) = row view (k ++ [a]) := by
  funext t
  rw [advance,advance,e]

theorem coarsest (view : List A → Y) (f : List A → F)
    (now : ∀ h k, f h = f k → view h = view k)
    (step : ∀ h k, f h = f k → ∀ a, f (h ++ [a]) = f (k ++ [a]))
    (h k : List A) (e : f h = f k) : row view h = row view k := by
  funext t
  induction t generalizing h k with
  | nil => simpa [row] using now h k e
  | cons a t ih => rw [← advance, ← advance];exact ih _ _ (step h k e a)

/-- Next derivative must be unique even when a frame is supplied as an external coordinate. -/
theorem descend (r : A → F) (u : A → Y) (seed : Y) :
    (∃ f : F → Y, ∀ a, f (r a) = u a) ↔ (∀ a b, r a = r b → u a = u b) := by
  constructor
  · rintro ⟨f,h⟩ a b e
    rw [← h a, ← h b,e]
  · intro e
    classical
    refine ⟨fun v => if h : ∃ a, r a = v then u h.choose else seed, ?_⟩
    intro a
    dsimp
    split
    · rename_i h
      exact e _ _ h.choose_spec
    · rename_i h
      exact False.elim (h ⟨a,rfl⟩)

/-- Cross-multiplied division on a positive branch for integral weights. -/
theorem derivative (p q u v m n : Nat) (hm : 0 < m)
    (edge : p * n = q * m) (word : u * n = v * m) : u * q = v * p := by
  apply Nat.eq_of_mul_eq_mul_right hm
  calc
    u*q*m = u*(q*m) := Nat.mul_assoc _ _ _
    _ = u*(p*n) := by rw [edge]
    _ = (u*n)*p := by ac_rfl
    _ = (v*m)*p := by rw [word]
    _ = v*p*m := by ac_rfl

/-- One hot tap toggles all remote entries, preserving a remote discrepancy. -/
def tap (hot same old : Bool) : Bool := xor old (hot && !same)
theorem invol (h i b : Bool) : tap h i (tap h i b) = b := by cases h <;> cases i <;> cases b <;> rfl
theorem remote (h i b c : Bool) : xor (tap h i b) (tap h i c) = xor b c := by
  cases h <;> cases i <;> cases b <;> cases c <;> rfl

theorem twoWeights (n h w : Nat) (b : w ≤ n)
    (ok : w = h ∨ w = n+1-h) (cap : h ≤ n) :
    n+1-w = h ∨ n+1-w = n+1-h := by omega

theorem receipt (m k v : Nat) (pos : 0 < k) :
    m ≤ v*k ↔ (m+k-1)/k ≤ v := by
  rw [Nat.div_le_iff_le_mul_add_pred pos,Nat.mul_comm k v]
  omega
end History
#print axioms History.advance
#print axioms History.stable
#print axioms History.coarsest
#print axioms History.descend
#print axioms History.derivative
#print axioms History.invol
#print axioms History.remote
#print axioms History.twoWeights
#print axioms History.receipt
