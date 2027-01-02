import Std

/-! Arithmetic core of the process witness. Work with integer masses
after clearing denominators. The operator inequalities are proved in
CONTINUITY.md. -/
namespace Continuity

-- The ordered-orbit transition counts for a fair mixture of two
-- representative words, before dividing by orbit size.
def entries (f g h i : Nat) : List Nat :=
  [f, h, 120 - f - h, g, i, 135 - g - i]

theorem balanced :
    List.zipWith (· + ·) (entries 1 0 56 72) (entries 1 2 56 56) =
       [2,112,126,2,128,140] := by decide

-- At six or fewer turns at least three nonzero vectors are fixed in
-- every draw. A maximal transition bounded by 1/120 is impossible.
theorem sevenNecessary (N f g : Nat)
    (h : 0 < N) (fix : 3*N ≤ f+g) (hc : f ≤ N) (hs : 120*g ≤ 135*N) :
    False := by omega

-- The cut success inequality multiplied by 1080.
def cut (N a c y : Nat) : Prop :=
  a+c ≤ N ∧ 1080*y ≤ 1080*a + 9*c + 8*(N-a-c)

theorem complexEB (N a c y : Nat) (h : cut N a c y)
    (f : 16*a ≤ N) (b : 2*c ≤ N) : 2160*y ≤ 151*N := by
  unfold cut at h
  omega

theorem realEB (N a c y : Nat) (h : cut N a c y)
    (f : 16*a ≤ N) (b : 2*c + 16*a = N) : 72*y ≤ 5*N := by
  unfold cut at h
  omega

theorem replacement (N a c y : Nat) (h : cut N a c y)
    (f : 256*a = N) (b : 256*c = 120*N) : 256*y ≤ 3*N := by
  unfold cut at h
  omega

-- A process with all-zero probability a/N and endpoint pass y/N.
theorem stability (N a y : Nat) (ha : a ≤ N) (hy : y ≤ N)
    (h : 120*y ≤ 120*a + (N-a)) :
    119*(N-a) ≤ 120*(N-y) := by omega

#print axioms balanced
#print axioms sevenNecessary
#print axioms complexEB
#print axioms realEB
#print axioms replacement
#print axioms stability
end Continuity
