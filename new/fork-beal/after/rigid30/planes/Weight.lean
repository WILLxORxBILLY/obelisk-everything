import Std

namespace Planes30

-- Consequences of the exact residual membership criterion and the graded test.
theorem weights {w h : Nat} (c : w ≠ 1 → h = 0) (p : h = w % 2) :
    w = 1 ∨ w % 2 = 0 := by
  by_cases q : w = 1
  · exact .inl q
  · exact .inr (p.symm.trans (c q))

-- The coefficient of X³ in (1+X)^w over F₂.
def coeff : Nat → Nat → Bool
  | 0, k => decide (k = 0)
  | _ + 1, 0 => true
  | n + 1, k + 1 => coeff n k ^^ coeff n (k + 1)

theorem paired (n k : Nat) :
    coeff (n+2) (k+2) = (coeff n k ^^ coeff n (k+2)) := by
  simp only [coeff]
  cases coeff n k <;> cases coeff n (k+1) <;> cases coeff n (k+2) <;> rfl

theorem oddExponent (n k : Nat) : coeff (2*n) (2*k+1) = false := by
  induction n generalizing k with
  | zero => simp [coeff]
  | succ n ih =>
    rw [Nat.mul_succ]
    cases k with
    | zero =>
      have eq : coeff (2*n) 0 = true := by
        cases 2*n <;> rfl
      change (coeff (2*n+1) 0 ^^ coeff (2*n+1) 1) = false
      rw [coeff, coeff, eq]
      have hn : coeff (2*n) 1 = false := ih 0
      rw [hn]
      rfl
    | succ k =>
      rw [show 2*(k+1)+1 = (2*k+1)+2 by omega, paired, ih,
          show 2*k+1+2 = 2*(k+1)+1 by omega, ih]
      rfl

theorem cubic {w h : Nat} (c : w ≠ 1 → h = 0) (p : h = w % 2) :
    coeff w 3 = false := by
  rcases weights c p with e|e
  · subst w
    rfl
  · have eq : w = 2*(w/2) := by omega
    exact eq.symm ▸ (show coeff (2*(w/2)) 3 = false from oddExponent (w/2) 1)
end Planes30

#print axioms Planes30.weights
#print axioms Planes30.oddExponent
#print axioms Planes30.cubic
