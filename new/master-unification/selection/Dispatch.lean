import Std
namespace Dispatch
-- Scalar fibre counts and native XOR cancellation. No matrix axioms.
def bit (x y : Bool) : Bool := x != y
def bin (u v w : Bool) := bit w (bit u (u && v))

theorem reverse (u v w : Bool) : bin u v (bin u v w) = w := by
  cases u <;> cases v <;> cases w <;> decide
theorem cancel (u v w : Bool) :
    bit (u && v) (bin u v w) = bit u w := by
  cases u <;> cases v <;> cases w <;> decide
theorem switch (u v w : Bool) :
    bit ((!u) && v) (bin (!u) v w) = !(bit (u && v) (bin u v w)) := by
  cases u <;> cases v <;> cases w <;> decide
theorem signBudget (s n : Nat) (h : 17 * 2^s = 32*n) : 5 ≤ s := by
  apply Classical.byContradiction
  intro ht
  have : s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 := by omega
  rcases this with a|a|a|a|a <;> subst s <;> simp at h <;> omega
theorem limited (s k m r : Nat) (h : 2*m ≤ s+k) (cost : s+r=2*m) : r ≤ k := by omega
theorem xorCancel (b hit0 hit1 y0 y1 : Bool) :
    bit (bit b (hit0 && y0)) (bit b (hit1 && y1)) =
      bit (hit0 && y0) (hit1 && y1) := by
  cases b <;> cases hit0 <;> cases hit1 <;> cases y0 <;> cases y1 <;> decide
theorem workspace (d r h : Nat) (fit : d*r ≤ h) (live : 16 ≤ d) (a : 2 ≤ r) : 32 ≤ h := by
  have hh := Nat.mul_le_mul live a
  omega
theorem differing (h : Nat) (rank : 8 ≤ 2*h) : 4 ≤ h := by omega
theorem testCounts (n : Nat) (eq : 8*n=136) : n=17 := by omega
theorem residual (p beta b t : Rat)
    (budget : 112*b ≤ 1-p) (isolated : t ≤ b+(p-b)*beta)
    (nonneg : 0 ≤ beta) (mass : 0 ≤ b) :
    112*t ≤ 1-p+112*p*beta := by
  have := Rat.mul_nonneg nonneg mass
  grind
#print axioms reverse
#print axioms cancel
#print axioms switch
#print axioms signBudget
#print axioms limited
#print axioms xorCancel
#print axioms workspace
#print axioms differing
#print axioms testCounts
#print axioms residual
-- Two possible private directions at the first retained coordinate.
def knot (x y z : Bool) := bit z (bit x (bit y (x && y)))
def phase (x y z : Bool) := bit (x && y) (knot x y z)
theorem transverse (x y z : Bool) :
    phase (!x) y z = !(phase x y z) ∧ phase x (!y) z = !(phase x y z) := by
  cases x <;> cases y <;> cases z <;> decide
theorem last (x y z : Bool) : knot x y (!z) = !(knot x y z) := by
  cases x <;> cases y <;> cases z <;> decide
-- Scalar consequences of the restricted character transform on singular grades.
theorem recoverZero (h f ff : Int) (row : ff = 128*h + 8*f) (a : f=0) (b : ff=0) :
    h=0 := by omega
theorem outside (h f ff : Int) (row : ff = 128*h + 8*f) (a : f=0) :
    ff = 128*h := by omega
theorem sixImpossible (z : Nat) (cap : z ≤ 256*2) (rows : z = 15*64) :
    False := by omega
#print axioms transverse
#print axioms last
#print axioms recoverZero
#print axioms outside
#print axioms sixImpossible
end Dispatch
