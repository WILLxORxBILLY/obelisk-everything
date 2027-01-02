import Std
namespace Fixed34
-- Local shell adjacency. At a shell point one neighbour is a centre,
-- and the number of shell neighbours is even.
theorem extraHole (k paired holes : Nat)
    (h : 2*k = 1 + 2*paired + holes) : 1 ≤ holes := by omega

-- Distinct centres have disjoint stars. Count directed edges from shell to holes.
theorem evenBound (m n h v : Nat) (pos : 0 < n)
    (stars : (n+1)*m + h = v) (adj : n*m ≤ n*h) :
    (n+2)*m ≤ v := by
  have t : m ≤ h := Nat.le_of_mul_le_mul_left adj pos
  rw [Nat.add_mul] at stars ⊢
  omega

-- The two error classes for one parity constraint.
theorem balanced (s : Nat) (c0 : (25-s)*620928 ≤ 2^23)
    (c1 : s*620928 ≤ 2^23) : s=12 ∨ s=13 := by omega

theorem shorter (k : Nat) (h : (12+2)*k ≤ 2^12) : k ≤ 292 := by omega
theorem strict : 2^11 * 292 < 620928 ∧ 21 * 32768 * 25 > 2^24 ∧
    24 * 2^11 < 49330 ∧ 25+1 ≤ 2^5 := by decide

-- When no more than 25 chart points are missing, any two cells
-- of size at least 64 intersect after translation into alignment.
theorem dense (s a b : Nat) (hs : 64 ≤ s)
    (x : s ≤ a+25) (y : s ≤ b+25) : s < a+b := by omega
#print axioms evenBound
#print axioms balanced
#print axioms strict
end Fixed34
