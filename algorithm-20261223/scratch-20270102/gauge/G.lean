namespace Gauge
/-- The holonomy of a walk v₀ v₁ … vₖ: XOR of the edge labels a(vᵢ, vᵢ₊₁). -/
def hol (a : Nat → Nat → Bool) : List Nat → Bool
  | [] => false
  | [_] => false
  | x :: y :: rest => a x y ^^ hol a (y :: rest)
/-- A gauge change a'(x,y) = a(x,y) ⊕ g(x) ⊕ g(y) shifts the holonomy of a walk by g(start) ⊕ g(end). -/
theorem hol_gauge (a : Nat → Nat → Bool) (g : Nat → Bool) :
    ∀ (x : Nat) (rest : List Nat),
      hol (fun u v => a u v ^^ g u ^^ g v) (x :: rest) = (hol a (x :: rest) ^^ g x ^^ g ((x :: rest).getLast (by simp)))
  | x, [] => by simp [hol]
  | x, y :: rest => by
    have ih := hol_gauge a g y rest
    simp only [hol] at ih ⊢
    rw [ih]
    have hl : (x :: y :: rest).getLast (by simp) = (y :: rest).getLast (by simp) := by simp [List.getLast_cons]
    rw [hl]
    cases a x y <;> cases g x <;> cases g y <;> cases hol a (y :: rest) <;> cases g ((y :: rest).getLast (by simp)) <;> rfl
/-- **Gauge invariance of the binary Wilson loop** (T02 transcript, lines 67 to 71): on a closed walk the
    holonomy, and so W(γ) = (−1)^hol, does not change under any gauge change. -/
theorem wilson_invariant (a : Nat → Nat → Bool) (g : Nat → Bool) (x : Nat) (rest : List Nat)
    (closed : (x :: rest).getLast (by simp) = x) :
    hol (fun u v => a u v ^^ g u ^^ g v) (x :: rest) = hol a (x :: rest) := by
  rw [hol_gauge, closed]; cases hol a (x :: rest) <;> cases g x <;> rfl
/-- And an open walk's holonomy is not gauge invariant: some gauge changes it whenever its ends differ. -/
theorem open_not_invariant (a : Nat → Nat → Bool) (x : Nat) (rest : List Nat)
    (hend : (x :: rest).getLast (by simp) ≠ x) :
    ∃ g : Nat → Bool, hol (fun u v => a u v ^^ g u ^^ g v) (x :: rest) ≠ hol a (x :: rest) := by
  refine ⟨fun v => decide (v = x), ?_⟩
  rw [hol_gauge]
  simp only [decide_true]
  rw [show decide ((x :: rest).getLast (by simp) = x) = false from by simpa using hend]
  cases hol a (x :: rest) <;> decide
end Gauge
