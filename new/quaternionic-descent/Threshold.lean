import Std
namespace Threshold

-- Dimension consequences of the orthogonal packing and Schmidt rank bounds.
theorem short (k p d : Nat) (hk : k ≤ 362)
    (rank : 65536 ≤ k*p) (dims : 65536*d ≤ k*k) :
    k < 2*p ∧ k ≤ p + 180 ∧ d ≤ 1 := by
  have hp := Nat.mul_le_mul_right p hk
  have hh := Nat.mul_le_mul hk hk
  omega

-- If the block orbit has size 2^l, radical dimension r and symplectic
-- rank 2b, its required dimension is at least 2^(l+r+b).
theorem orbit (l r b : Nat) (total : l+r+2*b=16)
    (cost : 2^(l+r+b) ≤ 511) : l=0 ∧ r=0 ∧ b=8 := by
  have h : l+r+b < 9 := by
    apply Classical.byContradiction
    intro h
    have le : 9 ≤ l+r+b := by omega
    have : 2^9 ≤ (2:Nat)^(l+r+b) := Nat.pow_le_pow_right (by decide) le
    omega
  omega

theorem single (r : Nat) (pos : 0 < r)
    (packing : 65536*r ≤ 256*511) : r=1 := by omega

-- A strict chain of positive dimensions cannot grow through the stated horizon.
theorem stop (d : Nat → Nat) (n : Nat) (pos : 0 < d 0) (top : d n ≤ n) :
    ∃ i, i < n ∧ d (i+1) ≤ d i := by
  apply Classical.byContradiction
  intro h
  have strict : ∀ i, i < n → d i < d (i+1) := by
    intro i hi
    exact Nat.lt_of_not_ge (fun le => h ⟨i, hi, le⟩)
  have grows : ∀ j, j ≤ n → j < d j := by
    intro j
    induction j with
    | zero => exact fun _ => pos
    | succ j ih =>
      intro le
      have := strict j (by omega)
      have := ih (by omega)
      omega
  exact (Nat.not_lt_of_ge top) (grows n (by omega))

#print axioms short
#print axioms orbit
#print axioms single
#print axioms stop
end Threshold
