import Standalone
namespace LowerWord
 def P (d : ℕ) : List ℕ := [0,1,2,1] ++ (List.replicate (d-2) [0,1]).flatten
 def R (d : ℕ) : List ℕ := [0,5,4,3] ++ (List.replicate (d-1) [2,3]).flatten ++ (List.replicate (d-1) [4,5]).flatten
 theorem lengths (d : ℕ) (h : 2 ≤ d) : (P d).length = 2*d ∧ (R d).length = 4*d := by
  simp [P,R,List.length_flatten,List.sum_replicate]
  omega
#print axioms lengths
