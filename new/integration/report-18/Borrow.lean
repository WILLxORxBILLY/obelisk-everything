import Std
namespace Borrow18

theorem pullback {α : Type} (gate : α → α) (rev : Function.Injective gate)
    (x y : α) : gate x = gate y ↔ x = y :=
  ⟨fun eq => rev eq, fun eq => congrArg gate eq⟩

theorem filtration (live bad : Nat → Nat) (h : ∀ j, bad j + live j ≤ bad (j+1))
    (sum : Nat → Nat) (z : sum 0 = 0) (step : ∀ i, sum (i+1) = sum i + live i) :
    ∀ i, sum i ≤ bad i := by
  intro i
  induction i with
  | zero => omega
  | succ n ih =>
    have hn := h n
    rw [step]
    omega

theorem trace (d W e b m : Nat) (lower : (2*m*b)*W ≤ d*W + (2*m*b)*e)
    : (2*m*b-d)*W ≤ 2*m*b*e := by
  rw [Nat.sub_mul]
  omega

theorem smaller (k h : Nat) (lo : h < k) (hi : k < 2*h) :
    0 < k-h ∧ k-h < h ∧ 2*(k-h) < k := by omega

/-- Scaled integer interlacing. delta represents 2-4e and w is the scale. -/
theorem chain (lam : Nat → Int) (b r : Nat) (delta w : Int)
    (lo : 0 ≤ lam 0)
    (hi : ∀ i, i < b → lam i ≤ w - delta)
    (gap : ∀ i, i+r < b → lam (i+r) ≥ lam i + delta)
    (j : Nat) (live : j*r < b) : ((j : Int)+1)*delta ≤ w := by
  have rise : ∀ k : Nat, k*r < b → (k : Int)*delta ≤ lam (k*r) := by
    intro k
    induction k with
    | zero => simp [lo]
    | succ k ih =>
      rw [Nat.succ_mul]
      intro H
      have p := ih (by omega)
      have q := gap (k*r) H
      rw [Int.natCast_succ,Int.add_mul,Int.one_mul]
      omega
  have a := rise j live
  have c := hi (j*r) live
  rw [Int.add_mul,Int.one_mul]
  omega

theorem obstruction (lam : Nat → Int) (r : Nat) (hr : r ≤ 2)
    (lo : 0 ≤ lam 0) (hi : ∀ i, i < 3 → lam i ≤ 1)
    (gap : ∀ i, i+r < 3 → lam (i+r) ≥ lam i + 2) : False := by
  have h := chain lam 3 r 2 3 lo hi gap 1 (by omega)
  omega

theorem cutPrices (d : Nat) (trace : 12*2 ≤ d*3) : d ≥ 8 := by omega

theorem surcharge (L : Nat) : (15 + L*9) - (15 + L*8) = L := by omega


theorem balance (l i : Int) :
    (2*i-1) + (2*l-2*i) = 2*l-1 ∧
    (2*l-(2*(i+1)-1)) + 2*i = 2*l-1 := by omega

#print axioms filtration
#print axioms chain
#print axioms obstruction
end Borrow18
