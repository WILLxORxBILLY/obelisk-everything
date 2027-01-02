import Std
set_option maxHeartbeats 4000000
set_option maxRecDepth 10000
namespace HaarGap

def denom (d : Nat) : Nat := (List.range d).foldl (fun n k => Nat.lcm n (k+2)) 1

-- Largest common denominator after diagonalizing the last variable.
def census (n : Nat) : Nat := (List.range (n+1)).foldl (fun best a =>
  (List.range (n+1)).foldl (fun now b =>
    (List.range (n+1)).foldl (fun prev c =>
      if a ≤ b ∧ b ≤ c ∧ a+b+2*c ≤ n then
        max prev (2 * denom a * denom b * denom c)
      else prev) now) best) 0

theorem ten : census 10 = 864 := by decide +kernel
theorem eleven : census 11 = 1728 := by decide +kernel
theorem twelve : census 12 = 7200 := by decide +kernel

-- Natural number version of the half-mass projection argument.
theorem sameRay (p total : Nat) (h : total < 2*p)
    (parallel : Prop) (orthogonal : ¬parallel → p+p ≤ total) : parallel := by
  apply Classical.byContradiction
  intro h'
  have := orthogonal h'
  omega

#print axioms ten
#print axioms eleven
#print axioms twelve
#print axioms sameRay
end HaarGap
