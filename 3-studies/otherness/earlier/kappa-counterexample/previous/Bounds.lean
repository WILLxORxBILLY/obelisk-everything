import Std
namespace MemoryInvariant

/-- Small blocks alone cannot cover the sum of the orthogonality bounds.
    The input t is four times the total sum over participating block pairs. -/
theorem gap (q l r t : Nat) (pos : 0 < q) (left : l < 2*q) (right : r < 2*q)
    (cover : (q*q)*((2*q)*(2*q)) ≤ t)
    (small : t ≤ (q*q)*(l*r)) : False := by
  have lr := Nat.mul_lt_mul_of_le_of_lt (Nat.le_of_lt left) right (by omega : 0 < 2*q)
  exact (Nat.not_lt.mpr (Nat.le_trans cover small))
    (Nat.mul_lt_mul_of_pos_left lr (Nat.mul_pos pos pos))

def sectors (b : Nat) (ds : List Nat) : Nat :=
  (ds.map (fun d => min (b*b) (d*d))).sum

theorem sector_sum (b : Nat) (ds : List Nat) :
    sectors b ds ≤ b * ds.sum := by
  induction ds with
  | nil => simp [sectors]
  | cons d ds ih =>
    have localBound : min (b*b) (d*d) ≤ b*d := by
      rcases Nat.le_total b d with h|h
      · exact Nat.le_trans (Nat.min_le_left ..) (Nat.mul_le_mul_left b h)
      · exact Nat.le_trans (Nat.min_le_right ..) (Nat.mul_le_mul_right d h)
    change min (b*b) (d*d) + sectors b ds ≤ b*(d+ds.sum)
    rw [Nat.mul_add]
    exact Nat.add_le_add localBound ih

theorem sector_bound (b w : Nat) (ds : List Nat) (pos : 0 < b)
    (span : b * (w*b) ≤ sectors b ds) : w*b ≤ ds.sum := by
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans span (sector_sum b ds)) pos

theorem matching_cost (n s t r m : Nat)
    (split : n = s + t + r) (assign : m + s = n + t) :
    2*n-m = 2*s+r := by omega
end MemoryInvariant
#print axioms MemoryInvariant.gap
#print axioms MemoryInvariant.sector_bound
#print axioms MemoryInvariant.matching_cost
